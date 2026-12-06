"""T1 step 2: exact small-weight models of the universal matrix K (PR #56; depends on the conditional
framework of PR #55).

Model (exact for the stated choices only):
  * Hom space with n = 1, n' = 2; variables x_b = z_{tau,b}, y_b = z_{g tau,b} (b = 1, 2); two places tau, g tau.
  * Profile k*(p, 1) on (tau, g tau), single-row (Sym) weights; rows = monomials mu of that profile.
  * K[mu, nu] = mu! * varpi^{-|mu|} * [z^{mu-nu}] exp(c' C),  C = sum_{j : (p+1)p^j <= k(p+1)} H^{p^j},
    H = x1^p y1 + x2^p y2 with characteristic-zero powers (H^p is present when k = p),
    c' = lambda * varpi^{p+1} / p with varpi^{p^2-1} = -p (exact arithmetic in Q(varpi)).
  * Support isolation on S = {tau, g tau}: needs o = ord(-p) > 2 (no reverse e=1 edge, no e=1 loop) AND
    k(p+1) < p^3 + 1 (no e >= 3 edge or loop fits the profile). The tested profiles have k <= p, which satisfies both;
    o > 2 alone is NOT sufficient for arbitrary k.
  * Units: lambda = xi = 1 in the main table (exact for that choice only). A few other rational p-adic units
    lambda are also run as exploratory evidence; no unit-independence is claimed.
Outputs per case: dimensions, fraction-field rank, absolute row minima, absolute elementary divisors with
multiplicities, relative determinant gain, layered rank r_K(t) = #{i : s_i < t}, and the costs
C_K(h) = sum (h - s_i)_+, C_row(h) = sum (h - m_i)_+, Delta C(h) = C_row - C_K at all breakpoints.
These are model quantities, not source-lattice colengths.
"""
from fractions import Fraction as Fr
from math import factorial
import itertools
from collections import Counter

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
    cp = F.varpi_pow(p + 1).scale(Fr(1, p)).scale(Fr(LAMBDA[0]))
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

LAMBDA = [Fr(1)]

def det(M):
    """Exact determinant over Q(varpi) by Gaussian elimination (independent of the pivot-valuation routine)."""
    M = [row[:] for row in M]; n = len(M); d = F.const(1)
    for c in range(n):
        r = next((r for r in range(c, n) if not M[r][c].iszero()), None)
        if r is None: return F.const(0)
        if r != c: M[c], M[r] = M[r], M[c]; d = d.scale(Fr(-1))
        d = d*M[c][c]; inv = M[c][c].inv()
        for r2 in range(c + 1, n):
            if not M[r2][c].iszero():
                f = M[r2][c]*inv
                M[r2] = [a - f*b for a, b in zip(M[r2], M[c])]
    return d

def det_ideal_val(K, k_size, limit=None):
    """v(I_k) = min valuation of k x k minors (exhaustive; used only for small controls)."""
    best = None
    R, C = len(K), len(K[0])
    for rs in itertools.combinations(range(R), k_size):
        for cs in itertools.combinations(range(C), k_size):
            dd = det([[K[i][j] for j in cs] for i in rs])
            if not dd.iszero():
                v = dd.val(); best = v if best is None or v < best else best
    return best

def costs(vals, h):
    return sum(max(Fr(0), h - v) for v in vals)

def report(p, k, w, norm, lam=Fr(1), control=False):
    LAMBDA[0] = lam
    K, rows, cols = build(p, k, w, norm)
    s = elem_divisors(K)
    assert all(s[i] <= s[i + 1] for i in range(len(s) - 1)), "pivot valuations must be nondecreasing"
    m = rowmins(K)
    assert len(s) == len(rows) == len(m), "full row rank and matching lengths"
    eps = 1 - Fr(1, p - 1)
    gain = sum(s) - sum(m)
    out = {"p": p, "k": k, "w": w, "norm": norm, "lambda": lam, "dims": (len(rows), len(cols)),
           "rank": len(s), "rowmins": m, "eldiv": s, "gain_eps": gain/eps}
    if control:
        # independent determinantal-ideal controls: v(I_1) = s_1, v(I_2) = s_1 + s_2, v(I_top) = sum s
        assert det_ideal_val(K, 1) == s[0]
        assert det_ideal_val(K, 2) == s[0] + s[1]
        top = det_ideal_val(K, len(rows))
        assert top == sum(s), (top, sum(s))
        out["controls"] = "v(I_1), v(I_2), v(I_top) match"
    return out

def fmt_mult(vals):
    c = Counter(vals); return ", ".join(f"{v} (x{c[v]})" for v in sorted(c))

def print_case(o):
    print(f"\n== p={o['p']} k={o['k']} gauge w={o['w']} norm={o['norm']} lambda={o['lambda']}: "
          f"dims {o['dims'][0]}x{o['dims'][1]}, rank {o['rank']}, gain = {o['gain_eps']} eps")
    if "controls" in o: print("   controls:", o["controls"])
    print("   row minima m_i  :", fmt_mult(o["rowmins"]))
    print("   elem. divisors s_i:", fmt_mult(o["eldiv"]))
    s, m = o["eldiv"], o["rowmins"]
    bps = sorted(set(s) | set(m))
    print("   r_K(t) = #{s_i < t}: value just above each breakpoint:", ", ".join(f"t>{b}: {sum(1 for x in s if x <= b)}" for b in sorted(set(s))))
    print("   breakpoints h | C_K(h) | C_row(h) | DeltaC(h)   (slope beyond last breakpoint = rank for both)")
    for h in bps + [bps[-1] + 1]:
        ck, cr = costs(s, h), costs(m, h)
        print(f"     {str(h):>6} | {str(ck):>7} | {str(cr):>7} | {str(cr - ck)}")
    print(f"   C_K(0) = {costs(s, 0)}, C_row(0) = {costs(m, 0)}  (so C_K(h) = C_K(0) + int_0^h r_K for h >= 0)")

if __name__ == "__main__":
    EXPECTED = {(3, 1): 1, (3, 2): 9, (3, 3): 32, (5, 1): 1, (5, 2): 13}
    results = {}
    for (p, k), g in EXPECTED.items():
        for w, norm in ((0, "monomial"), (1, "monomial"), (0, "divided")):
            o = report(p, k, w, norm, control=(k == 1 and w == 0 and norm == "monomial"))
            results[(p, k, w, norm)] = o
            assert o["gain_eps"] == g, (p, k, w, norm, o["gain_eps"])
            print_case(o)
    # diagonal row scaling preserves the relative gain but not the absolute costs
    for (p, k) in EXPECTED:
        a, b = results[(p, k, 0, "monomial")], results[(p, k, 1, "monomial")]
        assert a["gain_eps"] == b["gain_eps"]
        hs = sorted(set(a["eldiv"]) | set(b["eldiv"]))
        diff = [h for h in hs if costs(a["eldiv"], h) != costs(b["eldiv"], h)]
        assert diff, "expected the absolute cost to change under the gauge row scaling"
    print("\nRow scaling (gauge w=1): relative gain unchanged, absolute costs C_K(h) changed at some h in every case.")
    # exploratory: other units lambda (no unit-independence claimed)
    print("\nExploratory unit check (lambda != 1):")
    for lam in (Fr(2), Fr(7, 4)):
        for (p, k) in ((3, 1), (3, 2), (5, 2)):
            if vrat(lam, p) != 0: continue
            o = report(p, k, 0, "monomial", lam=lam)
            print(f"   p={p} k={k} lambda={lam}: gain = {o['gain_eps']} eps; elem. divisors {fmt_mult(o['eldiv'])}")
    print("\nAll checks passed.")
