import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Round 111. Algebra at the explicit completion interface.
The pinned arithmetic and analytic inputs are used in the written audit. -/

namespace RiemannStructuralBottlenecks

theorem retainedRankBudget (defect remainder direction sizeErr indexErr level completion : ℝ)
    (h : direction - sizeErr - level ≤
      (1 - defect) * (direction - remainder + sizeErr) + 2 * indexErr + defect * completion) :
    (1 - defect) * remainder ≤
      (2 - defect) * sizeErr + level + 2 * indexErr + defect * (completion - direction) := by
  nlinarith only [h]

theorem completionRelaxation {cutoff weight defect : ℝ}
    (hx : 1 ≤ cutoff) (hb : 1 ≤ weight) (hδ : 0 ≤ defect)
    (h : defect ≤ 1 / (3 * cutoff ^ 2 * weight)) :
    defect * (2 * cutoff ^ 2 * weight ^ 2 + weight) ≤ weight := by
  have hxs : 1 ≤ cutoff ^ 2 := by nlinarith
  have hproduct : 1 ≤ cutoff ^ 2 * weight := by
    exact le_trans hxs (le_mul_of_one_le_right (by positivity) hb)
  have hdenom : 0 < 3 * cutoff ^ 2 * weight := by positivity
  have hclear := (le_div_iff₀ hdenom).mp h
  have hterm : 2 * cutoff ^ 2 * weight ^ 2 + weight ≤ (3 * cutoff ^ 2 * weight) * weight := by
    nlinarith only [mul_le_mul_of_nonneg_right hproduct (by positivity : 0 ≤ weight)]
  calc
    defect * (2 * cutoff ^ 2 * weight ^ 2 + weight) ≤
        defect * ((3 * cutoff ^ 2 * weight) * weight) := mul_le_mul_of_nonneg_left hterm hδ
    _ = (defect * (3 * cutoff ^ 2 * weight)) * weight := by ring
    _ ≤ weight := by simpa using mul_le_mul_of_nonneg_right hclear (by positivity : 0 ≤ weight)

theorem remainderFromRelaxedRank
    {defect direction completion sizeErr level indexErr remainder : ℝ}
    (hδ : 0 ≤ defect) (hhalf : defect ≤ 1 / 2)
    (hd : 0 ≤ direction) (hs : 0 ≤ sizeErr)
    (hi : 0 ≤ indexErr) (hl : 0 ≤ level)
    (hc : defect * completion ≤ level)
    (h : direction - sizeErr - level ≤
      (1 - defect) * (direction - remainder + sizeErr) + 2 * indexErr + defect * completion) :
    remainder ≤ 4 * sizeErr + 4 * level + 4 * indexErr := by
  have hbound := retainedRankBudget defect remainder direction sizeErr indexErr level completion h
  have hsum : 0 ≤ 2 * sizeErr + 2 * level + 2 * indexErr := by linarith
  have hmul := mul_le_mul_of_nonneg_right hhalf hsum
  have hpositive : 0 < 1 - defect := by linarith
  apply le_of_mul_le_mul_left _ hpositive
  nlinarith only [hbound, hc, hmul, mul_nonneg hδ hd, mul_nonneg hδ hs]

/-- A slack bound on each loss exponent is enough for the conditional one-sided conversion. -/
theorem analyticExponentBudget {η ε loss : ℝ}
    (he : ε ≤ η / 2) (hl : loss ≤ η / 2) :
    -(1 / 2 : ℝ) + ε + loss ≤ -1 / 2 + η := by
  linarith

#print axioms retainedRankBudget
#print axioms completionRelaxation
#print axioms remainderFromRelaxedRank
#print axioms analyticExponentBudget

end RiemannStructuralBottlenecks
