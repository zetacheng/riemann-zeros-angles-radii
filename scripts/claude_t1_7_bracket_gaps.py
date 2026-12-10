"""T1.7 §7.2: per-coordinate core-hull gaps of the previous-layer image lattice in the #62 models
(p = 3, admissible rank chain 1 -> 2 -> 3, k = 1, 2), using lattice_brackets from claude_t1_6_gauge_lattice.py.
Prints Sigma gaps, g_max and the determinant-loss bound r * g_max (r = rank of the last layer: 30, 168)."""
import sys, os
from collections import Counter
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from claude_t1_composite_inputs import F, layer_K
import claude_t1_6_gauge_lattice as g

EXPECT = {1: (8, Fr(1), Fr(1, 2), 30, {Fr(0): 6, Fr(1, 2): 2}, 15),
          2: (21, Fr(9), Fr(1), 168, {Fr(0): 6, Fr(1, 2): 12, Fr(1): 3}, 99)}
for k in (1, 2):
    F.p, F.m = 3, 8
    Kp, rp, ip_, cp_ = layer_K(3, k, 2, 1)
    core, hull, cov = g.lattice_brackets({"Kp": Kp, "cp": cp_, "il": rp})
    gaps = [core[i] - hull[i] for i in rp]
    n, tot, gmax, r, dist, excess = EXPECT[k]
    assert (len(gaps), sum(gaps), max(gaps), Counter(gaps)) == (n, tot, gmax, Counter(dist))
    print(f"k={k}: {len(gaps)} coordinates, gaps {dict(sorted(Counter(gaps).items()))}, sum {sum(gaps)}, g_max {max(gaps)}, "
          f"determinant-loss bound r*g_max = {r}*{max(gaps)} = {r*max(gaps)}; composite excess over Lemma E (#61) = {excess}")
print("All checks passed.")
