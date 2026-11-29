import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace RiemannResearch.CMFock

theorem even_trace_finite {R : Type*} [CommRing R] (x : R) (n : ℕ) :
    (1 - x ^ 2) * (∑ j ∈ Finset.range n, x ^ (2 * j)) = 1 - x ^ (2 * n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, mul_add, ih, Nat.mul_succ, pow_add]
    ring

theorem odd_trace_finite {R : Type*} [CommRing R] (x : R) (n : ℕ) :
    (1 - x ^ 2) * (∑ j ∈ Finset.range n, x ^ (2 * j + 1)) =
      x * (1 - x ^ (2 * n)) := by
  have h : (∑ j ∈ Finset.range n, x ^ (2 * j + 1)) =
      (∑ j ∈ Finset.range n, x ^ (2 * j)) * x := by
    rw [Finset.sum_mul]
    simp only [pow_succ]
  rw [h, ← mul_assoc, even_trace_finite, mul_comm]

theorem even_trace_hasSum {x : ℝ} (h : |x| < 1) :
    HasSum (fun j : ℕ => x ^ (2 * j)) (1 - x ^ 2)⁻¹ := by
  have hx : |x ^ 2| < 1 := by
    rw [abs_pow]
    nlinarith [abs_nonneg x]
  simpa only [pow_mul] using hasSum_geometric_of_abs_lt_one hx

theorem odd_trace_hasSum {x : ℝ} (h : |x| < 1) :
    HasSum (fun j : ℕ => x ^ (2 * j + 1)) (x / (1 - x ^ 2)) := by
  simpa only [pow_succ, div_eq_mul_inv, mul_comm] using (even_trace_hasSum h).mul_right x

theorem inert_trace_hasSum (p : ℝ) (hp : 1 < p) :
    HasSum (fun j : ℕ => p⁻¹ ^ (2 * j + 1)) (p / (p ^ 2 - 1)) := by
  have hp0 : 0 < p := by linarith
  have h : |p⁻¹| < 1 := by
    rw [abs_of_pos (inv_pos.mpr hp0)]
    exact inv_lt_one_of_one_lt₀ hp
  have hn : p ^ 2 - 1 ≠ 0 := by nlinarith
  have he : p⁻¹ / (1 - p⁻¹ ^ 2) = p / (p ^ 2 - 1) := by
    field_simp [hp0.ne', hn]
    ring
  rw [← he]
  exact odd_trace_hasSum h

/-- The full occupied-level floor sum is Legendre's formula. This includes
both parities and does not identify either parity with the full valuation. -/
theorem occupied_floor_count {p n b : ℕ} [Fact p.Prime] (hb : Nat.log p n < b) :
    (∑ k ∈ Finset.Ico 1 b, n / p ^ k) = padicValNat p n.factorial :=
  (padicValNat_factorial hb).symm

/-- The coefficient family of an occupation vector is supported on the
lacunary monomials, with no reduction in the coefficient ring. -/
noncomputable def lacunary {R : Type*} [Semiring R] (p : ℕ) (a : ℕ → R) :
    PowerSeries R := by
  classical
  exact PowerSeries.mk fun n => if h : ∃ k : ℕ, p ^ k = n then a (Nat.find h) else 0

theorem lacunary_coeff {R : Type*} [Semiring R] {p : ℕ} (hp : 1 < p)
    (a : ℕ → R) (k : ℕ) :
    PowerSeries.coeff R (p ^ k) (lacunary p a) = a k := by
  classical
  let h : ∃ j : ℕ, p ^ j = p ^ k := ⟨k, rfl⟩
  simp only [lacunary, PowerSeries.coeff_mk, dif_pos h]
  exact congrArg a ((pow_right_strictMono₀ hp).injective (Nat.find_spec h))

theorem lacunary_injective {R : Type*} [Semiring R] {p : ℕ} (hp : 1 < p) :
    Function.Injective (lacunary (R := R) p) := by
  intro a b hab
  funext k
  simpa only [lacunary_coeff hp] using congrArg (PowerSeries.coeff R (p ^ k)) hab

def shifted {R : Type*} [Zero R] (a : ℕ → R) : ℕ → R
  | 0 => 0
  | k + 1 => a k

/-- On the supported degrees, substitution by the p-th power shifts the
occupation index. The characteristic-p coefficient Frobenius is separate. -/
theorem shifted_coeff {R : Type*} [Semiring R] {p : ℕ} (hp : 1 < p)
    (a : ℕ → R) (k : ℕ) :
    PowerSeries.coeff R (p * p ^ k) (lacunary p (shifted a)) =
      PowerSeries.coeff R (p ^ k) (lacunary p a) := by
  rw [← pow_succ', lacunary_coeff hp, lacunary_coeff hp]
  rfl

open Polynomial in
/-- Composition of two additive monomials implements the skew Frobenius
coefficient rule. Ordinary polynomial multiplication uses different degrees. -/
theorem occupation_monomial_comp {R : Type*} [CommSemiring R]
    (p i j : ℕ) (a b : R) :
    (C a * X ^ (p ^ i)).comp (C b * X ^ (p ^ j)) =
      C (a * b ^ (p ^ i)) * X ^ (p ^ (i + j)) := by
  rw [C_mul_comp, X_pow_comp, mul_pow, ← C_pow, ← mul_assoc, ← C_mul,
    ← pow_mul, pow_add, Nat.mul_comm (p ^ i) (p ^ j)]

/-- A multiplicative reduction into a field kills a coefficient whose
positive power vanishes in the source quotient. -/
theorem field_reduction_kills_nilpotent {A K : Type*} [Ring A] [Field K]
    (f : A →+* K) {a : A} {n : ℕ} (h : a ^ n = 0) : f a = 0 := by
  apply pow_eq_zero (n := n)
  rw [← map_pow, h, map_zero]

/-- The pinned inert rescaling of value 1/(p²-1) lies outside even the
half-integral value group of the division quaternion in base-field units. -/
theorem inert_rescaling_not_half_integral (p : ℕ) (hp : 1 < p) (k : ℤ) :
    (k : ℚ) / 2 ≠ 1 / ((p : ℚ) ^ 2 - 1) := by
  intro h
  have hq : (2 : ℚ) < (p : ℚ) ^ 2 - 1 := by
    have hle : (2 : ℚ) ≤ (p : ℚ) := by exact_mod_cast hp
    nlinarith
  have hm : (k : ℚ) * ((p : ℚ) ^ 2 - 1) = 2 := by
    field_simp [show (p : ℚ) ^ 2 - 1 ≠ 0 by linarith] at h
    nlinarith
  by_cases hk : k ≤ 0
  · have hz : (k : ℚ) ≤ 0 := by exact_mod_cast hk
    have hz' := mul_nonpos_of_nonpos_of_nonneg hz (show 0 ≤ (p : ℚ)^2 - 1 by linarith)
    linarith
  · have hk' : (1 : ℤ) ≤ k := by omega
    have hkr : (1 : ℚ) ≤ (k : ℚ) := by exact_mod_cast hk'
    nlinarith [mul_le_mul_of_nonneg_right hkr (show 0 ≤ (p : ℚ)^2 - 1 by linarith)]

end RiemannResearch.CMFock

#print axioms RiemannResearch.CMFock.even_trace_finite
#print axioms RiemannResearch.CMFock.odd_trace_finite
#print axioms RiemannResearch.CMFock.even_trace_hasSum
#print axioms RiemannResearch.CMFock.odd_trace_hasSum
#print axioms RiemannResearch.CMFock.inert_trace_hasSum
#print axioms RiemannResearch.CMFock.occupied_floor_count
#print axioms RiemannResearch.CMFock.lacunary_coeff
#print axioms RiemannResearch.CMFock.lacunary_injective
#print axioms RiemannResearch.CMFock.shifted_coeff
#print axioms RiemannResearch.CMFock.field_reduction_kills_nilpotent
#print axioms RiemannResearch.CMFock.inert_rescaling_not_half_integral
#print axioms RiemannResearch.CMFock.occupation_monomial_comp
