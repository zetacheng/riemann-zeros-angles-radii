import RiemannFrobeniusDeformation

/-! Determinant of ordinary coefficient substitution with a section multiplier.
The integral elliptic line-bundle comparison is a separate written proof. -/

open scoped BigOperators Polynomial

namespace RiemannNonmaximalCMTheta

open RiemannFrobeniusDeformation

variable {R : Type*} [CommRing R]

/-- Transpose of the ordinary jet matrix for multiplying by a section multiplier. -/
noncomputable def multiplierJet (B : R[X]) (M : ℕ) :
    Matrix (Fin (M + 1)) (Fin (M + 1)) R :=
  fun i j ↦ (Polynomial.X ^ (i : ℕ) * B).coeff (j : ℕ)

theorem multiplierJet_upper (B : R[X]) (M : ℕ) :
    (multiplierJet B M).BlockTriangular id := by
  intro i j hij
  change j < i at hij
  change (Polynomial.X ^ (i : ℕ) * B).coeff (j : ℕ) = 0
  rw [Polynomial.coeff_X_pow_mul', if_neg (show ¬ (i : ℕ) ≤ (j : ℕ) from not_le_of_gt hij)]

theorem multiplierJet_det (B : R[X]) (M : ℕ) :
    (multiplierJet B M).det = B.coeff 0 ^ (M + 1) := by
  rw [Matrix.det_of_upperTriangular (multiplierJet_upper B M)]
  simp only [multiplierJet, Polynomial.coeff_X_pow_mul', le_rfl, if_true, Nat.sub_self,
    Finset.prod_const, Finset.card_univ, Fintype.card_fin]

/-- The matrix product uses the transposed convention, so substitution precedes multiplication. -/
theorem thetaJet_det (B g : R[X]) (M : ℕ) :
    (substitutionJet g M * multiplierJet B M).det =
      (∏ i : Fin (M + 1), g.coeff 0 ^ (i : ℕ)) * B.coeff 0 ^ (M + 1) := by
  rw [Matrix.det_mul, substitutionJet_determinant, multiplierJet_det]

#print axioms multiplierJet_upper
#print axioms multiplierJet_det
#print axioms thetaJet_det

end RiemannNonmaximalCMTheta
