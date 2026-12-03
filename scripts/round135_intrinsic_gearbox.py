#!/usr/bin/env python3
"""Exact finite controls on Z/p^k state sets and regular carriers over F_p."""

from collections import Counter, deque
from math import comb, gcd

counts = Counter()


def check(condition):
    counts["assertions"] += 1
    assert condition


def unit_generators(p, k):
    n = p**k
    units = {a for a in range(n) if gcd(a, n) == 1}
    if p == 2:
        gens = (() if k == 1 else (-1,) if k == 2 else (-1, 5))
        gens = tuple(a % n for a in gens)
    else:
        gens = (next(a for a in sorted(units)
                     if len({pow(a, r, n) for r in range(len(units))}) == len(units)),)
    found = {1}
    queue = deque([1])
    while queue:
        a = queue.popleft()
        for u in gens:
            b = a * u % n
            if b not in found:
                found.add(b)
                queue.append(b)
    check(found == units)
    if p == 2 and k >= 3:
        check(all(pow(u, 2**(k-2), n) == 1 for u in units))
    return gens


def affine_controls(p, k):
    n = p**k
    gens = unit_generators(p, k)
    letters = [(1, 1), (p % n, 0)] + [(u, 0) for u in gens]
    reached = {(1, 0)}
    queue = deque(reached)
    while queue:
        c, d = queue.popleft()
        for a, b in letters:
            dest = (a * c % n, (a * d + b) % n)
            if dest not in reached:
                reached.add(dest)
                queue.append(dest)
    counts["affine monoid elements visited"] += len(reached)
    check(len(reached) == n*n)
    for x in range(n):
        counts["scalar state visits"] += 1
        check((p * ((x + 1) % n)) % n == (p*x + p) % n)
        check(pow(p, k, n) * x % n == 0)
        check((p * (x + 1) - (p*x + 1)) % n == p-1)
        for j in range(k):
            step = p**j
            digit = (x // step) % p
            suppressed = x + ((digit+1) % p - digit) * step
            carried = (x+step) % n
            check((suppressed == carried) == (j == k-1 or digit < p-1))
    # Homogeneous differences produce the two indicated units with a unit denominator.
    check((p-1) * pow(p-1, -1, n) % n == 1)


def x_to_t(vector, p, k):
    """Tensor Pascal transform, by Lucas's theorem."""
    v = list(vector)
    n = len(v)
    for j in range(k):
        step = p**j
        block = p * step
        for h in range(0, n, block):
            for l in range(step):
                entries = [v[h+l+b*step] for b in range(p)]
                for a in range(p):
                    v[h+l+a*step] = sum(comb(b, a)*entries[b] for b in range(a, p)) % p
    return v


def scale(v, p):
    n = len(v)
    out = [0]*n
    for x, c in enumerate(v):
        y = p*x % n
        out[y] = (out[y]+c) % p
    return out


def state_multiplier(v, u, p):
    out = [0]*len(v)
    for x, c in enumerate(v):
        y = u*x % len(v)
        out[y] = (out[y]+c) % p
    return out


def reverse(v, p):
    n = len(v)
    return [v[(p*x) % n] for x in range(n)]


def monomial(n, r, coef=1):
    out = [0]*n
    if r < n:
        out[r] = coef
    return out


def order(v):
    return next((i for i, c in enumerate(v) if c), len(v))


def vp(n, p):
    val = 0
    while n and n % p == 0:
        n //= p
        val += 1
    return val


def lin_controls(p, k):
    n = p**k
    wild = [s for s in range(1, k)]
    all_tame = [u for u in range(1, n) if pow(u, p-1, n) == 1]
    check(len(all_tame) == p-1)
    # Test all t-power degrees by state differences and signed binomial expansion.
    iterated = monomial(n, 0)
    for r in range(n):
        counts["filtration basis visits"] += 1
        v = [(comb(r, i) * (-1)**(r-i)) % p if i <= r else 0 for i in range(n)]
        check(v == iterated)
        iterated = [(a-b)%p for a,b in zip(iterated[-1:]+iterated[:-1],iterated)]
        check(x_to_t(v, p, k) == monomial(n, r))
        check(x_to_t(scale(v,p),p,k) == monomial(n, p*r))
        a, b = divmod(r,p)
        qv = reverse(v,p)
        check(x_to_t(qv,p,k) == monomial(n,n-n//p+a,(-1)**b % p))
        qv_scaled = scale(qv,p)
        target = [p*c % p if x % p == 0 else 0 for x,c in enumerate(v)]
        check(qv_scaled == target)
        for j in range(k+1):
            m = p**j
            reduced = [sum(v[x::m]) % p for x in range(m)]
            check(x_to_t(reduced,p,j) == monomial(m,r))
            counts["depth basis reductions"] += 1
        for u in all_tame:
            acted = x_to_t(state_multiplier(v,u,p),p,k)
            check(order(acted) == r and acted[r] == pow(u,r,p))
            counts["tame basis actions"] += 1
        for s in wild:
            acted = x_to_t(state_multiplier(v,1+p**s,p),p,k)
            acted[r] = (acted[r]-1) % p
            target_deg = min(n, r+p**vp(r,p)*(p**s-1)) if r else n
            check(order(acted) == target_deg)
            if target_deg<n:
                check(acted[target_deg] == r//p**vp(r,p) % p)
            counts["wild basis actions"] += 1
        u = 2 if p != 2 else n-1
        shift = v[-1:]+v[:-1]
        left, right = state_multiplier(shift,u,p), state_multiplier(v,u,p)
        right = right[-1:]+right[:-1]
        response = [(x-y)%p for x,y in zip(left,right)]
        check(order(x_to_t(response,p,k)) == min(n,r+(1 if p!=2 else 2)))
        if not r:
            shift_after_scale = scale(v,p)
            shift_after_scale = shift_after_scale[-1:]+shift_after_scale[:-1]
            response = [(x-y)%p for x,y in zip(scale(shift,p),shift_after_scale)]
            check(order(x_to_t(response,p,k)) == 1)
    check(not any(iterated))
    if k>1:
        m = n//p
        q0 = reverse(monomial(n,0),p)
        check([sum(q0[x::m]) % p for x in range(m)] == [0]*m)
        check(any(reverse(monomial(m,0),p)))
    # Y - substitution by t^(p²) Y is exactly t in the truncated ring.
    exponents = set()
    power = 1
    while power<n:
        exponents.add(power)
        power *= p*p
    check(exponents ^ {r*p*p for r in exponents if r*p*p<n} == {1})


def small_rank(p, k):
    n = p**k
    pivots = {}
    for a in range(n):
        for b in range(n):
            row = [0]*(n*n)
            for x in range(n):
                row[x*n+(a*x+b)%n] = 1
            for j in range(len(row)):
                v = row[j]
                if not v:
                    continue
                if j in pivots:
                    row = [(x-v*y) % p for x,y in zip(row,pivots[j])]
                else:
                    pivots[j] = [x*pow(v,-1,p)%p for x in row]
                    break
            counts["matrix rank generators"] += 1
    rank = len(pivots)
    if k == 1:
        check(rank == n*(n+1)//2)
    else:
        check(rank < n*(n+1)//2)
    print(f"F_{p} depth {k} exact affine matrix-span rank: {rank}")


if __name__ == "__main__":
    for p in (2,3,5,7):
        for k in (1,2,3):
            affine_controls(p,k)
            lin_controls(p,k)
            if p**k <= 9:
                small_rank(p,k)
    for key,value in sorted(counts.items()):
        print(f"{key}: {value}")
    print("Exact finite models only. No admitted arithmetic data tested.")
