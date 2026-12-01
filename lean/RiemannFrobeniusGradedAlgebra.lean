import RiemannCMPartnerRamp
import Mathlib.Analysis.Normed.Group.Ultra
import Mathlib.FieldTheory.Finite.Basic

/-! Round 107. Capacity and cancellation statements used in the written audit.
The arithmetic hypotheses of the upstream theta theorems are separate. -/

open scoped BigOperators

namespace RiemannResearch.FrobeniusGradedAlgebra

/-- A loop charges both endpoints at the same place. -/
theorem self_edge_capacity {q j cap : ℕ} :
    q * j + j ≤ cap ↔ j ≤ cap / (q + 1) := by
  rw [Nat.le_div_iff_mul_le (Nat.zero_lt_succ q)]
  rw [Nat.mul_succ, mul_comm j q]

/-- With the source dual price multiplied by the Frobenius exponent,
a single edge reduces to a nonnegative two-coordinate cover. -/
theorem single_edge_cover_optimal {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (∀ x y : ℝ, 0 ≤ x → 0 ≤ y → 1 ≤ x + y → min a b ≤ a*x + b*y) ∧
    ∃ x y : ℝ, 0 ≤ x ∧ 0 ≤ y ∧ 1 ≤ x + y ∧ a*x + b*y = min a b := by
  constructor
  · intro x y hx hy hsum
    calc
      min a b = min a b * 1 := by ring
      _ ≤ min a b * (x+y) := mul_le_mul_of_nonneg_left hsum (le_min ha hb)
      _ ≤ a*x + b*y := by
        rw [mul_add]
        exact add_le_add (mul_le_mul_of_nonneg_right (min_le_left _ _) hx)
          (mul_le_mul_of_nonneg_right (min_le_right _ _) hy)
  · by_cases h : a ≤ b
    · refine ⟨1, 0, by norm_num, by norm_num, by norm_num, ?_⟩
      simp [min_eq_left h]
    · refine ⟨0, 1, by norm_num, by norm_num, by norm_num, ?_⟩
      simp [min_eq_right (le_of_not_ge h)]

theorem reciprocal_edges_compete {j k : ℕ}
    (h1 : 13*j + k ≤ 13) (h2 : j + 13*k ≤ 13) : j + k ≤ 1 := by
  omega

/-- Scaling all capacities leaves a growing gap between independent
edge costs and the shared continuous optimum in this reciprocal pair. -/
theorem reciprocal_cover_gap {b x y : ℝ}
    (hx : 13*x + y ≤ b) (hy : x + 13*y ≤ b) :
    x + y + b/91 ≤ 2*b/13 := by
  linarith

/-- The coefficient of the leading mixed layer on the sixfold diagonal
has this residue factor. The square relation forces that factor to vanish. -/
theorem diagonal_residue_cancels {p : ℕ} [Fact p.Prime] {I : Type*} [Fintype I]
    (d : I → ZMod p) (hd : ∑ i, (d i)^2 = 0) :
    ∑ i, (d i)^(p+1) = 0 := by
  simpa only [pow_succ, ZMod.pow_card, pow_two, pow_zero, one_mul] using hd

theorem unique_leading_norm {G : Type*} [SeminormedAddCommGroup G] [IsUltrametricDist G]
    (leading tail : G) (h : ‖tail‖ < ‖leading‖) :
    ‖leading + tail‖ = ‖leading‖ := by
  rw [IsUltrametricDist.norm_add_eq_max_of_norm_ne_norm h.ne',
    max_eq_left h.le]

#print axioms self_edge_capacity
#print axioms single_edge_cover_optimal
#print axioms reciprocal_edges_compete
#print axioms reciprocal_cover_gap
#print axioms diagonal_residue_cancels
#print axioms unique_leading_norm

end RiemannResearch.FrobeniusGradedAlgebra
