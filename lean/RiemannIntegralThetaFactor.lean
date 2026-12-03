import Mathlib.Tactic.Group
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.RingTheory.Ideal.Basic
import Mathlib.Algebra.Group.Units.Basic

namespace RiemannIntegralThetaFactor

variable {R : Type*} [CommRing R]

theorem witness_compensation (W W' : R) (a b : Rˣ)
    (h : W * (a : R) = W' * (b : R)) :
    W * ((a * b⁻¹ : Rˣ) : R) = W' := by
  rw [Units.val_mul, ← mul_assoc, h, mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one,
    mul_one]

theorem compensation_composition (a b k : Rˣ) :
    (a * b⁻¹) * (b * k⁻¹) = a * k⁻¹ := by
  group

theorem fixed_reference (W W' : R) (a b k : Rˣ)
    (h : W * (a : R) = W' * (b : R)) :
    W * ((a * k⁻¹ : Rˣ) : R) = W' * ((b * k⁻¹ : Rˣ) : R) := by
  simp only [Units.val_mul, ← mul_assoc, h]

theorem reverse_row {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (w : ι → R) (a : κ → R) (d : ι → κ → R) :
    (∑ i ∈ s, ∑ j ∈ t, d i j * (w i * a j)) =
      ∑ i ∈ s, w i * (∑ j ∈ t, d i j * a j) := by
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [← mul_assoc, mul_comm (d i j) (w i), mul_assoc]

theorem weighted_precision {ι : Type*} (s : Finset ι)
    (w w' row : ι → R) (I : Ideal R)
    (h : ∀ i ∈ s, row i * (w i - w' i) ∈ I) :
    (∑ i ∈ s, row i * w i) - (∑ i ∈ s, row i * w' i) ∈ I := by
  rw [← Finset.sum_sub_distrib]
  exact I.sum_mem (fun i hi => by rw [← mul_sub]; exact h i hi)

#print axioms witness_compensation
#print axioms compensation_composition
#print axioms fixed_reference
#print axioms reverse_row
#print axioms weighted_precision

end RiemannIntegralThetaFactor
