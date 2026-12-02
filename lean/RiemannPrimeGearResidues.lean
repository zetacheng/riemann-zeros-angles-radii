import Mathlib.Algebra.BigOperators.Group.Finset.Defs
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Tactic

open scoped BigOperators

namespace RiemannPrimeGearResidues

/-- A signed pairing can be checked modulo an ideal by pairing each index with
its image under a permutation. This applies when 2 is a unit in the coefficient ring. -/
theorem sum_mem_ideal_of_pairwise_residues
    {R ι : Type*} [CommRing R] [Fintype ι] (I : Ideal R)
    (perm : Equiv.Perm ι) (terms : ι → R) (hTwo : IsUnit (2 : R))
    (hPair : ∀ i, terms i + terms (perm i) ∈ I) :
    (∑ i, terms i) ∈ I := by
  classical
  have h : (∑ i, (terms i + terms (perm i))) ∈ I :=
    I.sum_mem fun i _ => hPair i
  rw [Finset.sum_add_distrib, Equiv.sum_comp perm terms] at h
  obtain ⟨u, hu⟩ := hTwo
  have hmul : (↑u⁻¹ : R) * ((∑ i, terms i) + ∑ i, terms i) ∈ I :=
    I.mul_mem_left _ h
  rw [← two_mul, ← hu, ← mul_assoc, Units.inv_mul, one_mul] at hmul
  exact hmul

/-- Once an error is in a given ideal, a two-term decomposition has
vanishing residue precisely when its retained term does. -/
theorem add_error_mem_ideal_iff {R : Type*} [CommRing R] (I : Ideal R)
    {retained error : R} (hError : error ∈ I) :
    retained + error ∈ I ↔ retained ∈ I := by
  constructor
  · intro h
    simpa using I.sub_mem h hError
  · intro h
    exact I.add_mem h hError

end RiemannPrimeGearResidues

#print axioms RiemannPrimeGearResidues.sum_mem_ideal_of_pairwise_residues
#print axioms RiemannPrimeGearResidues.add_error_mem_ideal_iff
