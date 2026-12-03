import Mathlib.Tactic.Abel
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Basic
import Mathlib.RingTheory.Ideal.Basic

namespace RiemannGaloisDescent

theorem rescale_homogeneous_pairing {R : Type*} [CommRing R] {I : Type*}
    (s : Finset I) (d x : I → R) (r : R) (B : ℕ) :
    (∑ i ∈ s, d i * (r ^ B * x i)) = r ^ B * (∑ i ∈ s, d i * x i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by ac_rfl

theorem linear_fixed_chart_fibre {R : Type*} [CommRing R] {A : Type*}
    [AddCommGroup A] [Module R A] (source target : A →ₗ[R] R) (I : Ideal R)
    (h : ∀ a, source a ∈ I → target a ∈ I) {x y : A}
    (hxy : source x - source y ∈ I) : target x - target y ∈ I := by
  rw [← map_sub] at hxy ⊢
  exact h _ hxy

theorem fixed_scalar_obstruction {R : Type*} [CommRing R] (I : Ideal R)
    (σ : R ≃+* R) (a x : R) (hx : σ x - x ∈ I)
    (hax : σ (a * x) - a * x ∈ I) : (σ a - a) * x ∈ I := by
  have h := I.sub_mem hax (I.mul_mem_left (σ a) hx)
  have eq : σ (a * x) - a * x - σ a * (σ x - x) = (σ a - a) * x := by
    rw [map_mul, mul_sub, sub_mul]
    abel
  rwa [eq] at h

theorem precision_obstruction {R : Type*} [CommRing R] (I : Ideal R)
    (σ : R ≃+* R) (a x : R) (h : (σ a - a) * x ∉ I) :
    σ x - x ∉ I ∨ σ (a * x) - a * x ∉ I := by
  by_cases hx : σ x - x ∈ I
  · exact Or.inr (fun hax => h (fixed_scalar_obstruction I σ a x hx hax))
  · exact Or.inl hx

theorem translation_scale_defect {G : Type*} [CommGroup G]
    (a b c ab bc abc : G) :
    (a * b / ab) * (ab * c / abc) = (b * c / bc) * (a * bc / abc) := by
  simp only [div_eq_mul_inv]
  calc
    (a * b * ab⁻¹) * (ab * c * abc⁻¹) = (a * b * c) * (ab⁻¹ * ab) * abc⁻¹ := by ac_rfl
    _ = a * b * c * abc⁻¹ := by simp
    _ = b * c * bc⁻¹ * (a * bc * abc⁻¹) := by
      calc
        a * b * c * abc⁻¹ = (a * b * c) * (bc⁻¹ * bc) * abc⁻¹ := by simp
        _ = _ := by ac_rfl

#print axioms rescale_homogeneous_pairing
#print axioms linear_fixed_chart_fibre
#print axioms fixed_scalar_obstruction
#print axioms precision_obstruction
#print axioms translation_scale_defect

end RiemannGaloisDescent
