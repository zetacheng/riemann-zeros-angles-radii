import RiemannArithmeticDirac
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Data.ZMod.Basic

/-! Finite metric identities for prefix coordinates. -/

open Matrix

namespace RiemannResearch.ArithmeticQuasiHermitian

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The adjacent Gram metrics give the weighted adjoint identity. -/
theorem weighted_edge (A B C : Matrix ι ι ℂ) (hA : Aᴴ = A) (hB : Bᴴ = B)
    (h : A * C = B) :
    (fromBlocks 0 C (1 : Matrix ι ι ℂ) 0)ᴴ * fromBlocks A 0 0 B =
      fromBlocks A 0 0 B * fromBlocks 0 C 1 0 := by
  have h' := congrArg Matrix.conjTranspose h
  simp only [conjTranspose_mul, hA, hB] at h'
  simp [fromBlocks_conjTranspose, fromBlocks_multiply, h, h']

/-- In a fixed forward-identity chain the initial degree determines every compatible metric. -/
theorem grade_metric_unique {R : Type*} [Monoid R] (C A B : ℕ → R) (h₀ : A 0 = B 0)
    (hA : ∀ j, A (j + 1) = A j * C j) (hB : ∀ j, B (j + 1) = B j * C j) :
    ∀ j, A j = B j := by
  intro j
  induction j with
  | zero => exact h₀
  | succ j ih => rw [hA, hB, ih]

section Similarity

/-- Conjugation by the metric factor transports the weighted form of the operator. -/
theorem metric_similarity (T S J G : Matrix ι ι ℂ)
    (hG : Sᴴ * S = G) (hI : S * J = (1 : Matrix ι ι ℂ))
    (h : Tᴴ * G = G * T) : (S * T * J)ᴴ = S * T * J := by
  have hInv := congrArg Matrix.conjTranspose hI
  simp only [conjTranspose_mul, conjTranspose_one] at hInv
  have hStep := congrArg (fun X => Jᴴ * X * J) h
  dsimp only at hStep
  rw [← hG] at hStep
  simp only [conjTranspose_mul]
  calc
    Jᴴ * (Tᴴ * Sᴴ) = Jᴴ * (Tᴴ * (Sᴴ * S)) * J := by
      simp only [mul_assoc, hI, Matrix.mul_one]
    _ = Jᴴ * (Sᴴ * S * T) * J := hStep
    _ = S * T * J := by
      simp only [← mul_assoc, hInv, Matrix.one_mul]

end Similarity

/-- A weighted eigenspace has zero quadratic form at a nonreal eigenvalue. -/
theorem nonreal_isotropic (eigenvalue q : ℂ) (heigen : star eigenvalue * q = eigenvalue * q) (hn : star eigenvalue ≠ eigenvalue) :
    q = 0 := by
  apply (mul_eq_zero.mp (show (star eigenvalue - eigenvalue) * q = 0 by rw [sub_mul, heigen, sub_self])).resolve_left
  exact sub_ne_zero.mpr hn

theorem eigenvalue_real (eigenvalue q : ℂ) (heigen : star eigenvalue * q = eigenvalue * q) (hq : 0 < q.re) :
    star eigenvalue = eigenvalue := by
  by_contra hn
  have hz := nonreal_isotropic eigenvalue q heigen hn
  simp [hz] at hq

/-- An integral weighted-chain matrix can be non-normal in its unweighted coordinates. -/
theorem nonnormal_model :
    let T : Matrix (Fin 2) (Fin 2) ℚ := !![0, 9; 1, 0]
    let G : Matrix (Fin 2) (Fin 2) ℚ := !![1, 0; 0, 9]
    Tᵀ * G = G * T ∧ T * Tᵀ ≠ Tᵀ * T := by
  dsimp
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [Matrix.mul_apply, Fin.sum_univ_two]
  · intro h
    have h' := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℚ => M 0 0) h
    norm_num [Matrix.mul_apply, Fin.sum_univ_two] at h'

/-- The mod-three obstruction to a nonzero symmetric nilpotent of size two. -/
theorem no_isotropic_pair_mod_three :
    ∀ a b : ZMod 3, a * a + b * b = 0 → a = 0 ∧ b = 0 := by
  decide

/-- Changing the scale of a metric does not change its determinant-normalized ray.
    This is the determinant identity that makes comparison of the rays possible. -/
theorem metric_ray_det (q : ℂ) (M : Matrix ι ι ℂ) :
    (q • M).det = q ^ Fintype.card ι * M.det :=
  Matrix.det_smul M q

#print axioms weighted_edge
#print axioms grade_metric_unique
#print axioms metric_similarity
#print axioms nonreal_isotropic
#print axioms eigenvalue_real
#print axioms nonnormal_model
#print axioms no_isotropic_pair_mod_three
#print axioms metric_ray_det

end RiemannResearch.ArithmeticQuasiHermitian
