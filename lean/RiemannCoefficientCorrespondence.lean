import RiemannArithmeticCapacity
import Mathlib.RingTheory.Ideal.Span

/-! Finite algebra of marked evaluations. The comparison with the specific
automorphic test forms is a written deduction from the pinned source. -/

namespace RiemannResearch.CoefficientCorrespondence

open scoped BigOperators

/-- The ideal of evaluations of a finite pool is unchanged by taking its
integral linear combinations. -/
theorem sum_smul_mem_evaluationIdeal {R ι : Type*} [CommRing R] [Fintype ι]
    (value weight : ι → R) :
    (∑ i, weight i * value i) ∈ Ideal.span (Set.range value) := by
  exact Submodule.sum_mem _ fun i _ =>
    Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨i, rfl⟩)

/-- Each marked value can be recovered at the level of ideals from a
Fourier inversion identity with integral coefficients. -/
theorem evaluationIdeal_le_of_inversion {R ι κ : Type*} [CommRing R] [Fintype κ]
    (value : ι → R) (average : κ → R) (weight : ι → κ → R)
    (h : ∀ i, value i = ∑ k, weight i k * average k) :
    Ideal.span (Set.range value) ≤ Ideal.span (Set.range average) := by
  refine Ideal.span_le.mpr ?_
  rintro _ ⟨i, rfl⟩
  rw [h i]
  exact sum_smul_mem_evaluationIdeal average (weight i)

/-- The partner shares the common part of the two capacities. -/
theorem positive_part_eq_sub_min (a b : ℝ) :
    max (a - b) 0 = a - min a b := by
  rcases le_total a b with h | h
  · simp [min_eq_left h, max_eq_right (sub_nonpos.mpr h)]
  · simp [min_eq_right h, max_eq_left (sub_nonneg.mpr h)]

/-- The normalized paired witness is a product of the two marked values;
the auxiliary ratio and class-count powers cancel exactly. -/
theorem paired_normalization {K : Type*} [Field K]
    {A B N ρ : K} :
    (N ^ 2 * A / ρ) * (N ^ 2 * B / ρ) = N ^ 4 * (A * B) / ρ ^ 2 := by
  ring

/-- An identical evaluation ideal need not distinguish the marked directions. -/
theorem same_ideal_different_marked_values :
    Ideal.span (Set.range (![1, 0] : Fin 2 → ℤ)) =
      Ideal.span (Set.range (![0, 1] : Fin 2 → ℤ)) ∧
      (![1, 0] : Fin 2 → ℤ) 0 ≠ (![0, 1] : Fin 2 → ℤ) 0 := by
  have h₁ : Ideal.span (Set.range (![1, 0] : Fin 2 → ℤ)) = ⊤ :=
    Ideal.eq_top_of_isUnit_mem _ (Ideal.subset_span ⟨0, rfl⟩) isUnit_one
  have h₂ : Ideal.span (Set.range (![0, 1] : Fin 2 → ℤ)) = ⊤ :=
    Ideal.eq_top_of_isUnit_mem _ (Ideal.subset_span ⟨1, rfl⟩) isUnit_one
  exact ⟨h₁.trans h₂.symm, by decide⟩

#print axioms sum_smul_mem_evaluationIdeal
#print axioms evaluationIdeal_le_of_inversion
#print axioms positive_part_eq_sub_min
#print axioms paired_normalization
#print axioms same_ideal_different_marked_values

end RiemannResearch.CoefficientCorrespondence
