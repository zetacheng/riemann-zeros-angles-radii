import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

namespace RiemannGearTheta

/-- Matrix orthogonality yields the determinant identity before any valuation
or square-root normalization is chosen. -/
theorem det_mul_of_fourier_orthogonality {R ι : Type*} [CommRing R]
    [Fintype ι] [DecidableEq ι] (A B : Matrix ι ι R) (n : R)
    (h : A * B = n • 1) :
    A.det * B.det = n ^ Fintype.card ι := by
  rw [← Matrix.det_mul, h, Matrix.det_smul, Matrix.det_one, mul_one]

/-- When all roots reduce to one, the reduced transform reads just the sum
of the coordinates, independently of the output index. -/
theorem mulVec_constant_one {R ι : Type*} [CommSemiring R] [Fintype ι]
    (v : ι → R) (i : ι) :
    Matrix.mulVec (fun _ _ : ι => (1 : R)) v i = ∑ j, v j := by
  simp [Matrix.mulVec, dotProduct]

/-- A nonzero parity operator cannot anticommute with an odd-order shift in
a ring where multiplication by two is injective. -/
theorem no_odd_shift_anticommutation {R : Type*} [Ring R]
    (P U : R) (n : ℕ) (hn : Odd n) (hU : U ^ n = 1)
    (hanti : P * U = (-U) * P) (htwo : ∀ a : R, a + a = 0 → a = 0) :
    P = 0 := by
  have hpow (m : ℕ) : P * U ^ m = (-U) ^ m * P := by
    induction m with
    | zero => simp
    | succ m ih =>
      simp only [pow_succ]
      rw [← mul_assoc, ih, mul_assoc ((-U) ^ m) P U, hanti, ← mul_assoc]
  have h := hpow n
  rw [hU, hn.neg_pow, hU, mul_one, neg_one_mul] at h
  apply htwo P
  calc
    P + P = -P + P := congrArg (fun x => x + P) h
    _ = 0 := neg_add_cancel P

#print axioms det_mul_of_fourier_orthogonality
#print axioms mulVec_constant_one
#print axioms no_odd_shift_anticommutation

end RiemannGearTheta
