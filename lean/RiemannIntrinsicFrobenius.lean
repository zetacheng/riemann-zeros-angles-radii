import Mathlib.Algebra.GeomSum
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.Tactic

namespace RiemannIntrinsicFrobenius

open Finset

/-- Inversion of the residual of a degree-raising operator on a finite jet,
after its nilpotence has been established. -/
theorem truncated_residual_inverse {A : Type*} [Ring A] (F : A) (n : ℕ)
    (h : F ^ n = 0) :
    (1 - F) * (∑ i ∈ range n, F ^ i) = 1 ∧
      (∑ i ∈ range n, F ^ i) * (1 - F) = 1 := by
  constructor
  · calc
      _ = -((F - 1) * (∑ i ∈ range n, F ^ i)) := by noncomm_ring
      _ = 1 := by rw [mul_geom_sum, h, zero_sub, neg_neg]
  · calc
      _ = -((∑ i ∈ range n, F ^ i) * (F - 1)) := by noncomm_ring
      _ = 1 := by rw [geom_sum_mul, h, zero_sub, neg_neg]

/-- Both product residuals follow from two coupled ring-endomorphism channels. -/
theorem coupled_product_residuals {A : Type*} [CommRing A] (φ : A →+* A)
    (a b z : A) (h₁ : φ a = b) (h₂ : φ b = a - z) :
    φ (a * b) - a * b = -z * b ∧
      φ (φ (a * b)) - a * b = -z * b - φ z * a + z * φ z := by
  constructor
  · rw [map_mul, h₁, h₂]
    ring
  · rw [map_mul, map_mul, h₁, h₂, map_sub, h₁]
    ring

/-- Scalar coefficient comparison at the first height-two nonlinear degree. -/
theorem first_residual_coefficient {A : Type*} [CommRing A]
    (a y : A) (h : a * y = y - 1) : (1 - a) * (y - 1) = a := by
  linear_combination -h

/-- The exact linear ambiguity inside an observational kernel is the image
of the target restricted to that kernel. Outputs may themselves be quotients. -/
noncomputable def functionalAmbiguityEquiv
    {R M W V : Type*} [Ring R]
    [AddCommGroup M] [Module R M] [AddCommGroup W] [Module R W]
    [AddCommGroup V] [Module R V] (observe : M →ₗ[R] W) (target : M →ₗ[R] V) :
    (LinearMap.ker observe ⧸ LinearMap.ker (target.comp (LinearMap.ker observe).subtype)) ≃ₗ[R]
      LinearMap.range (target.comp (LinearMap.ker observe).subtype) :=
  (target.comp (LinearMap.ker observe).subtype).quotKerEquivRange

/-- A supplement is sufficient precisely when equality of both observed
values forces equality of the target. This does not construct a supplement. -/
theorem reconstructible_on_joint_fibres {X W C V : Type*}
    (obs : X → W) (extra : X → C) (goal : X → V) :
    (∀ x y, obs x = obs y → extra x = extra y → goal x = goal y) ↔
      ∃ decode : Set.range (fun x => (obs x, extra x)) → V,
        ∀ x, decode ⟨(obs x, extra x), ⟨x, rfl⟩⟩ = goal x := by
  constructor
  · intro h
    classical
    refine ⟨fun w => goal (Classical.choose w.property), ?_⟩
    intro x
    have hw := Classical.choose_spec
      (show (obs x, extra x) ∈ Set.range (fun t => (obs t, extra t)) from ⟨x, rfl⟩)
    exact h _ _ (congrArg Prod.fst hw) (congrArg Prod.snd hw)
  · rintro ⟨decode, hd⟩ x y ho he
    rw [← hd x, ← hd y]
    congr 1
    exact Subtype.ext (Prod.ext ho he)

#print axioms truncated_residual_inverse
#print axioms coupled_product_residuals
#print axioms first_residual_coefficient
#print axioms functionalAmbiguityEquiv
#print axioms reconstructible_on_joint_fibres

end RiemannIntrinsicFrobenius
