import RiemannPrimeCircleSelector
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! Round 105. Common returns and avoiding a finite cover of bad rows.
The CM Frobenius and pole arguments are proved separately in the report. -/

namespace RiemannResearch.CommonReturnSelector

theorem common_return_iff_lcm (a b n : ℕ) :
    (n % a = 0 ∧ n % b = 0) ↔ n % a.lcm b = 0 := by
  simp only [← Nat.dvd_iff_mod_eq_zero, Nat.lcm_dvd_iff]

theorem translated_returns_iff_lcm (a b r n : ℕ) :
    (r + n) % a = r % a ∧ (r + n) % b = r % b ↔
      (r + n) % a.lcm b = r % a.lcm b := by
  change (r + n ≡ r [MOD a]) ∧ (r + n ≡ r [MOD b]) ↔
    (r + n ≡ r [MOD a.lcm b])
  constructor
  · rintro ⟨ha, hb⟩
    exact Nat.mod_lcm ha hb
  · intro h
    exact ⟨h.of_dvd (Nat.dvd_lcm_left a b), h.of_dvd (Nat.dvd_lcm_right a b)⟩

theorem exists_outside_bad_preimages {A I : Type*} [DecidableEq A]
    (allowed : Finset A) (conditions : Finset I) (badPreimage : I → Finset A)
    (h : (∑ i ∈ conditions, (allowed ∩ badPreimage i).card) < allowed.card) :
    ∃ a ∈ allowed, ∀ i ∈ conditions, a ∉ badPreimage i := by
  classical
  by_contra! hn
  have cover : allowed ⊆ conditions.biUnion (fun i => allowed ∩ badPreimage i) := by
    intro a ha
    obtain ⟨i, hi, hb⟩ := hn a ha
    exact Finset.mem_biUnion.mpr ⟨i, hi, Finset.mem_inter.mpr ⟨ha, hb⟩⟩
  exact (not_lt_of_ge ((Finset.card_le_card cover).trans Finset.card_biUnion_le)) h

/-- If each condition is constant along the same orbit, one successful
point for each condition suffices. -/
theorem common_selector_on_orbit {A I : Type*} (allowed : Set A)
    (good : I → A → Prop) (start : A) (hstart : start ∈ allowed)
    (transport : ∀ i a, a ∈ allowed → good i a → good i start)
    (witness : ∀ i, ∃ a ∈ allowed, good i a) :
    ∃ a ∈ allowed, ∀ i, good i a := by
  refine ⟨start, hstart, ?_⟩
  intro i
  obtain ⟨a, ha, hg⟩ := witness i
  exact transport i a ha hg

theorem square_swaps_nontrivial_rows :
    ¬ ∃ t : Fin 3, t ≠ 0 ∧ t ≠ 1 ∧ (2 * t.val) % 3 ≠ 1 := by
  decide

#print axioms common_return_iff_lcm
#print axioms translated_returns_iff_lcm
#print axioms exists_outside_bad_preimages
#print axioms common_selector_on_orbit
#print axioms square_swaps_nontrivial_rows

end RiemannResearch.CommonReturnSelector
