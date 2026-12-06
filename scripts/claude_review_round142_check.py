"""Independent check of the Round 142 row-elimination valuation bounds (lower bounds only).
Elements: Laurent polynomials in a symbol c with v(c) = -eps, rational coefficients.
Lower bound of valuation = min_s ( -s*eps + v_p(coef_s) ).  Units l'_{1j} = random p-adic units."""
from fractions import Fraction as Fr
import random
from math import factorial
random.seed(142)

def vp(x, p):
    if x == 0: return float('inf')
    x = Fr(x); n, d, v = x.numerator, x.denominator, 0
    while n % p == 0: n //= p; v += 1
    while d % p == 0: d //= p; v -= 1
    return v

def lowval(P, p, eps):
    return min((-s*eps + vp(c, p) for s, c in P.items() if c != 0), default=float('inf'))

def mul(A, B, smin):
    R = {}
    for s, a in A.items():
        for t, b in B.items():
            if s + t >= smin: R[s + t] = R.get(s + t, 0) + a*b
    return {k: v for k, v in R.items() if v != 0}

def add(A, B, k=1):
    R = dict(A)
    for s, b in B.items(): R[s] = R.get(s, 0) + k*b
    return {k2: v for k2, v in R.items() if v != 0}

def inverse(A, smin):
    """1/A where A = c^n * X (1 + lower powers); expand in c^{-1} down to c^smin."""
    n = max(A); X = A[n]
    # B = A/(X c^n) = 1 + sum_{k>0} b_k c^{-k}
    b = {n - s: A[s]/X for s in A if s != n}
    inv = {0: Fr(1)}  # in powers of c^{-1}
    K = n - smin + 2
    for k in range(1, K + 1):
        inv[k] = -sum(b.get(i, 0)*inv[k - i] for i in range(1, k + 1))
    return {-n - k: v/X for k, v in inv.items() if v != 0 and -n - k >= smin}

def run(p, units_seed):
    eps = Fr(1) - Fr(1, p - 1)
    def unit():
        while True:
            u = Fr(random.randint(1, 10**6), random.randint(1, 10**6))
            if vp(u, p) == 0: return u
    u = [unit() for _ in range(3)]          # C_j = c * u_j
    N = p*p
    smin = -N - 40                           # truncation in c-powers (valuation >= 40*eps beyond)
    # E_m = [w^m] exp(sum_j c u_j w^{p^j}) as Laurent polys in c
    E = []
    for m in range(N + 1):
        P = {}
        for k2 in range(m // (p*p) + 1):
            for k1 in range((m - k2*p*p)//p + 1):
                k0 = m - k1*p - k2*p*p
                s = k0 + k1 + k2
                coef = u[0]**k0*u[1]**k1*u[2]**k2/(factorial(k0)*factorial(k1)*factorial(k2))
                P[s] = P.get(s, 0) + coef
        E.append(P)
    out = {}
    # v(E_m) leading = -m eps - v(m!)
    out['E_m leading ok'] = all(lowval(E[m], p, eps) == -m*eps - vp(factorial(m), p) for m in range(N + 1))
    H = lambda n, r: mul(E[n - r], inverse(E[n], smin - 5), smin)
    # H_{n,r} >= r eps + j  (n = p^j)
    ok = True
    for j, n in ((0, 1), (1, p), (2, p*p)):
        for r in range(1, n + 1):
            if lowval(H(n, r), p, eps) < r*eps + j - Fr(1, 10**9): ok = False
    out['H bounds'] = ok
    # B'_{p^2} coefficients: H_{p2,r} - (H_{p2,2}/H_{p,2}) H_{p,r}  >= 3 + r eps
    mult = mul(H(N, 2), inverse(H(p, 2), smin - 5), smin)
    out['mult valuation'] = lowval(mult, p, eps)
    worst = None
    for r in range(3, N + 1):
        coef = H(N, r)
        if r <= p: coef = add(coef, mul(mult, H(p, r), smin), -1)
        gap = lowval(coef, p, eps) - (3 + r*eps)
        worst = gap if worst is None else min(worst, gap)
    out['min (v(B\'_r coef) - (3+r eps))'] = worst
    return out

for p in (3, 5, 7):
    for t in range(2):
        print(p, run(p, t))
