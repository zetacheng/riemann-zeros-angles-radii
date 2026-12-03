import Mathlib

namespace RiemannAdmissibleDeterminantSymmetry

open scoped BigOperators

def blockChar {R I : Type*} [CommRing R] {n : I → Type*}
    [∀ i, Fintype (n i)] [∀ i, DecidableEq (n i)]
    (s : Finset I) (κ : I → ℕ) (L : ∀ i, Matrix (n i) (n i) R) : R :=
  ∏ i ∈ s, (L i).det ^ κ i

theorem blockChar_mul {R I : Type*} [CommRing R] {n : I → Type*}
    [∀ i, Fintype (n i)] [∀ i, DecidableEq (n i)]
    (s : Finset I) (κ : I → ℕ) (L M : ∀ i, Matrix (n i) (n i) R) :
    blockChar s κ (fun i => L i * M i) = blockChar s κ L * blockChar s κ M := by
  simp [blockChar, Matrix.det_mul, mul_pow, Finset.prod_mul_distrib]

theorem elementary_det_one {R n : Type*} [CommRing R] [Fintype n] [DecidableEq n]
    {i j : n} (hne : i ≠ j) (c : R) :
    (Matrix.transvection i j c).det = 1 :=
  Matrix.det_transvection_of_ne i j hne c

theorem character_kernel_invariance {R X : Type*} [Monoid R]
    (S S' : X → R) (χ : R) (hχ : χ = 1) (h : ∀ x, S' x = χ * S x) (x : X) :
    S' x = S x := by rw [h, hχ, one_mul]

/-- The multiplier on a based tensor of top exterior generators composes. -/
theorem determinant_line_comp {R M : Type*} [Semiring R] [AddCommMonoid M] [Module R M]
    (a b : R) (x : M) : a • (b • x) = (a * b) • x := smul_smul a b x

theorem dual_scalar {R M : Type*} [CommRing R] [AddCommMonoid M] [Module R M]
    (T : M →ₗ[R] M) (S : M →ₗ[R] R) (χ : R) (h : S.comp T = χ • S) (x : M) :
    S (T x) = χ * S x := by
  simpa using LinearMap.congr_fun h x

theorem selection_error {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (T : M →ₗ[R] M) (S : M →ₗ[R] R) (ψ χ : R) (x : M) :
    (χ - ψ) * S x = S (T x - ψ • x) - (S (T x) - χ * S x) := by
  rw [map_sub, map_smul, smul_eq_mul]
  ring

theorem selection_ideal {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (I : Ideal R) (T : M →ₗ[R] M) (S : M →ₗ[R] R) (ψ χ : R) (x : M)
    (h₁ : S (T x - ψ • x) ∈ I) (h₂ : S (T x) - χ * S x ∈ I) :
    (χ - ψ) * S x ∈ I := by
  rw [selection_error T S ψ χ x]
  exact I.sub_mem h₁ h₂

theorem selection_exact {R M : Type*} [CommRing R] [IsDomain R]
    [AddCommGroup M] [Module R M] (T : M →ₗ[R] M) (S : M →ₗ[R] R)
    (ψ χ : R) (x : M) (hne : χ ≠ ψ)
    (hx : T x = ψ • x) (hS : S (T x) = χ * S x) : S x = 0 := by
  have h := selection_error T S ψ χ x
  rw [hx, sub_self, map_zero] at h
  have hg : (χ - ψ) * S x = 0 := by simpa [← hx, hS] using h
  exact (mul_eq_zero.mp hg).resolve_left (sub_ne_zero.mpr hne)

/-- A factored observation needs a comparison for its residual action. -/
theorem reverse_factorization {R X : Type*} [Monoid R]
    (S S' : X → R) (D g : X → X) (χ lam : R)
    (hFrame : ∀ x, S' (g x) = χ * S (D x))
    (hResidual : ∀ x, S (D x) = lam * S x) (x : X) :
    S' (g x) = (χ * lam) * S x := by
  rw [hFrame, hResidual, mul_assoc]

#print axioms blockChar_mul
#print axioms elementary_det_one
#print axioms character_kernel_invariance
#print axioms determinant_line_comp
#print axioms dual_scalar
#print axioms selection_error
#print axioms selection_ideal
#print axioms selection_exact
#print axioms reverse_factorization

end RiemannAdmissibleDeterminantSymmetry
