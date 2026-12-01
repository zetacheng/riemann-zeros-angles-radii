import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-! Round 110. Finite inequalities in the written height and local ramp audit.
The automorphic height inputs and their admissible scale bounds are not assumed here. -/

open scoped BigOperators

namespace RiemannArithmeticHeightDeficit

theorem ramifiedRamp_le_factorialLayer (q u w : ℝ) (hq : 0 ≤ q)
    (hfloor : u < q + 1) (hweight : 1 ≤ w) :
    max (u - w) 0 ≤ q := by
  exact max_le (by linarith) hq

theorem normalized_deficit_lower {B deficit power : ℝ}
    (hB : 0 < B) (hmain : B * power ≤ deficit) :
    power ≤ deficit / B :=
  (le_div_iff₀ hB).2 (by simpa [mul_comm] using hmain)

theorem sharper_budget_assembly (W B T U J P : ℝ) :
    (W - J) + B + 2 * T + (2 * U + P) = B + W + 2 * T + 2 * U - (J - P) := by
  linarith

theorem common_requirement_sum {ι : Type*} (s : Finset ι)
    (required actual : ι → ℝ) (h : ∀ i ∈ s, required i ≤ actual i) :
    (∑ i ∈ s, required i) ≤ ∑ i ∈ s, actual i :=
  Finset.sum_le_sum h

theorem relative_witness_cost {arch finite deficit error : ℝ}
    (hf : 0 ≤ finite) (hbudget : arch + finite ≤ error - deficit) :
    deficit - error ≤ -arch := by
  linarith

#print axioms ramifiedRamp_le_factorialLayer
#print axioms normalized_deficit_lower
#print axioms sharper_budget_assembly
#print axioms common_requirement_sum
#print axioms relative_witness_cost

end RiemannArithmeticHeightDeficit
