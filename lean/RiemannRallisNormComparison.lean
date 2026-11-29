import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Matrix.ConjTranspose
import Mathlib.Tactic

namespace RiemannResearch.RallisNormComparison

open Matrix

variable {n m : Type*} [Fintype n] [DecidableEq n] [Fintype m]

omit [DecidableEq n] in
/-- Compress along an orthonormal frame, then change the coordinates of the lift.
The frame hypothesis is only needed to interpret the first factor as a compression. -/
theorem pullback_comp_eq (E : Matrix m n ℂ) (B : Matrix n n ℂ) (U : Matrix m m ℂ) :
    (E * B)ᴴ * U * (E * B) = Bᴴ * (Eᴴ * U * E) * B := by
  rw [Matrix.conjTranspose_mul]
  simp only [Matrix.mul_assoc]

/-- A change of basis in a Hermitian Gram matrix carries both an ordinary and
a conjugate determinant. -/
theorem det_pullback (B G : Matrix n n ℂ) :
    (Bᴴ * G * B).det = (star B.det * B.det) * G.det := by
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_conjTranspose]
  ring

theorem det_frame_gram [DecidableEq m] (E : Matrix m n ℂ) (B : Matrix n n ℂ)
    (hE : Eᴴ * E = 1) :
    ((E * B)ᴴ * (E * B)).det = star B.det * B.det := by
  rw [Matrix.conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Eᴴ E B, hE,
    Matrix.one_mul, Matrix.det_mul, Matrix.det_conjTranspose]

/-- Finite-dimensional determinant identity used by a lift comparison. The
Gram determinant of the lift multiplies the determinant of the compressed
operator, and a scalar in the pulled-back form appears to the source dimension. -/
theorem det_gram_mul_compression [DecidableEq m] (E : Matrix m n ℂ) (B U₀ : Matrix n n ℂ)
    (U : Matrix m m ℂ) (ρ : ℂ) (hE : Eᴴ * E = 1)
    (h : (E * B)ᴴ * U * (E * B) = ρ • U₀) :
    ((E * B)ᴴ * (E * B)).det * (Eᴴ * U * E).det =
      ρ ^ Fintype.card n * U₀.det := by
  rw [det_frame_gram E B hE, ← det_pullback, ← pullback_comp_eq, h, Matrix.det_smul]

omit [DecidableEq n] in
/-- Positivity of a compressed quadratic form tests only vectors in the image
of the inclusion. A global lower bound needs additional information. -/
theorem compressed_quad_eq (E : Matrix m n ℂ) (U : Matrix m m ℂ) (x : n → ℂ) :
    dotProduct (star x) ((Eᴴ * U * E).mulVec x) =
      dotProduct (star (E.mulVec x)) (U.mulVec (E.mulVec x)) := by
  rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, dotProduct_mulVec]
  congr 1
  ext j
  change (∑ i, star (x i) * star (E j i)) = star (∑ i, E j i * x i)
  simp [mul_comm]

/-- Distinct matrices may carry the two slots at conjugate finite embeddings. -/
theorem det_two_carries (A G B : Matrix n n ℂ) :
    (Aᴴ * G * B).det = star A.det * G.det * B.det := by
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_conjTranspose]

/-- The same full basis occurs in both twisted Gram determinants. Its factor
cancels even when the two operators acting in that basis differ. -/
theorem det_twist_ratio (B G₀ G₁ : Matrix n n ℂ) (hB : B.det ≠ 0) :
    (Bᴴ * G₁ * B).det / (Bᴴ * G₀ * B).det = G₁.det / G₀.det := by
  rw [det_pullback, det_pullback, mul_div_mul_left _ _]
  exact mul_ne_zero (by simpa using hB) hB

/-- Reciprocal certified height budgets force a lower bound for their sum.
Here the common product-formula input is the scalar inequality for the product. -/
theorem reciprocal_budget {F G C V : ℝ} (hF : F ≤ C) (hG : G ≤ V) (h : 0 ≤ F + G) :
    0 ≤ C + V :=
  h.trans (add_le_add hF hG)

end RiemannResearch.RallisNormComparison

#print axioms RiemannResearch.RallisNormComparison.pullback_comp_eq
#print axioms RiemannResearch.RallisNormComparison.det_pullback
#print axioms RiemannResearch.RallisNormComparison.det_frame_gram
#print axioms RiemannResearch.RallisNormComparison.det_gram_mul_compression
#print axioms RiemannResearch.RallisNormComparison.compressed_quad_eq
#print axioms RiemannResearch.RallisNormComparison.reciprocal_budget
#print axioms RiemannResearch.RallisNormComparison.det_two_carries
#print axioms RiemannResearch.RallisNormComparison.det_twist_ratio
