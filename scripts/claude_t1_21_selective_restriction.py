"""T1.21 selective and joint lattice restriction (exploratory; exact in Q(varpi)).
Common source lattice: M = O^S, S = the source coordinates (in, nu_p) of the FIRST layer (the prev kernel's columns).
Stage operators pulled back to M through the actual composite:
  K_1 = K_prev            (rows: intermediate Weyl index alpha),
  K_2 = composite          (rows: (last-layer row r, last-layer W-coordinate nu_l); entry sum_a K_last[r,(a,nu_l)] K_prev[a,.]).
[P] For a finite free M over the DVR and an operator K with elementary divisors s_i (zero directions = +infinity),
  M_h = {x in M : v(Kx) >= h} has normalized colength C_K(h) = sum_i (h - s_i)_+,
  and for two operators C_joint = C_1 + C_2 - l(M/(M^1 + M^2)), so max_j C_j <= C_joint <= C_1 + C_2;
  C_joint is computed exactly as the threshold cost at level 0 of the stacked operator [a_{h1}^{-1} K_1; a_{h2}^{-1} K_2].
Strategies for raising every stage minimum by t (h_j = s_min(K_j) + t): uniform source scaling (cost t * |S|),
individual selective restriction (C_1 + C_2), joint selective restriction (C_joint).
Rows that are identical up to a unit are removed before the elimination (exact: they span the same lattice);
for the height-2 models the last layer is reduced to orbit representatives of identical-column permutations (exact,
see claude_t1_20_schur_height2.py)."""
import sys, os, time
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from claude_t1_composite_inputs import F, layer_K

def dedupe(rows):
    """Remove rows that are O-multiples of another row direction: keep, per projective class, the row whose first
    nonzero entry has minimal valuation (the others lie in its O-span)."""
    best = {}
    for r in rows:
        j = next((i for i, x in enumerate(r) if not x.iszero()), None)
        if j is None: continue
        inv = r[j].inv()
        key = tuple(tuple(y.c) for y in (x*inv for x in r))
        v = r[j].val()
        if key not in best or v < best[key][0]: best[key] = (v, r)
    return [r for _, r in best.values()]

def eds(rows, ncols):
    M = [r[:] for r in dedupe(rows)]
    if not M: return []
    vals = [[(x.val() if not x.iszero() else None) for x in r] for r in M]
    out = []; R = list(range(len(M))); C = list(range(ncols))
    while R and C:
        best = None
        for i in R:
            vi = vals[i]
            for j in C:
                v = vi[j]
                if v is not None and (best is None or v < best[0]): best = (v, i, j)
        if best is None: break
        v, i0, j0 = best; out.append(v); pinv = M[i0][j0].inv()
        for i in R:
            if i != i0 and vals[i][j0] is not None:
                f = M[i][j0]*pinv
                M[i] = [a - f*b if not b.iszero() else a for a, b in zip(M[i], M[i0])]
                vals[i] = [(x.val() if not x.iszero() else None) for x in M[i]]
        R.remove(i0); C.remove(j0)
    return sorted(out)

def cost(s, h): return sum(max(h - x, 0) for x in s)

def lattice_basis(rows, ncols):
    """O-basis (echelon) of the row lattice: min-valuation pivoting; the pivot rows, taken at the moment they are
    chosen, generate the lattice, because every elimination subtracts an O-multiple (the pivot has minimal valuation)."""
    M = [dict((j, x) for j, x in enumerate(r) if not x.iszero()) for r in dedupe(rows)]
    basis = []; C = set(range(ncols)); live = [i for i in range(len(M)) if M[i]]
    while live and C:
        best = None
        for i in live:
            for j, x in M[i].items():
                if j in C:
                    v = x.val()
                    if best is None or v < best[0]: best = (v, i, j)
        if best is None: break
        v, i0, j0 = best; piv = M[i0]; basis.append(piv); pinv = piv[j0].inv()
        nl = []
        for i in live:
            if i == i0: continue
            r = M[i]
            if j0 in r:
                f = r[j0]*pinv
                for j, y in piv.items():
                    z = r.get(j, F.const(0)) - f*y
                    if z.iszero(): r.pop(j, None)
                    else: r[j] = z
            if r: nl.append(i)
        live = nl; C.discard(j0)
    return [[b.get(j, F.const(0)) for j in range(ncols)] for b in basis]

def operators_sym(p, k):
    F.p, F.m = p, p*p - 1
    Kp, rp, ip_, cp_ = layer_K(p, k, 2, 1); Kl, rl, il, cl = layer_K(p, k, 3, 2)
    return Kp, Kl

def operators_h2(p, ct, cg):
    from claude_t1_20_schur_height2 import layer
    F.p, F.m = p, p*p - 1
    Kp, _, _ = layer(p, 2, 3, ct, cg); Kl, _, _ = layer(p, 3, 4, ct, cg, reps_only=True)
    return Kp, Kl

def build_stage_matrices(Kp, Kl):
    """Stage 2 row lattice = (row lattice of K_last over the intermediate index) . K_1: an O-basis of the first is
    computed on the (sparse) K_last rows, then multiplied by K_1. Exact: the row lattice of a product AB is the image
    of the row lattice of A under right multiplication by B."""
    src = sorted({c for (a, c) in Kp}); sidx = {c: i for i, c in enumerate(src)}
    alphas = sorted({a for (a, c) in Kp}); aidx = {a: i for i, a in enumerate(alphas)}
    K1 = [[F.const(0)]*len(src) for _ in alphas]
    for (a, c), x in Kp.items(): K1[aidx[a]][sidx[c]] = x
    L = {}
    for (r, (a, nl)), x in Kl.items():
        if a in aidx: L.setdefault((r, nl), [F.const(0)]*len(alphas))[aidx[a]] = x
    B = lattice_basis(list(L.values()), len(alphas))
    K2 = []
    for b in B:
        row = [F.const(0)]*len(src)
        for i, x in enumerate(b):
            if x.iszero(): continue
            for j, y in enumerate(K1[i]):
                if not y.iszero(): row[j] = row[j] + x*y
        if any(not z.iszero() for z in row): K2.append(row)
    return src, K1, K2, len(L)

def analyse(name, Kp, Kl, ts=(Fr(1, 2), Fr(1), Fr(3, 2), Fr(2), Fr(3))):
    t0 = time.time()
    lam = min(x.val() for x in Kl.values())       # operator-norm (entrywise) bound of the second lift
    src, K1, K2, nL = build_stage_matrices(Kp, Kl)
    S = len(src)
    s1 = eds(K1, S); s2 = eds(K2, S)
    print(f"{name}: source rank |S| = {S}; stage 1 rows {len(K1)} -> rank {len(s1)}, EDs min {s1[0]} (multiplicity "
          f"{s1.count(s1[0])}); stage 2 rows {nL} (lattice basis {len(K2)}) -> rank {len(s2)}, EDs min {s2[0]} (multiplicity {s2.count(s2[0])})"
          f"  ({time.time()-t0:.0f}s)", flush=True)
    low1 = sum(1 for r in K1 if min((x.val() for x in r if not x.iszero()), default=99) == s1[0])
    low2 = "n/a (basis rows)"
    print(f"   second-lift entrywise minimum lam = {lam}")
    print(f"   rows attaining the minimum: stage 1 {low1}, stage 2 {low2}  vs independent minimal directions "
          f"{s1.count(s1[0])}, {s2.count(s2[0])}")
    m = F.m
    for t in ts:
        h1, h2 = s1[0] + t, s2[0] + t
        C1, C2 = cost(s1, h1), cost(s2, h2)
        a1 = F.varpi_pow(int(-h1*m)); a2 = F.varpi_pow(int(-h2*m))
        stacked = [[x*a1 for x in r] for r in K1] + [[x*a2 for x in r] for r in K2]
        sj = eds(stacked, S); Cj = cost(sj, 0)
        assert max(C1, C2) <= Cj <= C1 + C2, (t, C1, C2, Cj)
        # [P] transport: K_2 = Lambda o K_1 with v(Lambda) >= lam, so M^1_{h} is inside M^2_{h + lam} and
        # C_joint <= C_1(max(h1, h2 - lam))
        Cn = cost(s1, max(h1, h2 - lam)); assert Cj <= Cn
        n_low = sum(1 for x in sj if x < 0)
        print(f"   t={t}: uniform scaling {t*S} | individual C1+C2 = {C1}+{C2} = {C1 + C2} | joint {Cj} "
              f"(saving {C1 + C2 - Cj} = l(M/(M^1+M^2))); transport bound C_1(max(h1, h2 - lam)) = {Cn}; "
              f"directions restricted {n_low}/{S}", flush=True)

if __name__ == "__main__":
    which = sys.argv[1:] or ["sym31", "sym32", "h2a"]
    for w in which:
        if w == "sym31": analyse("Sym p=3 k=1 (1->2->3)", *operators_sym(3, 1))
        if w == "sym32": analyse("Sym p=3 k=2 (1->2->3)", *operators_sym(3, 2))
        if w == "sym51": analyse("Sym p=5 k=1 (1->2->3)", *operators_sym(5, 1))
        if w == "h2a": analyse("height-2 case a: tau 3 x h2, g h1 (2->3->4)", *operators_h2(3, [2, 2, 2], [1]))
        if w == "h2b": analyse("height-2 case b: tau 3 x h2, g h2 (2->3->4)", *operators_h2(3, [2, 2, 2], [2]))
    print("All checks passed.")
