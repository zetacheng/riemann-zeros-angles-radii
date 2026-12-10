"""T1.7 §8 (continued): actual elementary divisors of the composite with a diagonal junction D inserted,
K_comp,D = K_last (I_nu (x) D K_prev), against the shifted lower bound s_k(K_comp) + m_exact(D), in the #62 models.
D runs over the 'neighbor-type' toy diagonals v(D_i) = alpha_1 s + beta_1 t with s, t in {-1, 0, 1} (modelling assumption,
see the note). Exact arithmetic in Q(varpi), p = 3. Usage: python3 claude_t1_7_inserted_composite.py [k]  (k = 1 default; k = 2 ~30 min)."""
import sys, os, time
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from claude_t1_composite_inputs import F, layer_K, elem_divisors
from claude_t1_7_exact_shift import basis_and_inverse, m_exact

def composite_ed(Kl, rl, il, cl, Bm, dv):
    nus = sorted({nu for (i, nu) in cl}); n = len(il); cols = []
    for j in range(n):
        w = [F.varpi_pow(int(dv[a]*F.m))*Bm[a][j] for a in range(n)]      # D b_j
        for nu in nus:
            col = []
            for r in rl:
                tot = F.const(0)
                for a, i in enumerate(il):
                    x = Kl.get((r, (i, nu)))
                    if x is not None and not w[a].iszero(): tot = tot + x*w[a]
                col.append(tot)
            if any(not x.iszero() for x in col): cols.append(col)
    return elem_divisors([[c[q] for c in cols] for q in range(len(rl))])

def main(k):
    F.p, F.m = 3, 8
    Kp, rp, ip_, cp_ = layer_K(3, k, 2, 1); Kl, rl, il, cl = layer_K(3, k, 3, 2)
    assert rp == il
    Bm, Binv = basis_and_inverse(Kp, rp, cp_)
    base = composite_ed(Kl, rl, il, cl, Bm, [Fr(0)]*len(il)); r = len(base)
    print(f"k={k}: K_comp elementary divisors sum {sum(base)} (rank {r})", flush=True)
    res = []
    for s in (Fr(-1), Fr(0), Fr(1)):
        for t in (Fr(-1), Fr(0), Fr(1)):
            t0 = time.time()
            dv = [i[0][0]*s + i[1][0]*t for i in il]
            me = m_exact(Bm, Binv, dv); ml = min(dv)
            ed = composite_ed(Kl, rl, il, cl, Bm, dv)
            bound = sum(base) + r*me; ideal = sum(base) + r*ml
            assert len(ed) == r and sum(ed) >= bound
            res.append((s, t, sum(ed), bound, ideal))
            print(f"  s={str(s):>2} t={str(t):>2}: actual sum s(K_comp,D) = {sum(ed)}; shifted bound sum s(K_comp) + r*m_exact = {bound}; "
                  f"lossless reference sum s(K_comp) + r*m_lossless = {ideal}; actual - bound = {sum(ed) - bound} ({time.time()-t0:.0f}s)", flush=True)
    return res

if __name__ == "__main__":
    k = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    main(k)
    print("All checks passed.")
