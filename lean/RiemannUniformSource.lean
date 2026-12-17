import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Module.Submodule.Basic

/-! Finite determinant witnesses in the shape of the pinned `ColengthDvd`.
The arithmetic action, the projectors and the valuation-cut comparison are separate. -/

namespace RiemannUniformSource

open Matrix

variable {R V W : Type*} [CommRing R]
  [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]

def HasWitness (L S : Submodule R V) (z : R) : Prop :=
  ∀ (n : ℕ) (f : Fin n → V), (∀ i, f i ∈ L) →
    ∃ A : Matrix (Fin n) (Fin n) R, A.det ∣ z ∧
      ∀ i, ∑ j, A i j • f j ∈ S

theorem intersect_source {L S : Submodule R V} {z : R} (h : HasWitness L S z) :
    HasWitness L (L ⊓ S) z := by
  intro n f hf
  obtain ⟨A, hd, hA⟩ := h n f hf
  exact ⟨A, hd, fun i => ⟨L.sum_mem (fun j _ => L.smul_mem (A i j) (hf j)), hA i⟩⟩

theorem projected_witness {L : Submodule R V} {M T : Submodule R W} {z : R}
    (P : V →ₗ[R] W) (hP : L ≤ M.comap P) (h : HasWitness M T z) :
    HasWitness L (T.comap P) z := by
  intro n f hf
  obtain ⟨A, hd, hA⟩ := h n (P ∘ f) (fun i => hP (hf i))
  refine ⟨A, hd, fun i => ?_⟩
  change P (∑ j, A i j • f j) ∈ T
  simpa only [map_sum, map_smul, Function.comp_apply] using hA i

theorem combine_two {L S T : Submodule R V} {x y : R}
    (hS : HasWitness L S x) (hT : HasWitness L T y) :
    HasWitness L (S ⊓ T) (x * y) := by
  intro n f hf
  obtain ⟨A, hAd, hAS⟩ := hS n f hf
  let g : Fin n → V := fun i => ∑ j, A i j • f j
  have hg (i : Fin n) : g i ∈ L :=
    L.sum_mem (fun j _ => L.smul_mem (A i j) (hf j))
  obtain ⟨B, hBd, hBT⟩ := hT n g hg
  refine ⟨B * A, ?_, fun i => ?_⟩
  · rw [Matrix.det_mul, mul_comm x y]
    exact mul_dvd_mul hBd hAd
  · have heq : (∑ j, (B * A) i j • f j) = ∑ k, B i k • g k := by
      simp only [Matrix.mul_apply, Finset.sum_smul, MulAction.mul_smul, g, Finset.smul_sum]
      rw [Finset.sum_comm]
    rw [heq]
    exact ⟨S.sum_mem (fun j _ => S.smul_mem (B i j) (hAS j)), hBT i⟩

theorem combine_finset {ι : Type*} (L : Submodule R V) (T : ι → Submodule R V)
    (z : ι → R) (s : Finset ι) (h : ∀ i ∈ s, HasWitness L (T i) (z i)) :
    HasWitness L (⨅ i ∈ s, T i) (∏ i ∈ s, z i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    intro n f hf
    refine ⟨1, by simp, fun i => ?_⟩
    simp
  | insert i s hi ih =>
    rw [Finset.prod_insert hi]
    have hmeet : (⨅ j ∈ insert i s, T j) = T i ⊓ (⨅ j ∈ s, T j) := by
      ext v
      simp [or_imp, forall_and]
    rw [hmeet]
    exact combine_two (h i (Finset.mem_insert_self i s))
      (ih fun j hj => h j (Finset.mem_insert_of_mem hj))

end RiemannUniformSource

#print axioms RiemannUniformSource.intersect_source
#print axioms RiemannUniformSource.projected_witness
#print axioms RiemannUniformSource.combine_two
#print axioms RiemannUniformSource.combine_finset
