"""Prime Chain falsification test (exploratory).

Exact path expansion:  [z^{mu-nu}] exp(c' C) = sum_k c'^k/k! (A^k)[mu, nu],  A = weighted shift on multi-indices,
A[nu + m, nu] = coefficient of monomial m in C (characteristic-zero integers).  So K = D_row * exp(c' A) restricted.

Tests
 (1) path expansion (explicit walk counting) == exp-series coefficients, entrywise, for every model below;
 (2) Round 142 five-row model (rank one, places tau, g tau, g^3 tau): relative gain of K == 4 + 7 eps ?
 (3) valuation shadow: replace every nonzero entry by varpi^{(q-1)v} (coefficient 1) or by a random unit times it;
     compare elementary divisors with the true K  ->  minimal counterexample if they differ;
 (4) characteristic p vs characteristic 0: H^p (char-0 power) vs Frobenius-additive sum x_b^{p^2} y_b^p.
Arithmetic: exact in Q(varpi), varpi^{p^2-1} = -p, lambda = xi = 1.
"""
from fractions import Fraction as Fr
from math import factorial
import random, itertools

def vrat(x, p):
    if x == 0: return None
    n, d, v = x.numerator, x.denominator, 0
    while n % p == 0: n //= p; v += 1
    while d % p == 0: d //= p; v -= 1
    return v

class F:
    """Elements of Q(varpi), varpi^m = -p, m = q-1; stored as list of m Fractions."""
    p = m = None
    __slots__ = ("c",)
    def __init__(self, c): self.c = c
    @classmethod
    def const(cls, a): c = [Fr(0)]*cls.m; c[0] = Fr(a); return cls(c)
    @classmethod
    def varpi_pow(cls, e):
        # varpi^e for integer e (may be negative): varpi^{m} = -p
        qd, r = divmod(e, cls.m)
        c = [Fr(0)]*cls.m; c[r] = Fr(-cls.p)**qd
        return cls(c)
    def __add__(s, o): return F([a + b for a, b in zip(s.c, o.c)])
    def __sub__(s, o): return F([a - b for a, b in zip(s.c, o.c)])
    def __mul__(s, o):
        m, p = F.m, F.p
        r = [Fr(0)]*(2*m)
        for i, a in enumerate(s.c):
            if a:
                for j, b in enumerate(o.c):
                    if b: r[i + j] += a*b
        out = r[:m]
        for i in range(m, 2*m): out[i - m] -= p*r[i]
        return F(out)
    def scale(s, a): return F([x*a for x in s.c])
    def iszero(s): return all(x == 0 for x in s.c)
    def val(s):
        best = None
        for i, a in enumerate(s.c):
            if a:
                v = vrat(a, F.p) + Fr(i, F.m)
                best = v if best is None or v < best else best
        return best
    def inv(s):
        # solve s * t = 1 via linear system over Q (m x m)
        m = F.m
        cols = []
        for j in range(m):
            e = [Fr(0)]*m; e[j] = Fr(1)
            cols.append((s*F(e)).c)
        A = [[cols[j][i] for j in range(m)] + [Fr(1 if i == 0 else 0)] for i in range(m)]
        for c in range(m):
            piv = next(r for r in range(c, m) if A[r][c] != 0)
            A[c], A[piv] = A[piv], A[c]
            pv = A[c][c]; A[c] = [x/pv for x in A[c]]
            for r in range(m):
                if r != c and A[r][c] != 0:
                    f = A[r][c]; A[r] = [x - f*y for x, y in zip(A[r], A[c])]
        return F([A[i][m] for i in range(m)])

def elem_divisors(M):
    """Valuations of elementary divisors of a matrix over Q(varpi) (valuation ring pivoting)."""
    M = [row[:] for row in M]
    R, C = len(M), len(M[0])
    out = []
    rows, cols = list(range(R)), list(range(C))
    while rows and cols:
        best = None
        for i in rows:
            for j in cols:
                if not M[i][j].iszero():
                    v = M[i][j].val()
                    if best is None or v < best[0]: best = (v, i, j)
        if best is None: break
        v, i0, j0 = best
        out.append(v)
        pinv = M[i0][j0].inv()
        for i in rows:
            if i != i0 and not M[i][j0].iszero():
                f = M[i][j0]*pinv
                M[i] = [a - f*b if not b.iszero() else a for a, b in zip(M[i], M[i0])]
        rows.remove(i0); cols.remove(j0)
    return out

def exp_coeffs(p, k):
    """[z^d] exp(c' * sum_j H^{p^j}) for d up to profile (kp, kp | k, k); H = x1^p y1 + x2^p y2 (char-0 powers).
    Monomials as tuples (a1, a2, g1, g2)."""
    cp = F.varpi_pow(p + 1).scale(Fr(1, p))
    cap = (k*p, k*p, k, k)
    def mul(A, B):
        R = {}
        for ma, ca in A.items():
            for mb, cb in B.items():
                mm = tuple(x + y for x, y in zip(ma, mb))
                if all(x <= c for x, c in zip(mm, cap)):
                    R[mm] = R.get(mm, F.const(0)) + ca*cb
        return R
    H = {(p, 0, 1, 0): F.const(1), (0, p, 0, 1): F.const(1)}
    C = {}
    j = 0
    while (p + 1)*p**j <= k*(p + 1):
        Hp = {(0, 0, 0, 0): F.const(1)}
        for _ in range(p**j): Hp = mul(Hp, H)
        for mm, cc in Hp.items(): C[mm] = C.get(mm, F.const(0)) + cc
        j += 1
    X = {mm: cc*cp for mm, cc in C.items()}            # c' C
    E = {(0, 0, 0, 0): F.const(1)}; term = {(0, 0, 0, 0): F.const(1)}
    n = 1
    while term:
        term = {mm: cc.scale(Fr(1, n)) for mm, cc in mul(term, X).items()}
        term = {mm: cc for mm, cc in term.items() if not cc.iszero()}
        for mm, cc in term.items(): E[mm] = E.get(mm, F.const(0)) + cc
        n += 1
    return E


def madd(a, b): return tuple(x + y for x, y in zip(a, b))
def leq(a, b): return all(x <= y for x, y in zip(a, b))

def poly_mul(A, B, cap):
    R = {}
    for ma, ca in A.items():
        for mb, cb in B.items():
            mm = madd(ma, mb)
            if leq(mm, cap): R[mm] = R.get(mm, 0) + ca*cb
    return {m: c for m, c in R.items() if c != 0}

def poly_pow(A, e, cap):
    R = {tuple(0 for _ in next(iter(A))): 1}
    for _ in range(e): R = poly_mul(R, A, cap)
    return R

def exp_series(C, cap, cp):
    """[z^d] exp(cp * C) as F-elements, C integer polynomial without constant term."""
    zero = tuple(0 for _ in cap)
    E = {zero: F.const(1)}; term = {zero: F.const(1)}; n = 1
    while term:
        new = {}
        for mt, ct in term.items():
            for mc, cc in C.items():
                mm = madd(mt, mc)
                if leq(mm, cap):
                    new[mm] = new.get(mm, F.const(0)) + (ct*cp).scale(Fr(cc, n))
        term = {m: c for m, c in new.items() if not c.iszero()}
        for m, c in term.items(): E[m] = E.get(m, F.const(0)) + c
        n += 1
    return E

def path_expansion(C, mu, nu, cp):
    """sum_k cp^k/k! * (weighted number of ordered k-step walks nu -> mu)  (independent of exp_series)."""
    target = tuple(a - b for a, b in zip(mu, nu))
    if any(x < 0 for x in target): return F.const(0)
    zero = tuple(0 for _ in mu)
    walks = {zero: 1}; total = F.const(0); k = 0; cpk = F.const(1)
    while walks:
        if target in walks: total = total + cpk.scale(Fr(walks[target], factorial(k)))
        nxt = {}
        for m, w in walks.items():
            for mc, cc in C.items():
                mm = madd(m, mc)
                if leq(mm, target): nxt[mm] = nxt.get(mm, 0) + w*cc
        walks = {m: w for m, w in nxt.items() if w}
        k += 1; cpk = cpk*cp
    return total

def build_K(rows, cols, C, cap, p):
    cp = F.varpi_pow(p + 1).scale(Fr(1, p))
    E = exp_series(C, cap, cp)
    K = []
    for mu in rows:
        mf = 1
        for e in mu: mf *= factorial(e)
        base = F.varpi_pow(-sum(mu)).scale(Fr(mf))
        K.append([base*E[d] if (d := tuple(a - b for a, b in zip(mu, nu))) in E and all(x >= 0 for x in d) else F.const(0) for nu in cols])
    return K, cp

def gain(K, p):
    s = elem_divisors(K)
    m = sorted(min(x.val() for x in r if not x.iszero()) for r in K)
    assert len(s) == len(m)
    return s, m, (sum(s) - sum(m))/(1 - Fr(1, p - 1))

def shadow(K, rnd=None):
    out = []
    for r in K:
        row = []
        for x in r:
            if x.iszero(): row.append(F.const(0)); continue
            v = x.val(); e = v*F.m
            assert e.denominator == 1
            y = F.varpi_pow(int(e))
            if rnd is not None:
                while True:
                    u = Fr(rnd.randint(1, 10**4), rnd.randint(1, 10**4))
                    if vrat(u, F.p) == 0: break
                y = y.scale(u)
            row.append(y)
        out.append(row)
    return out

def hom_model(p, k, charp=False):
    """2x1 Hom model of PR #56: vars (x1, x2, y1, y2), profile k(p,1)."""
    cap = (k*p, k*p, k, k)
    H = {(p, 0, 1, 0): 1, (0, p, 0, 1): 1}
    C = dict(H); j = 1
    while (p + 1)*p**j <= k*(p + 1):
        if charp:
            Hj = {(p**(j + 1), 0, p**j, 0): 1, (0, p**(j + 1), 0, p**j): 1}
        else:
            Hj = poly_pow(H, p**j, cap)
        for m, c in Hj.items(): C[m] = C.get(m, 0) + c
        j += 1
    rows = [(a, k*p - a, g, k - g) for a in range(k*p + 1) for g in range(k + 1)]
    cols = [(a, (k - jj)*p - a, g, k - jj - g) for jj in range(k + 1) for a in range((k - jj)*p + 1) for g in range(k - jj + 1)]
    return rows, cols, C, cap

def round142_model(p):
    """rank one, vars (z_tau, z_gtau, z_g3tau); rows 0, w, pw, v, p^2 w (o large)."""
    w = (p, 1, 0); v = (p**3, 0, 1)
    C = {w: 1, (p*p, p, 0): 1, (p**3, p*p, 0): 1, v: 1}
    rows = [(0, 0, 0), w, (p*p, p, 0), v, (p**3, p*p, 0)]
    cols = sorted({(p*r, r, 0) for r in range(p*p + 1)} | {v})
    cap = (p**3, p*p, 1)
    return rows, cols, C, cap

def main():
    print("(1)+(3)+(4) on the PR #56 Hom models")
    for p, k in ((3, 1), (3, 2), (3, 3), (5, 1), (5, 2)):
        F.p, F.m = p, p*p - 1
        rows, cols, C, cap = hom_model(p, k)
        K, cp = build_K(rows, cols, C, cap, p)
        # (1) path expansion check on all entries
        mf = lambda mu: Fr(__import__('math').prod(factorial(e) for e in mu))
        ok = True
        for i, mu in enumerate(rows):
            base = F.varpi_pow(-sum(mu)).scale(mf(mu))
            for j, nu in enumerate(cols):
                if not (K[i][j] - base*path_expansion(C, mu, nu, cp)).iszero(): ok = False
        s, m, g = gain(K, p)
        _, _, g1 = gain(shadow(K), p)
        gr = [gain(shadow(K, random.Random(seed)), p)[2] for seed in (1, 2, 3)]
        line = f"p={p} k={k}: path-expansion==K {ok}; true gain {g} eps; shadow(coef 1) {g1}; shadow(random units) {gr}"
        if k == p:
            rc, cc, Cp, capc = hom_model(p, k, charp=True)
            Kp, _ = build_K(rc, cc, Cp, capc, p)
            line += f"; char-p C gain {gain(Kp, p)[2]}"
        print(" ", line, flush=True)
        assert ok and g == {(3, 1): 1, (3, 2): 9, (3, 3): 32, (5, 1): 1, (5, 2): 13}[(p, k)]
    print("(2) Round 142 five-row model")
    for p in (3, 5):
        F.p, F.m = p, p*p - 1
        rows, cols, C, cap = round142_model(p)
        K, cp = build_K(rows, cols, C, cap, p)
        s, m, g = gain(K, p)
        eps = 1 - Fr(1, p - 1)
        print(f"  p={p}: rows {len(rows)} cols {len(cols)}; gain {g} eps = {g*eps}; Round 142 lower bound 4+7eps = {4 + 7*eps}; "
              f"shadow(coef 1) {gain(shadow(K), p)[2]} eps", flush=True)
        assert g*eps == 4 + 7*eps

def perturb(K, r, rnd):
    out = []
    for row in K:
        nr = []
        for x in row:
            if x.iszero(): nr.append(x); continue
            while True:
                dlt = Fr(rnd.randint(1, 10**4), rnd.randint(1, 10**4))
                if vrat(dlt, F.p) == 0: break
            nr.append(x.scale(1 + Fr(F.p)**r*dlt))
        out.append(nr)
    return out

def precision_needed(K, p, rmax=4, seeds=6):
    s_true = gain(K, p)[2]
    res = {}
    for r in range(0, rmax + 1):
        gs = {gain(perturb(K, r, random.Random(100*r + sd)), p)[2] for sd in range(seeds)}
        res[r] = sorted(gs)
    return s_true, res

def main2():
    print("(5) precision needed: entries perturbed by (1 + p^r delta), random p-adic units delta")
    for name, (p, mk) in {"Hom p=3 k=2": (3, lambda: hom_model(3, 2)), "Hom p=3 k=3": (3, lambda: hom_model(3, 3)),
                          "Hom p=5 k=2": (5, lambda: hom_model(5, 2)), "R142 p=3": (3, lambda: round142_model(3)),
                          "R142 p=5": (5, lambda: round142_model(5))}.items():
        F.p, F.m = p, p*p - 1
        rows, cols, C, cap = mk()
        K, _ = build_K(rows, cols, C, cap, p)
        t, res = precision_needed(K, p)
        print(f"  {name}: true {t} eps; gains seen at perturbation p^r: {res}", flush=True)


if __name__ == "__main__":
    main()
    main2()
    print("All checks passed.")
