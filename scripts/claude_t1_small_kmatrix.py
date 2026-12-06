"""T1 step 2, small-weight model of the universal matrix K (exact arithmetic in Q(varpi), varpi^(q-1) = -p).

Model: Hom space with n = 1, n' = 2: variables x_b = z_{tau,b}, y_b = z_{g tau,b} (b = 1, 2), o > 2,
profile k*(p, 1) on (tau, g tau), k < p so only the e = 1, j = 0 coupling H = x1^p y1 + x2^p y2 enters.
Rows: monomials mu (Schur entries of Sym^{kp} (x) Sym^k, monomial normalisation).
K[mu, nu] = mu! * varpi^{-|mu|} * [z^{mu-nu}] exp(c' H),   c' = varpi^{p+1}/p  (lambda = xi = 1).
Reports sorted row minima vs elementary-divisor valuations (Smith by least-valuation pivots).
Optional gauge weight: variables with b = 2 scaled by p^w (row scaling d^mu)."""
from fractions import Fraction as Fr
from math import factorial
import itertools, sys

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

def build(p, k, w=0, norm="monomial"):
    F.p, F.m = p, p*p - 1
    rows = []
    for a1 in range(k*p + 1):
        for g1 in range(k + 1):
            rows.append((a1, k*p - a1, g1, k - g1))
    cols = []
    for j in range(k + 1):
        for a1 in range((k - j)*p + 1):
            for g1 in range(k - j + 1):
                cols.append((a1, (k - j)*p - a1, g1, k - j - g1))
    E = exp_coeffs(p, k)
    K = []
    for mu in rows:
        mufact = 1
        for e in mu: mufact *= factorial(e)
        base = F.varpi_pow(-sum(mu)).scale(Fr(mufact))
        if w:  # gauge weight on b = 2 variables
            base = base.scale(Fr(p)**(w*(mu[1] + mu[3])))
        if norm == "divided":  # Sym basis divided by multinomials
            base = base.scale(Fr(factorial(mu[0])*factorial(mu[1]), factorial(mu[0] + mu[1])))
            base = base.scale(Fr(factorial(mu[2])*factorial(mu[3]), factorial(mu[2] + mu[3])))
        row = []
        for nu in cols:
            d = tuple(a - b for a, b in zip(mu, nu))
            if all(x >= 0 for x in d) and d in E:
                row.append(base*E[d])
            else:
                row.append(F.const(0))
        K.append(row)
    return K, rows, cols

def rowmins(K):
    return sorted(min(x.val() for x in row if not x.iszero()) for row in K)

if __name__ == "__main__":
    cases = [(3,1,0,"monomial"),(3,2,0,"monomial"),(3,2,1,"monomial"),(3,2,0,"divided"),(3,3,0,"monomial"),(3,3,1,"monomial"),(3,3,0,"divided"),(5,1,0,"monomial"),(5,2,0,"monomial"),(5,2,1,"monomial"),(5,2,0,"divided")]
    results = {}
    for p, k, w, norm in cases:
        K, rows, cols = build(p, k, w, norm)
        s = elem_divisors(K)
        m = rowmins(K)
        gain = sum(si - mi for si, mi in zip(sorted(s), m))
        eps = 1 - Fr(1, p - 1)
        print(f"p={p} k={k} w={w} {norm}: rows={len(rows)} cols={len(cols)} rank={len(s)} gain={gain} = {gain/eps} eps", flush=True)
        results[(p, k, w, norm)] = gain/eps
    expected = {1: 1}
    assert all(results[(p, 1, 0, "monomial")] == 1 for p in (3, 5))          # Round 141 consistency
    for (p, k, w, norm), g in results.items():                                 # row-scaling invariance
        assert g == results[(p, k, 0, "monomial")]
    print("All checks passed.")
