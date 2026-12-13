import Mathlib.Data.Set.Basic

/-! Set-level transport of threshold observations and the orbit-family criterion.
These statements take the transition and target compatibility as hypotheses. -/

namespace RiemannFixedObservationAction

/-- Transport through a target map preserving the threshold test gives the kernel
of the transported observation as a preimage of the original kernel. -/
theorem threshold_preimage {L V : Type*} (a : L → L) (b : V → V)
    (obs transported : L → V) (cut : Set V)
    (cov : ∀ x, obs (a x) = b (transported x))
    (preserves : ∀ v, b v ∈ cut ↔ v ∈ cut) :
    a ⁻¹' (obs ⁻¹' cut) = transported ⁻¹' cut := by
  ext x
  change obs (a x) ∈ cut ↔ transported x ∈ cut
  rw [cov x]
  exact preserves (transported x)

/-- Kernel stability for a transported observation is equivalent to a return
identity at the specified threshold. -/
theorem threshold_stable_iff_return {L V : Type*} (a : L → L) (b : V → V)
    (obs transported : L → V) (cut : Set V)
    (cov : ∀ x, obs (a x) = b (transported x))
    (preserves : ∀ v, b v ∈ cut ↔ v ∈ cut) :
    a ⁻¹' (obs ⁻¹' cut) = obs ⁻¹' cut ↔ transported ⁻¹' cut = obs ⁻¹' cut := by
  rw [threshold_preimage a b obs transported cut cov preserves]

/-- The common threshold kernel of a family permuted by the transition is stable.
The index equivalence accounts for both directions of preservation. -/
theorem family_threshold_stable {L V J : Type*} (a : L → L) (perm : J ≃ J)
    (obs : J → L → V) (cut : Set V)
    (cov : ∀ i x, obs i (a x) ∈ cut ↔ obs (perm i) x ∈ cut) :
    a ⁻¹' {x | ∀ i, obs i x ∈ cut} = {x | ∀ i, obs i x ∈ cut} := by
  ext x
  change (∀ i, obs i (a x) ∈ cut) ↔ ∀ i, obs i x ∈ cut
  constructor
  · intro hx i
    simpa using (cov (perm.symm i) x).mp (hx (perm.symm i))
  · intro hx i
    exact (cov i x).mpr (hx (perm i))

/-- For an observation on the orbit of a fixed test, kernel preservation is
exactly the assertion that the orbit intersection adds no constraint. -/
theorem orbit_threshold_eq_iff {L V J : Type*} (a : J → L → L) (one : J)
    (unit : ∀ x, a one x = x) (obs : L → V) (cut : Set V) :
    {x | ∀ i, obs (a i x) ∈ cut} = obs ⁻¹' cut ↔
      ∀ i, obs ⁻¹' cut ⊆ (a i) ⁻¹' (obs ⁻¹' cut) := by
  constructor
  · intro h i x hx
    have hx' : x ∈ {y | ∀ j, obs (a j y) ∈ cut} := h.symm ▸ hx
    exact hx' i
  · intro h
    apply Set.Subset.antisymm
    · intro x hx
      simpa only [unit x] using (show ∀ i, obs (a i x) ∈ cut from hx) one
    · intro x hx i
      exact h i hx

#print axioms threshold_preimage
#print axioms threshold_stable_iff_return
#print axioms family_threshold_stable
#print axioms orbit_threshold_eq_iff

end RiemannFixedObservationAction
