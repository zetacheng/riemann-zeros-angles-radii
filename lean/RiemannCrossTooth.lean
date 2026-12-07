import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Matrix

namespace RiemannCrossTooth

/-- A unit determinant in scaled witness coordinates gives the entire diagonal box. -/
theorem scaled_witness_image {R n : Type*} [CommRing R] [Fintype n] [DecidableEq n]
    (D B : Matrix n n R) (h : IsUnit B.det) :
    Set.range ((D * B).mulVec) = Set.range D.mulVec := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨B.mulVec x, Matrix.mulVec_mulVec x D B⟩
  · rintro ⟨x, rfl⟩
    refine ⟨(B⁻¹).mulVec x, ?_⟩
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv_cancel_right B D h]

/-- The mixed observation shares the two linear remainders. -/
theorem mixed_elimination {R : Type*} [CommRing R] (a x y z H : R) :
    (a + H * (x + y) + H ^ 2 * z) - (a + H * x) - (a + H * y) + a =
      H ^ 2 * z := by ring

/-- The higher terms in the squared character difference have degree at least three. -/
theorem mixed_square_difference {R : Type*} [CommRing R] (x y : R) :
    (x + y + x * y) ^ 2 - x ^ 2 - y ^ 2 =
      2 * x * y + x * y * (2 * x + 2 * y + x * y) := by ring

/-- Threshold gain from moving one absolute slope by a nonnegative amount. -/
theorem threshold_ramp (h a d : ℝ) (hd : 0 ≤ d) :
    max (h - a) 0 - max (h - (a + d)) 0 = min (max (h - a) 0) d := by
  by_cases h₀ : h ≤ a
  · rw [max_eq_right (by linarith : h - a ≤ 0),
      max_eq_right (by linarith : h - (a + d) ≤ 0), min_eq_left hd, sub_zero]
  · have h₁ : a ≤ h := le_of_not_ge h₀
    rw [max_eq_left (by linarith : 0 ≤ h - a)]
    by_cases h₂ : h ≤ a + d
    · rw [max_eq_right (by linarith : h - (a + d) ≤ 0),
        min_eq_left (by linarith : h - a ≤ d), sub_zero]
    · rw [max_eq_left (by linarith [le_of_not_ge h₂] : 0 ≤ h - (a + d)),
        min_eq_right (by linarith [le_of_not_ge h₂] : d ≤ h - a)]
      ring

#print axioms scaled_witness_image
#print axioms mixed_elimination
#print axioms mixed_square_difference
#print axioms threshold_ramp

end RiemannCrossTooth
