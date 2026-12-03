import Mathlib

namespace RiemannCovariantGearbox

theorem transport_comp {M C : Type*} (J : C → M → M)
    (gC hC : C → C) (g h : M → M) (A B : C → M → M)
    (hg : ∀ c f, J (gC c) (g f) = A c (J c f))
    (hh : ∀ c f, J (hC c) (h f) = B c (J c f)) (c : C) (f : M) :
    J (gC (hC c)) (g (h f)) = A (hC c) (B c (J c f)) := by
  rw [hg, hh]

theorem return_sum {R M N : Type*} [Semiring R]
    [AddCommMonoid M] [AddCommMonoid N] [Module R M] [Module R N]
    {ι : Type*} (s : Finset ι) (J : M →ₗ[R] N)
    (branch : ι → M) (value returned : ι → N → N)
    (moving : ι → M → N) (x : M)
    (hv : ∀ i ∈ s, moving i (branch i) = value i (J x))
    (hr : ∀ i ∈ s, returned i (moving i (branch i)) = J (branch i)) :
    J (∑ i ∈ s, branch i) = ∑ i ∈ s, returned i (value i (J x)) := by
  rw [map_sum]
  exact Finset.sum_congr rfl fun i hi => by rw [← hv i hi, hr i hi]

theorem dual_transport {R M N : Type*} [Semiring R]
    [AddCommMonoid M] [AddCommMonoid N] [Module R M] [Module R N]
    (A : M →ₗ[R] N) (P : N →ₗ[R] R) (Q : M →ₗ[R] R)
    (h : P.comp A = Q) (x : M) : P (A x) = Q x :=
  LinearMap.congr_fun h x

theorem fibre_iff_kernel {R M N P : Type*} [Semiring R]
    [AddCommGroup M] [AddCommGroup N] [AddCommGroup P]
    [Module R M] [Module R N] [Module R P]
    (J : M →ₗ[R] N) (H : M →ₗ[R] P) :
    (∀ x y, J x = J y → H x = H y) ↔ LinearMap.ker J ≤ LinearMap.ker H := by
  constructor
  · intro hf x hx
    rw [LinearMap.mem_ker] at hx ⊢
    simpa using hf x 0 (by simpa using hx)
  · intro h x y hxy
    have hz : x - y ∈ LinearMap.ker J := by
      simp [map_sub, hxy]
    have hh := h hz
    simpa [map_sub, sub_eq_zero] using hh

theorem stabilizer_paths {G X : Type*} [Group G] [MulAction G X]
    (g h k : G) (x : X) (heq : h = g * k) (hk : k • x = x) :
    h • x = g • x := by
  rw [heq, mul_smul, hk]

/-- Observations along a monoid of words already acting on the domain. -/
def observationKernel {R M N G : Type*} [Semiring R]
    [AddCommMonoid M] [AddCommMonoid N] [Module R M] [Module R N]
    [Monoid G] (ρ : G →* Module.End R M) (S : M →ₗ[R] N) : Submodule R M :=
  ⨅ w : G, LinearMap.ker (S.comp (ρ w))

theorem observationKernel_largest {R M N G : Type*} [Semiring R]
    [AddCommMonoid M] [AddCommMonoid N] [Module R M] [Module R N]
    [Monoid G] (ρ : G →* Module.End R M) (S : M →ₗ[R] N) :
    observationKernel ρ S ≤ LinearMap.ker S ∧
    (∀ g x, x ∈ observationKernel ρ S → (ρ g) x ∈ observationKernel ρ S) ∧
    (∀ L : Submodule R M, L ≤ LinearMap.ker S →
      (∀ g x, x ∈ L → (ρ g) x ∈ L) → L ≤ observationKernel ρ S) := by
  have hmem (x : M) :
      x ∈ observationKernel ρ S ↔ ∀ w, S ((ρ w) x) = 0 := by
    simp [observationKernel, Submodule.mem_iInf]
  refine ⟨?_, ?_, ?_⟩
  · intro x hx
    have h := (hmem x).mp hx (1 : G)
    simpa using h
  · intro g x hx
    apply (hmem _).mpr
    intro w
    have h := (hmem x).mp hx (w * g)
    simpa using h
  · intro L hS hL x hx
    apply (hmem x).mpr
    intro w
    exact hS (hL w x hx)

#print axioms transport_comp
#print axioms return_sum
#print axioms dual_transport
#print axioms fibre_iff_kernel
#print axioms stabilizer_paths
#print axioms observationKernel_largest

end RiemannCovariantGearbox
