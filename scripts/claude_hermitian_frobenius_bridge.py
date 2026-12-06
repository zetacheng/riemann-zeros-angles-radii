"""Hermitian-Frobenius bridge (exploration): the pinned 2-torsion translated theta for d = 7,
the translation identity theta_pinned = sigma_hat * sqrt(wp - e), and the multivariable generating identity.
Exact arithmetic in Q(sqrt7); finite truncations only; deterministic.

Pinned normalisation: lattice scaled so that wp''(t) = 2 at the rational 2-torsion point t.
For y^2 = x^3 - 35x - 98 this gives e = wp(t) = sqrt7/4, g2 = 5/4, g3 = sqrt7/8, e2* = sqrt7/28.
-log theta_pinned(z) = e2* z^2/2 + iint wp(u+t)    (zeta*(t) = 0 for a 2-torsion t)
T = part of y(z) = (wp'(z+t) - a1 x(z))/2 in degrees == 1 mod q-1  = part of wp'(z+t)/2 there.
All coefficients lie in Q(sqrt7).  Numbers are pairs (A, B) = A + B sqrt7 with Fractions.
"""
from fractions import Fraction as Fr
from math import gcd
from collections import defaultdict


class Q7:
    __slots__ = ("a", "b")
    def __init__(self, a=0, b=0):
        self.a, self.b = Fr(a), Fr(b)
    def __add__(s, o): o = o if isinstance(o, Q7) else Q7(o); return Q7(s.a + o.a, s.b + o.b)
    __radd__ = __add__
    def __neg__(s): return Q7(-s.a, -s.b)
    def __sub__(s, o): return s + (-(o if isinstance(o, Q7) else Q7(o)))
    def __rsub__(s, o): return Q7(o) - s
    def __mul__(s, o):
        if not isinstance(o, Q7): o = Q7(o)
        return Q7(s.a*o.a + 7*s.b*o.b, s.a*o.b + s.b*o.a)
    __rmul__ = __mul__
    def inv(s):
        n = s.a*s.a - 7*s.b*s.b
        return Q7(s.a/n, -s.b/n)
    def __truediv__(s, o):
        if not isinstance(o, Q7): return Q7(s.a/Fr(o), s.b/Fr(o))
        return s*o.inv()
    def iszero(s): return s.a == 0 and s.b == 0


def vrat(x, p):
    if x == 0: return float("inf")
    n, d, v = x.numerator, x.denominator, 0
    while n % p == 0: n //= p; v += 1
    while d % p == 0: d //= p; v -= 1
    return v


def sqrt7_padic(p, K, sign):
    """sqrt7 in Z_p modulo p^K (p split in Q(sqrt7)), with chosen residue sign."""
    r = next(x for x in range(p) if (x*x - 7) % p == 0)
    if sign < 0: r = p - r
    m = p
    while m < p**K:
        m = min(m*m, p**K)
        r = (r - (r*r - 7)*pow(2*r, -1, m)) % m
    return r


def make_v(p, sign=1, K=60):
    """Valuation of A + B sqrt7 at the chosen place above p (p odd, p != 7)."""
    if pow(7, (p - 1)//2, p) == p - 1:            # inert in Q(sqrt7): unramified, min rule
        return lambda x: min(vrat(x.a, p), vrat(x.b, p))
    s = sqrt7_padic(p, K, sign); M = p**K
    def v(x):
        if x.iszero(): return float("inf")
        va, vb = vrat(x.a, p), vrat(x.b, p)
        m = min(va, vb)
        # scale to integers modulo p^K
        y = x*Q7(Fr(p)**(-m) if m != float("inf") else 1)
        num = (y.a.numerator*pow(y.a.denominator, -1, M) + y.b.numerator*pow(y.b.denominator, -1, M)*s) % M
        if num == 0: return m + K
        k = 0
        while num % p == 0: num //= p; k += 1
        return m + k
    return v


SQ7 = Q7(0, 1)
E = SQ7/4
G2 = Q7(Fr(5, 4))
G3 = SQ7/8
E2S = SQ7/28


def series_f(N):
    """f(u) = wp(u + t): f'' = 6 f^2 - g2/2, f(0) = e, f'(0) = 0."""
    f = [Q7() for _ in range(N + 3)]
    f[0] = E
    for n in range(0, N + 1):
        s = Q7()
        for i in range(0, n + 1):
            if not f[i].iszero() and not f[n - i].iszero():
                s = s + f[i]*f[n - i]
        s = 6*s
        if n == 0: s = s - G2/2
        f[n + 2] = s/((n + 2)*(n + 1))
    return f


def wp_origin(K):
    c = {2: G2/20, 3: G3/28}
    for k in range(4, K + 1):
        s = Q7()
        for m in range(2, k - 1):
            s = s + c[m]*c[k - m]
        c[k] = s*Fr(3, (2*k + 1)*(k - 3))
    return c


def g_pinned(N):
    f = series_f(N)
    g = [Q7() for _ in range(N + 1)]
    g[2] = g[2] + E2S/2
    for n in range(0, N - 1):
        g[n + 2] = g[n + 2] + f[n]/((n + 1)*(n + 2))
    return g, f


def g_origin(N):
    c = wp_origin(N//2 + 2)
    g = [Q7() for _ in range(N + 1)]
    g[2] = g[2] + E2S/2
    for k in range(2, N//2 + 1):
        g[2*k] = g[2*k] + c[k]/(2*k*(2*k - 1))
    return g


def exp_series(h, N):
    e = [Q7() for _ in range(N + 1)]; e[0] = Q7(1)
    dh = [k*h[k] for k in range(N + 1)]
    for n in range(1, N + 1):
        s = Q7()
        for k in range(1, n + 1):
            if not dh[k].iszero() and not e[n - k].iszero():
                s = s + dh[k]*e[n - k]
        e[n] = s/n
    return e


def analyse(p, N, sign=1):
    v = make_v(p, sign)
    q = p*p
    g, f = g_pinned(N)
    # T: degrees == 1 mod q-1 of wp'(z+t)/2 = sum (n+1) f_{n+1} z^n / 2
    y = [Q7() for _ in range(N + 1)]
    for n in range(1, N + 1):
        y[n] = f[n + 1]*Fr(n + 1, 2)
    T = [y[n] if n % (q - 1) == 1 else Q7() for n in range(N + 1)]
    tq = T[q]; w = tq.inv()                                   # varpi^(q-1) := 1/T_q
    out = {"v(T_q)": v(tq)}
    # U1: Y = T(varpi z)/varpi == sum z^(q^j) mod p, coefficientwise on the equivariant degrees
    worstY = float("inf")
    for n in range(1, N + 1, q - 1):
        val = T[n]*powq(w, (n - 1)//(q - 1)) - (1 if n in {q**j for j in range(4)} else 0)
        worstY = min(worstY, v(val))
    out["U1 min v(Y - sum z^q^j)"] = worstY
    # U2: W integral, Xi == lambda Y^(p+1) coefficientwise, lambda unit
    flat = [g[n] if n % (q - 1) == (p + 1) % (q - 1) and n > 0 else Q7() for n in range(N + 1)]
    W = exp_series([-(g[n] - flat[n]) for n in range(N + 1)], N)
    out["U2 A1 min"] = min(v(W[n]) + Fr(n, q - 1) for n in range(1, N + 1))
    lam = -p*g[p + 1]
    out["v(lambda)"] = v(lam)
    herm = {(p**e + 1)*p**r for e in range(1, 8, 2) for r in range(6)}
    worstX = float("inf")
    for n in range(p + 1, N + 1, q - 1):
        Xi = -p*g[n]*powq(w, (n - p - 1)//(q - 1))
        worstX = min(worstX, v(Xi - (lam if n in herm else 0)))
    out["U2 min v(Xi - lam Y^(p+1))"] = worstX
    # Bridge: compare with the untranslated CM theta at the same lattice
    go = g_origin(N)
    lam_o = -p*go[p + 1]
    out["v(lambda_origin)"] = v(lam_o)
    out["v(lambda - lambda_origin)"] = v(lam - lam_o)
    worstD = float("inf")
    for n in range(p + 1, N + 1, q - 1):
        D = -p*(g[n] - go[n])*powq(w, (n - p - 1)//(q - 1))
        worstD = min(worstD, v(D))
    out["min v(Xi_pinned - Xi_origin)"] = worstD
    return out


def powq(x, k):
    r = Q7(1)
    for _ in range(k): r = r*x
    return r


def log_series(F, N):
    """log F for F[0] == 1."""
    L = [Q7() for _ in range(N + 1)]
    for n in range(1, N + 1):
        s = F[n]*n
        for k in range(1, n):
            if not L[k].iszero() and not F[n - k].iszero():
                s = s - L[k]*k*F[n - k]
        L[n] = s/n
    return L


def mulq(a, b, N):
    r = [Q7() for _ in range(N + 1)]
    for i in range(N + 1):
        if a[i].iszero(): continue
        for j in range(N + 1 - i):
            if not b[j].iszero(): r[i + j] = r[i + j] + a[i]*b[j]
    return r


def check_identity(p, N, sign=1):
    """(1) g_origin - g_pinned == 1/2 log(z^2 (wp(z) - e))   exactly up to degree N
       (2) With theta_pinned = (sigma_hat/z)(z/T) U~(T) (note B), g_pinned - g_origin = log(T/z) - log U~.
           Hence exp(g_pinned - g_origin - log(T/z)) = U~^(-1) and exp(-(...)) = U~.
           We test that both U~ and U~^(-1) have integral coefficients at radius 1/(q-1)
           after z -> varpi z, and that log(T/z) has only degrees == 0 mod q-1."""
    v = make_v(p, sign); q = p*p
    g, f = g_pinned(N); go = g_origin(N)
    c = wp_origin(N//2 + 3)
    F = [Q7() for _ in range(N + 1)]; F[0] = Q7(1); F[2] = F[2] - E
    for k in range(2, N//2 + 1):
        F[2*k] = F[2*k] + c[k]
    halfLogF = [x/2 for x in log_series(F, N)]
    ok1 = all((go[n] - g[n] - halfLogF[n]).iszero() for n in range(1, N + 1))
    y = [Q7() for _ in range(N + 2)]
    for n in range(1, N + 1):
        y[n] = f[n + 1]*Fr(n + 1, 2)
    T = [y[n] if n % (q - 1) == 1 else Q7() for n in range(N + 2)]
    Tz = T[1:N + 2]                                  # T/z
    logTz = log_series(Tz, N)
    ok2 = all(logTz[n].iszero() for n in range(1, N + 1) if n % (q - 1) != 0)
    logUinv = [g[n] - go[n] - logTz[n] for n in range(N + 1)]       # = -log U~
    Uinv = exp_series(logUinv, N)                                    # U~^(-1)
    U = exp_series([-x for x in logUinv], N)                         # U~
    worstU = min(min(v(U[n]), v(Uinv[n])) + Fr(n, q - 1) for n in range(1, N + 1))
    return ok1, ok2, worstU


def multivar_identity(p, m, D):
    labels = [a for a in range(1, m) if gcd(a, m) == 1]
    idx = {a: i for i, a in enumerate(labels)}; n = len(labels)
    pi = lambda a: (-p*a) % m
    piinv = {pi(a): a for a in labels}
    def mono(*pairs):
        e = [0]*n
        for a, k in pairs: e[idx[a]] += k
        return tuple(e)
    def deg(e): return sum(e)
    def add(P, Q):
        R = defaultdict(int, P)
        for k, c in Q.items(): R[k] = (R[k] + c) % p
        return {k: c for k, c in R.items() if c}
    def mul(P, Q):
        R = defaultdict(int)
        for a, c in P.items():
            for b, d in Q.items():
                e = tuple(x + y for x, y in zip(a, b))
                if deg(e) <= D: R[e] = (R[e] + c*d) % p
        return {k: c for k, c in R.items() if c}
    def frob_vec(V):          # (phi V)_s = V_{pi^{-1}s}^p ; p-th power in char p = exponent * p
        W = {}
        for s in labels:
            P = V[piinv[s]]
            W[s] = {tuple(x*p for x in e): c for e, c in P.items() if deg(e)*p <= D}
        return W
    z = {a: {mono((a, 1)): 1} for a in labels}
    # Y = sum_k phi^{2k} z
    Y = {a: dict(z[a]) for a in labels}; cur = z
    while True:
        cur = frob_vec(frob_vec(cur))
        if all(not cur[a] for a in labels): break
        Y = {a: add(Y[a], cur[a]) for a in labels}
    pY = frob_vec(Y)
    rhs = {}
    for s in labels: rhs = add(rhs, mul(pY[s], Y[s]))
    lhs = {}
    e = 1
    while p**e + 1 <= D:
        r = 0
        while (p**e + 1)*p**r <= D:
            for a in labels:
                b = a
                for _ in range(e): b = pi(b)
                lhs = add(lhs, {mono((a, p**(e + r)), (b, p**r)): 1})
            r += 1
        e += 2
    return lhs == rhs, len(lhs)


if __name__ == "__main__":
    print("Pinned d = 7 objects: U1 (Y == sum z^q^j), U2 (W integral, Xi == lambda Y^(p+1)), bridge to origin theta")
    for p, N, sgn in [(5, 32, 1), (13, 184, 1), (3, 40, 1), (3, 40, -1)]:
        r = analyse(p, N, sgn); print(p, N, sgn, r, flush=True)
        assert r["v(T_q)"] == -1 and r["U1 min v(Y - sum z^q^j)"] >= 1 and r["U2 A1 min"] >= 0
        assert r["v(lambda)"] == 0 and r["U2 min v(Xi - lam Y^(p+1))"] >= 1
        assert r["v(lambda - lambda_origin)"] >= 1 and r["min v(Xi_pinned - Xi_origin)"] >= 1
        ok1, ok2, wu = check_identity(p, N, sgn); print("   identity", ok1, "log(T/z) equivariant", ok2, "min over U~ and U~^-1", wu)
        assert ok1 and ok2 and wu >= 0
    print("Multivariable identity sum Gamma_e^{p^r} == <phi Y, Y> in characteristic p")
    for p, m, D in [(3, 8, 40), (3, 20, 40), (5, 12, 160), (7, 8, 400), (5, 24, 160), (3, 4, 40), (5, 6, 160), (3, 14, 40)]:
        r = multivar_identity(p, m, D); print(p, m, D, r); assert r[0]
    print("All checks passed.")
