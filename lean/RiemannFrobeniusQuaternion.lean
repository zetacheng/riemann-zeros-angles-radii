import Mathlib.Algebra.GroupWithZero.Action.Units
import Mathlib.Data.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic

/-! Algebraic identities used in the even-orbit and weighted-Frobenius comparison.
The pinned CM and automorphic comparisons are separate written arguments. -/

namespace RiemannFrobeniusQuaternion

section Ring

variable {A : Type*} [Ring A]

/-- The square of the shift commutes with parity. -/
theorem parity_commutes_square (P U : A) (h : P * U = -(U * P)) :
    P * (U * U) = (U * U) * P := by
  calc
    P * (U * U) = (P * U) * U := (mul_assoc _ _ _).symm
    _ = (-(U * P)) * U := congrArg (· * U) h
    _ = -(U * (P * U)) := by rw [neg_mul, mul_assoc]
    _ = (U * U) * P := by rw [h, mul_neg, neg_neg, mul_assoc]

/-- A central normalization turns the shift into an anticommuting involution. -/
theorem normalized_shift (P U a : A) (h : P * U = -(U * P))
    (hP : Commute P a) (hU : Commute U a) (hs : a * a * (U * U) = 1) :
    (a * U) * (a * U) = 1 ∧ P * (a * U) = -((a * U) * P) := by
  constructor
  · calc
      (a * U) * (a * U) = a * ((U * a) * U) := by simp only [mul_assoc]
      _ = a * ((a * U) * U) := by rw [hU.eq]
      _ = 1 := by simpa only [mul_assoc] using hs
  · calc
      P * (a * U) = a * (P * U) := by rw [← mul_assoc, hP.eq, mul_assoc]
      _ = -((a * U) * P) := by rw [h, mul_neg, mul_assoc]

/-- The two quaternion generators give the third square and the orientation relation. -/
theorem quaternion_relations (I J : A) (hI : I * I = -1) (hJ : J * J = -1)
    (hIJ : I * J = -(J * I)) :
    (I * J) * (I * J) = -1 ∧ I * (J * (I * J)) = -1 := by
  have hJI : J * I = -(I * J) := by rw [hIJ, neg_neg]
  have hK : (I * J) * (I * J) = -1 := by
    calc
      (I * J) * (I * J) = I * ((J * I) * J) := by simp only [mul_assoc]
      _ = -(I * ((I * J) * J)) := by rw [hJI, neg_mul, mul_neg]
      _ = -1 := by rw [mul_assoc I J J, ← mul_assoc I I (J * J), hI, hJ]; simp
  exact ⟨hK, by rwa [← mul_assoc]⟩

theorem chiral_square_sum (X Y : A) (h : X * Y = 1) (h' : Y * X = 1) :
    (X + Y) * (X + Y) - (X - Y) * (X - Y) = 4 := by
  calc
    _ = 2 * (X * Y + Y * X) := by noncomm_ring
    _ = 4 := by rw [h, h']; norm_num

/-- Anticommutation reverses the eigenvalue on the parity transform of an eigenvector. -/
theorem spectral_pair {R V : Type*} [Ring R] [AddCommGroup V] [Module R V]
    (P U : V →ₗ[R] V) (h : ∀ v, U (P v) = -(P (U v))) (eigenvalue : R) (v : V)
    (hv : U v = eigenvalue • v) : U (P v) = (-eigenvalue) • P v := by
  rw [h, hv, map_smul, neg_smul]

end Ring

section Matrix

variable {R : Type*} [CommRing R]

def edgeShift (c : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, c; 1, 0]

def parityMatrix : Matrix (Fin 2) (Fin 2) R :=
  !![1, 0; 0, -1]

/-- Companion transition in the even/odd basis, with central square parameter c. -/
theorem edgeShift_square (c : R) : edgeShift c * edgeShift c = c • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [edgeShift, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]

theorem parity_edgeShift (c : R) :
    parityMatrix * edgeShift c = -(edgeShift c * parityMatrix) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [edgeShift, parityMatrix, Matrix.mul_apply, Fin.sum_univ_two]

/-- Diagonal coefficient action in the split representation of a cyclic algebra. -/
theorem edgeShift_twisted_coefficients (c a b : R) :
    edgeShift c * !![a, 0; 0, b] = !![b, 0; 0, a] * edgeShift c := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [edgeShift, Matrix.mul_apply, Fin.sum_univ_two, mul_comm]

end Matrix

/-- Equivariance carries all iterates, including for a semilinear target map. -/
theorem intertwining_iterate {V W : Type*} (U : V → V) (F : W → W) (I : V → W)
    (h : ∀ v, I (U v) = F (I v)) (n : ℕ) (v : V) :
    I (U^[n] v) = F^[n] (I v) := by
  induction n generalizing v with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', h, ih]

/-- A finite-order shift cannot intertwine a power of F whose scalar differs by a unit. -/
theorem finite_order_intertwiner_zero {R V W : Type*} [Ring R] [AddCommGroup W] [Module R W]
    (U : V → V) (F : W → W) (I : V → W) (n : ℕ) {c : R} (hc : IsUnit (c - 1))
    (hU : ∀ v, U^[n] v = v) (hF : ∀ w, F^[n] w = c • w)
    (hI : ∀ v, I (U v) = F (I v)) (v : V) : I v = 0 := by
  have h := intertwining_iterate U F I hI n v
  rw [hU, hF] at h
  have hz : (c - 1) • I v = 0 := by rw [sub_smul, one_smul, ← h, sub_self]
  exact hc.smul_eq_zero.mp hz

#print axioms parity_commutes_square
#print axioms normalized_shift
#print axioms quaternion_relations
#print axioms chiral_square_sum
#print axioms spectral_pair
#print axioms edgeShift_square
#print axioms parity_edgeShift
#print axioms edgeShift_twisted_coefficients
#print axioms intertwining_iterate
#print axioms finite_order_intertwiner_zero

end RiemannFrobeniusQuaternion
