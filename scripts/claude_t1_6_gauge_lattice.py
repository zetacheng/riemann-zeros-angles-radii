"""T1.6: gauge scalings, image-lattice brackets (T1.5), height-2 columns and an order ablation
for the two-layer composite of claude_t1_composite_inputs.py (exploratory; exact in Q(varpi); p = 3 unless stated).

Model of the intermediate gauge (see the note): the previous lift ends at a diagonal base point d, the last lift starts
there. The previous observation gets the row scaling D(d) (T1.4) and the last lift's input vector gets weightRep(d)^{-1},
which is the same diagonal on the GL2 Weyl indices i. D cancels in the composite but not in the bounds:
    Lemma E:     sum s(K_comp) >= sum s(K_last D^-1) + r * v_min(D K_prev)
    entrywise:   rowmin_r(K_comp) >= rowmin_r(K_last D^-1) + v_min(D K_prev)      (gaugeLe_chain analogue)
D is a torus character: v(D_i) = alpha_1 s + beta_1 t (up to a common shift that cancels), i = (alpha at tau, beta at g tau).

Modes:  (default) k = 1 parts, under 1 min      --full      adds k = 2 ceilings, lattice brackets, p = 5 height-2 (~15 min)
        --finegrid  k = 1 gauge grid step 1/8 (~5 min)        --ablation  k = 2 order ablation (~40 min)
"""
import sys, os, itertools, inspect, time
from collections import Counter
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import claude_t1_composite_inputs as ci
from claude_t1_composite_inputs import F, layer_K, to_matrix, elem_divisors, stats, fmt, mono_list, pmul
from math import factorial

# ---------------------------------------------------------------- shared helpers
def col_reduce(cols):
    """Basis of the lattice spanned by the given columns (valuation-ring Hermite reduction)."""
    cols = [c[:] for c in cols if any(not x.iszero() for x in c)]
    if not cols: return []
    basis = []
    for r in range(len(cols[0])):
        cand = [(c[r].val(), j) for j, c in enumerate(cols) if not c[r].iszero()]
        if not cand: continue
        v, j0 = min(cand); piv = cols.pop(j0); pinv = piv[r].inv(); new = []
        for c in cols:
            if not c[r].iszero():
                f = c[r]*pinv; c = [a - f*b for a, b in zip(c, piv)]
            if any(not x.iszero() for x in c): new.append(c)
        cols = new; basis.append(piv)
    return basis

def delta(i, s, t):
    a, b = i
    return a[0]*s + b[0]*t

def setup(p, k):
    F.p, F.m = p, p*p - 1
    Kp, rp, ip_, cp_ = layer_K(p, k, 2, 1)
    Kl, rl, il, cl = layer_K(p, k, 3, 2)
    blocks = {i: col_reduce([[Kl.get((r, (i, nu)), F.const(0)) for r in rl] for (ii, nu) in cl if ii == i]) for i in il}
    vmB = {}
    for (i, c), x in Kp.items(): vmB[i] = min(vmB.get(i, x.val()), x.val())
    return dict(Kp=Kp, cp=cp_, rl=rl, il=il, blocks=blocks, vmB=vmB)

def scaled_ed(D, ex):
    """Elementary divisors of sum_i a_i * (column lattice of K_last block i), where v_p(a_i) = ex_i is a v_p-valuation
    (v_p(p) = 1); a_i is realised as varpi^(ex_i*(p^2-1)), with the integrality asserted."""
    cs = []
    for i in D["il"]:
        e = ex[i]*F.m; assert e.denominator == 1
        sc = F.varpi_pow(int(e)); cs += [[x*sc for x in col] for col in D["blocks"][i]]
    return elem_divisors([[cs[j][q] for j in range(len(cs))] for q in range(len(D["rl"]))])

def ed_bound(D, s, t):
    r = len(D["rl"])
    vB = min(D["vmB"][i] + delta(i, s, t) for i in D["il"])
    sv = scaled_ed(D, {i: -delta(i, s, t) for i in D["il"]})
    return sum(sv) + r*vB

def entrywise_bound(D, s, t):
    vB = min(D["vmB"][i] + delta(i, s, t) for i in D["il"])
    tot = 0
    for q in range(len(D["rl"])):
        tot += min(min(col[q].val() for col in D["blocks"][i] if not col[q].iszero()) - delta(i, s, t)
                   for i in D["il"] if any(not col[q].iszero() for col in D["blocks"][i]))
    return tot + len(D["rl"])*vB

def ceilings(D):
    """Gauge-independent ceilings valid for ALL diagonal scalings of the intermediate Weyl basis (each block has full row rank)."""
    r = len(D["rl"]); edc = []
    for i in D["il"]:
        s = elem_divisors([[col[q] for col in D["blocks"][i]] for q in range(r)]); assert len(s) == r
        edc.append(sum(s) + r*D["vmB"][i])
    per = [min(min(col[q].val() for col in D["blocks"][i] if not col[q].iszero()) + D["vmB"][i]
               for i in D["il"] if any(not col[q].iszero() for col in D["blocks"][i])) for q in range(r)]
    return min(edc), per

def lattice_brackets(D):
    """T1.5: core/hull torus-stable lattices around Lambda = column lattice of K_prev."""
    il, Kp = D["il"], D["Kp"]; n = len(il)
    B = col_reduce([[Kp.get((i, c), F.const(0)) for i in il] for c in D["cp"]]); assert len(B) == n
    A = [[B[j][r] for j in range(n)] + [F.const(1 if r == q else 0) for q in range(n)] for r in range(n)]
    for c in range(n):
        piv = next(r for r in range(c, n) if not A[r][c].iszero()); A[c], A[piv] = A[piv], A[c]
        inv = A[c][c].inv(); A[c] = [x*inv for x in A[c]]
        for r in range(n):
            if r != c and not A[r][c].iszero():
                f = A[r][c]; A[r] = [x - f*y for x, y in zip(A[r], A[c])]
    Binv = [row[n:] for row in A]
    core = {il[i]: -min(Binv[j][i].val() for j in range(n) if not Binv[j][i].iszero()) for i in range(n)}
    hull = {il[i]: min(B[j][i].val() for j in range(n) if not B[j][i].iszero()) for i in range(n)}
    cov = sum(elem_divisors([[B[j][r] for j in range(n)] for r in range(n)]))
    return core, hull, cov

# ---------------------------------------------------------------- height-2 columns
def minor_schur(npr, n, a):
    """Sym^a(Lambda^2) = S_(a,a): input GL2 gives det^a (one index); output GL3 gives Sym^a of the three 2x2 minors."""
    assert n == 2
    nv = npr*n
    def zv(b, c):
        e = [0]*nv; e[b*n + c] = 1; return tuple(e)
    minors = []
    for b1 in range(npr):
        for b2 in range(b1 + 1, npr):
            e1 = tuple(x + y for x, y in zip(zv(b1, 0), zv(b2, 1))); e2 = tuple(x + y for x, y in zip(zv(b2, 0), zv(b1, 1)))
            minors.append({e1: 1, e2: -1})
    outs = mono_list(len(minors), a); M = {}
    for al in outs:
        coef = factorial(a)
        for x in al: coef //= factorial(x)
        poly = {(0,)*nv: coef}
        for b, e in enumerate(al):
            for _ in range(e): poly = pmul(poly, minors[b])
        M[(al, (a,))] = poly
    return M, outs, [(a,)]

def height2_last(p, k):
    assert 2*k < p or (p, k) == (3, 1)    # only the j = 0 coupling term reaches the caps
    F.p, F.m = p, p*p - 1
    saved = ci.sym_schur; ci.sym_schur = minor_schur
    try:
        K, rows, ins, cols = layer_K(p, k, 3, 2)
    finally:
        ci.sym_schur = saved
    extra = F.varpi_pow(-k*(p + 1))    # |mu| = 2k(p+1) for height-2 weights; layer_K applied varpi^{-k(p+1)}
    K = {key: x*extra for key, x in K.items()}
    return stats(to_matrix(K, rows, cols), p)

def height1_last(p, k):
    F.p, F.m = p, p*p - 1
    K, rows, ins, cols = layer_K(p, k, 3, 2)
    return stats(to_matrix(K, rows, cols), p)

# ---------------------------------------------------------------- order ablation (diagnostic)
def ablated_layer(mode):
    src = inspect.getsource(ci.layer_K)
    filt = {"nomixed": "sum(1 for x in dg if x) >= 2", "linear": "sum(dg) >= 2"}[mode]
    src = src.replace("        c = F.const(1)\n", f"        if {filt}: return None\n        c = F.const(1)\n", 1)
    src = src.replace("def layer_K(", "def layer_K_abl(")
    ns = dict(vars(ci)); exec(src, ns); return ns["layer_K_abl"]

def ablation(mode, p=3, k=2):
    F.p, F.m = p, p*p - 1
    LK = ablated_layer(mode)
    Kp, rp, ip_, cp_ = LK(p, k, 2, 1); Kl, rl, il, cl = LK(p, k, 3, 2)
    comp = {}
    for ipr in rl:
        for nl in sorted({nu for (i, nu) in cl}):
            for pc in cp_:
                tot = F.const(0)
                for i in il:
                    a = Kl.get((ipr, (i, nl))); b = Kp.get((i, pc))
                    if a is not None and b is not None: tot = tot + a*b
                if not tot.iszero(): comp[ipr, (nl, pc)] = tot
    out = {}
    for name, M in (("prev", to_matrix(Kp, rp, cp_)), ("last", to_matrix(Kl, rl, cl)),
                    ("comp", to_matrix(comp, rl, sorted({c for (_, c) in comp})))):
        s, mins, g = stats(M, p); out[name] = (Counter(s), Counter(mins))
        print(f"  [{mode}] {name}: ED {fmt(s)} | row minima {fmt(mins)}", flush=True)
    return out

# ---------------------------------------------------------------- runs
def run_gauge(k, grid_step, grid_half, expect_max):
    D = setup(3, k)
    g = [Fr(x)*grid_step for x in range(-grid_half, grid_half + 1)]
    best = max((ed_bound(D, s, t), s, t) for s in g for t in g)
    print(f"k={k}: max over torus gauges (s,t) in step {grid_step} grid of the Lemma E bound: {best[0]} at {best[1:]}")
    assert best == expect_max
    return D

def main():
    t0 = time.time()
    # (1) k = 1 gauge, ceilings, brackets
    D = run_gauge(1, Fr(1, 2), 6, (Fr(-15), Fr(0), Fr(0)))
    print(f"     entrywise bound at trivial gauge: {entrywise_bound(D, 0, 0)}")
    edc, per = ceilings(D)
    print(f"     ceilings over all diagonal scalings: ED {edc}, entrywise {fmt(per)} (sum {sum(per)}); actual composite 0")
    assert (edc, sum(per), entrywise_bound(D, 0, 0)) == (0, 0, -15)
    core, hull, cov = lattice_brackets(D)
    sh, sc = scaled_ed(D, hull), scaled_ed(D, core)
    print(f"     T1.5: Lambda torus-stable: {core == hull}; covolume {cov}, hull {sum(hull.values())}, core {sum(core.values())}")
    print(f"           hull exponents {fmt(list(hull.values()))}; composite through hull {fmt(sh)}, through core {fmt(sc)}")
    assert core != hull and (cov, sum(hull.values()), sum(core.values()), sum(sh), sum(sc)) == (Fr(7, 2), 3, 4, 0, 0)
    # hull exponent 0 exactly at the two tooth-aligned weights x_b^3 (x) y_b, 1/2 elsewhere; this is not a torus
    # character: c + alpha_1 s + beta_1 t = hull forces c = 0, s = t = 1/2 from three points, then 2 != 0 at ((3,0),(1,0)).
    assert {i for i in hull if hull[i] == 0} == {((0, 3), (0, 1)), ((3, 0), (1, 0))}
    c0 = hull[((0, 3), (0, 1))]; s0 = hull[((1, 2), (0, 1))] - c0; tt0 = hull[((0, 3), (1, 0))] - c0
    assert c0 + 3*s0 + tt0 != hull[((3, 0), (1, 0))]
    # (2) height-2 columns, p = 3, k = 1
    s, mins, g = height2_last(3, 1)
    print(f"height-2 p=3 k=1 (3x2): ED {fmt(s)} | row minima {fmt(mins)}")
    assert Counter(s) == Counter({Fr(0): 30}) and Counter(mins) == Counter({Fr(0): 30})
    if "--finegrid" in sys.argv:
        run_gauge(1, Fr(1, 8), 16, (Fr(-15), Fr(0), Fr(0)))
    if "--full" in sys.argv:
        D2 = setup(3, 2)
        b0 = ed_bound(D2, 0, 0); e0 = entrywise_bound(D2, 0, 0)
        edc, per = ceilings(D2)
        print(f"k=2: trivial gauge: ED bound {b0}, entrywise {e0}; ceilings over all diagonal scalings: ED {edc}, entrywise {fmt(per)} (sum {sum(per)})")
        print(f"     actual composite: ED 1/2(x168), row minima 1/2(x168), sum 84")
        assert (b0, e0, edc, sum(per)) == (-15, Fr(-87, 2), 69, Fr(81, 2)) and Counter(per) == Counter({0: 87, Fr(1, 2): 81})
        core, hull, cov = lattice_brackets(D2)
        sh, sc = scaled_ed(D2, hull), scaled_ed(D2, core)
        print(f"     T1.5: covolume {cov}, hull {sum(hull.values())}, core {sum(core.values())}; composite through hull {fmt(sh)} (sum {sum(sh)}), through core {fmt(sc)} (sum {sum(sc)})")
        assert (cov, sum(hull.values()), sum(core.values()), sum(sh), sum(sc)) == (Fr(33, 2), 12, 21, 69, 153)
        s, mins, g = height2_last(5, 1)
        print(f"height-2 p=5 k=1 (3x2): ED {fmt(s)} | row minima {fmt(mins)}")
        assert Counter(s) == Counter({Fr(0): 1, Fr(1, 2): 62}) and Counter(mins) == Counter({Fr(0): 3, Fr(1, 2): 60})
        s, mins, g = height1_last(5, 1)
        print(f"height-1 p=5 k=1 (3x2): ED {fmt(s)} | row minima {fmt(mins)}")
        assert Counter(s) == Counter({Fr(-1, 4): 63}) and Counter(mins) == Counter({Fr(-1, 4): 63})
    if "--ablation" in sys.argv:
        o = ablation("nomixed")
        assert o["last"][0] == Counter({Fr(-1, 2): 30, Fr(0): 138}) and o["comp"][0] == Counter({Fr(0): 1, Fr(1, 2): 167})
        o = ablation("linear")
        assert o["last"][0] == Counter({Fr(-1, 2): 30, Fr(0): 138}) and o["comp"][0] == Counter({Fr(1, 2): 168})
        assert o["prev"][0] == Counter({Fr(1, 2): 8, Fr(1): 13})
    print(f"All checks passed. ({time.time() - t0:.0f}s)")

if __name__ == "__main__":
    main()
