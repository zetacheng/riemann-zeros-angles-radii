import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Round 112. Real-variable identities for the level audit. The prime and automorphic
existence hypotheses are supplied by the pinned upstream results in the written audit. -/

namespace RiemannPrimeLevelWindow

theorem available_window_width {W L : ℝ} (hL : W ^ 6 ≤ L) :
    W ^ 3 ≤ Real.sqrt L := by
  have hsq : (W ^ 3) ^ 2 ≤ L := by
    calc (W ^ 3) ^ 2 = W ^ 6 := by ring
      _ ≤ L := hL
  exact Real.le_sqrt_of_sq_le hsq

theorem log_endpoint_slack {m mean G L : ℝ} (hm : 1 ≤ m)
    (hmean : mean ≤ L) (hG : G ≤ 23 * L) :
    m * mean + (m - 1) * G - 15 / 2 * L ≤ 24 * m * L - 61 / 2 * L := by
  have h₁ := mul_le_mul_of_nonneg_left hmean (show 0 ≤ m by linarith)
  have h₂ := mul_le_mul_of_nonneg_left hG (show 0 ≤ m - 1 by linarith)
  linarith

theorem archimedean_level_residual (m a mean G L factorialError logN : ℝ) :
    m * (a * (mean + G) + factorialError) - a * logN =
      a * (G + 15 / 2 * L - (logN - (m * mean + (m - 1) * G - 15 / 2 * L))) +
        m * factorialError := by
  ring

theorem level_error_after_rank {retained total budget levelError : ℝ}
    (hretained : 0 < retained)
    (h : retained * total ≤ budget + retained * levelError) :
    total ≤ budget / retained + levelError := by
  have h' : total - levelError ≤ budget / retained :=
    (le_div_iff₀' hretained).2 (by linarith)
  linarith

#print axioms available_window_width
#print axioms log_endpoint_slack
#print axioms archimedean_level_residual
#print axioms level_error_after_rank

end RiemannPrimeLevelWindow
