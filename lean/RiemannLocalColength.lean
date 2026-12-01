import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Linarith

/-! Numerical conditions of the Round 113 common scalar submodule argument. -/

namespace RiemannLocalColength

/-- Rounding the excess collision loss provides an integral exponent within the budget. -/
theorem exists_common_scalar_exponent {collision loss : ℝ}
    (hsmall : collision + 1 ≤ 3 * loss) (hone : 1 ≤ 2 * loss) :
    ∃ t : ℕ, collision - loss ≤ (t : ℝ) ∧ (t : ℝ) ≤ 2 * loss := by
  let u := max 0 (collision - loss)
  have hu : 0 ≤ u := le_max_left _ _
  refine ⟨⌈u⌉₊, (le_max_right _ _).trans (Nat.le_ceil u), ?_⟩
  have hupper : u + 1 ≤ 2 * loss := by
    dsimp [u]
    rcases le_total 0 (collision - loss) with h | h
    · rw [max_eq_right h]
      linarith
    · rwa [max_eq_left h, zero_add]
  exact (Nat.ceil_lt_add_one hu).le.trans hupper

/-- The gain itself stays unchanged when the scalar pays the excess collision loss. -/
theorem scalar_gauge_exponent {collision loss gain t : ℝ}
    (h : collision - loss ≤ t) : collision + loss - gain - t ≤ 2 * loss - gain := by
  linarith

#print axioms exists_common_scalar_exponent
#print axioms scalar_gauge_exponent

end RiemannLocalColength
