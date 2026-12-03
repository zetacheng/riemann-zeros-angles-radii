import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.RingTheory.Ideal.Basic

namespace RiemannGaloisThetaTransport

open MvPolynomial

variable {R : Type*} [CommRing R]

theorem conjugate_substitution {I : Type*} (σ : R ≃+* R) (z : I → R)
    (f : MvPolynomial I R) :
    σ (eval₂Hom (RingHom.id R) z f) =
      eval₂Hom (σ : R →+* R) (fun i => σ (z i)) f := by
  change (σ : R →+* R) (eval₂Hom (RingHom.id R) z f) = _
  simpa only [RingHom.comp_id, RingEquiv.coe_toRingHom] using
    (map_eval₂Hom (RingHom.id R) z (σ : R →+* R) f)

theorem conjugate_finite_product {I : Type*} (σ : R ≃+* R)
    (s : Finset I) (f : I → R) : σ (∏ i ∈ s, f i) = ∏ i ∈ s, σ (f i) :=
  map_prod σ f s

theorem conjugate_factorial_row {I J : Type*} [Fintype I] [Fintype J]
    (σ : R ≃+* R) (e : I ≃ J) (w x : I → R) (n : I → ℕ) :
    σ (∑ i, w i * (n i : R) * x i) =
      ∑ j, σ (w (e.symm j)) * (n (e.symm j) : R) * σ (x (e.symm j)) := by
  rw [map_sum]
  simp only [map_mul, map_natCast]
  exact Fintype.sum_equiv e _ _ (fun i => by simp)

theorem transport_residue (σ : R ≃+* R) (I : Ideal R)
    (hI : ∀ a : R, a ∈ I ↔ σ a ∈ I) (x y : R) :
    x - y ∈ I ↔ σ x - σ y ∈ I := by
  rw [← map_sub]
  exact hI _

theorem conjugate_factor (σ : R ≃+* R) (w : R) (a a' : Rˣ) (g : R)
    (h : g = w * (a : R)) :
    σ g * ((a'⁻¹ : Rˣ) : R) = σ w * (σ (a : R) * ((a'⁻¹ : Rˣ) : R)) := by
  rw [h, map_mul, mul_assoc]

#print axioms conjugate_substitution
#print axioms conjugate_finite_product
#print axioms conjugate_factorial_row
#print axioms transport_residue
#print axioms conjugate_factor

end RiemannGaloisThetaTransport
