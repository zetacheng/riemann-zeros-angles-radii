import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

namespace RiemannChargedSchurCosts

/-- Leading multidegrees of a diagonal graded model give a weighted additive cost. -/
theorem sum_weighted_multidegrees {ι τ : Type*} [Fintype ι] [Fintype τ]
    (degrees : ι → τ → ℝ) (cost : τ → ℝ) :
    (∑ i, ∑ t, cost t * degrees i t) = ∑ t, cost t * ∑ i, degrees i t := by
  rw [Finset.sum_comm]
  simp only [Finset.mul_sum]

/-- The determinant in a monomial associated-graded basis. No claim of descent is used. -/
theorem det_multidegree_diagonal {ι τ R : Type*} [Fintype ι] [DecidableEq ι]
    [Fintype τ] [CommRing R] (degrees : ι → τ → ℕ) (linear : τ → R) :
    (Matrix.diagonal (fun i => ∏ t, linear t ^ degrees i t)).det =
      ∏ t, linear t ^ (∑ i, degrees i t) := by
  rw [Matrix.det_diagonal, Finset.prod_comm]
  simp only [Finset.prod_pow_eq_pow_sum]

/-- Truncation of nonnegative elementary-divisor lengths is bounded by the total length. -/
theorem sum_min_le_sum {ι : Type*} (s : Finset ι) (length : ι → ℕ) (reserve : ℕ) :
    (∑ i ∈ s, min (length i) reserve) ≤ ∑ i ∈ s, length i := by
  exact Finset.sum_le_sum (fun _ _ => min_le_left _ _)

/-- Truncating each elementary-divisor length retains at least the truncation of their sum. -/
theorem min_sum_le_sum_min {ι : Type*} (s : Finset ι) (length : ι → ℕ) (reserve : ℕ) :
    min (∑ i ∈ s, length i) reserve ≤ ∑ i ∈ s, min (length i) reserve := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    simp only [Finset.sum_insert hi]
    omega

end RiemannChargedSchurCosts

#print axioms RiemannChargedSchurCosts.sum_weighted_multidegrees
#print axioms RiemannChargedSchurCosts.det_multidegree_diagonal
#print axioms RiemannChargedSchurCosts.sum_min_le_sum
#print axioms RiemannChargedSchurCosts.min_sum_le_sum_min
