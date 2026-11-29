import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Data.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace RiemannResearch.ArithmeticCurvature

def laguerreOne (f df ddf : ℝ) : ℝ := df ^ 2 - f * ddf

theorem laguerreOne_signed_hankel (f df ddf : ℝ) :
    laguerreOne f df ddf = -(!![f, df; df, ddf] : Matrix (Fin 2) (Fin 2) ℝ).det := by
  rw [Matrix.det_fin_two]
  simp [laguerreOne]
  ring

/-- Algebra in the outward logarithmic-slope identity on a zero-free lobe. -/
theorem laguerreOne_log_slope (f df ddf : ℝ) (hf : f ≠ 0) :
    laguerreOne f df ddf / f ^ 2 = (df / f) ^ 2 - ddf / f := by
  unfold laguerreOne
  field_simp
  ring

/-- A weighted finite cosine model inherits a lower bound from its second
moment, without assuming the positivity of its cosine transform. -/
theorem finite_cosine_moment_bound {α : Type*} (s : Finset α) (w v : α → ℝ) (x : ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) :
    (∑ i ∈ s, w i) - 2 * x ^ 2 * (∑ i ∈ s, w i * (v i) ^ 2) ≤
      ∑ i ∈ s, w i * Real.cos (2 * x * v i) := by
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_le_sum
  intro i hi
  calc
    w i - 2 * x ^ 2 * (w i * v i ^ 2) =
        w i * (1 - (2 * x * v i) ^ 2 / 2) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left Real.one_sub_sq_div_two_le_cos (hw i hi)

/-- The exact algebraic radius from the second-moment upper bound M2 ≤ M0/36. -/
theorem curvature_window_bound (mass moment cosine x : ℝ) (hm : 0 < mass)
    (hM : moment ≤ mass / 36) (hc : mass - 2 * x ^ 2 * moment ≤ cosine)
    (hx : x ^ 2 < 18) : 0 < cosine := by
  have h1 := mul_le_mul_of_nonneg_left hM (show 0 ≤ 2 * x ^ 2 by positivity)
  have h2 := mul_pos hm (show 0 < 1 - x ^ 2 / 18 by linarith)
  nlinarith only [h1, h2, hc]

/-- At a sine node an increasing weight can reverse the sign of the
companion cosine moment. The exact atom positions are 1 and 2. -/
theorem increasing_multiplier_reverses_sign :
    let q₂ : ℚ := 1 / 4
    let plain : ℚ := -1 + 2 * q₂
    let weighted : ℚ := -1 + 3 * 2 * q₂
    plain < 0 ∧ 0 < weighted ∧ plain * weighted < 0 := by
  norm_num

/-- Separation step after the independently computed interval enclosures.
The values in this statement are scaled by 10^126. -/
theorem certified_endpoints_order {f198 f198half : ℝ}
    (h198 : f198 < 1123 / 1000) (h198half : 1164 / 1000 < f198half) :
    41 / 1000 < f198half - f198 := by
  linarith

/-- The derivative of the first Laguerre expression cancels one of the
two product-rule terms. This is the interval certificate's jet formula. -/
theorem laguerreOne_jet_deriv (f df ddf dddf : ℝ) :
    2 * df * ddf - (df * ddf + f * dddf) = df * ddf - f * dddf := by ring

/-- Sign certification for the signed direct kernel stencil after scaling
by 10^64. Quadrature and analytic tail enclosures are supplied externally. -/
theorem direct_stencil_negative (center error : ℝ)
    (hc : center < -(6045 / 1000)) (he : |error| ≤ (1 / 10) ^ 28) :
    center + error < 0 := by
  have h := le_trans (le_abs_self error) he
  norm_num at h
  linarith

/-- Uniform finite-order bound used in the Gaussian smoothing example. -/
theorem finite_coefficient_positive {b e : ℝ} (hb : b > 0) (he : |e| ≤ b / 2) :
    0 < b + e := by
  have h := le_trans (neg_le_abs e) he
  linarith

end RiemannResearch.ArithmeticCurvature

#print axioms RiemannResearch.ArithmeticCurvature.laguerreOne_signed_hankel
#print axioms RiemannResearch.ArithmeticCurvature.laguerreOne_log_slope
#print axioms RiemannResearch.ArithmeticCurvature.finite_cosine_moment_bound
#print axioms RiemannResearch.ArithmeticCurvature.curvature_window_bound
#print axioms RiemannResearch.ArithmeticCurvature.increasing_multiplier_reverses_sign
#print axioms RiemannResearch.ArithmeticCurvature.certified_endpoints_order
#print axioms RiemannResearch.ArithmeticCurvature.laguerreOne_jet_deriv
#print axioms RiemannResearch.ArithmeticCurvature.direct_stencil_negative
#print axioms RiemannResearch.ArithmeticCurvature.finite_coefficient_positive
