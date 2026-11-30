import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-! Finite spectral and product-formula interfaces for Round 97. -/

open scoped BigOperators

namespace RiemannResearch.AdelicMetricRigidity

variable {ι : Type*} [Fintype ι]

theorem sum_log_of_prod_eq_one (x : ι → ℝ) (h : ∀ i, 0 < x i)
    (hd : ∏ i, x i = 1) : ∑ i, Real.log (x i) = 0 := by
  rw [← Real.log_prod _ _ (fun i _ => (h i).ne'), hd, Real.log_one]

/-- A zero-mean logarithmic spectrum is bounded by its full logarithmic span. -/
theorem log_deviation_of_span [Nonempty ι] (a : ι → ℝ) (ε : ℝ)
    (hspan : ∀ i j, a i - a j ≤ ε) (hs : ∑ i, a i = 0) (i : ι) :
    |a i| ≤ ε := by
  have hd : 0 < (Fintype.card ι : ℝ) := by exact_mod_cast Fintype.card_pos
  have hlo : (∑ j : ι, (a j - a i)) ≤ ∑ _ : ι, ε :=
    Finset.sum_le_sum fun j _ => hspan j i
  have hhi : (∑ j : ι, (a i - a j)) ≤ ∑ _ : ι, ε :=
    Finset.sum_le_sum fun j _ => hspan i j
  simp only [Finset.sum_sub_distrib, hs, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, zero_sub] at hlo hhi
  rw [abs_le]
  constructor
  · apply le_of_mul_le_mul_left _ hd
    nlinarith only [hlo]
  · exact le_of_mul_le_mul_left (by simpa only [sub_zero] using hhi) hd

/-- The linear part of the trace deviation cancels in logarithmic coordinates. -/
theorem trace_exp_quadratic (a : ι → ℝ) (ε : ℝ) (he : ε ≤ 1)
    (ha : ∀ i, |a i| ≤ ε) (hs : ∑ i, a i = 0) :
    |(∑ i, Real.exp (a i)) - Fintype.card ι| ≤ (Fintype.card ι : ℝ) * ε ^ 2 := by
  have hsum : (∑ i, (Real.exp (a i) - 1 - a i)) =
      (∑ i, Real.exp (a i)) - Fintype.card ι := by
    simp [Finset.sum_sub_distrib, hs]
  rw [← hsum]
  calc
    |∑ i, (Real.exp (a i) - 1 - a i)| ≤
        ∑ i, |Real.exp (a i) - 1 - a i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i : ι, ε ^ 2 := by
      exact Finset.sum_le_sum fun i _ =>
        (Real.abs_exp_sub_one_sub_id_le ((ha i).trans he)).trans
          (by simpa only [sq_abs] using
            pow_le_pow_left₀ (abs_nonneg (a i)) (ha i) 2)
    _ = (Fintype.card ι : ℝ) * ε ^ 2 := by simp [nsmul_eq_mul]

/-- Root-free trace variance, expressed using the mean eigenvalue. -/
theorem variance_identity (x : ι → ℝ) (μ : ℝ)
    (hμ : ∑ i, x i = (Fintype.card ι : ℝ) * μ) :
    ∑ i, (x i - μ) ^ 2 = (∑ i, x i ^ 2) - (Fintype.card ι : ℝ) * μ ^ 2 := by
  calc
    ∑ i, (x i - μ) ^ 2 = ∑ i, (x i ^ 2 - x i * (2 * μ) + μ ^ 2) := by
      exact Finset.sum_congr rfl fun _ _ => by ring
    _ = _ := by
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, hμ]
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      ring

/-- The root-free dispersion invariant vanishes exactly on a scalar spectrum. -/
theorem variance_zero_iff (x : ι → ℝ) (μ : ℝ)
    (hμ : ∑ i, x i = (Fintype.card ι : ℝ) * μ) :
    (∑ i, x i ^ 2) - (Fintype.card ι : ℝ) * μ ^ 2 = 0 ↔ ∀ i, x i = μ := by
  rw [← variance_identity x μ hμ,
    Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)]
  simp [sub_eq_zero]

/-- One small distinguished embedding has to be paid for by the other places. -/
theorem product_formula_cost (arch other finite contraction : ℝ)
    (hpf : arch + other + finite = 0) (ha : arch ≤ -contraction) :
    contraction ≤ other + finite := by linarith

/-- A nonzero integral norm cannot have absolute value strictly below one. -/
theorem integer_norm_discreteness (n : ℤ) (h : |(n : ℝ)| < 1) : n = 0 := by
  have hn : |n| < (1 : ℤ) := by exact_mod_cast h
  have hnn : 0 ≤ |n| := abs_nonneg _
  exact abs_eq_zero.mp (by omega : |n| = 0)

#print axioms sum_log_of_prod_eq_one
#print axioms log_deviation_of_span
#print axioms trace_exp_quadratic
#print axioms variance_identity
#print axioms variance_zero_iff
#print axioms product_formula_cost
#print axioms integer_norm_discreteness

end RiemannResearch.AdelicMetricRigidity
