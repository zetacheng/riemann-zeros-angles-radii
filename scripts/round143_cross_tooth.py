"""Exact support, exponential, and witness controls for Round 143.

Finite polynomial and residue models here are synthetic. Only local parameter
and orbit arithmetic is evaluated for the pinned CM examples.
"""

from fractions import Fraction
from itertools import combinations, product
from math import factorial, gcd

from round140_collision_residue import Q0, log_floor, orbit, prime
from round142_higher_partner import vp_factorial


def add(a, b):
    ans = a.copy()
    for monomial, coeff in b.items():
        ans[monomial] = ans.get(monomial, 0) + coeff
    return {key: value for key, value in ans.items() if value}


def scale(a, scalar):
    return {key: value * scalar for key, value in a.items()}


def mul(a, b, cap):
    ans = {}
    for u, x in a.items():
        for v, y in b.items():
            key = tuple(s + t for s, t in zip(u, v))
            if all(k <= c for k, c in zip(key, cap)):
                ans[key] = ans.get(key, 0) + x * y
    return {key: value for key, value in ans.items() if value}


def power(a, n, cap):
    ans = {(0,) * len(cap): Fraction(1)}
    for _ in range(n):
        ans = mul(ans, a, cap)
    return ans


def monomial(p, perm, start, e):
    end = start
    for _ in range(e):
        end = perm[end]
    key = [0] * len(perm)
    key[start] += p**e
    key[end] += 1
    return tuple(key)


def full_exponential(p, perm, cap):
    """Use every source coupling and characteristic-zero power within the cap."""
    exponent = {}
    const = {(0,) * len(cap): Fraction(1)}
    degree = sum(cap)
    for e in range(1, degree, 2):
        if p**e + 1 > degree:
            break
        gamma = {}
        for i in range(len(perm)):
            key = monomial(p, perm, i, e)
            if all(k <= c for k, c in zip(key, cap)):
                gamma = add(gamma, {key: Fraction(1)})
        j = 0
        while (p**e + 1) * p**j <= degree:
            exponent = add(exponent, scale(power(gamma, p**j, cap), Fraction(e + j + 1, 7)))
            j += 1
    ans = const.copy()
    term = const
    for n in range(1, degree // (p + 1) + 1):
        term = mul(term, exponent, cap)
        ans = add(ans, scale(term, Fraction(1, factorial(n))))
    return ans


def exponential_controls():
    first_checks = mixed_checks = exclusion_checks = 0
    c0, c1 = Fraction(2, 7), Fraction(3, 7)
    for p in (3, 5, 7):
        # A triangle, two triangles, and a cycle with eligible pairs.
        for perm in ((1, 2, 0), (1, 2, 0, 4, 5, 3), (1, 2, 3, 4, 5, 0)):
            for i in range(len(perm)):
                w = monomial(p, perm, i, 1)
                cap = tuple(p * k for k in w)
                full = full_exponential(p, perm, cap)
                expected = {tuple(r*k for k in w): c0**r / factorial(r) for r in range(p+1)}
                expected[cap] += c1
                # Give the synthetic integral remainder every allowed coefficient.
                u = {key: Fraction(1 + sum(j*k for j, k in enumerate(key)))
                     for key in product(*(range(c+1) for c in cap))}
                assert full == expected and mul(u, full, cap) == mul(u, expected, cap)
                first_checks += 1
            for i, j in combinations(range(len(perm)), 2):
                w, v = (monomial(p, perm, k, 1) for k in (i, j))
                cap = tuple(s+t for s, t in zip(w, v))
                vertices = {i, j, perm[i], perm[j]}
                allowed = len(vertices) == 4 and {k for k in vertices if perm[k] in vertices} == {i, j}
                full = full_exponential(p, perm, cap)
                if allowed:
                    expected = {(0,)*len(perm): Fraction(1), w: c0, v: c0, cap: c0*c0}
                    assert full == expected
                    mixed_checks += 1
                else:
                    # An overlapping pair is not admitted by the isolated-pair test.
                    assert len(vertices) < 4 or any(perm[k] in vertices for k in vertices - {i, j})
                    exclusion_checks += 1
    print(f"{first_checks} single-edge exponential controls, {mixed_checks} mixed controls, "
          f"{exclusion_checks} excluded pair configurations")


def vector_rank(columns, p):
    basis = {}
    for column in columns:
        row = [x % p for x in column]
        for i, x in enumerate(row):
            if x == 0:
                continue
            if i not in basis:
                basis[i] = [c * pow(x, -1, p) % p for c in row]
                break
            row = [(y - x*z) % p for y, z in zip(row, basis[i])]
    return len(basis)


def witness_controls():
    n = 3
    pairs = list(combinations(range(n), 2))
    checks = 0
    for p in (3, 5, 7):
        first, second, combined = [], [], []
        for x in product(range(p), repeat=n):
            ell = [p*a for a in x]
            d = [(1+a)**p - 1 for a in ell]
            m = [ell[i] + ell[j] + ell[i]*ell[j] for i, j in pairs]
            q1 = [a - p*b for a, b in zip(d, ell)]
            q2 = [a*a - p*b*b for a, b in zip(d, ell)]
            mixed2 = [a*a - ell[i]**2 - ell[j]**2 for a, (i, j) in zip(m, pairs)]
            assert all(a % p**3 == 0 for a in q1 + q2)
            assert all(a % p**2 == 0 for a in mixed2)
            lower = [a//p**2 % p for a in mixed2] + [a//p**3 % p for a in q2]
            expected = [2*x[i]*x[j] % p for i, j in pairs] + [-a*a % p for a in x]
            assert lower == expected
            first.append(list(x))
            second.append(lower)
            combined.append(list(x) + [x[i]*x[j] for i, j in pairs] + [a//p**3 for a in q1])
            combined.append([0]*n + lower)
            checks += 1
        assert vector_rank(first, p) == n
        assert vector_rank(second, p) == n + len(pairs)
        assert vector_rank(combined, p) == 2*n + len(pairs)
    print(f"{checks} integral first and squared character controls, all block ranks full")


def local_profiles():
    for d, s, p, expected0, expected in ((230999,1,13,20,9720),
            (230999,1,479,15,1215),(46199,0,10559,3,243)):
        q = Q0 * 3**(log_floor(s, 3)+5) * 2**s
        assert prime(d) and prime(p) and d % Q0 == Q0 // 2 - 1
        assert gcd(p, d*q) == 1 and pow(-d, (p-1)//2, p) == p-1
        g = -p % q
        cycle = orbit(g, q)
        o, o0 = len(cycle), len(orbit(-p, Q0))
        assert (o0, o) == (expected0, expected) and o > 2
        h = len(orbit(p*p, q))
        assert o == (h if h % 2 == 1 and g in orbit(p*p, q) else 2*h)
        outside = next(i for i in range(1,q) if gcd(i,q)==1 and i not in cycle)
        same = pow(g,3,q)
        for i, j in ((1,same),(1,outside)):
            vertices = {i, j, g*i % q, g*j % q}
            assert len(vertices) == 4
            assert {a for a in vertices if g*a % q in vertices} == {i,j}
        assert vp_factorial(p*p,p)-p==1
        # The tower modulus has exactly these prime factors in the selected cases.
        factors = [2,3,5,7,11]
        phi, leftover = q, q
        for ell in factors:
            assert leftover % ell == 0
            phi = phi // ell * (ell-1)
            while leftover % ell == 0:
                leftover //= ell
        assert leftover == 1 and phi % o == 0
        print(f"d={d} s={s} p={p} q1={q} o0={o0} o={o} orbits={phi//o} "
              f"mixed-teeth capacity={phi//o*(o//3)} same pair=(1,{same}) "
              f"distinct pair=(1,{outside})")


if __name__ == "__main__":
    exponential_controls()
    witness_controls()
    local_profiles()
