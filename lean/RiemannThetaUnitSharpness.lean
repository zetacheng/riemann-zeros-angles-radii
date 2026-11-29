import Mathlib.FieldTheory.Finite.Basic
import Mathlib.NumberTheory.Padics.Hensel
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic

open scoped BigOperators Padic

namespace RiemannResearch.ThetaUnitSharpness

/-- Four normalized scalings cannot cancel the square sum at the dyadic place. -/
theorem dyadic_four_obstruction (a b c : ZMod 8) :
    1 + a ^ 2 + b ^ 2 + c ^ 2 ≠ 0 := by
  have squares (x : ZMod 8) : x ^ 2 = 0 ∨ x ^ 2 = 1 ∨ x ^ 2 = 4 := by
    fin_cases x <;> decide
  rcases squares a with ha | ha | ha <;>
    rcases squares b with hb | hb | hb <;>
    rcases squares c with hc | hc | hc <;>
    rw [ha, hb, hc] <;> decide

/-- Over an odd residue field, selecting the nonzero coordinate gives
a simple root for the one-variable Hensel lift. -/
theorem odd_residue_seed (p : ℕ) [Fact p.Prime] (hp : 2 < p) :
    ∃ a b : ZMod p, 1 + a ^ 2 + b ^ 2 = 0 ∧ 2 * a ≠ 0 := by
  obtain ⟨a, b, h⟩ := ZMod.sq_add_sq p (-1)
  have htwo : (2 : ZMod p) ≠ 0 := by
    intro hz
    exact Nat.not_dvd_of_pos_of_lt (by decide) hp ((ZMod.natCast_zmod_eq_zero_iff_dvd 2 p).1 hz)
  by_cases ha : a = 0
  · subst a
    have hb : b ≠ 0 := by
      intro hb
      simp [hb] at h
    exact ⟨b, 0, by linear_combination h, mul_ne_zero htwo hb⟩
  · exact ⟨a, b, by linear_combination h, mul_ne_zero htwo ha⟩

private theorem small_norm_iff_reduction_zero (p : ℕ) [Fact p.Prime] (x : ℤ_[p]) :
    ‖x‖ < 1 ↔ PadicInt.toZMod x = 0 := by
  rw [← RingHom.mem_ker, PadicInt.ker_toZMod, PadicInt.maximalIdeal_eq_span_p,
    Ideal.mem_span_singleton, PadicInt.norm_lt_one_iff_dvd]

open Polynomial in
/-- Three normalized scalings suffice in the completed integer ring at every odd prime. -/
theorem three_scales_at_odd_prime (p : ℕ) [Fact p.Prime] (hp : 2 < p) :
    ∃ x y : ℤ_[p], 1 + x ^ 2 + y ^ 2 = 0 := by
  obtain ⟨a, b, hab, ha⟩ := odd_residue_seed p hp
  obtain ⟨x, hx⟩ := ZMod.ringHom_surjective (PadicInt.toZMod : ℤ_[p] →+* ZMod p) a
  obtain ⟨y, hy⟩ := ZMod.ringHom_surjective (PadicInt.toZMod : ℤ_[p] →+* ZMod p) b
  let f : Polynomial ℤ_[p] := X ^ 2 + C (y ^ 2 + 1)
  have hv : f.eval x = x ^ 2 + (y ^ 2 + 1) := by simp [f]
  have hd : f.derivative.eval x = 2 * x := by simp [f, derivative_pow]
  have hsmall : ‖f.eval x‖ < 1 := by
    apply (small_norm_iff_reduction_zero p _).2
    rw [hv]
    simpa [hx, hy, add_comm, add_left_comm] using hab
  have hunit : ‖f.derivative.eval x‖ = 1 := by
    refine le_antisymm (PadicInt.norm_le_one _) (le_of_not_gt ?_)
    intro hn
    have hz := (small_norm_iff_reduction_zero p _).1 hn
    have htwo : PadicInt.toZMod (2 : ℤ_[p]) = (2 : ZMod p) :=
      map_natCast (PadicInt.toZMod : ℤ_[p] →+* ZMod p) 2
    rw [hd, map_mul, htwo, hx] at hz
    exact ha hz
  obtain ⟨z, hz, -⟩ := hensels_lemma (F := f) (a := x) (by simpa [hunit] using hsmall)
  have he : z ^ 2 + (y ^ 2 + 1) = 0 := by simpa [f] using hz
  exact ⟨z, y, by linear_combination he⟩

open Polynomial in
/-- Five normalized scalings suffice at two. The norm inequality is the
strong Hensel inequality, with a nonunit derivative. -/
theorem five_scales_at_two [Fact (Nat.Prime 2)] :
    ∃ x : ℤ_[2], 1 + x ^ 2 + 1 ^ 2 + 1 ^ 2 + 2 ^ 2 = 0 := by
  let f : Polynomial ℤ_[2] := X ^ 2 + C 7
  have hv : f.eval 1 = (2 : ℤ_[2]) ^ 3 := by norm_num [f]
  have hd : f.derivative.eval 1 = 2 := by norm_num [f, derivative_pow]
  have htwo : ‖(2 : ℤ_[2])‖ = (2 : ℝ)⁻¹ := by
    simpa using (PadicInt.norm_p (p := 2))
  obtain ⟨x, hx, -⟩ := hensels_lemma (F := f) (a := 1) (by
    rw [hv, hd, norm_pow, htwo]
    norm_num)
  have he : x ^ 2 + 7 = 0 := by simpa [f] using hx
  exact ⟨x, by linear_combination he⟩

/-- The product has unit constant coefficient after membership in the
coefficient ring has already been proved. -/
theorem series_product_isUnit {R ι : Type*} [CommRing R] [Fintype ι]
    (f : ι → PowerSeries R) (h : ∀ i, PowerSeries.constantCoeff R (f i) = 1) :
    IsUnit (∏ i, f i) := by
  rw [PowerSeries.isUnit_iff_constantCoeff, map_prod]
  simp [h]

/-- The exact identity concerns the product with its inverse and preserves
the coefficient of an arbitrary inserted series. -/
theorem coefficient_after_unit_cancellation {R : Type*} [CommRing R]
    (F U V : PowerSeries R) (h : U * V = 1) (n : ℕ) :
    (PowerSeries.coeff R n) (F * V * U) = (PowerSeries.coeff R n) F := by
  rw [mul_assoc, mul_comm V U, h, mul_one]

/-- Finite coefficient extraction with the non-Archimedean triangle law.
The terms can already include integral substitution coefficients. -/
theorem finite_witness {R ι : Type*} [AddCommGroup R] (v : R → ℝ)
    (hadd : ∀ a b, v (a + b) ≤ max (v a) (v b))
    (s : Finset ι) (a : ι → R) (b : ℝ) (hb : v 0 < b)
    (h : b ≤ v (∑ i ∈ s, a i)) :
    ∃ i ∈ s, b ≤ v (a i) := by
  classical
  have hsmall : ∀ t : Finset ι, (∀ i ∈ t, v (a i) < b) →
      v (∑ i ∈ t, a i) < b := by
    intro t
    induction t using Finset.induction_on with
    | empty => simpa using hb
    | @insert i t hi ih =>
      intro ht
      rw [Finset.sum_insert hi]
      exact (hadd _ _).trans_lt (max_lt (ht _ (Finset.mem_insert_self _ _))
        (ih fun j hj ↦ ht j (Finset.mem_insert_of_mem hj)))
  by_contra! hn
  exact (not_lt_of_ge h) (hsmall s hn)

end RiemannResearch.ThetaUnitSharpness

#print axioms RiemannResearch.ThetaUnitSharpness.dyadic_four_obstruction
#print axioms RiemannResearch.ThetaUnitSharpness.odd_residue_seed
#print axioms RiemannResearch.ThetaUnitSharpness.three_scales_at_odd_prime
#print axioms RiemannResearch.ThetaUnitSharpness.five_scales_at_two
#print axioms RiemannResearch.ThetaUnitSharpness.series_product_isUnit
#print axioms RiemannResearch.ThetaUnitSharpness.coefficient_after_unit_cancellation
#print axioms RiemannResearch.ThetaUnitSharpness.finite_witness
