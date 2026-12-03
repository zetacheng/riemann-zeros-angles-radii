import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Pi
import Mathlib.RingTheory.Ideal.Basic

namespace RiemannCoupledGearbox

variable {R : Type*} [CommRing R]
variable {M : Type*} [AddCommGroup M] [Module R M]
variable {I : Type*} [Fintype I] [DecidableEq I]

omit [Fintype I] [DecidableEq I] in
theorem joint_kernel (row : I → M →ₗ[R] R) (x : M) :
    LinearMap.pi row x = 0 ↔ ∀ i, row i x = 0 := by
  constructor
  · intro h i
    exact congrFun h i
  · intro h
    funext i
    exact h i

theorem diagonal_lifting (row : I → M →ₗ[R] R) (w : I → M) (d : R)
    (h : ∀ i j, row i (w j) = if i = j then d else 0) (a : I → R) :
    ∃ x : M, ∀ i, row i x = d * a i := by
  classical
  refine ⟨∑ j, a j • w j, fun i => ?_⟩
  rw [map_sum]
  simp only [map_smul, h, smul_eq_mul, mul_ite, mul_zero]
  rw [Finset.sum_ite_eq, if_pos (Finset.mem_univ i), mul_comm]

omit [DecidableEq I] in
theorem coordinate_precision (a u v : I → R) (J : Ideal R)
    (h : ∀ i, a i * (u i - v i) ∈ J) :
    (∑ i, a i * u i) - (∑ i, a i * v i) ∈ J := by
  rw [← Finset.sum_sub_distrib]
  exact J.sum_mem (fun i _ => by rw [← mul_sub]; exact h i)

theorem wedge_scaling (a b x y z w : R) :
    (a * x) * (b * w) - (a * y) * (b * z) = a * b * (x * w - y * z) := by
  rw [mul_sub]
  congr 1 <;> ac_rfl

omit [Fintype I] [DecidableEq I] in
theorem weighted_reindex_comp (σ τ : R ≃+* R) (π ρ : I ≃ I) (a b x : I → R)
    (i : I) :
    a i * σ (b (π.symm i) * τ (x (ρ.symm (π.symm i)))) =
      (a i * σ (b (π.symm i))) * (τ.trans σ) (x ((ρ.trans π).symm i)) := by
  rw [map_mul, mul_assoc]; rfl

#print axioms joint_kernel
#print axioms diagonal_lifting
#print axioms coordinate_precision
#print axioms wedge_scaling
#print axioms weighted_reindex_comp

end RiemannCoupledGearbox
