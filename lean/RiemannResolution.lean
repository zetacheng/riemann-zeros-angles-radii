import RiemannResearch

open Filter

namespace RiemannResearch

/-- The power bound at a single exponent, with a fixed eventual threshold and constant. -/
def resolutionUpper (G : ℝ → ℝ) (σ : ℝ) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ᶠ x : ℝ in atTop, G x ≤ C * x ^ σ

/-- Exponents admissible for every fixed member, allowing arbitrarily small power losses.
Each member and each loss can have its own constant and threshold. -/
def resolutionExponents {ι : Type*} (G : ι → ℝ → ℝ) : Set ℝ :=
  {θ | ∀ j ε, 0 < ε → resolutionUpper (G j) (θ + ε)}

noncomputable def resolutionIndex {ι : Type*} (G : ι → ℝ → ℝ) : ℝ :=
  sInf (resolutionExponents G)

theorem resolutionUpper_of_le {G : ℝ → ℝ} {σ θ : ℝ}
    (h : resolutionUpper G σ) (hσ : σ ≤ θ) : resolutionUpper G θ := by
  obtain ⟨C, hC, hG⟩ := h
  refine ⟨C, hC, ?_⟩
  filter_upwards [hG, eventually_ge_atTop (1 : ℝ)] with x hx hx₁
  exact hx.trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hx₁ hσ) hC.le)

theorem resolutionUpper_fails_of_principalPart {G : ℝ → ℝ} {T : ℂ → ℂ}
    {σ : ℝ} {ρ r : ℂ} (hr : r ≠ 0)
    (hpole : SimplePrincipalPart T ρ r)
    (hdetect : resolutionUpper G σ → SimplePrincipalPart T ρ 0) :
    ¬ resolutionUpper G σ := by
  intro h
  exact hr (hpole.unique (hdetect h))

/-- A fixed member with a subcritical obstruction supplies the lower bound for the family. -/
theorem resolutionIndex_optimal {ι : Type*} {G : ι → ℝ → ℝ} {c : ℝ}
    (hUpper : c ∈ resolutionExponents G) (j : ι)
    (hLower : ∀ σ < c, ¬ resolutionUpper (G j) σ) :
    IsLeast (resolutionExponents G) c ∧ resolutionIndex G = c := by
  have hLeast : IsLeast (resolutionExponents G) c := by
    refine ⟨hUpper, ?_⟩
    intro θ hθ
    by_contra! ht
    have hε : 0 < (c - θ) / 2 := by linarith
    exact hLower (θ + (c - θ) / 2) (by linarith) (hθ j _ hε)
  exact ⟨hLeast, hLeast.csInf_eq⟩

/-- The transfer isolates the analytic detection hypothesis for one selected weight. -/
theorem resolutionIndex_optimal_of_preserved_pole {ι : Type*} {G : ι → ℝ → ℝ} {c : ℝ}
    (hUpper : c ∈ resolutionExponents G) (j : ι) (T : ℂ → ℂ) {ρ r : ℂ}
    (hre : ρ.re = c) (hr : r ≠ 0) (hpole : SimplePrincipalPart T ρ r)
    (hdetect : ∀ σ < ρ.re, resolutionUpper (G j) σ → SimplePrincipalPart T ρ 0) :
    IsLeast (resolutionExponents G) c ∧ resolutionIndex G = c := by
  apply resolutionIndex_optimal hUpper j
  intro σ hσ
  exact resolutionUpper_fails_of_principalPart hr hpole (hdetect σ (by linarith))

/-- A normalized signed order difference survives the smoothing unless the orders coincide. -/
theorem weightedOrder_residue_ne_zero_iff {q : ℝ} {z : ℂ} (hq : 0 < q)
    (h₀ : z ≠ 0) (h₁ : z ≠ 1) (u v : ℕ) :
    ((u : ℂ) - v) / ((q : ℂ) * z * (1-z)) ≠ 0 ↔ u ≠ v := by
  have hq' : (q : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hq.ne'
  have hd : (q : ℂ) * z * (1-z) ≠ 0 :=
    mul_ne_zero (mul_ne_zero hq' h₀) (sub_ne_zero.mpr h₁.symm)
  rw [div_ne_zero_iff]
  simp only [hd, and_true, ne_eq, sub_eq_zero]
  simp

theorem weightedOrder_real_residue_nonneg_iff {q σ : ℝ} (hq : 0 < q)
    (hσ₀ : 0 < σ) (hσ₁ : σ < 1) (u v : ℕ) :
    0 ≤ ((u : ℝ) - v) / (q * σ * (1-σ)) ↔ v ≤ u := by
  have hden : 0 < q * σ * (1-σ) := mul_pos (mul_pos hq hσ₀) (sub_pos.mpr hσ₁)
  rw [le_div_iff₀ hden, zero_mul, sub_nonneg]
  norm_cast

/-- A mismatch on either side of a reflection can be read on the right half. -/
theorem weightedOrder_mismatch_on_right {U V : ℂ → ℕ} {reflect : ℂ → ℂ} {c : ℝ}
    (hreflect : ∀ z, (reflect z).re = 2 * c - z.re)
    (hU : ∀ z, U (reflect z) = U z) (hV : ∀ z, V (reflect z) = V z)
    (h : ∃ z, U z ≠ V z) :
    ∃ z, c ≤ z.re ∧ U z ≠ V z := by
  obtain ⟨z, hz⟩ := h
  by_cases hright : c ≤ z.re
  · exact ⟨z, hright, hz⟩
  · refine ⟨reflect z, ?_, by simpa only [hU, hV]⟩
    rw [hreflect]
    linarith

/-- Two subcritical complete bounds are incompatible with a protected one-sided witness. -/
theorem no_resolutionUpper_of_two_subcritical_costs {G E₁ E₂ : ℝ → ℝ} {c σ τ : ℝ}
    (hLower : ∀ u < c, ¬ resolutionUpper G u)
    (hσ : σ < c) (hτ : τ < c)
    (h1 : resolutionUpper E₁ σ) (h2 : resolutionUpper E₂ τ)
    (hBudget : ∀ᶠ x : ℝ in atTop, G x ≤ E₁ x + E₂ x) : False := by
  have hmax := max_lt hσ hτ
  apply hLower (max σ τ) hmax
  obtain ⟨A, hA, hE₁⟩ := resolutionUpper_of_le h1 (le_max_left σ τ)
  obtain ⟨B, hB, hE₂⟩ := resolutionUpper_of_le h2 (le_max_right σ τ)
  refine ⟨A + B, add_pos hA hB, ?_⟩
  filter_upwards [hBudget, hE₁, hE₂] with x hx hx₁ hx₂
  simpa only [add_mul] using hx.trans (add_le_add hx₁ hx₂)

#print axioms resolutionUpper_of_le
#print axioms resolutionUpper_fails_of_principalPart
#print axioms resolutionIndex_optimal
#print axioms resolutionIndex_optimal_of_preserved_pole
#print axioms weightedOrder_residue_ne_zero_iff
#print axioms weightedOrder_real_residue_nonneg_iff
#print axioms weightedOrder_mismatch_on_right
#print axioms no_resolutionUpper_of_two_subcritical_costs

end RiemannResearch
