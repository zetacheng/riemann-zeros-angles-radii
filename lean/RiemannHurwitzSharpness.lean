import RiemannPairedNonvanishingCompression
import Mathlib.Algebra.Order.Floor.Semiring

/-! Round 103. The quoted Katz–Chellali congruences and the formal
lemniscatic calculation are in the written audit. Here we check their
valuation bookkeeping and the implication of the all-weight estimates. -/

namespace RiemannResearch.HurwitzSharpness

/-- A positive shift strictly smaller than one costs at most one when
compared with an integer lower bound on the unshifted real size. -/
theorem shifted_floor_lower {x δ : ℝ} {O : ℤ}
    (hO : (O : ℝ) ≤ x) (hδ : δ < 1) :
    O - 1 ≤ ⌊x - δ⌋ := by
  apply Int.le_floor.mpr
  push_cast
  linarith

/-- In the class divisible by p²−1, one extra unit of room for the
odd-layer sum absorbs the one-unit loss from the auxiliary Euler factor. -/
theorem residual_lower_divisible {x δ : ℝ} {O v : ℤ}
    (hO : (O : ℝ) + 1 ≤ x) (hδ : δ < 1)
    (hv : ⌊x - δ⌋ - 1 ≤ v) :
    -1 ≤ v - O := by
  have hf : O ≤ ⌊x - δ⌋ := Int.le_floor.mpr (by linarith)
  omega

/-- The entire sequence n = (p²)^h−1 contradicts any fixed residual cap
once the exact local calculation gives a lower bound h−2. -/
theorem unbounded_residual (residual : ℕ → ℤ)
    (h : ∀ k : ℕ, (k : ℤ) - 2 ≤ residual k) :
    ∀ cap : ℤ, ∃ k : ℕ, cap < residual k := by
  intro cap
  refine ⟨(cap + 3).toNat, ?_⟩
  have hk := h (cap + 3).toNat
  omega

#print axioms shifted_floor_lower
#print axioms residual_lower_divisible
#print axioms unbounded_residual

end RiemannResearch.HurwitzSharpness
