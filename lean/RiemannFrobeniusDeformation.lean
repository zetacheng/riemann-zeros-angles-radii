import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.LinearAlgebra.Matrix.Block

/-! Ordinary finite-jet substitution for a truncated formal isogeny. -/

open scoped BigOperators Polynomial

namespace RiemannFrobeniusDeformation

variable {R : Type*} [CommRing R]

/-- The transpose of the ordinary coefficient matrix for substitution. -/
noncomputable def substitutionJet (g : R[X]) (M : ℕ) : Matrix (Fin (M + 1)) (Fin (M + 1)) R :=
  fun i j ↦ ((Polynomial.X * g) ^ (i : ℕ)).coeff (j : ℕ)

theorem substitutionJet_upper (g : R[X]) (M : ℕ) :
    (substitutionJet g M).BlockTriangular id := by
  intro i j hij
  change j < i at hij
  change ((Polynomial.X * g) ^ (i : ℕ)).coeff (j : ℕ) = 0
  rw [mul_pow, Polynomial.coeff_X_pow_mul', if_neg (show ¬ (i : ℕ) ≤ (j : ℕ) from not_le_of_gt hij)]

theorem substitutionJet_diag (g : R[X]) (M : ℕ) (i : Fin (M + 1)) :
    substitutionJet g M i i = g.coeff 0 ^ (i : ℕ) := by
  change ((Polynomial.X * g) ^ (i : ℕ)).coeff (i : ℕ) = _
  rw [mul_pow, Polynomial.coeff_X_pow_mul', if_pos le_rfl, Nat.sub_self]
  simp only [Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_pow]

theorem substitutionJet_determinant (g : R[X]) (M : ℕ) :
    (substitutionJet g M).det = ∏ i : Fin (M + 1), g.coeff 0 ^ (i : ℕ) := by
  rw [Matrix.det_of_upperTriangular (substitutionJet_upper g M)]
  exact Finset.prod_congr rfl (fun i _ ↦ substitutionJet_diag g M i)

#print axioms substitutionJet_upper
#print axioms substitutionJet_diag
#print axioms substitutionJet_determinant

end RiemannFrobeniusDeformation
