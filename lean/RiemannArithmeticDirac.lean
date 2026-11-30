import Mathlib.Data.Matrix.ConjTranspose
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic

/-! Finite matrix models for the weighted theta-lift row of Round 94. -/

open Matrix

namespace RiemannResearch.ArithmeticDirac

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Keep only the part of the matrix that raises degree by one. -/
def raising (grade : ι → ℕ) (W : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  fun i j => if grade i = grade j + 1 then W i j else 0

def dirac (C : Matrix ι ι ℂ) : Matrix ι ι ℂ := C + Cᴴ

def grading (grade : ι → ℕ) : Matrix ι ι ℂ :=
  diagonal fun i => (-1 : ℂ) ^ grade i

def number (grade : ι → ℕ) : Matrix ι ι ℂ := diagonal fun i => (grade i : ℂ)

omit [Fintype ι] [DecidableEq ι] in
theorem dirac_adjoint (C : Matrix ι ι ℂ) : (dirac C)ᴴ = dirac C := by
  simp [dirac, add_comm]

theorem grading_sq (grade : ι → ℕ) : grading grade * grading grade = 1 := by
  rw [grading, diagonal_mul_diagonal, ← diagonal_one]
  funext i
  simp only [Pi.one_apply, ← mul_pow]
  simp

theorem chiral (grade : ι → ℕ) (W : Matrix ι ι ℂ) :
    let D := dirac (raising grade W)
    grading grade * D + D * grading grade = 0 := by
  dsimp
  ext i j
  rw [Matrix.add_apply, grading, diagonal_mul, mul_diagonal, mul_comm (dirac _ _ _) _, ← add_mul]
  by_cases h : grade i = grade j + 1
  · rw [h, pow_succ]
    simp
  by_cases h' : grade j = grade i + 1
  · rw [h', pow_succ]
    simp
  simp [dirac, raising, conjTranspose_apply, h, h']

theorem number_commutator (grade : ι → ℕ) (W : Matrix ι ι ℂ) :
    number grade * raising grade W - raising grade W * number grade = raising grade W := by
  ext i j
  rw [Matrix.sub_apply, number, diagonal_mul, mul_diagonal, mul_comm (raising _ _ _ _) _, ← sub_mul]
  by_cases h : grade i = grade j + 1
  · rw [h, Nat.cast_add, Nat.cast_one, add_sub_cancel_left, one_mul]
  simp [raising, h]

theorem dirac_sq (C : Matrix ι ι ℂ) :
    dirac C ^ 2 = C ^ 2 + C * Cᴴ + Cᴴ * C + (Cᴴ) ^ 2 := by
  unfold dirac
  noncomm_ring

/-- A path of length `n` cannot rise by more than `n`. -/
theorem below_endpoint (grade : ι → ℕ) (W : Matrix ι ι ℂ) (n : ℕ) (i j : ι)
    (h : grade j + n < grade i) : ((dirac (raising grade W)) ^ n) i j = 0 := by
  induction n generalizing i with
  | zero =>
    have hne : i ≠ j := by rintro rfl; omega
    simp [Matrix.one_apply_ne hne]
  | succ n ih =>
    rw [pow_succ', Matrix.mul_apply]
    apply Finset.sum_eq_zero
    intro k _
    by_cases hk : grade j + n < grade k
    · simp [ih k hk]
    have h₁ : grade i ≠ grade k + 1 := by omega
    have h₂ : grade k ≠ grade i + 1 := by omega
    simp [dirac, raising, conjTranspose_apply, h₁, h₂]

/-- At maximal displacement every contributing path uses only forward arrows. -/
theorem endpoint_power (grade : ι → ℕ) (W : Matrix ι ι ℂ) (n : ℕ) (i j : ι)
    (h : grade i = grade j + n) :
    ((dirac (raising grade W)) ^ n) i j = ((raising grade W) ^ n) i j := by
  induction n generalizing i with
  | zero => simp
  | succ n ih =>
    simp only [pow_succ', Matrix.mul_apply]
    apply Finset.sum_congr rfl
    intro k _
    by_cases hk : grade i = grade k + 1
    · have hrev : grade k ≠ grade i + 1 := by omega
      have heq : grade k = grade j + n := by omega
      have hentry : dirac (raising grade W) i k = raising grade W i k := by
        simp only [dirac, Matrix.add_apply, conjTranspose_apply]
        rw [show raising grade W k i = 0 by simp [raising, hrev], star_zero, add_zero]
      rw [ih k heq, hentry]
    by_cases hrev : grade k = grade i + 1
    · have hlt : grade j + n < grade k := by omega
      simp [raising, hk, below_endpoint grade W n k j hlt]
    simp [dirac, raising, conjTranspose_apply, hk, hrev]

omit [DecidableEq ι] in
/-- Divisibility factors of forward arrows multiply on the endpoint path. -/
theorem common_factors_compose {R : Type*} [CommRing R]
    (a b : R) (B A : Matrix ι ι R) :
    (a • B) * (b • A) = (a * b) • (B * A) := by
  rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul]

/-- With Gram weights 4 and 1, the adjoint of multiplication by 2 is multiplication by 1/2. -/
theorem weighted_adjoint_not_integral :
    (∀ x y : ℚ, (2 * x) * y = 4 * x * ((1/2) * y)) ∧
      ¬ ∃ z : ℤ, (z : ℚ) = 1/2 := by
  constructor
  · intro x y
    ring
  · rintro ⟨z, hz⟩
    have h : (2 * z : ℤ) = 1 := by
      exact_mod_cast (show (2 : ℚ) * (z : ℚ) = 1 by rw [hz]; norm_num)
    omega

#print axioms dirac_adjoint
#print axioms grading_sq
#print axioms chiral
#print axioms number_commutator
#print axioms dirac_sq
#print axioms below_endpoint
#print axioms endpoint_power
#print axioms common_factors_compose
#print axioms weighted_adjoint_not_integral

end RiemannResearch.ArithmeticDirac
