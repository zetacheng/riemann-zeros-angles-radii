"""T1.7 §8: exact absorption shift for the previous-layer image lattice (ChatGPT's formula), tested on the #62 models.

Lambda = B O^n (B: basis matrix, columns = an O-basis of the column lattice of K_prev). For a diagonal D,
  D Lambda ⊆ a Lambda  <=>  a^{-1} B^{-1} D B integral  <=>  v(a) <= v_min(B^{-1} D B),
so the best shift is m_exact(D) = v_min(B^{-1} D B). Bounds (proved in the note):
  m_bracket(D) := min_i [v(D_i) + hull_i - core_i]  <=  m_exact(D)  <=  m_lossless(D) := min_i v(D_i).
Toy diagonals: torus characters of diag(u_1, u_2) at tau and at g tau, v(D_i) = alpha_1 s + beta_1 t (common shift
dropped), as in #62. 'Neighbor-type' rows restrict to s, t in {-1, 0, 1}: the values a diag(p, 1)^{+-1} image could give
at a place, under the modelling assumption stated in the note (the toy does not determine the actual neighborDiagonal).
Exact arithmetic in Q(varpi), v(varpi) = 1/8 (p = 3); D_i are realised as varpi^(8 v(D_i))."""
import sys, os
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from claude_t1_composite_inputs import F, layer_K
import claude_t1_6_gauge_lattice as g

def basis_and_inverse(Kp, il, cp):
    n = len(il)
    B = g.col_reduce([[Kp.get((i, c), F.const(0)) for i in il] for c in cp]); assert len(B) == n
    Bm = [[B[j][r] for j in range(n)] for r in range(n)]          # rows r = coordinates, columns j = basis vectors
    A = [Bm[r][:] + [F.const(1 if r == q else 0) for q in range(n)] for r in range(n)]
    for c in range(n):
        piv = next(r for r in range(c, n) if not A[r][c].iszero()); A[c], A[piv] = A[piv], A[c]
        inv = A[c][c].inv(); A[c] = [x*inv for x in A[c]]
        for r in range(n):
            if r != c and not A[r][c].iszero():
                f = A[r][c]; A[r] = [x - f*y for x, y in zip(A[r], A[c])]
    return Bm, [row[n:] for row in A]

def m_exact(Bm, Binv, dv):
    n = len(dv)
    best = None
    for r in range(n):
        for c in range(n):
            tot = F.const(0)
            for k in range(n):
                if Binv[r][k].iszero() or Bm[k][c].iszero(): continue
                e = dv[k]*F.m; assert e.denominator == 1
                tot = tot + Binv[r][k]*F.varpi_pow(int(e))*Bm[k][c]
            if not tot.iszero():
                v = tot.val(); best = v if best is None or v < best else best
    return best

def run(k, grid):
    F.p, F.m = 3, 8
    Kp, rp, ip_, cp_ = layer_K(3, k, 2, 1)
    core, hull, cov = g.lattice_brackets({"Kp": Kp, "cp": cp_, "il": rp})
    Bm, Binv = basis_and_inverse(Kp, rp, cp_)
    rows = []
    for s in grid:
        for t in grid:
            dv = [i[0][0]*s + i[1][0]*t for i in rp]
            me = m_exact(Bm, Binv, dv)
            mb = min(d + hull[i] - core[i] for d, i in zip(dv, rp))
            ml = min(dv)
            assert mb <= me <= ml, (k, s, t, mb, me, ml)
            rows.append((s, t, mb, me, ml))
    return rows

if __name__ == "__main__":
    out = {}
    for k, r_rank in ((1, 30), (2, 168)):
        rows = run(k, [Fr(x) for x in (-1, 0, 1)] + [Fr(x, 2) for x in (-3, -1, 1, 3)])
        out[k] = rows
        print(f"k={k} (rank of the last layer r = {r_rank}); columns: s, t | m_bracket <= m_exact <= m_lossless | "
              f"exact loss l = m_lossless - m_exact, determinant loss r*l, bracket loss")
        for s, t, mb, me, ml in rows:
            tag = "  [neighbor-type]" if s in (-1, 0, 1) and t in (-1, 0, 1) and s.denominator == 1 and t.denominator == 1 else ""
            print(f"  s={str(s):>4} t={str(t):>4} | {str(mb):>5} <= {str(me):>5} <= {str(ml):>5} | l = {str(ml-me):>4}, r*l = {str(r_rank*(ml-me)):>5}, bracket loss {str(ml-mb):>4}{tag}")
    # pinned observations (asserted): scalar D is lossless; record the worst exact loss on each grid
    for k in (1, 2):
        assert any(s == 0 and t == 0 and me == ml for s, t, mb, me, ml in out[k])
        worst = max(ml - me for s, t, mb, me, ml in out[k]); wb = max(ml - mb for s, t, mb, me, ml in out[k])
        print(f"k={k}: worst exact loss on the grid {worst}; worst bracket loss {wb}")
    print("All checks passed.")
