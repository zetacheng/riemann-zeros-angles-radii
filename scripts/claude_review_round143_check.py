"""Independent checks for Round 143 (Claude review).
(1) Support isolation: on a cycle of length o with g = shift, exp(c*C) with the full characteristic-zero
    C = sum_{e odd <= 3} sum_{j} Gamma_e^{p^j} (ordinary powers), truncated at the cap of w_i + w_j (and p*w_i):
    list all nu <= cap with nonzero coefficient; compare with the claimed sets.
(2) Witness residues: for random l_i, l_j in pZ (v = 1), check the scaled residues of the chart coordinates."""
from fractions import Fraction as Fr
import itertools, random
from math import factorial, comb

def vp(x, p):
    x = Fr(x)
    if x == 0: return 10**9
    n, d, v = x.numerator, x.denominator, 0
    while n % p == 0: n //= p; v += 1
    while d % p == 0: d //= p; v -= 1
    return v

def gamma_terms(p, o, cap):
    terms = {}
    for e in (1, 3):
        G = {}
        for t in range(o):
            m = [0]*o; m[t] += p**e; m[(t + e) % o] += 1
            m = tuple(m)
            if all(a <= b for a, b in zip(m, cap)) or True:
                G[m] = G.get(m, 0) + 1
        j = 0
        while (p**e + 1)*p**j <= sum(cap):
            # ordinary power G^{p^j}, truncated at cap
            P = {tuple([0]*o): 1}
            for _ in range(p**j):
                Q = {}
                for a, ca in P.items():
                    for b, cb in G.items():
                        mm = tuple(x + y for x, y in zip(a, b))
                        if all(x <= y for x, y in zip(mm, cap)): Q[mm] = Q.get(mm, 0) + ca*cb
                P = Q
            for m, c in P.items():
                if any(m): terms[m] = terms.get(m, 0) + c
            j += 1
    return terms

def exp_support(p, o, cap):
    C = gamma_terms(p, o, cap)        # coefficients of C (unit coefficient l' = 1 here)
    # exp(c C) as dict monomial -> dict power-of-c -> Fraction
    zero = tuple([0]*o)
    E = {zero: {0: Fr(1)}}; term = {zero: {0: Fr(1)}}; n = 1
    while term:
        new = {}
        for m, poly in term.items():
            for mc, cc in C.items():
                mm = tuple(x + y for x, y in zip(m, mc))
                if all(x <= y for x, y in zip(mm, cap)):
                    d = new.setdefault(mm, {})
                    for k, v in poly.items(): d[k + 1] = d.get(k + 1, 0) + v*cc/n
        term = {m: {k: v for k, v in d.items() if v} for m, d in new.items()}
        term = {m: d for m, d in term.items() if d}
        for m, d in term.items():
            t = E.setdefault(m, {})
            for k, v in d.items(): t[k] = t.get(k, 0) + v
        n += 1
    return {m: d for m, d in E.items() if any(v for v in d.values())}

def check_support(p, o):
    w = lambda i: tuple((p if t == i % o else 0) + (1 if t == (i + 1) % o else 0) for t in range(o))
    out = []
    for (i, j, label) in ((0, 1, "adjacent"), (0, 2, "next-adjacent"), (0, 3 % o, "far")):
        if j % o == i % o: continue
        cap = tuple(a + b for a, b in zip(w(i), w(j)))
        S = exp_support(p, o, cap)
        claimed = {tuple([0]*o): {0: Fr(1)}, w(i): {1: Fr(1)}, w(j): {1: Fr(1)}, cap: {2: Fr(1)}}
        out.append((label, S == claimed))
    # p*w_i cap: exp(C0 w + C1 w^p): coefficients [w^r] = 1/r! c^r (r<p), [w^p] = c^p/p! + c
    cap = tuple(p*x for x in w(0))
    S = exp_support(p, o, cap)
    ok = True
    for r in range(p + 1):
        m = tuple(r*x for x in w(0))
        exp_ = {r: Fr(1, factorial(r))}
        if r == p: exp_[1] = exp_.get(1, 0) + 1
        if S.get(m) != exp_: ok = False
    ok = ok and len(S) == p + 1
    out.append(("p*w cap", ok))
    return out

def witness_residues(p, trials=200):
    rnd = random.Random(143)
    ok = True
    for _ in range(trials):
        li = p*Fr(rnd.randint(1, 10**5)*p + rnd.randint(1, p - 1), rnd.randint(1, 10**5)*p + rnd.randint(1, p - 1))
        lj = p*Fr(rnd.randint(1, 10**5)*p + rnd.randint(1, p - 1), rnd.randint(1, 10**5)*p + rnd.randint(1, p - 1))
        Li, Lj = li/p, lj/p
        # first-difference column
        P1 = li; B1 = li*lj; Q1 = (1 + li)**p - 1 - p*li
        ok &= vp(P1, p) >= 1 and vp(B1, p) >= 2 and vp(Q1, p) >= 3
        # squared-difference column
        P2 = li**2
        B2 = (li + lj + li*lj)**2 - li**2 - lj**2
        Q2 = ((1 + li)**p - 1)**2 - p*li**2
        ok &= vp(P2/p, p) >= 1                       # residue 0
        ok &= vp(B2/p**2 - 2*Li*Lj, p) >= 1          # residue 2 L_i L_j
        ok &= vp(Q2/p**3 + Li**2, p) >= 1            # residue -L_i^2
    return ok

for p in (3, 5):
    for o in (3, 4, 5, 7):
        print(p, o, check_support(p, o))
    print(p, "witness residues", witness_residues(p))
