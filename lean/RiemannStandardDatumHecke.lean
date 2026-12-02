import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Tactic

namespace RiemannStandardDatumHecke

open scoped BigOperators

/-- Integral stability under supported group elements passes to an integral
finite Hecke sum. The representation and supported terms must be supplied. -/
theorem sum_operator_mem {A M ι : Type*} [CommRing A]
    [AddCommGroup M] [Module A M] (L : Submodule A M)
    (s : Finset ι) (T : ι → M →ₗ[A] M) (c : ι → A) (x : M)
    (hx : x ∈ L) (hT : ∀ i ∈ s, ∀ y ∈ L, T i y ∈ L) :
    (∑ i ∈ s, c i • T i x) ∈ L := by
  exact L.sum_mem (fun i hi => L.smul_mem _ (hT i hi x hx))

/-- Selection with the exact eigenvalue gap retained as a factor. -/
theorem gap_selection {A M : Type*} [CommRing A]
    [AddCommGroup M] [Module A M] (U : M →ₗ[A] M)
    (ell : M →ₗ[A] A) (a b : A) (x : M) (h : ell (U x) = b * ell x) :
    (a - b) * ell x = -ell (U x - a • x) := by
  rw [map_sub, h, map_smul, smul_eq_mul]
  ring

/-- Exact quotient descent requires preservation of the kernel. -/
theorem kernel_preserved_of_intertwining {A M N : Type*} [CommRing A]
    [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N]
    (J : M →ₗ[A] N) (T : M →ₗ[A] M) (U : N →ₗ[A] N)
    (h : ∀ x, J (T x) = U (J x)) (x : M) (hx : J x = 0) : J (T x) = 0 := by
  rw [h, hx, map_zero]

/-- Both comparisons are needed in the same congruence ideal. -/
theorem original_comparison_of_two {A : Type*} [CommRing A] (I : Ideal A)
    (s o w : A) (h₁ : s - o ∈ I) (h₂ : o - w ∈ I) : s - w ∈ I := by
  have h : (s - o) + (o - w) ∈ I := I.add_mem h₁ h₂
  convert h using 1
  ring

#print axioms sum_operator_mem
#print axioms gap_selection
#print axioms kernel_preserved_of_intertwining
#print axioms original_comparison_of_two

end RiemannStandardDatumHecke
