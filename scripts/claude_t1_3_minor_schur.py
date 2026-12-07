"""T1.3: minor-type Schur models on a 2x2 Hom space (exploratory, exact arithmetic in Q(varpi)).

Places tau, g tau; z_tau, z_gtau are 2x2 matrices (8 variables, order z11, z12, z21, z22).
Coupling C = sum_{(b,c)} z_{tau,bc}^p z_{gtau,bc}  (k < p, so no H^p term; o > 2 isolation).
Weight at a place: Sym^a (x) det^b of GL2 (columns: a of height 1, b of height 2), degree a + 2b.
Schur matrix S(z)_{j,i}: coefficient of x^j y^{a-j} in (z11 x + z21 y)^i (z12 x + z22 y)^{a-i}, times det(z)^b.
P_{(i'),(i)} = S_tau(z_tau)_{i'_tau, i_tau} * S_gtau(z_gtau)_{i'_gtau, i_gtau}  (polynomial in the 8 variables).
K[i', (i, nu)] = sum_mu P_{i' i}[mu] * mu! * varpi^{-|mu|} * [z^{mu - nu}] exp(c' C),  c' = varpi^{p+1}/p.
Reports rank, relative gain over row minima (in eps), and the valuation-shadow gain.
"""
from fractions import Fraction as Fr
from math import factorial, comb
import itertools, random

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


def padd(A, B):
    R = dict(A)
    for m, c in B.items(): R[m] = R.get(m, 0) + c
    return {m: c for m, c in R.items() if c}

def pmul(A, B):
    R = {}
    for ma, ca in A.items():
        for mb, cb in B.items():
            m = tuple(x + y for x, y in zip(ma, mb)); R[m] = R.get(m, 0) + ca*cb
    return {m: c for m, c in R.items() if c}

def var(i, n=4):
    t = [0]*n; t[i] = 1; return {tuple(t): 1}

def ppow(A, e, n=4):
    R = {tuple([0]*n): 1}
    for _ in range(e): R = pmul(R, A)
    return R

def schur_matrix(a, b):
    """Matrix (list of lists) of polynomials in (z11, z12, z21, z22) for Sym^a (x) det^b."""
    z11, z12, z21, z22 = var(0), var(1), var(2), var(3)
    det = padd(pmul(z11, z22), {m: -c for m, c in pmul(z12, z21).items()})
    detb = ppow(det, b)
    # (z11 x + z21 y)^i (z12 x + z22 y)^{a-i}: coefficient of x^j y^{a-j}
    M = [[None]*(a + 1) for _ in range(a + 1)]
    for i in range(a + 1):
        # expand: sum_{r} C(i,r) z11^r z21^{i-r} x^r y^{i-r}  *  sum_s C(a-i,s) z12^s z22^{a-i-s} x^s y^{a-i-s}
        for j in range(a + 1):
            poly = {}
            for r in range(0, i + 1):
                s = j - r
                if 0 <= s <= a - i:
                    term = pmul(ppow(z11, r), ppow(z21, i - r))
                    term = pmul(term, pmul(ppow(z12, s), ppow(z22, a - i - s)))
                    term = {m: c*comb(i, r)*comb(a - i, s) for m, c in term.items()}
                    poly = padd(poly, term)
            M[j][i] = pmul(poly, detb)
    return M

def model(p, wt_tau, wt_g, shadow_seed=None):
    F.p, F.m = p, p*p - 1
    (a1, b1), (a2, b2) = wt_tau, wt_g
    S1, S2 = schur_matrix(a1, b1), schur_matrix(a2, b2)
    d1, d2 = a1 + 2*b1, a2 + 2*b2
    assert d1 == p*d2, "profile must be k(p,1)"
    k = d2
    cp = F.varpi_pow(p + 1).scale(Fr(1, p))
    # exp(c' C), C = sum_bc z_tau,bc^p z_g,bc ; monomials 8-tuples
    Cmon = []
    for t in range(4):
        m = [0]*8; m[t] = p; m[4 + t] = 1; Cmon.append(tuple(m))
    # [z^d] exp(c'C) = c'^{sum a_t} / prod a_t!  for d = sum a_t Cmon_t
    def expc(d):
        a = d[4:]
        if any(x < 0 for x in d): return None
        if any(d[t] != p*a[t] for t in range(4)): return None
        n = sum(a)
        c = F.const(1)
        for _ in range(n): c = c*cp
        den = 1
        for x in a: den *= factorial(x)
        return c.scale(Fr(1, den))
    rows = list(itertools.product(range(a1 + 1), range(a2 + 1)))   # output index i' = (j_tau, j_g)
    ins = list(itertools.product(range(a1 + 1), range(a2 + 1)))    # input index i
    # P_{i' i} as dict over 8-monomials
    P = {}
    for (j1, j2) in rows:
        for (i1, i2) in ins:
            A, B = S1[j1][i1], S2[j2][i2]
            P[(j1, j2), (i1, i2)] = {ma + mb: ca*cb for ma, ca in A.items() for mb, cb in B.items()}
    # columns (i, nu): nu = mu - (coupling sum) for mu in supports
    colset = set()
    for key, poly in P.items():
        for mu in poly:
            for asum in itertools.product(*[range(mu[4 + t] + 1) for t in range(4)]):
                nu = list(mu)
                ok = True
                for t in range(4):
                    nu[t] -= p*asum[t]; nu[4 + t] -= asum[t]
                    if nu[t] < 0: ok = False
                if ok: colset.add((key[1], tuple(nu)))
    cols = sorted(colset)
    base = F.varpi_pow(-k*(p + 1))
    rnd = random.Random(shadow_seed) if shadow_seed is not None else None
    K = []
    for ip in rows:
        row = []
        for (i, nu) in cols:
            tot = F.const(0)
            for mu, c in P[ip, i].items():
                e = expc(tuple(x - y for x, y in zip(mu, nu)))
                if e is None: continue
                mf = 1
                for x in mu: mf *= factorial(x)
                tot = tot + e.scale(Fr(c*mf))
            row.append(base*tot)
        K.append(row)
    # drop zero columns
    keep = [j for j in range(len(cols)) if any(not K[i][j].iszero() for i in range(len(rows)))]
    K = [[r[j] for j in keep] for r in K]
    s = elem_divisors(K)
    mins = sorted(min(x.val() for x in r if not x.iszero()) for r in K)
    eps = 1 - Fr(1, p - 1)
    g = (sum(s) - sum(mins))/eps if len(s) == len(mins) else None
    # valuation shadow (coefficient 1)
    Ksh = []
    for r in K:
        Ksh.append([F.const(0) if x.iszero() else F.varpi_pow(int(x.val()*F.m)) for x in r])
    ssh = elem_divisors(Ksh)
    msh = sorted(min(x.val() for x in r if not x.iszero()) for r in Ksh)
    gsh = (sum(ssh) - sum(msh))/eps if len(ssh) == len(msh) else None
    return dict(rows=len(rows), cols=len(keep), rank=len(s), gain=g, shadow=gsh, eldiv=s, rowmins=mins)

def model_variant(p, wt_tau, wt_g, mode, fixed_input=None):
    """mode: 'schur' (as model), 'monomial' (rows = monomials mu of the profile, single input, P = identity),
    'colnorm' (input index i scaled by 1/binomial(a, i) on each place), 'rownorm' (output index scaled)."""
    F.p, F.m = p, p*p - 1
    (a1, b1), (a2, b2) = wt_tau, wt_g
    S1, S2 = schur_matrix(a1, b1), schur_matrix(a2, b2)
    k = a2 + 2*b2
    cp = F.varpi_pow(p + 1).scale(Fr(1, p))
    def expc(d):
        a = d[4:]
        if any(x < 0 for x in d) or any(d[t] != p*a[t] for t in range(4)): return None
        c = F.const(1)
        for _ in range(sum(a)): c = c*cp
        den = 1
        for x in a: den *= factorial(x)
        return c.scale(Fr(1, den))
    if mode == 'monomial':
        d1, d2 = a1 + 2*b1, k
        def mons(deg):
            return [m for m in itertools.product(range(deg + 1), repeat=4) if sum(m) == deg]
        rows = [m1 + m2 for m1 in mons(d1) for m2 in mons(d2)]
        P = {(mu, 0): {mu: 1} for mu in rows}
        ins = [0]
    else:
        rows = list(itertools.product(range(a1 + 1), range(a2 + 1)))
        ins = list(itertools.product(range(a1 + 1), range(a2 + 1)))
        if fixed_input is not None: ins = [ins[fixed_input]]
        P = {}
        for ip in rows:
            for i in ins:
                A, B = S1[ip[0]][i[0]], S2[ip[1]][i[1]]
                sc = Fr(1)
                if mode == 'colnorm': sc = Fr(1, comb(a1, i[0])*comb(a2, i[1]))
                if mode == 'rownorm': sc = Fr(1, comb(a1, ip[0])*comb(a2, ip[1]))
                P[ip, i] = {ma + mb: ca*cb*sc for ma, ca in A.items() for mb, cb in B.items()}
    colset = set()
    for (ip, i), poly in P.items():
        for mu in poly:
            for asum in itertools.product(*[range(mu[4 + t] + 1) for t in range(4)]):
                nu = list(mu); ok = True
                for t in range(4):
                    nu[t] -= p*asum[t]; nu[4 + t] -= asum[t]
                    if nu[t] < 0: ok = False
                if ok: colset.add((i, tuple(nu)))
    cols = sorted(colset)
    base = F.varpi_pow(-k*(p + 1))
    K = []
    for ip in rows:
        row = []
        for (i, nu) in cols:
            tot = F.const(0)
            for mu, c in P.get((ip, i), {}).items():
                e = expc(tuple(x - y for x, y in zip(mu, nu)))
                if e is None: continue
                mf = 1
                for x in mu: mf *= factorial(x)
                tot = tot + e.scale(Fr(c)*mf)
            row.append(base*tot)
        K.append(row)
    keep = [j for j in range(len(cols)) if any(not K[i][j].iszero() for i in range(len(rows)))]
    K = [[r[j] for j in keep] for r in K]
    K = [r for r in K if any(not x.iszero() for x in r)]
    s = elem_divisors(K)
    mins = sorted(min(x.val() for x in r if not x.iszero()) for r in K)
    eps = 1 - Fr(1, p - 1)
    return len(K), len(keep), len(s), ((sum(s) - sum(mins))/eps if len(s) == len(mins) else None)

EXPECTED = {((3, 0), (1, 0)): 0, ((1, 1), (1, 0)): 0, ((6, 0), (2, 0)): 7, ((4, 1), (2, 0)): 4,
            ((2, 2), (2, 0)): 0, ((0, 3), (2, 0)): 0, ((6, 0), (0, 1)): 0, ((2, 2), (0, 1)): 0, ((0, 3), (0, 1)): 0}

if __name__ == "__main__":
    print("Schur rows, uniform over all input indices (p = 3):")
    for (wt, wg), g in EXPECTED.items():
        r = model(3, wt, wg)
        print(f"  tau Sym^{wt[0]}det^{wt[1]} | gtau Sym^{wg[0]}det^{wg[1]}: rows={r['rows']} cols={r['cols']} rank={r['rank']} "
              f"gain={r['gain']} eps  valuation-shadow={r['shadow']} eps", flush=True)
        assert r['rank'] == r['rows'] and r['gain'] == g and r['shadow'] == g
    print("Controls (p = 3): monomial rows with one input; binomial normalizations; single fixed input index")
    ctrl = {((3, 0), (1, 0)): (3, [1, 0, 0, 0, 0, 0, 0, 1]), ((1, 1), (1, 0)): (None, [0, 0, 0, 0])}
    for (wt, wg), (mono, fixed_exp) in ctrl.items():
        out = []
        if mono is not None:
            m = model_variant(3, wt, wg, 'monomial'); out.append(f"monomial rows {m}"); assert m[3] == mono
        for mode in ('colnorm', 'rownorm'):
            m = model_variant(3, wt, wg, mode); out.append(f"{mode} {m}"); assert m[3] == EXPECTED[(wt, wg)]
        n_in = (wt[0] + 1)*(wg[0] + 1)
        fixed = [model_variant(3, wt, wg, 'schur', fixed_input=t)[3] for t in range(n_in)]
        out.append(f"fixed-input gains {[str(x) for x in fixed]}"); assert fixed == fixed_exp
        print(f"  Sym^{wt[0]}det^{wt[1]}|Sym^{wg[0]}det^{wg[1]}: " + "; ".join(out), flush=True)
    import sys
    if "--full" in sys.argv:   # about 4 minutes: k = 2 controls
        for (wt, wg), (mono, fixed_exp) in {((6, 0), (2, 0)): (243, [9, 7, 0, 7, 7, 0, 7, 7, 0, 7, 9, 7, 0, 7, 7, 0, 7, 7, 0, 7, 9]),
                                            ((4, 1), (2, 0)): (None, [4, 4, 0, 4, 4, 0, 4, 4, 4, 0, 4, 4, 0, 4, 4])}.items():
            if mono is not None:
                m = model_variant(3, wt, wg, 'monomial'); print("  monomial rows", wt, wg, m); assert m[3] == mono
            n_in = (wt[0] + 1)*(wg[0] + 1)
            fixed = [model_variant(3, wt, wg, 'schur', fixed_input=t)[3] for t in range(n_in)]
            print("  fixed-input gains", wt, wg, [str(x) for x in fixed]); assert fixed == fixed_exp
    print("All checks passed.")
