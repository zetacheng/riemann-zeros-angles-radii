import Mathlib

namespace RiemannResearch

/-- Finite auxiliary radial energy, with arbitrary real frequencies. -/
noncomputable def radialEnergy (w L : ℕ → ℝ) (N : ℕ) (a : ℝ) : ℝ :=
  4 * ∑ k ∈ Finset.range N, w k * (Real.sinh (a * L k)) ^ 2

theorem radialEnergy_nonneg (w L : ℕ → ℝ) (N : ℕ) (a : ℝ)
    (hw : ∀ k, 0 ≤ w k) : 0 ≤ radialEnergy w L N a := by
  unfold radialEnergy
  apply mul_nonneg (by norm_num)
  exact Finset.sum_nonneg (fun k _ => mul_nonneg (hw k) (sq_nonneg _))

theorem radialEnergy_zero (w L : ℕ → ℝ) (N : ℕ) :
    radialEnergy w L N 0 = 0 := by
  simp [radialEnergy]

/-- Algebraic paired-channel cancellation; not a statement about zeta zeros. -/
theorem paired_variance (v : ℝ) : v + v - 2 * v = 0 := by ring

#print axioms radialEnergy_nonneg
#print axioms radialEnergy_zero
#print axioms paired_variance
#check RiemannHypothesis

end RiemannResearch

namespace RiemannResearch

/-- v16, q = 1: the real Chebyshev function using von Mangoldt weights. -/
noncomputable def chebyshevPsi (x : ℝ) : ℝ :=
  ∑ n ∈ Finset.range (Nat.floor x + 1), ArithmeticFunction.vonMangoldt n

noncomputable def primeError (x : ℝ) : ℝ := x - chebyshevPsi x

def OneSidedBound (theta : ℝ) : Prop :=
  ∃ C x0 : ℝ, 0 ≤ C ∧ 1 ≤ x0 ∧
    ∀ x : ℝ, x0 ≤ x → primeError x ≤ C * x ^ theta

/-- The nonnegative tail required by Landau's argument. -/
theorem tail_nonneg (theta : ℝ) (h : OneSidedBound theta) :
    ∃ C x0 : ℝ, ∀ x : ℝ, x0 ≤ x →
      0 ≤ C * x ^ theta - primeError x := by
  obtain ⟨C, x0, _, _, h⟩ := h
  exact ⟨C, x0, fun x hx => sub_nonneg.mpr (h x hx)⟩

/-- Step (iv): a negative pole cannot coexist with a nonnegative tail
and a bounded initial contribution. This is the algebraic part only. -/
theorem negative_pole_contradiction (m beta d B R F0 F1 : ℝ)
    (hb : 0 < beta) (hd : 0 < d)
    (hsmall : beta * d * (B + B + 1) < m)
    (hR : R ≤ -(m / (beta * d)) + B)
    (hF0 : -B ≤ F0) (hF1 : 0 ≤ F1)
    (heq : R = F0 + F1) : False := by
  have hp : 0 < beta * d := mul_pos hb hd
  have hlarge : B + B + 1 < m / (beta * d) := by
    apply (lt_div_iff₀ hp).2
    simpa [mul_comm] using hsmall
  linarith

/-- Abstract final reduction: a zero set symmetric under real-part
reflection and free of zeros to the right of every theta in (1/2,1)
lies on the critical line. No zeta-specific analytic fact is assumed proved. -/
theorem critical_line_of_zero_free (Z : Set ℂ)
    (hreflect : ∀ z ∈ Z, 1 - z ∈ Z)
    (hfree : ∀ theta : ℝ, 1/2 < theta → theta < 1 →
      ∀ z ∈ Z, z.re ≤ theta) :
    ∀ z ∈ Z, z.re = 1/2 := by
  have upper : ∀ z ∈ Z, z.re ≤ 1/2 := by
    intro z hz
    by_contra! h
    let theta : ℝ := min ((z.re + 1/2) / 2) (3/4)
    have ht : 1/2 < theta := lt_min (by linarith) (by norm_num)
    have ht1 : theta < 1 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
    have hzle := hfree theta ht ht1 z hz
    have hmid : theta ≤ (z.re + 1/2) / 2 := min_le_left _ _
    linarith
  intro z hz
  have hu := upper z hz
  have hl := upper (1 - z) (hreflect z hz)
  simp at hl
  linarith

#print axioms tail_nonneg
#print axioms negative_pole_contradiction
#print axioms critical_line_of_zero_free

end RiemannResearch

namespace RiemannResearch

open MeasureTheory

/-- Real Mellin tail, after x = exp t. The integral is a totalized
Lebesgue integral; convergence is a separate obligation. -/
noncomputable def mellinTail (g : ℝ → ℝ) (a s : ℝ) : ℝ :=
  ∫ t in Set.Ici a, g (Real.exp t) * Real.exp (-s * t)

/-- Positivity of the actual real Mellin integral. -/
theorem mellinTail_nonneg (g : ℝ → ℝ) (a s : ℝ)
    (hg : ∀ t, a ≤ t → 0 ≤ g (Real.exp t)) :
    0 ≤ mellinTail g a s := by
  unfold mellinTail
  apply integral_nonneg_of_ae
  filter_upwards [ae_restrict_mem measurableSet_Ici] with t ht
  exact mul_nonneg (hg t ht) (Real.exp_pos _).le

/-- The exponential kernel decreases as the real Mellin parameter grows. -/
theorem mellin_kernel_le (t s u : ℝ) (ht : 0 ≤ t) (hs : s ≤ u) :
    Real.exp (-u * t) ≤ Real.exp (-s * t) := by
  apply Real.exp_le_exp.mpr
  exact mul_le_mul_of_nonneg_right (neg_le_neg hs) ht

/-- Nonnegative Taylor moments, the input to Landau's Taylor argument. -/
theorem mellin_moment_nonneg (g : ℝ → ℝ) (a s : ℝ) (k : ℕ)
    (ha : 0 ≤ a) (hg : ∀ t, a ≤ t → 0 ≤ g (Real.exp t)) :
    0 ≤ ∫ t in Set.Ici a, g (Real.exp t) * Real.exp (-s * t) * t ^ k := by
  apply integral_nonneg_of_ae
  filter_upwards [ae_restrict_mem measurableSet_Ici] with t ht
  exact mul_nonneg (mul_nonneg (hg t ht) (Real.exp_pos _).le)
    (pow_nonneg (le_trans ha ht) _)

/-- Finite Taylor lower bound for exp on the positive axis, expressed
as a recurrence. This does not assert convergence of the infinite series. -/
theorem landau_partial_sum_nonneg (c : ℕ → ℝ) (r : ℝ) (N : ℕ)
    (hc : ∀ k, 0 ≤ c k) (hr : 0 ≤ r) :
    0 ≤ ∑ k ∈ Finset.range N, c k * r ^ k := by
  exact Finset.sum_nonneg (fun k _ => mul_nonneg (hc k) (pow_nonneg hr _))

/-- Abstract abscissa contradiction: a convergence point strictly to
the left of a lower bound on all convergence points is impossible.
The Taylor/monotone-convergence argument producing that point is open. -/
theorem landau_abscissa_contradiction (converges : ℝ → Prop)
    (sigma r : ℝ) (hr : 0 < r)
    (hlower : ∀ s, converges s → sigma ≤ s)
    (hleft : converges (sigma - r)) : False := by
  have h := hlower (sigma - r) hleft
  linarith

#print axioms mellinTail_nonneg
#print axioms mellin_kernel_le
#print axioms mellin_moment_nonneg
#print axioms landau_partial_sum_nonneg
#print axioms landau_abscissa_contradiction

end RiemannResearch

namespace RiemannResearch
open MeasureTheory

/-- Actual absolute convergence propagates to the right, by domination. -/
theorem mellin_integrable_right (g : ℝ → ℝ) (a s u : ℝ)
    (ha : 0 ≤ a) (hs : s ≤ u)
    (hg : Measurable g)
    (hi : Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a))) :
    Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-u * t))
      (volume.restrict (Set.Ici a)) := by
  apply hi.mono ((hg.comp Real.continuous_exp.measurable).mul
    (Real.continuous_exp.comp (continuous_const.mul continuous_id)).measurable).aestronglyMeasurable
  filter_upwards [ae_restrict_mem measurableSet_Ici] with t ht
  change ‖g (Real.exp t) * Real.exp (-u * t)‖ ≤ ‖g (Real.exp t) * Real.exp (-s * t)‖
  simp only [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _)]
  exact mul_le_mul_of_nonneg_left (mellin_kernel_le t s u (le_trans ha ht) hs) (abs_nonneg _)

/-- Nonnegative integration commutes with countable summation.
This is the Tonelli step in Landau's proof, not the analytic continuation step. -/
theorem landau_tonelli (f : ℕ → ℝ → ENNReal) (a : ℝ)
    (hf : ∀ n, Measurable (f n)) :
    (∫⁻ t in Set.Ici a, ∑' n, f n t) =
      ∑' n, ∫⁻ t in Set.Ici a, f n t := by
  exact lintegral_tsum (fun n => (hf n).aemeasurable)

/-- If the pointwise Taylor sum is the shifted integrand and its
integrated coefficients have finite sum, the shifted integral is finite.
The pointwise exponential expansion and coefficient identification
are explicit hypotheses, not new axioms. -/
theorem landau_shift_finite (f : ℕ → ℝ → ENNReal)
    (G : ℝ → ENNReal) (a : ℝ)
    (hf : ∀ n, Measurable (f n))
    (hseries : ∀ t, G t = ∑' n, f n t)
    (hfinite : (∑' n, ∫⁻ t in Set.Ici a, f n t) < ⊤) :
    (∫⁻ t in Set.Ici a, G t) < ⊤ := by
  have heq : G = fun t => ∑' n, f n t := funext hseries
  rw [heq, landau_tonelli f a hf]
  exact hfinite

#print axioms mellin_integrable_right
#print axioms landau_tonelli
#print axioms landau_shift_finite
end RiemannResearch

namespace RiemannResearch
open MeasureTheory

/-- Polynomial moments are integrable at s whenever the original
integrand is integrable at a smaller parameter and the polynomial
is dominated by the intervening exponential. -/
theorem mellin_moment_integrable (g : ℝ → ℝ) (a s u : ℝ) (k : ℕ)
    (hg : Measurable g)
    (hi : Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a)))
    (hdom : ∀ t : ℝ, a ≤ t →
      |t ^ k| * Real.exp (-u * t) ≤ Real.exp (-s * t)) :
    Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-u * t) * t ^ k)
      (volume.restrict (Set.Ici a)) := by
  apply hi.mono (((hg.comp Real.continuous_exp.measurable).mul
    (Real.continuous_exp.comp (continuous_const.mul continuous_id)).measurable).mul
    (continuous_id.pow k).measurable).aestronglyMeasurable
  filter_upwards [ae_restrict_mem measurableSet_Ici] with t ht
  change ‖g (Real.exp t) * Real.exp (-u * t) * t ^ k‖ ≤
    ‖g (Real.exp t) * Real.exp (-s * t)‖
  simp only [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _)]
  calc
    |g (Real.exp t)| * Real.exp (-u * t) * |t ^ k| =
        |g (Real.exp t)| * (|t ^ k| * Real.exp (-u * t)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (hdom t ht) (abs_nonneg _)

/-- Exponential domination of each polynomial moment, with an explicit
factorial constant. This is the quantitative bound needed for
differentiation under the integral. -/
theorem mellin_polynomial_bound (t d : ℝ) (k : ℕ)
    (hd : 0 < d)
    (hexp : (d * t) ^ k / (k.factorial : ℝ) ≤ Real.exp (d * t)) :
    t ^ k ≤ ((k.factorial : ℝ) / d ^ k) * Real.exp (d * t) := by
  have hf : 0 < (k.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos k
  have hp : 0 < d ^ k := pow_pos hd _
  have h := (div_le_iff₀ hf).mp hexp
  rw [mul_pow] at h
  calc
    t ^ k ≤ Real.exp (d * t) * (k.factorial : ℝ) / d ^ k := by
      apply (le_div_iff₀ hp).2
      simpa [mul_comm] using h
    _ = _ := by ring

/-- Mellin transform of a single exponential on a finite interval,
via the fundamental theorem of calculus. -/
theorem mellin_exp_interval (s a b : ℝ) (hs : s ≠ 0) :
    (∫ t in a..b, Real.exp (-s * t)) =
      Real.exp (-s * b) / (-s) - Real.exp (-s * a) / (-s) := by
  have hn : -s ≠ 0 := neg_ne_zero.mpr hs
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt
  · intro t _
    have h := ((hasDerivAt_id t).const_mul (-s)).exp.div_const (-s)
    convert h using 1
    field_simp [hn]
  · exact (Real.continuous_exp.comp (continuous_const.mul continuous_id)).intervalIntegrable a b

#print axioms mellin_moment_integrable
#print axioms mellin_polynomial_bound
#print axioms mellin_exp_interval
end RiemannResearch

namespace RiemannResearch
open MeasureTheory

/-- Unconditional polynomial domination on the nonnegative axis. -/
theorem mellin_polynomial_bound_pos (t d : ℝ) (k : ℕ)
    (ht : 0 ≤ t) (hd : 0 < d) :
    t ^ k ≤ ((k.factorial : ℝ) / d ^ k) * Real.exp (d * t) := by
  apply mellin_polynomial_bound t d k hd
  apply Real.pow_div_factorial_le_exp
  exact mul_nonneg hd.le ht

/-- All polynomial moments are integrable strictly inside the real
half-line of absolute convergence. -/
theorem mellin_moments_inside (g : ℝ → ℝ) (a s u : ℝ) (k : ℕ)
    (ha : 0 ≤ a) (hs : s < u) (hg : Measurable g)
    (hi : Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a))) :
    Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-u * t) * t ^ k)
      (volume.restrict (Set.Ici a)) := by
  let C : ℝ := (k.factorial : ℝ) / (u - s) ^ k
  have hC : 0 ≤ C := by
    dsimp [C]
    exact div_nonneg (Nat.cast_nonneg _) (pow_nonneg (sub_nonneg.mpr hs.le) _)
  apply (hi.const_mul C).mono
    (((hg.comp Real.continuous_exp.measurable).mul
    (Real.continuous_exp.comp (continuous_const.mul continuous_id)).measurable).mul
    (continuous_id.pow k).measurable).aestronglyMeasurable
  filter_upwards [ae_restrict_mem measurableSet_Ici] with t ht
  have ht0 : 0 ≤ t := le_trans ha ht
  have hp := mellin_polynomial_bound_pos t (u - s) k ht0 (sub_pos.mpr hs)
  change t ^ k ≤ C * Real.exp ((u - s) * t) at hp
  change ‖g (Real.exp t) * Real.exp (-u * t) * t ^ k‖ ≤
    ‖C * (g (Real.exp t) * Real.exp (-s * t))‖
  simp only [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _),
    abs_of_nonneg hC, abs_of_nonneg (pow_nonneg ht0 k)]
  calc
    |g (Real.exp t)| * Real.exp (-u * t) * t ^ k ≤
        |g (Real.exp t)| * Real.exp (-u * t) *
          (C * Real.exp ((u - s) * t)) :=
      mul_le_mul_of_nonneg_left hp (mul_nonneg (abs_nonneg _) (Real.exp_pos _).le)
    _ = C * (|g (Real.exp t)| * Real.exp (-s * t)) := by
      have he : Real.exp (-u * t) * Real.exp ((u - s) * t) = Real.exp (-s * t) := by
        rw [← Real.exp_add]
        congr 1
        ring
      calc
        _ = C * (|g (Real.exp t)| * (Real.exp (-u * t) * Real.exp ((u - s) * t))) := by ring
        _ = _ := by rw [he]

/-- Complex exponential Mellin kernel on finite real intervals. -/
theorem mellin_complex_exp_interval (s : ℂ) (a b : ℝ) (hs : s ≠ 0) :
    (∫ t in a..b, Complex.exp (-s * (t : ℂ))) =
      Complex.exp (-s * (b : ℂ)) / (-s) -
      Complex.exp (-s * (a : ℂ)) / (-s) := by
  have hn : -s ≠ 0 := neg_ne_zero.mpr hs
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt
  · intro t _
    have h := ((Complex.ofRealCLM.hasDerivAt (x := t)).const_mul (-s)).cexp.div_const (-s)
    convert h using 1 <;> simp [hn, hs]
  · exact (Complex.continuous_exp.comp
      (continuous_const.mul Complex.continuous_ofReal)).intervalIntegrable a b

#print axioms mellin_polynomial_bound_pos
#print axioms mellin_moments_inside
#print axioms mellin_complex_exp_interval
end RiemannResearch

namespace RiemannResearch
open MeasureTheory

/-- Pointwise derivative of the real Mellin moment kernel. -/
theorem mellin_moment_kernel_deriv (g : ℝ → ℝ) (t s : ℝ) (k : ℕ) :
    HasDerivAt (fun u : ℝ => g (Real.exp t) * Real.exp (-u * t) * t ^ k)
      (-(g (Real.exp t) * Real.exp (-s * t) * t ^ (k+1))) s := by
  have h := (((hasDerivAt_id s).neg.mul_const t).exp.const_mul
    (g (Real.exp t))).mul_const (t ^ k)
  convert h using 1 <;> simp [pow_succ] <;> ring

/-- Exact absolute value of the complex exponential kernel. -/
theorem mellin_complex_kernel_norm (s : ℂ) (t : ℝ) :
    ‖Complex.exp (-s * (t : ℂ))‖ = Real.exp (-s.re * t) := by
  rw [Complex.norm_exp]
  congr 1
  simp [Complex.mul_re]

/-- The complex kernel is absolutely integrable whenever its real
majorant is integrable on the tail. -/
theorem mellin_complex_integrable (s : ℂ) (a : ℝ)
    (hi : Integrable (fun t : ℝ => Real.exp (-s.re * t))
      (volume.restrict (Set.Ici a))) :
    Integrable (fun t : ℝ => Complex.exp (-s * (t : ℂ)))
      (volume.restrict (Set.Ici a)) := by
  apply hi.mono (Complex.continuous_exp.comp
    (continuous_const.mul Complex.continuous_ofReal)).aestronglyMeasurable
  filter_upwards [] with t
  change ‖Complex.exp (-s * (t : ℂ))‖ ≤ ‖Real.exp (-s.re * t)‖
  rw [mellin_complex_kernel_norm, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]

#print axioms mellin_moment_kernel_deriv
#print axioms mellin_complex_kernel_norm
#print axioms mellin_complex_integrable
end RiemannResearch

namespace RiemannResearch
open MeasureTheory

/-- Uniform integrable derivative majorant on the parameter half-line
v ≤ u, with v strictly inside the convergence region. -/
theorem mellin_derivative_majorant (g : ℝ → ℝ) (a s v : ℝ) (k : ℕ)
    (ha : 0 ≤ a) (hsv : s < v) (hg : Measurable g)
    (hi : Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a))) :
    ∃ M : ℝ → ℝ, Integrable M (volume.restrict (Set.Ici a)) ∧
      ∀ t u : ℝ, a ≤ t → v ≤ u →
        ‖-(g (Real.exp t) * Real.exp (-u * t) * t ^ (k+1))‖ ≤ M t := by
  let M : ℝ → ℝ := fun t => ‖g (Real.exp t) * Real.exp (-v * t) * t ^ (k+1)‖
  refine ⟨M, (mellin_moments_inside g a s v (k+1) ha hsv hg hi).norm, ?_⟩
  intro t u ht hu
  have ht0 : 0 ≤ t := le_trans ha ht
  dsimp [M]
  simp only [norm_neg, Real.norm_eq_abs, abs_neg, abs_mul, abs_of_pos (Real.exp_pos _)]
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (mellin_kernel_le t v u ht0 hu) (abs_nonneg _))
    (abs_nonneg _)

/-- The complex kernel tends to zero at positive infinity in its
right half-plane. -/
theorem mellin_complex_kernel_decay (s : ℂ) (hs : 0 < s.re) :
    Filter.Tendsto (fun t : ℝ => Complex.exp (-s * (t : ℂ)))
      Filter.atTop (nhds 0) := by
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  simp only [mellin_complex_kernel_norm]
  have h : Filter.Tendsto (fun t : ℝ => -s.re * t) Filter.atTop Filter.atBot :=
    Filter.Tendsto.const_mul_atTop_of_neg (neg_lt_zero.mpr hs) Filter.tendsto_id
  exact Real.tendsto_exp_atBot.comp h

#print axioms mellin_derivative_majorant
#print axioms mellin_complex_kernel_decay
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter

/-- Evaluation of the improper complex exponential integral as a
limit of finite interval integrals. -/
theorem mellin_complex_improper_limit (s : ℂ) (a : ℝ) (hs : 0 < s.re) :
    Tendsto (fun b : ℝ => ∫ t in a..b, Complex.exp (-s * (t : ℂ)))
      atTop (nhds (Complex.exp (-s * (a : ℂ)) / s)) := by
  have hn : s ≠ 0 := by
    intro h
    rw [h, Complex.zero_re] at hs
    exact (lt_irrefl 0) hs
  have h := ((mellin_complex_kernel_decay s hs).div_const (-s)).sub
    (tendsto_const_nhds (x := Complex.exp (-s * (a : ℂ)) / (-s)))
  simpa only [mellin_complex_exp_interval s a _ hn, zero_div, zero_sub,
    div_neg, neg_zero, zero_sub, neg_neg] using h

set_option maxHeartbeats 2000000 in
/-- First derivative of the integrated real moment, via the dominated
differentiation theorem. -/
theorem mellin_integral_moment_deriv (g : ℝ → ℝ) (a s u : ℝ) (k : ℕ)
    (ha : 0 ≤ a) (hs : s < u) (hg : Measurable g)
    (hi : Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a))) :
    HasDerivAt
      (fun z : ℝ => ∫ t in Set.Ici a, g (Real.exp t) * Real.exp (-z * t) * t ^ k)
      (∫ t in Set.Ici a, -(g (Real.exp t) * Real.exp (-u * t) * t ^ (k+1))) u := by
  let v := (s + u) / 2
  have hsv : s < v := by dsimp [v]; linarith
  have hvu : v < u := by dsimp [v]; linarith
  obtain ⟨M, hM, hbound⟩ := mellin_derivative_majorant g a s v k ha hsv hg hi
  have hmeas : ∀ z : ℝ, AEStronglyMeasurable
      (fun t : ℝ => g (Real.exp t) * Real.exp (-z * t) * t ^ k)
      (volume.restrict (Set.Ici a)) := fun z =>
    (((hg.comp Real.continuous_exp.measurable).mul
      (Real.continuous_exp.comp (continuous_const.mul continuous_id)).measurable).mul
      (continuous_id.pow k).measurable).aestronglyMeasurable
  have hderivmeas : AEStronglyMeasurable
      (fun t : ℝ => -(g (Real.exp t) * Real.exp (-u * t) * t ^ (k+1)))
      (volume.restrict (Set.Ici a)) :=
    (mellin_moments_inside g a s u (k+1) ha hs hg hi).neg.aestronglyMeasurable
  have hdom : ∀ᵐ t ∂(volume.restrict (Set.Ici a)), ∀ z ∈ Set.Ioi v,
      ‖-(g (Real.exp t) * Real.exp (-z * t) * t ^ (k+1))‖ ≤ M t := by
    filter_upwards [ae_restrict_mem measurableSet_Ici] with t ht z hz
    exact hbound t z ht (le_of_lt hz)
  have hd : ∀ᵐ t ∂(volume.restrict (Set.Ici a)), ∀ z ∈ Set.Ioi v,
      HasDerivAt (fun w : ℝ => g (Real.exp t) * Real.exp (-w * t) * t ^ k)
        (-(g (Real.exp t) * Real.exp (-z * t) * t ^ (k+1))) z :=
    Filter.Eventually.of_forall (fun t z _ => mellin_moment_kernel_deriv g t z k)
  have he : 0 < u - v := sub_pos.mpr hvu
  have hball : ∀ z ∈ Metric.ball u (u - v), z ∈ Set.Ioi v := by
    intro z hz
    rw [Metric.mem_ball, Real.dist_eq] at hz
    have hl := (abs_lt.mp hz).1
    change v < z
    linarith
  have hb : ∀ᵐ t ∂(volume.restrict (Set.Ici a)), ∀ z ∈ Metric.ball u (u-v),
      ‖-(g (Real.exp t) * Real.exp (-z * t) * t ^ (k+1))‖ ≤ M t :=
    hdom.mono (fun t ht z hz => ht z (hball z hz))
  have hdb : ∀ᵐ t ∂(volume.restrict (Set.Ici a)), ∀ z ∈ Metric.ball u (u-v),
      HasDerivAt (fun w : ℝ => g (Real.exp t) * Real.exp (-w * t) * t ^ k)
        (-(g (Real.exp t) * Real.exp (-z * t) * t ^ (k+1))) z :=
    hd.mono (fun t ht z hz => ht z (hball z hz))
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le he
    (Filter.Eventually.of_forall hmeas)
    (mellin_moments_inside g a s u k ha hs hg hi)
    hderivmeas hb hM hdb).2

#print axioms mellin_complex_improper_limit
#print axioms mellin_integral_moment_deriv

/-- Inside the domain of convergence, every real derivative of the Mellin tail
is the corresponding integral moment with its alternating sign. -/
theorem mellinTail_iteratedDeriv (g : ℝ → ℝ) (a s : ℝ) (k : ℕ)
    (ha : 0 ≤ a) (hg : Measurable g)
    (hi : Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a))) :
    ∀ u > s, iteratedDeriv k (mellinTail g a) u =
      (-1 : ℝ) ^ k * ∫ t in Set.Ici a, g (Real.exp t) * Real.exp (-u * t) * t ^ k := by
  induction k with
  | zero =>
    intro u _
    simp [mellinTail]
  | succ k ih =>
    intro u hu
    have hlocal : iteratedDeriv k (mellinTail g a) =ᶠ[nhds u]
        (fun z : ℝ => (-1 : ℝ) ^ k *
          ∫ t in Set.Ici a, g (Real.exp t) * Real.exp (-z * t) * t ^ k) := by
      filter_upwards [Ioi_mem_nhds hu] with z hz
      exact ih z hz
    have hnext := (mellin_integral_moment_deriv g a s u k ha hu hg hi).const_mul
      ((-1 : ℝ) ^ k)
    rw [iteratedDeriv_succ, hlocal.deriv_eq, hnext.deriv, integral_neg, pow_succ]
    ring

/-- The Taylor coefficients for a leftward shift are nonnegative when the
Mellin tail has a nonnegative integrand. -/
theorem mellinTail_left_taylor_coeff_nonneg (g : ℝ → ℝ) (a s u : ℝ) (k : ℕ)
    (ha : 0 ≤ a) (hu : s < u) (hg : Measurable g)
    (hi : Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a)))
    (hnonneg : ∀ t, a ≤ t → 0 ≤ g (Real.exp t)) :
    0 ≤ ((-1 : ℝ) ^ k * iteratedDeriv k (mellinTail g a) u) / (k.factorial : ℝ) := by
  rw [mellinTail_iteratedDeriv g a s k ha hg hi u hu, ← mul_assoc]
  exact div_nonneg (mul_nonneg (by rw [← mul_pow]; norm_num)
    (mellin_moment_nonneg g a u k ha hnonneg)) (Nat.cast_nonneg _)

#print axioms mellinTail_iteratedDeriv
#print axioms mellinTail_left_taylor_coeff_nonneg

/-- A convergent leftward Taylor series of a nonnegative Mellin tail
gives absolute convergence at the shifted parameter, with the same sum. -/
theorem mellinTail_left_taylor_integrable (g : ℝ → ℝ) (a s u r L : ℝ)
    (ha : 0 ≤ a) (hu : s < u) (hr : 0 ≤ r) (hg : Measurable g)
    (hi : Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a)))
    (hnonneg : ∀ t, a ≤ t → 0 ≤ g (Real.exp t))
    (hsum : HasSum (fun n : ℕ =>
      ((-1 : ℝ) ^ n * iteratedDeriv n (mellinTail g a) u) / (n.factorial : ℝ) * r ^ n) L) :
    Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-(u - r) * t))
        (volume.restrict (Set.Ici a)) ∧
      mellinTail g a (u - r) = L := by
  let μ := volume.restrict (Set.Ici a)
  let kernel (v : ℝ) (t : ℝ) := g (Real.exp t) * Real.exp (-v * t)
  let weight (n : ℕ) : ℝ := r ^ n / n.factorial
  let term (n : ℕ) (t : ℝ) := kernel u t * t ^ n * weight n
  have hkernel_meas (v : ℝ) : Measurable (kernel v) :=
    (hg.comp Real.continuous_exp.measurable).mul (by fun_prop)
  have hkernel_nonneg (v t : ℝ) (ht : a ≤ t) : 0 ≤ kernel v t :=
    mul_nonneg (hnonneg t ht) (Real.exp_pos _).le
  have hterm_nonneg (n : ℕ) (t : ℝ) (ht : a ≤ t) : 0 ≤ term n t :=
    mul_nonneg (mul_nonneg (hkernel_nonneg u t ht) (pow_nonneg (ha.trans ht) n))
      (div_nonneg (pow_nonneg hr n) (Nat.cast_nonneg _))
  have hterm_meas (n : ℕ) : Measurable (term n) :=
    ((hkernel_meas u).mul (measurable_id.pow_const n)).mul_const (weight n)
  have hterm_int (n : ℕ) : Integrable (term n) μ :=
    (mellin_moments_inside g a s u n ha hu hg hi).mul_const (weight n)
  have hcoeff (n : ℕ) : (∫ t, term n t ∂μ) =
      ((-1 : ℝ) ^ n * iteratedDeriv n (mellinTail g a) u) / (n.factorial : ℝ) * r ^ n := by
    have hsign : (-1 : ℝ) ^ n * (-1 : ℝ) ^ n = 1 := by
      rw [← mul_pow]
      norm_num
    dsimp only [term, weight, kernel, μ]
    rw [integral_mul_const, mellinTail_iteratedDeriv g a s n ha hg hi u hu,
      ← mul_assoc, hsign, one_mul]
    simp only [div_eq_mul_inv]
    ring
  have hpoint (t : ℝ) : HasSum (fun n => term n t) (kernel (u - r) t) := by
    have h := (NormedSpace.expSeries_div_hasSum_exp ℝ (r * t)).mul_left (kernel u t)
    rw [← Real.exp_eq_exp_ℝ] at h
    have heq : kernel u t * Real.exp (r * t) = kernel (u - r) t := by
      dsimp [kernel]
      rw [mul_assoc, ← Real.exp_add]
      congr 2
      ring
    rw [heq] at h
    simpa only [term, weight, mul_pow, div_eq_mul_inv, mul_assoc, mul_left_comm, mul_comm] using h
  have hmem : ∀ᵐ t ∂μ, t ∈ Set.Ici a := ae_restrict_mem measurableSet_Ici
  have hint_nonneg (n : ℕ) : 0 ≤ ∫ t, term n t ∂μ :=
    integral_nonneg_of_ae (hmem.mono fun t ht => hterm_nonneg n t ht)
  have hcoef_sum : HasSum (fun n => ∫ t, term n t ∂μ) L := by
    simpa only [hcoeff] using hsum
  have hlin : (∫⁻ t, ENNReal.ofReal (kernel (u - r) t) ∂μ) = ENNReal.ofReal L := by
    calc
      _ = ∫⁻ t, ∑' n, ENNReal.ofReal (term n t) ∂μ := by
        apply lintegral_congr_ae
        filter_upwards [hmem] with t ht
        rw [← ENNReal.ofReal_tsum_of_nonneg (fun n => hterm_nonneg n t ht)
          (hpoint t).summable, (hpoint t).tsum_eq]
      _ = ∑' n, ∫⁻ t, ENNReal.ofReal (term n t) ∂μ :=
        landau_tonelli (fun n t => ENNReal.ofReal (term n t)) a
          (fun n => (hterm_meas n).ennreal_ofReal)
      _ = ENNReal.ofReal L := by
        simp_rw [← ofReal_integral_eq_lintegral_ofReal (hterm_int _)
          (hmem.mono fun t ht => hterm_nonneg _ t ht)]
        rw [← ENNReal.ofReal_tsum_of_nonneg hint_nonneg hcoef_sum.summable, hcoef_sum.tsum_eq]
  have hnonneg_ae : 0 ≤ᵐ[μ] kernel (u - r) :=
    hmem.mono fun t ht => hkernel_nonneg (u - r) t ht
  have hshift : Integrable (kernel (u - r)) μ :=
    (lintegral_ofReal_ne_top_iff_integrable
      (hkernel_meas (u - r)).aestronglyMeasurable hnonneg_ae).mp
      (hlin.trans_ne ENNReal.ofReal_ne_top)
  have hL : 0 ≤ L := hcoef_sum.tsum_eq ▸ tsum_nonneg hint_nonneg
  refine ⟨hshift, ?_⟩
  change (∫ t, kernel (u - r) t ∂μ) = L
  rw [integral_eq_lintegral_of_nonneg_ae hnonneg_ae hshift.aestronglyMeasurable,
    hlin, ENNReal.toReal_ofReal hL]

/-- A leftward Taylor series cannot converge at a point below a lower bound
for absolute convergence of the original Mellin integral. -/
theorem mellinTail_left_taylor_not_summable (g : ℝ → ℝ) (a s u r σ : ℝ)
    (ha : 0 ≤ a) (hu : s < u) (hr : 0 ≤ r) (hleft : u - r < σ)
    (hg : Measurable g)
    (hi : Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a)))
    (hnonneg : ∀ t, a ≤ t → 0 ≤ g (Real.exp t))
    (hlower : ∀ v : ℝ, Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-v * t))
      (volume.restrict (Set.Ici a)) → σ ≤ v) :
    ¬ Summable (fun n : ℕ =>
      ((-1 : ℝ) ^ n * iteratedDeriv n (mellinTail g a) u) / (n.factorial : ℝ) * r ^ n) := by
  intro hsum
  exact not_le_of_gt hleft (hlower _ (mellinTail_left_taylor_integrable g a s u r _
    ha hu hr hg hi hnonneg hsum.hasSum).1)

#print axioms mellinTail_left_taylor_integrable
#print axioms mellinTail_left_taylor_not_summable

/-- A nonnegative Mellin tail has no real-analytic continuation through
its finite abscissa of absolute convergence. -/
theorem mellinTail_not_analyticAt_abscissa (g : ℝ → ℝ) (a σ : ℝ)
    (ha : 0 ≤ a) (hg : Measurable g)
    (hnonneg : ∀ t, a ≤ t → 0 ≤ g (Real.exp t))
    (hupper : ∀ s > σ, Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a)))
    (hlower : ∀ s : ℝ, Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a)) → σ ≤ s) :
    ¬ ∃ F : ℝ → ℝ, AnalyticAt ℝ F σ ∧ F =ᶠ[nhdsWithin σ (Set.Ioi σ)] mellinTail g a := by
  rintro ⟨F, ⟨p, R, hp⟩, hagree⟩
  obtain ⟨δ, hδ, hagree⟩ := Metric.eventually_nhds_iff.mp
    (eventually_nhdsWithin_iff.mp hagree)
  obtain ⟨B, _, hB, hBR⟩ := ENNReal.lt_iff_exists_real_btwn.mp hp.r_pos
  have hBpos : 0 < B := ENNReal.ofReal_pos.mp hB
  let ε := min δ B / 4
  have hε : 0 < ε := div_pos (lt_min hδ hBpos) (by norm_num)
  have hεδ : ε < δ := by
    have := min_le_left δ B
    dsimp [ε]
    linarith
  have hεB : 3 * ε < B := by
    have := min_le_right δ B
    dsimp [ε]
    linarith
  have hεR : ENNReal.ofReal (ε + 2 * ε) < R :=
    ((ENNReal.ofReal_lt_ofReal_iff hBpos).mpr (by linarith)).trans hBR
  have hshift : (‖ε‖₊ : ENNReal) < R := by
    change ‖ε‖ₑ < R
    rw [Real.enorm_eq_ofReal_abs, abs_of_pos hε]
    exact (ENNReal.ofReal_le_ofReal (by linarith : ε ≤ ε + 2 * ε)).trans_lt hεR
  have hleft : -(2 * ε) ∈ EMetric.ball (0 : ℝ) (R - ‖ε‖₊) := by
    rw [mem_emetric_ball_zero_iff, lt_tsub_iff_right]
    change ‖-(2 * ε)‖ₑ + ‖ε‖ₑ < R
    rw [Real.enorm_eq_ofReal_abs, Real.enorm_eq_ofReal_abs, abs_neg,
      abs_of_pos (by linarith : 0 < 2 * ε), abs_of_pos hε, add_comm,
      ← ENNReal.ofReal_add hε.le (by linarith)]
    exact hεR
  let u := σ + ε
  have hu : σ < u := by dsimp [u]; linarith
  have huball : u ∈ Metric.ball σ δ := by
    rw [Metric.mem_ball, Real.dist_eq]
    have heq : u - σ = ε := by dsimp [u]; ring
    simpa only [heq, abs_of_pos hε] using hεδ
  have huagree : F =ᶠ[nhds u] mellinTail g a := by
    filter_upwards [Metric.isOpen_ball.mem_nhds huball, Ioi_mem_nhds hu] with v hv hvσ
    exact hagree (Metric.mem_ball.mp hv) hvσ
  have hseries := hp.changeOrigin hshift
  have htaylor := hseries.hasFPowerSeriesAt.eq_formalMultilinearSeries
    hseries.analyticAt.hasFPowerSeriesAt
  have hsum := (hseries.hasSum hleft).summable
  rw [htaylor] at hsum
  refine mellinTail_left_taylor_not_summable g a (σ + ε / 2) u (2 * ε) σ
    ha (by dsimp [u]; linarith) (by linarith) (by dsimp [u]; linarith)
    hg (hupper _ (by linarith)) hnonneg hlower ?_
  convert hsum using 1
  ext n
  rw [FormalMultilinearSeries.ofScalars_apply_eq, smul_eq_mul, neg_pow (2 * ε) n]
  rw [show σ + ε = u from rfl, huagree.iteratedDeriv_eq n]
  simp only [div_eq_mul_inv]
  ac_rfl

/-- A complex-analytic continuation of the Mellin integral would give a
real-analytic continuation along the real axis. Landau's real obstruction
therefore excludes such a continuation at the abscissa. -/
theorem mellinTail_not_complex_analyticAt_abscissa (g : ℝ → ℝ) (a σ : ℝ)
    (ha : 0 ≤ a) (hg : Measurable g)
    (hnonneg : ∀ t, a ≤ t → 0 ≤ g (Real.exp t))
    (hupper : ∀ s > σ, Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a)))
    (hlower : ∀ s : ℝ, Integrable (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t))
      (volume.restrict (Set.Ici a)) → σ ≤ s) :
    ¬ ∃ F : ℂ → ℂ, AnalyticAt ℂ F (σ : ℂ) ∧
      (∀ᶠ v : ℝ in nhdsWithin σ (Set.Ioi σ), F (v : ℂ) =
        ∫ t in Set.Ici a, (g (Real.exp t) : ℂ) * Complex.exp (-(v : ℂ) * (t : ℂ))) := by
  rintro ⟨F, hF, hagree⟩
  apply mellinTail_not_analyticAt_abscissa g a σ ha hg hnonneg hupper hlower
  refine ⟨fun v : ℝ => (F (v : ℂ)).re, ?_, ?_⟩
  · have hreal : AnalyticAt ℝ F (σ : ℂ) := hF.restrictScalars
    have haxis : AnalyticAt ℝ (fun v : ℝ => F (v : ℂ)) σ :=
      hreal.comp (Complex.ofRealCLM.analyticAt σ)
    exact (Complex.reCLM.analyticAt (F (σ : ℂ))).comp
      (f := fun v : ℝ => F (v : ℂ)) haxis
  · filter_upwards [hagree] with v hv
    have hcast : (∫ t in Set.Ici a, (g (Real.exp t) : ℂ) *
        Complex.exp (-(v : ℂ) * (t : ℂ))) = (mellinTail g a v : ℂ) := by
      simp only [mellinTail, ← integral_complex_ofReal, Complex.ofReal_mul,
        Complex.ofReal_exp, Complex.ofReal_neg]
    change (F (v : ℂ)).re = mellinTail g a v
    rw [hv, hcast, Complex.ofReal_re]

#print axioms mellinTail_not_analyticAt_abscissa
#print axioms mellinTail_not_complex_analyticAt_abscissa
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter Set Asymptotics

/-- Separate the zero term from the partial sum used by Abel summation. -/
theorem chebyshevPsi_eq_sum_Icc (x : ℝ) :
    chebyshevPsi x = ∑ n ∈ Finset.Icc 1 ⌊x⌋₊, ArithmeticFunction.vonMangoldt n := by
  rw [chebyshevPsi, Nat.range_succ_eq_Icc_zero, ← Nat.Icc_insert_succ_left (Nat.zero_le _),
    Finset.sum_insert (by simp)]
  simp

/-- An elementary bound sufficient for absolute convergence to the right of one. -/
theorem chebyshevPsi_bounds (x : ℝ) (hx : 1 ≤ x) :
    0 ≤ chebyshevPsi x ∧ chebyshevPsi x ≤ x * Real.log x := by
  rw [chebyshevPsi_eq_sum_Icc]
  refine ⟨Finset.sum_nonneg (fun _ _ => ArithmeticFunction.vonMangoldt_nonneg), ?_⟩
  calc
    _ ≤ ∑ n ∈ Finset.Icc 1 ⌊x⌋₊, Real.log x := by
      apply Finset.sum_le_sum
      intro n hn
      have hn' := Finset.mem_Icc.mp hn
      exact ArithmeticFunction.vonMangoldt_le_log.trans (Real.log_le_log
        (Nat.cast_pos.mpr (Nat.zero_lt_one.trans_le hn'.1))
        ((Nat.cast_le.mpr hn'.2).trans (Nat.floor_le (zero_le_one.trans hx))))
    _ = (⌊x⌋₊ : ℝ) * Real.log x := by
      simp [Nat.card_Icc, nsmul_eq_mul]
    _ ≤ x * Real.log x :=
      mul_le_mul_of_nonneg_right (Nat.floor_le (zero_le_one.trans hx)) (Real.log_nonneg hx)

/-- The von Mangoldt L-series is the Mellin transform of the real Chebyshev
step function, multiplied by the complex parameter. -/
theorem chebyshevPsi_mellin_LSeries (s : ℂ) (hs : 1 < s.re) :
    LSeries (fun n => (ArithmeticFunction.vonMangoldt n : ℂ)) s =
      s * ∫ x in Ioi (1 : ℝ), (chebyshevPsi x : ℂ) * (x : ℂ) ^ (-(s + 1)) := by
  let ε := (s.re - 1) / 2
  have hε : 0 < ε := by dsimp [ε]; linarith
  have hgrowth : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, ArithmeticFunction.vonMangoldt k)
      =O[atTop] fun n => (n : ℝ) ^ (1 + ε) := by
    have hlog := (isLittleO_log_rpow_atTop hε).isBigO.natCast_atTop
    have hprod := (isBigO_refl (fun n : ℕ => (n : ℝ)) atTop).mul hlog
    have hbound : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, ArithmeticFunction.vonMangoldt k)
        =O[atTop] fun n => (n : ℝ) * Real.log n := by
      apply IsBigO.of_bound 1
      filter_upwards [eventually_ge_atTop (1 : ℕ)] with n hn
      have hn' : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      obtain ⟨h0, hb⟩ := chebyshevPsi_bounds (n : ℝ) hn'
      rw [chebyshevPsi_eq_sum_Icc, Nat.floor_natCast] at h0 hb
      rw [one_mul, Real.norm_of_nonneg h0, Real.norm_of_nonneg
        (mul_nonneg (Nat.cast_nonneg _) (Real.log_nonneg hn'))]
      exact hb
    refine (hbound.trans hprod).congr' EventuallyEq.rfl ?_
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
    rw [Real.rpow_add (Nat.cast_pos.mpr hn), Real.rpow_one]
  have h := LSeries_eq_mul_integral_of_nonneg ArithmeticFunction.vonMangoldt
    (show 0 ≤ 1 + ε by linarith) (show 1 + ε < s.re by dsimp [ε]; linarith)
    hgrowth (fun _ => ArithmeticFunction.vonMangoldt_nonneg)
  simpa only [chebyshevPsi_eq_sum_Icc, Complex.ofReal_sum] using h

/-- The logarithmic substitution for Mellin integrals on the full ray. -/
theorem mellin_integral_comp_exp (g : ℝ → ℝ) (s : ℂ) :
    (∫ x in Ioi (1 : ℝ), (g x : ℂ) * (x : ℂ) ^ (-(s + 1))) =
      ∫ t in Ici (0 : ℝ), (g (Real.exp t) : ℂ) * Complex.exp (-s * (t : ℂ)) := by
  have himage : Real.exp '' Ioi (0 : ℝ) = Ioi (1 : ℝ) := by
    ext x
    constructor
    · rintro ⟨t, ht, rfl⟩
      exact Real.one_lt_exp_iff.mpr ht
    · intro hx
      have hx' : 0 < x := zero_lt_one.trans hx
      exact ⟨Real.log x, Real.log_pos hx, Real.exp_log hx'⟩
  rw [← himage, integral_image_eq_integral_abs_deriv_smul measurableSet_Ioi
    (fun t _ => (Real.hasDerivAt_exp t).hasDerivWithinAt) Real.exp_injective.injOn,
    integral_Ici_eq_integral_Ioi]
  apply setIntegral_congr_fun measurableSet_Ioi
  intro t _
  change |Real.exp t| • ((g (Real.exp t) : ℂ) * (Real.exp t : ℂ) ^ (-(s + 1))) =
    (g (Real.exp t) : ℂ) * Complex.exp (-s * (t : ℂ))
  rw [abs_of_pos (Real.exp_pos _), Complex.real_smul, Complex.cpow_def_of_ne_zero
    (Complex.ofReal_ne_zero.mpr (Real.exp_pos t).ne'),
    ← Complex.ofReal_log (Real.exp_pos t).le, Real.log_exp, Complex.ofReal_exp,
    mul_left_comm, ← Complex.exp_add]
  congr 2
  ring

/-- In logarithmic coordinates the Chebyshev Mellin integral is the
negative logarithmic derivative of zeta divided by the parameter. -/
theorem mellin_chebyshevPsi_log (s : ℂ) (hs : 1 < s.re) :
    (∫ t in Ici (0 : ℝ), (chebyshevPsi (Real.exp t) : ℂ) * Complex.exp (-s * (t : ℂ))) =
      (- deriv riemannZeta s / riemannZeta s) / s := by
  have hn : s ≠ 0 := Complex.ne_zero_of_re_pos (zero_lt_one.trans hs)
  have h := chebyshevPsi_mellin_LSeries s hs
  rw [ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div hs, mellin_integral_comp_exp] at h
  exact ((div_eq_iff hn).mpr (h.trans (mul_comm _ _))).symm

/-- The logarithmic-coordinate Chebyshev Mellin integral converges absolutely
throughout the half-plane `1 < s.re`. -/
theorem mellin_chebyshevPsi_log_integrable (s : ℂ) (hs : 1 < s.re) :
    IntegrableOn (fun t : ℝ => (chebyshevPsi (Real.exp t) : ℂ) *
      Complex.exp (-s * (t : ℂ))) (Ici 0) := by
  let ε := (s.re - 1) / 2
  have hε : 0 < ε := by dsimp [ε]; linarith
  have hmajorant : IntegrableOn (fun t : ℝ => Real.exp ((1 - s.re + ε) * t) / ε) (Ici 0) :=
    (integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_Ioi (a := 1 - s.re + ε) (by dsimp [ε]; linarith) 0)).div_const ε
  have hpsi : Measurable chebyshevPsi :=
    (measurable_of_countable (f := fun n : ℕ =>
      ∑ k ∈ Finset.range (n + 1), ArithmeticFunction.vonMangoldt k)).comp measurable_id.nat_floor
  apply Integrable.mono hmajorant (((Complex.continuous_ofReal.measurable.comp
    (hpsi.comp Real.continuous_exp.measurable)).mul (by fun_prop)).aestronglyMeasurable)
  filter_upwards [ae_restrict_mem measurableSet_Ici] with t ht
  obtain ⟨h0, hb⟩ := chebyshevPsi_bounds (Real.exp t) (Real.one_le_exp_iff.mpr ht)
  have ht' : t ≤ Real.exp (ε * t) / ε := (le_div_iff₀ hε).mpr (by
    have hexp := Real.add_one_le_exp (ε * t)
    linarith)
  change ‖(chebyshevPsi (Real.exp t) : ℂ) * Complex.exp (-s * (t : ℂ))‖ ≤
    ‖Real.exp ((1 - s.re + ε) * t) / ε‖
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg h0, mellin_complex_kernel_norm,
    Real.norm_of_nonneg (div_nonneg (Real.exp_pos _).le hε.le)]
  calc
    _ ≤ (Real.exp t * t) * Real.exp (-s.re * t) := by
      rw [Real.log_exp] at hb
      exact mul_le_mul_of_nonneg_right hb (Real.exp_pos _).le
    _ = t * Real.exp ((1 - s.re) * t) := by
      rw [mul_comm (Real.exp t) t, mul_assoc, ← Real.exp_add]
      congr 2
      ring
    _ ≤ (Real.exp (ε * t) / ε) * Real.exp ((1 - s.re) * t) :=
      mul_le_mul_of_nonneg_right ht' (Real.exp_pos _).le
    _ = Real.exp ((1 - s.re + ε) * t) / ε := by
      rw [div_mul_eq_mul_div, ← Real.exp_add]
      congr 2
      ring

/-- The exponential kernel's half-line Bochner integral, with absolute
convergence supplied by the exponential bound. -/
theorem mellin_complex_integral_Ici (s : ℂ) (a : ℝ) (hs : 0 < s.re) :
    (∫ t in Ici a, Complex.exp (-s * (t : ℂ))) = Complex.exp (-s * (a : ℂ)) / s := by
  rw [integral_Ici_eq_integral_Ioi]
  simpa only [neg_div_neg_eq] using
    integral_exp_mul_complex_Ioi (a := -s) (by simpa only [Complex.neg_re, neg_lt_zero] using hs) a

/-- The full-ray Mellin transform of the adjusted q = 1 prime error
converges absolutely and has the v16 formula on the initial half-plane. -/
theorem adjustedPrimeError_mellin (C θ : ℝ) (s : ℂ) (hθ : θ ≤ 1) (hs : 1 < s.re) :
    IntegrableOn (fun t : ℝ => ((C * (Real.exp t) ^ θ - primeError (Real.exp t) : ℝ) : ℂ) *
        Complex.exp (-s * (t : ℂ))) (Ici 0) ∧
    (∫ t in Ici (0 : ℝ), ((C * (Real.exp t) ^ θ - primeError (Real.exp t) : ℝ) : ℂ) *
        Complex.exp (-s * (t : ℂ))) =
      (C : ℂ) / (s - (θ : ℂ)) - 1 / (s - 1) + (-deriv riemannZeta s / riemannZeta s) / s := by
  have hkernel (z : ℂ) (hz : 0 < z.re) :
      IntegrableOn (fun t : ℝ => Complex.exp (-z * (t : ℂ))) (Ici 0) :=
    integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_complex_Ioi (a := -z) (by simpa only [Complex.neg_re, neg_lt_zero] using hz) 0)
  have hθpos : 0 < (s - (θ : ℂ)).re := by
    simp only [Complex.sub_re, Complex.ofReal_re]
    linarith
  have h1pos : 0 < (s - 1).re := by
    simp only [Complex.sub_re, Complex.one_re]
    linarith
  have hC := (hkernel (s - (θ : ℂ)) hθpos).const_mul (C : ℂ)
  have h1 := hkernel (s - 1) h1pos
  have hψ := mellin_chebyshevPsi_log_integrable s hs
  have hshift (r t : ℝ) : (Real.exp (t * r) : ℂ) * Complex.exp (-s * (t : ℂ)) =
      Complex.exp (-(s - (r : ℂ)) * (t : ℂ)) := by
    rw [Complex.ofReal_exp, Complex.ofReal_mul, ← Complex.exp_add]
    congr 1
    ring
  have heq (t : ℝ) : ((C * (Real.exp t) ^ θ - primeError (Real.exp t) : ℝ) : ℂ) *
      Complex.exp (-s * (t : ℂ)) =
      (C : ℂ) * Complex.exp (-(s - (θ : ℂ)) * (t : ℂ)) -
        Complex.exp (-(s - 1) * (t : ℂ)) +
        (chebyshevPsi (Real.exp t) : ℂ) * Complex.exp (-s * (t : ℂ)) := by
    have hlinear := hshift 1 t
    simp only [mul_one, Complex.ofReal_one] at hlinear
    simp only [primeError, Complex.ofReal_sub, Complex.ofReal_mul, ← Real.exp_mul,
      sub_mul, mul_assoc, hshift, hlinear]
    abel
  simp_rw [heq]
  refine ⟨(hC.sub h1).add hψ, ?_⟩
  have hadd := integral_add (hC.sub h1) hψ
  have hsub := integral_sub hC h1
  simp only [Pi.sub_apply] at hadd hsub
  rw [hadd, hsub, integral_const_mul,
    mellin_complex_integral_Ici _ _ hθpos, mellin_complex_integral_Ici _ _ h1pos,
    mellin_chebyshevPsi_log s hs]
  simp [div_eq_mul_inv]

#print axioms chebyshevPsi_eq_sum_Icc
#print axioms chebyshevPsi_bounds
#print axioms chebyshevPsi_mellin_LSeries
#print axioms mellin_integral_comp_exp
#print axioms mellin_chebyshevPsi_log
#print axioms mellin_chebyshevPsi_log_integrable
#print axioms mellin_complex_integral_Ici
#print axioms adjustedPrimeError_mellin
end RiemannResearch

namespace RiemannResearch
open Filter Set
open scoped Topology

/-- The entire factor of zeta after removing its simple pole at one. -/
noncomputable def regularizedZeta : ℂ → ℂ := by
  classical
  exact Function.update (fun z => (z - 1) * riemannZeta z) 1 1

@[simp]
theorem regularizedZeta_one : regularizedZeta 1 = 1 := by
  simp [regularizedZeta]

theorem regularizedZeta_eventuallyEq (z : ℂ) (hz : z ≠ 1) :
    regularizedZeta =ᶠ[𝓝 z] fun w => (w - 1) * riemannZeta w := by
  filter_upwards [eventually_ne_nhds hz] with w hw
  exact Function.update_of_ne hw _ _

theorem regularizedZeta_analyticAt (z : ℂ) : AnalyticAt ℂ regularizedZeta z := by
  have hd (w : ℂ) (hw : w ≠ 1) : DifferentiableAt ℂ regularizedZeta w :=
    ((differentiableAt_id.sub_const (1 : ℂ)).mul
      (differentiableAt_riemannZeta hw)).congr_of_eventuallyEq (regularizedZeta_eventuallyEq w hw)
  by_cases hz : z = 1
  · subst z
    apply Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt
    · filter_upwards [self_mem_nhdsWithin] with w hw
      exact hd w hw
    · simpa only [regularizedZeta, continuousAt_update_same] using riemannZeta_residue_one
  · apply DifferentiableOn.analyticAt _ (isOpen_compl_singleton.mem_nhds
      (show z ∈ ({1}ᶜ : Set ℂ) from hz))
    exact fun w hw => (hd w hw).differentiableWithinAt

/-- Off the pole and the zeros, the regularized logarithmic derivative
agrees with the original pair of Mellin terms. -/
theorem regularizedZeta_mellin_eq (z : ℂ) (hz0 : z ≠ 0) (hz1 : z ≠ 1)
    (hζ : riemannZeta z ≠ 0) :
    -(1 + deriv regularizedZeta z / regularizedZeta z) / z =
      -1 / (z - 1) + (-deriv riemannZeta z / riemannZeta z) / z := by
  have heq := regularizedZeta_eventuallyEq z hz1
  have hsub : HasDerivAt (fun w : ℂ => w - 1) 1 z := (hasDerivAt_id z).sub_const 1
  have hprod := hsub.mul (differentiableAt_riemannZeta hz1).hasDerivAt
  have hderiv : deriv regularizedZeta z = riemannZeta z + (z - 1) * deriv riemannZeta z := by
    rw [heq.deriv_eq, hprod.deriv, one_mul]
  have hdiff : z - 1 ≠ 0 := sub_ne_zero.mpr hz1
  rw [hderiv, heq.eq_of_nhds]
  field_simp
  ring

/-- The two singular terms in the Mellin formula combine to a holomorphic
function at one. The equality specifies its values off the center. -/
theorem riemannZeta_mellin_pole_cancel_one :
    ∃ F : ℂ → ℂ, AnalyticAt ℂ F 1 ∧
      F =ᶠ[𝓝[≠] (1 : ℂ)] fun s =>
        -1 / (s - 1) + (-deriv riemannZeta s / riemannZeta s) / s := by
  have hU := regularizedZeta_analyticAt 1
  have hU1 : regularizedZeta 1 ≠ 0 := by simp
  have hF : AnalyticAt ℂ (fun s => -(1 + deriv regularizedZeta s / regularizedZeta s) / s) 1 :=
    ((analyticAt_const.add (hU.deriv.div hU hU1)).neg).div analyticAt_id one_ne_zero
  refine ⟨_, hF, ?_⟩
  filter_upwards [self_mem_nhdsWithin, (hU.continuousAt.eventually_ne hU1).filter_mono
    nhdsWithin_le_nhds, eventually_ne_nhdsWithin (one_ne_zero : (1 : ℂ) ≠ 0)] with s hs hUs hs0
  have hζ : riemannZeta s ≠ 0 := by
    intro hz
    exact hUs (by rw [(regularizedZeta_eventuallyEq s hs).eq_of_nhds, hz, mul_zero])
  exact regularizedZeta_mellin_eq s hs0 hs hζ

/-- The adjusted prime-error Mellin formula admits a holomorphic
representative at one when the exponent is strictly below one. -/
theorem adjustedPrimeError_mellin_removable_one (C θ : ℝ) (hθ : θ < 1) :
    ∃ F : ℂ → ℂ, AnalyticAt ℂ F 1 ∧
      F =ᶠ[𝓝[≠] (1 : ℂ)] fun s =>
        (C : ℂ) / (s - (θ : ℂ)) - 1 / (s - 1) + (-deriv riemannZeta s / riemannZeta s) / s := by
  obtain ⟨G, hG, hG_eq⟩ := riemannZeta_mellin_pole_cancel_one
  have hθc : (1 : ℂ) ≠ (θ : ℂ) := by
    intro h
    exact hθ.ne' (by simpa only [Complex.one_re, Complex.ofReal_re] using congrArg Complex.re h)
  refine ⟨fun s => (C : ℂ) / (s - (θ : ℂ)) + G s, ?_, ?_⟩
  · exact (analyticAt_const.div (analyticAt_id.sub analyticAt_const) (sub_ne_zero.mpr hθc)).add hG
  · filter_upwards [hG_eq] with s hs
    rw [hs]
    ring

/-- The Riemann zeta function is analytic away from its pole. -/
theorem riemannZeta_analyticAt_of_ne_one {z : ℂ} (hz : z ≠ 1) : AnalyticAt ℂ riemannZeta z := by
  apply DifferentiableOn.analyticAt _ (isOpen_compl_singleton.mem_nhds
    (show z ∈ ({1}ᶜ : Set ℂ) from hz))
  exact fun w hw => (differentiableAt_riemannZeta hw).differentiableWithinAt

/-- The multiplicity used for a zero of zeta in a contour sum. -/
noncomputable def riemannZetaZeroOrder (ρ : ℂ) : ℕ :=
  if h : ρ ≠ 1 then (riemannZeta_analyticAt_of_ne_one h).order.toNat else 0

/-- Locally at a zero, the negative logarithmic derivative is a simple
pole with residue equal to minus the vanishing order. -/
theorem neg_logDeriv_riemannZeta_at_zero (ρ : ℂ) (hρ : riemannZeta ρ = 0) (hρ1 : ρ ≠ 1) :
    0 < riemannZetaZeroOrder ρ ∧
      ∃ H : ℂ → ℂ, AnalyticAt ℂ H ρ ∧
        ∀ᶠ s in 𝓝[≠] ρ, -deriv riemannZeta s / riemannZeta s =
          -(riemannZetaZeroOrder ρ : ℂ) / (s - ρ) + H s := by
  have hζa : AnalyticOnNhd ℂ riemannZeta ({1}ᶜ : Set ℂ) :=
    fun _ hz => riemannZeta_analyticAt_of_ne_one hz
  have hζloc : ¬ riemannZeta =ᶠ[𝓝 ρ] (0 : ℂ → ℂ) := by
    intro hzero
    have hc : IsPreconnected ({1}ᶜ : Set ℂ) :=
      (isConnected_compl_singleton_of_one_lt_rank (by simp) (1 : ℂ)).isPreconnected
    have hz2 := hζa.eqOn_zero_of_preconnected_of_eventuallyEq_zero hc hρ1 hzero
      (show (2 : ℂ) ∈ ({1}ᶜ : Set ℂ) by norm_num)
    exact riemannZeta_ne_zero_of_one_le_re (by norm_num : 1 ≤ (2 : ℂ).re) hz2
  let hAnalytic := riemannZeta_analyticAt_of_ne_one hρ1
  obtain ⟨m, G, hG, hG0, heq⟩ := hAnalytic.exists_eventuallyEq_pow_smul_nonzero_iff.mpr hζloc
  have horder : riemannZetaZeroOrder ρ = m := by
    have h := hAnalytic.order_eq_nat_iff.mpr ⟨G, hG, hG0, heq⟩
    simp only [riemannZetaZeroOrder, dif_pos hρ1]
    change hAnalytic.order.toNat = m
    rw [h]
    rfl
  change riemannZeta =ᶠ[𝓝 ρ] (fun z => (z - ρ) ^ m • G z) at heq
  rw [horder]
  have hm : m ≠ 0 := by
    intro hm
    have h := heq.eq_of_nhds
    simp [hρ, hm] at h
    exact hG0 h.symm
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm
  refine ⟨Nat.succ_pos k, fun s => -(deriv G s / G s), (hG.deriv.div hG hG0).neg, ?_⟩
  simp only [smul_eq_mul] at heq
  filter_upwards [self_mem_nhdsWithin, heq.eventuallyEq_nhds.filter_mono nhdsWithin_le_nhds,
    (hG.continuousAt.eventually_ne hG0).filter_mono nhdsWithin_le_nhds,
    hG.eventually_analyticAt.filter_mono nhdsWithin_le_nhds] with s hs hseq hGs hGa
  have hdiff : s - ρ ≠ 0 := sub_ne_zero.mpr hs
  have hsub : HasDerivAt (fun z : ℂ => z - ρ) 1 s := (hasDerivAt_id s).sub_const ρ
  have hprod := (hsub.pow (k + 1)).mul hGa.differentiableAt.hasDerivAt
  rw [hseq.deriv_eq, hprod.deriv, hseq.eq_of_nhds]
  simp only [Nat.add_sub_cancel, mul_one, pow_succ]
  field_simp
  ring

/-- At a zeta zero away from the other denominators, the Mellin expression
is a simple pole plus an analytic function. Its residue is minus the
positive multiplicity of the zero divided by the zero's location. -/
theorem adjustedPrimeError_mellin_at_zeta_zero (C θ : ℝ) (ρ : ℂ)
    (hρ : riemannZeta ρ = 0) (hρ0 : ρ ≠ 0) (hρ1 : ρ ≠ 1) (hρθ : ρ ≠ (θ : ℂ)) :
    ∃ (m : ℕ) (H : ℂ → ℂ), 0 < m ∧ AnalyticAt ℂ H ρ ∧
      (∀ᶠ s in 𝓝[≠] ρ, (C : ℂ) / (s - (θ : ℂ)) - 1 / (s - 1) +
        (-deriv riemannZeta s / riemannZeta s) / s =
          (-(m : ℂ) / ρ) / (s - ρ) + H s) := by
  obtain ⟨hm, H, hH, hlog⟩ := neg_logDeriv_riemannZeta_at_zero ρ hρ hρ1
  let m : ℕ := riemannZetaZeroOrder ρ
  let G (s : ℂ) := (C : ℂ) / (s - (θ : ℂ)) - 1 / (s - 1) + H s / s + (m : ℂ) / (s * ρ)
  have hG : AnalyticAt ℂ G ρ := by
    exact (((analyticAt_const.div (analyticAt_id.sub analyticAt_const) (sub_ne_zero.mpr hρθ)).sub
      (analyticAt_const.div (analyticAt_id.sub analyticAt_const) (sub_ne_zero.mpr hρ1))).add
      (hH.div analyticAt_id hρ0)).add
      (analyticAt_const.div (analyticAt_id.mul analyticAt_const) (mul_ne_zero hρ0 hρ0))
  refine ⟨m, G, hm, hG, ?_⟩
  filter_upwards [hlog, self_mem_nhdsWithin, eventually_ne_nhdsWithin hρ0] with s hs hne hs0
  rw [hs]
  dsimp only [G, m]
  field_simp [sub_ne_zero.mpr hne, hs0, hρ0]
  ring

#print axioms riemannZeta_mellin_pole_cancel_one
#print axioms adjustedPrimeError_mellin_removable_one
#print axioms riemannZeta_analyticAt_of_ne_one
#print axioms neg_logDeriv_riemannZeta_at_zero
#print axioms adjustedPrimeError_mellin_at_zeta_zero
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter Set

/-- The complex Mellin transform in logarithmic coordinates on a specified set. -/
noncomputable def complexMellinOn (g : ℝ → ℝ) (S : Set ℝ) (z : ℂ) : ℂ :=
  ∫ t in S, (g (Real.exp t) : ℂ) * Complex.exp (-z * (t : ℂ))

/-- The absolute convergence test for a complex kernel only involves the real part. -/
theorem complexMellinOn_integrable_iff (g : ℝ → ℝ) (S : Set ℝ) (z : ℂ)
    (hg : Measurable g) :
    IntegrableOn (fun t : ℝ => (g (Real.exp t) : ℂ) * Complex.exp (-z * (t : ℂ))) S ↔
      IntegrableOn (fun t : ℝ => g (Real.exp t) * Real.exp (-z.re * t)) S := by
  have hmeas := hg.comp Real.continuous_exp.measurable
  have hc : Measurable (fun t : ℝ => (g (Real.exp t) : ℂ) * Complex.exp (-z * (t : ℂ))) :=
    (Complex.continuous_ofReal.measurable.comp hmeas).mul (by fun_prop)
  have hr : Measurable (fun t : ℝ => g (Real.exp t) * Real.exp (-z.re * t)) :=
    hmeas.mul (by fun_prop)
  change Integrable _ (volume.restrict S) ↔ Integrable _ (volume.restrict S)
  rw [← integrable_norm_iff hc.aestronglyMeasurable, ← integrable_norm_iff hr.aestronglyMeasurable]
  simp only [norm_mul, Complex.norm_real, mellin_complex_kernel_norm,
    Real.norm_of_nonneg (Real.exp_pos _).le, Real.norm_eq_abs]

/-- Integrability of the zeroth and first moments at a real parameter
gives holomorphy to its right on a nonnegative domain of integration. -/
theorem complexMellinOn_analyticOnNhd (g : ℝ → ℝ) (S : Set ℝ) (v : ℝ)
    (hS : MeasurableSet S) (hS0 : S ⊆ Ici 0) (hg : Measurable g)
    (h0 : IntegrableOn (fun t : ℝ => g (Real.exp t) * Real.exp (-v * t)) S)
    (h1 : IntegrableOn (fun t : ℝ => g (Real.exp t) * Real.exp (-v * t) * t) S) :
    AnalyticOnNhd ℂ (complexMellinOn g S) {z : ℂ | v < z.re} := by
  apply DifferentiableOn.analyticOnNhd _ (isOpen_lt continuous_const Complex.continuous_re)
  intro z hz
  change v < z.re at hz
  let μ := volume.restrict S
  let F (w : ℂ) (t : ℝ) := (g (Real.exp t) : ℂ) * Complex.exp (-w * (t : ℂ))
  let D (w : ℂ) (t : ℝ) := F w t * (-(t : ℂ))
  have hFmeas (w : ℂ) : Measurable (F w) :=
    (Complex.continuous_ofReal.measurable.comp (hg.comp Real.continuous_exp.measurable)).mul
      (by fun_prop)
  have hDom (t : ℝ) (ht : t ∈ S) (w : ℂ) (hw : v ≤ w.re) :
      ‖F w t‖ ≤ ‖g (Real.exp t) * Real.exp (-v * t)‖ := by
    simp only [F, norm_mul, Complex.norm_real, mellin_complex_kernel_norm,
      Real.norm_of_nonneg (Real.exp_pos _).le]
    exact mul_le_mul_of_nonneg_left (mellin_kernel_le t v w.re (hS0 ht) hw) (norm_nonneg _)
  have hFi : Integrable (F z) μ := by
    apply Integrable.mono h0 (hFmeas z).aestronglyMeasurable
    filter_upwards [ae_restrict_mem hS] with t ht
    exact hDom t ht z hz.le
  have hDm : AEStronglyMeasurable (D z) μ :=
    ((hFmeas z).mul (Complex.continuous_ofReal.neg.measurable)).aestronglyMeasurable
  have hBd : ∀ᵐ t ∂μ, ∀ w ∈ Metric.ball z (z.re - v),
      ‖D w t‖ ≤ ‖g (Real.exp t) * Real.exp (-v * t) * t‖ := by
    filter_upwards [ae_restrict_mem hS] with t ht w hw
    have hdist : ‖w - z‖ < z.re - v := by simpa [Metric.mem_ball, dist_eq_norm] using hw
    have hre : -(z.re - v) < (w - z).re :=
      neg_lt_of_abs_lt ((Complex.abs_re_le_norm _).trans_lt hdist)
    rw [Complex.sub_re] at hre
    dsimp only [D]
    rw [norm_mul (F w t), norm_neg, Complex.norm_real,
      norm_mul (g (Real.exp t) * Real.exp (-v * t)) t]
    exact mul_le_mul_of_nonneg_right (hDom t ht w (by linarith)) (norm_nonneg t)
  have hdiff (t : ℝ) (w : ℂ) : HasDerivAt (fun u => F u t) (D w t) w := by
    have h := (((hasDerivAt_id w).neg.mul_const (t : ℂ)).cexp.const_mul
      (g (Real.exp t) : ℂ))
    simpa only [F, D, id_eq, neg_one_mul, mul_assoc] using h
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (sub_pos.mpr hz)
    (Eventually.of_forall fun w => (hFmeas w).aestronglyMeasurable) hFi hDm hBd h1.norm
    (Eventually.of_forall fun t w _ => hdiff t w)).2.differentiableAt.differentiableWithinAt

/-- On a compact initial segment, every exponential moment is integrable
once a single exponential weight is integrable. -/
theorem mellin_prefix_moment_integrable (g : ℝ → ℝ) (a r v : ℝ) (k : ℕ)
    (hi : IntegrableOn (fun t : ℝ => g (Real.exp t) * Real.exp (-r * t)) (Ico 0 a)) :
    IntegrableOn (fun t : ℝ => g (Real.exp t) * Real.exp (-v * t) * t ^ k) (Ico 0 a) := by
  let w : ℝ → ℝ := fun t => Real.exp ((r - v) * t) * t ^ k
  have hw : Continuous w := by dsimp [w]; fun_prop
  obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hw.continuousOn (s := Icc 0 a)
  have hbound : ∀ᵐ t ∂volume.restrict (Ico (0 : ℝ) a), ‖w t‖ ≤ M := by
    filter_upwards [ae_restrict_mem measurableSet_Ico] with t ht
    exact hM t (Ico_subset_Icc_self ht)
  apply (hi.bdd_mul' hw.measurable.aestronglyMeasurable hbound).congr
  apply Eventually.of_forall
  intro t
  dsimp [w]
  calc
    _ = g (Real.exp t) * (Real.exp ((r - v) * t) * Real.exp (-r * t)) * t ^ k := by ring
    _ = _ := by
      rw [← Real.exp_add]
      congr 3
      ring

/-- The finite prefix of the logarithmic-coordinate Mellin transform is entire. -/
theorem complexMellinOn_prefix_entire (g : ℝ → ℝ) (a r : ℝ) (hg : Measurable g)
    (hi : IntegrableOn (fun t : ℝ => g (Real.exp t) * Real.exp (-r * t)) (Ico 0 a)) :
    ∀ z : ℂ, AnalyticAt ℂ (complexMellinOn g (Ico 0 a)) z := by
  intro z
  apply complexMellinOn_analyticOnNhd g (Ico 0 a) (z.re - 1) measurableSet_Ico
    (fun _ ht => ht.1) hg
  · simpa using mellin_prefix_moment_integrable g a r (z.re - 1) 0 hi
  · simpa using mellin_prefix_moment_integrable g a r (z.re - 1) 1 hi
  · show z.re - 1 < z.re
    linarith

/-- The complex tail is holomorphic strictly to the right of every
absolutely convergent real parameter. -/
theorem complexMellinOn_tail_analyticOnNhd (g : ℝ → ℝ) (a s : ℝ) (ha : 0 ≤ a) (hg : Measurable g)
    (hi : IntegrableOn (fun t : ℝ => g (Real.exp t) * Real.exp (-s * t)) (Ici a)) :
    AnalyticOnNhd ℂ (complexMellinOn g (Ici a)) {z : ℂ | s < z.re} := by
  intro z hz
  change s < z.re at hz
  let v := (s + z.re) / 2
  have hsv : s < v := by dsimp [v]; linarith
  have hvz : v < z.re := by dsimp [v]; linarith
  apply complexMellinOn_analyticOnNhd g (Ici a) v measurableSet_Ici (fun _ ht => ha.trans ht) hg
  · exact mellin_integrable_right g a s v ha hsv.le hg hi
  · simpa using mellin_moments_inside g a s v 1 ha hsv hg hi
  · exact hvz

/-- The adjustment to the prime error used in the one-sided criterion. -/
noncomputable def adjustedPrimeError (C θ x : ℝ) : ℝ := C * x ^ θ - primeError x

theorem measurable_adjustedPrimeError (C θ : ℝ) : Measurable (adjustedPrimeError C θ) := by
  have hpsi : Measurable chebyshevPsi :=
    (measurable_of_countable (f := fun n : ℕ =>
      ∑ k ∈ Finset.range (n + 1), ArithmeticFunction.vonMangoldt k)).comp measurable_id.nat_floor
  exact (measurable_id.pow_const θ |>.const_mul C).sub (measurable_id.sub hpsi)

/-- A one-sided prime-error bound supplies a nonnegative tail and an
entire prefix whose transforms add to the explicit formula on the
initial half-plane. The tail converges absolutely there. -/
theorem adjustedPrimeError_mellin_tail_split (θ : ℝ) (hθ : θ ≤ 1) (h : OneSidedBound θ) :
    ∃ C a : ℝ, 0 ≤ a ∧
      (∀ t ≥ a, 0 ≤ adjustedPrimeError C θ (Real.exp t)) ∧
      (∀ z : ℂ, AnalyticAt ℂ (complexMellinOn (adjustedPrimeError C θ) (Ico 0 a)) z) ∧
      ∀ z : ℂ, 1 < z.re →
        IntegrableOn (fun t : ℝ => adjustedPrimeError C θ (Real.exp t) *
          Real.exp (-z.re * t)) (Ici a) ∧
        complexMellinOn (adjustedPrimeError C θ) (Ico 0 a) z +
          complexMellinOn (adjustedPrimeError C θ) (Ici a) z =
            (C : ℂ) / (z - (θ : ℂ)) - 1 / (z - 1) +
              (-deriv riemannZeta z / riemannZeta z) / z := by
  obtain ⟨C, x₀, _, hx₀, hbound⟩ := h
  let a := Real.log x₀
  have ha : 0 ≤ a := Real.log_nonneg hx₀
  let g := adjustedPrimeError C θ
  have hg : Measurable g := measurable_adjustedPrimeError C θ
  have h0a : Ico (0 : ℝ) a ⊆ Ici 0 := fun _ ht => ht.1
  have haa : Ici a ⊆ Ici 0 := Ici_subset_Ici.mpr ha
  have hi := (complexMellinOn_integrable_iff g (Ici 0) (2 : ℂ) hg).mp
    (adjustedPrimeError_mellin C θ 2 hθ (by norm_num)).1
  refine ⟨C, a, ha, ?_, complexMellinOn_prefix_entire g a _ hg (hi.mono_set h0a), ?_⟩
  · intro t ht
    have htx : x₀ ≤ Real.exp t := (Real.exp_log (zero_lt_one.trans_le hx₀)).symm.le.trans
      (Real.exp_le_exp.mpr ht)
    exact sub_nonneg.mpr (hbound _ htx)
  · intro z hz
    have hfull := adjustedPrimeError_mellin C θ z hθ hz
    have htail := hfull.1.mono_set haa
    have hprefix := hfull.1.mono_set h0a
    refine ⟨(complexMellinOn_integrable_iff g (Ici a) z hg).mp htail, ?_⟩
    have hd : Disjoint (Ico (0 : ℝ) a) (Ici a) :=
      Set.disjoint_left.mpr fun _ ht₁ ht₂ => not_lt_of_ge ht₂ ht₁.2
    unfold complexMellinOn adjustedPrimeError
    rw [← setIntegral_union hd measurableSet_Ici hprefix htail, Ico_union_Ici_eq_Ici ha]
    exact hfull.2

#print axioms complexMellinOn_integrable_iff
#print axioms complexMellinOn_analyticOnNhd
#print axioms mellin_prefix_moment_integrable
#print axioms complexMellinOn_prefix_entire
#print axioms complexMellinOn_tail_analyticOnNhd
#print axioms measurable_adjustedPrimeError
#print axioms adjustedPrimeError_mellin_tail_split
end RiemannResearch

namespace RiemannResearch
open Filter Set
open scoped Topology

/-- Clearing the denominators lets the Mellin identity propagate across
the whole convergence half-plane, including at the zeros of the factors. -/
theorem adjustedPrimeError_mellin_cleared_identity (C θ σ : ℝ) (hθ : θ ≤ 1) (hσ : σ ≤ 1)
    (F : ℂ → ℂ) (hF : AnalyticOnNhd ℂ F {z : ℂ | σ < z.re})
    (hinit : ∀ z : ℂ, 1 < z.re →
      F z = (C : ℂ) / (z - (θ : ℂ)) - 1 / (z - 1) +
        (-deriv riemannZeta z / riemannZeta z) / z) :
    EqOn (fun z => z * (z - (θ : ℂ)) * regularizedZeta z * F z)
      (fun z => (C : ℂ) * z * regularizedZeta z -
        (z - (θ : ℂ)) * (regularizedZeta z + deriv regularizedZeta z))
      {z : ℂ | σ < z.re} := by
  apply AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (𝕜 := ℂ) (z₀ := (2 : ℂ))
  · intro z hz
    exact (((analyticAt_id.mul (analyticAt_id.sub analyticAt_const)).mul
      (regularizedZeta_analyticAt z)).mul (hF z hz))
  · intro z _
    exact ((analyticAt_const.mul analyticAt_id).mul (regularizedZeta_analyticAt z)).sub
      ((analyticAt_id.sub analyticAt_const).mul
        ((regularizedZeta_analyticAt z).add (regularizedZeta_analyticAt z).deriv))
  · exact (convex_halfSpace_re_gt σ).isPreconnected
  · change σ < (2 : ℂ).re
    exact hσ.trans_lt (by norm_num)
  · have hopen : {z : ℂ | 1 < z.re} ∈ 𝓝 (2 : ℂ) :=
      (isOpen_lt continuous_const Complex.continuous_re).mem_nhds (by norm_num)
    filter_upwards [hopen] with z hz
    change 1 < z.re at hz
    have hz0 : z ≠ 0 := Complex.ne_zero_of_re_pos (zero_lt_one.trans hz)
    have hz1 : z ≠ 1 := by
      intro h
      simp [h] at hz
    have hzθ : z - (θ : ℂ) ≠ 0 := sub_ne_zero.mpr (by
      intro h
      exact (not_lt_of_ge hθ) (by simpa [h] using hz))
    have hζ := riemannZeta_ne_zero_of_one_le_re hz.le
    have hU : regularizedZeta z ≠ 0 := by
      rw [(regularizedZeta_eventuallyEq z hz1).eq_of_nhds]
      exact mul_ne_zero (sub_ne_zero.mpr hz1) hζ
    have hinit' : F z = (C : ℂ) / (z - (θ : ℂ)) -
        (1 + deriv regularizedZeta z / regularizedZeta z) / z := by
      rw [hinit z hz]
      linear_combination -(regularizedZeta_mellin_eq z hz0 hz1 hζ)
    change z * (z - (θ : ℂ)) * regularizedZeta z * F z =
      (C : ℂ) * z * regularizedZeta z -
        (z - (θ : ℂ)) * (regularizedZeta z + deriv regularizedZeta z)
    rw [hinit']
    field_simp
    ring

/-- Recover the regularized Mellin formula on the convergence half-plane
where the recovered expression has nonzero denominators. -/
theorem adjustedPrimeError_mellin_continuation (C θ σ : ℝ) (hθ : θ ≤ 1) (hσ : σ ≤ 1)
    (F : ℂ → ℂ) (hF : AnalyticOnNhd ℂ F {z : ℂ | σ < z.re})
    (hinit : ∀ z : ℂ, 1 < z.re →
      F z = (C : ℂ) / (z - (θ : ℂ)) - 1 / (z - 1) +
        (-deriv riemannZeta z / riemannZeta z) / z)
    (z : ℂ) (hz : σ < z.re) (hz0 : z ≠ 0) (hzθ : z ≠ (θ : ℂ))
    (hU : regularizedZeta z ≠ 0) :
    F z = (C : ℂ) / (z - (θ : ℂ)) - (1 + deriv regularizedZeta z / regularizedZeta z) / z := by
  have hid := adjustedPrimeError_mellin_cleared_identity C θ σ hθ hσ F hF hinit hz
  have hdθ : z - (θ : ℂ) ≠ 0 := sub_ne_zero.mpr hzθ
  apply mul_left_cancel₀ (mul_ne_zero (mul_ne_zero hz0 hdθ) hU)
  change z * (z - (θ : ℂ)) * regularizedZeta z * F z = _ at hid
  rw [hid]
  field_simp
  ring

/-- The regularized identity applies to the sum of the entire prefix and
the tail on its open half-plane of absolute convergence. -/
theorem adjustedPrimeError_split_mellin_cleared_identity (C θ a σ : ℝ)
    (hθ : θ ≤ 1) (hσ : σ ≤ 1) (ha : 0 ≤ a)
    (hprefix : ∀ z : ℂ, AnalyticAt ℂ (complexMellinOn (adjustedPrimeError C θ) (Ico 0 a)) z)
    (htail : ∀ s > σ, MeasureTheory.IntegrableOn (fun t : ℝ =>
      adjustedPrimeError C θ (Real.exp t) * Real.exp (-s * t)) (Ici a))
    (hinit : ∀ z : ℂ, 1 < z.re →
      complexMellinOn (adjustedPrimeError C θ) (Ico 0 a) z +
        complexMellinOn (adjustedPrimeError C θ) (Ici a) z =
          (C : ℂ) / (z - (θ : ℂ)) - 1 / (z - 1) +
            (-deriv riemannZeta z / riemannZeta z) / z) :
    EqOn (fun z => z * (z - (θ : ℂ)) * regularizedZeta z *
      (complexMellinOn (adjustedPrimeError C θ) (Ico 0 a) z +
        complexMellinOn (adjustedPrimeError C θ) (Ici a) z))
      (fun z => (C : ℂ) * z * regularizedZeta z -
        (z - (θ : ℂ)) * (regularizedZeta z + deriv regularizedZeta z))
      {z : ℂ | σ < z.re} := by
  apply adjustedPrimeError_mellin_cleared_identity C θ σ hθ hσ _ _ hinit
  intro z hz
  change σ < z.re at hz
  let v := (σ + z.re) / 2
  have hσv : σ < v := by dsimp [v]; linarith
  have hvz : v < z.re := by dsimp [v]; linarith
  exact (hprefix z).add (complexMellinOn_tail_analyticOnNhd (adjustedPrimeError C θ)
    a v ha (measurable_adjustedPrimeError C θ) (htail v hσv) z hvz)

#print axioms regularizedZeta_one
#print axioms regularizedZeta_eventuallyEq
#print axioms regularizedZeta_analyticAt
#print axioms regularizedZeta_mellin_eq
#print axioms adjustedPrimeError_mellin_cleared_identity
#print axioms adjustedPrimeError_mellin_continuation
#print axioms adjustedPrimeError_split_mellin_cleared_identity
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory
open scoped Topology

/-- The entire zeta factor has isolated zeros, since it is one at one. -/
theorem regularizedZeta_eventually_ne_zero (z : ℂ) :
    ∀ᶠ w in 𝓝[≠] z, regularizedZeta w ≠ 0 := by
  rcases (regularizedZeta_analyticAt z).eventually_eq_zero_or_eventually_ne_zero with h | h
  · have han : AnalyticOnNhd ℂ regularizedZeta (univ : Set ℂ) :=
      fun w _ => regularizedZeta_analyticAt w
    have hEq : regularizedZeta =ᶠ[𝓝 z] (0 : ℂ → ℂ) := h
    have hz := han.eqOn_zero_of_preconnected_of_eventuallyEq_zero
      isPreconnected_univ (mem_univ z) hEq (mem_univ (1 : ℂ))
    simp at hz
  · exact h

/-- Negative real residue gives divergence to minus infinity from the right,
even after adding a term continuous at the pole. -/
theorem negative_real_pole_tendsto_atBot (σ c : ℝ) (hc : c < 0) (G : ℝ → ℝ)
    (hG : ContinuousAt G σ) :
    Tendsto (fun t => c / (t - σ) + G t) (𝓝[>] σ) atBot := by
  have hsub : Tendsto (fun t : ℝ => t - σ) (𝓝[>] σ) (𝓝[>] (0 : ℝ)) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨?_, ?_⟩
    · simpa using ((continuous_id.sub continuous_const).continuousAt :
        ContinuousAt (fun t : ℝ => t - σ) σ).tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact show t - σ ∈ Ioi 0 from sub_pos.mpr (show σ < t from ht)
  have hsing := (tendsto_inv_nhdsGT_zero.comp hsub).const_mul_atTop_of_neg hc
  simpa only [div_eq_mul_inv, Function.comp_apply] using
    hsing.atBot_add (hG.tendsto.mono_left nhdsWithin_le_nhds)

/-- For a finite convergence abscissa, the Landau obstruction and the sign of
the residue force the abscissa to lie at or to the left of the exponent. -/
theorem adjustedPrimeError_abscissa_le (C θ a σ : ℝ)
    (hθ0 : 0 ≤ θ) (hθ : θ < 1) (hσ : σ ≤ 1) (ha : 0 ≤ a)
    (hnonneg : ∀ t ≥ a, 0 ≤ adjustedPrimeError C θ (Real.exp t))
    (hprefix : ∀ z : ℂ, AnalyticAt ℂ (complexMellinOn (adjustedPrimeError C θ) (Ico 0 a)) z)
    (hupper : ∀ s > σ, IntegrableOn (fun t : ℝ =>
      adjustedPrimeError C θ (Real.exp t) * Real.exp (-s * t)) (Ici a))
    (hlower : ∀ s : ℝ, IntegrableOn (fun t : ℝ =>
      adjustedPrimeError C θ (Real.exp t) * Real.exp (-s * t)) (Ici a) → σ ≤ s)
    (hinit : ∀ z : ℂ, 1 < z.re →
      complexMellinOn (adjustedPrimeError C θ) (Ico 0 a) z +
        complexMellinOn (adjustedPrimeError C θ) (Ici a) z =
        (C : ℂ) / (z - (θ : ℂ)) - 1 / (z - 1) +
          (-deriv riemannZeta z / riemannZeta z) / z) :
    σ ≤ θ := by
  by_contra! hθσ
  let g := adjustedPrimeError C θ
  let P := complexMellinOn g (Ico 0 a)
  let T := complexMellinOn g (Ici a)
  let F := fun z => P z + T z
  let R := fun z : ℂ => (C : ℂ) / (z - (θ : ℂ)) -
    (1 + deriv regularizedZeta z / regularizedZeta z) / z
  have hg := measurable_adjustedPrimeError C θ
  have hF : AnalyticOnNhd ℂ F {z : ℂ | σ < z.re} := by
    intro z hz
    change σ < z.re at hz
    let v := (σ + z.re) / 2
    have hsv : σ < v := by dsimp [v]; linarith
    have hvz : v < z.re := by dsimp [v]; linarith
    exact (hprefix z).add (complexMellinOn_tail_analyticOnNhd g a v ha hg (hupper v hsv) z hvz)
  have hσpos : 0 < σ := hθ0.trans_lt hθσ
  have hσ0 : (σ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hσpos.ne'
  have hσθ : (σ : ℂ) ≠ (θ : ℂ) := fun h => hθσ.ne' (Complex.ofReal_injective h)
  have haxis : Tendsto (fun v : ℝ => (v : ℂ)) (𝓝[>] σ) (𝓝[≠] (σ : ℂ)) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨Complex.continuous_ofReal.continuousAt.tendsto.mono_left nhdsWithin_le_nhds, ?_⟩
    filter_upwards [self_mem_nhdsWithin] with v hv
    exact fun heq => (show σ < v from hv).ne' (Complex.ofReal_injective heq)
  have hFR : ∀ᶠ v : ℝ in 𝓝[>] σ, F (v : ℂ) = R (v : ℂ) := by
    filter_upwards [self_mem_nhdsWithin, haxis.eventually (regularizedZeta_eventually_ne_zero (σ : ℂ))]
      with v hv hUv
    have hv' : σ < v := hv
    exact adjustedPrimeError_mellin_continuation C θ σ hθ.le hσ F hF hinit _
      (by simpa using hv') (Complex.ofReal_ne_zero.mpr (hσpos.trans hv').ne')
      (fun h => (hθσ.trans hv').ne' (Complex.ofReal_injective h)) hUv
  by_cases hUσ : regularizedZeta (σ : ℂ) = 0
  · have hσ1 : (σ : ℂ) ≠ 1 := fun h => by rw [h, regularizedZeta_one] at hUσ; exact one_ne_zero hUσ
    have hζσ : riemannZeta (σ : ℂ) = 0 := by
      rw [(regularizedZeta_eventuallyEq (σ : ℂ) hσ1).eq_of_nhds] at hUσ
      exact (mul_eq_zero.mp hUσ).resolve_left (sub_ne_zero.mpr hσ1)
    obtain ⟨m, H, hm, hH, hlocal⟩ :=
      adjustedPrimeError_mellin_at_zeta_zero C θ (σ : ℂ) hζσ hσ0 hσ1 hσθ
    have hTlocal : ∀ᶠ v : ℝ in 𝓝[>] σ,
        (T (v : ℂ)).re = -(m : ℝ) / σ / (v - σ) + (H (v : ℂ) - P (v : ℂ)).re := by
      filter_upwards [hFR, haxis.eventually hlocal, haxis.eventually
        (eventually_ne_nhdsWithin hσ1), self_mem_nhdsWithin, haxis.eventually
        (regularizedZeta_eventually_ne_zero (σ : ℂ))] with v hvR hvH hv1 hv hUv
      have hv' : σ < v := hv
      have hv0 := Complex.ofReal_ne_zero.mpr (hσpos.trans hv').ne'
      have hvζ : riemannZeta (v : ℂ) ≠ 0 := by
        intro h
        exact hUv (by rw [(regularizedZeta_eventuallyEq _ hv1).eq_of_nhds, h, mul_zero])
      have he : R (v : ℂ) = (C : ℂ) / ((v : ℂ) - (θ : ℂ)) - 1 / ((v : ℂ) - 1) +
          (-deriv riemannZeta (v : ℂ) / riemannZeta (v : ℂ)) / (v : ℂ) := by
        dsimp [R]
        linear_combination regularizedZeta_mellin_eq (v : ℂ) hv0 hv1 hvζ
      have hre := congrArg Complex.re (hvR.trans (he.trans hvH))
      have hrealPole : ((-(m : ℂ) / (σ : ℂ)) / ((v : ℂ) - (σ : ℂ))).re =
          -(m : ℝ) / σ / (v - σ) := by
        exact_mod_cast (Complex.ofReal_re (-(m : ℝ) / σ / (v - σ)))
      change (P (v : ℂ) + T (v : ℂ)).re = _ at hre
      simp only [Complex.add_re, hrealPole] at hre
      rw [Complex.sub_re]
      linarith
    have hcont : ContinuousAt (fun v : ℝ => (H (v : ℂ) - P (v : ℂ)).re) σ :=
      Complex.continuous_re.continuousAt.comp
        ((hH.continuousAt.sub (hprefix (σ : ℂ)).continuousAt).comp Complex.continuous_ofReal.continuousAt)
    have hneg : -(m : ℝ) / σ < 0 := div_neg_of_neg_of_pos (neg_lt_zero.mpr (by exact_mod_cast hm)) hσpos
    have hlim := (negative_real_pole_tendsto_atBot σ _ hneg _ hcont).congr' (hTlocal.mono fun _ h => h.symm)
    have hTpos : ∀ᶠ v : ℝ in 𝓝[>] σ, 0 ≤ (T (v : ℂ)).re := by
      apply Eventually.of_forall
      intro v
      have heq : T (v : ℂ) = (mellinTail g a v : ℂ) := by
        simp only [T, complexMellinOn, mellinTail, ← integral_complex_ofReal, Complex.ofReal_mul,
          Complex.ofReal_exp, Complex.ofReal_neg]
      rw [heq, Complex.ofReal_re]
      exact mellinTail_nonneg g a v hnonneg
    obtain ⟨v, hv₁, hv₂⟩ := ((tendsto_atBot.mp hlim (-1)).and hTpos).exists
    linarith
  · have hRa : AnalyticAt ℂ R (σ : ℂ) := by
      have hU := regularizedZeta_analyticAt (σ : ℂ)
      exact (analyticAt_const.div (analyticAt_id.sub analyticAt_const) (sub_ne_zero.mpr hσθ)).sub
        ((analyticAt_const.add (hU.deriv.div hU hUσ)).div analyticAt_id hσ0)
    apply mellinTail_not_complex_analyticAt_abscissa g a σ ha hg hnonneg hupper hlower
    refine ⟨fun z => R z - P z, hRa.sub (hprefix (σ : ℂ)), ?_⟩
    filter_upwards [hFR] with v hv
    change R (v : ℂ) - P (v : ℂ) = T (v : ℂ)
    exact sub_eq_iff_eq_add.mpr (hv.symm.trans (add_comm _ _))

/-- A one-sided bound gives absolute convergence of the adjusted Mellin
tail throughout the open half-plane to the right of the bound's exponent.
The witnesses retain their nonnegative tail and the Mellin identity. -/
theorem adjustedPrimeError_tail_converges (θ : ℝ) (hθ0 : 0 ≤ θ) (hθ : θ < 1)
    (h : OneSidedBound θ) :
    ∃ C a : ℝ, 0 ≤ a ∧
      (∀ t ≥ a, 0 ≤ adjustedPrimeError C θ (Real.exp t)) ∧
      (∀ z : ℂ, AnalyticAt ℂ (complexMellinOn (adjustedPrimeError C θ) (Ico 0 a)) z) ∧
      (∀ s > θ, IntegrableOn (fun t : ℝ => adjustedPrimeError C θ (Real.exp t) *
        Real.exp (-s * t)) (Ici a)) ∧
      ∀ z : ℂ, 1 < z.re →
        complexMellinOn (adjustedPrimeError C θ) (Ico 0 a) z +
          complexMellinOn (adjustedPrimeError C θ) (Ici a) z =
          (C : ℂ) / (z - (θ : ℂ)) - 1 / (z - 1) +
            (-deriv riemannZeta z / riemannZeta z) / z := by
  obtain ⟨C, a, ha, hnonneg, hprefix, hinit⟩ := adjustedPrimeError_mellin_tail_split θ hθ.le h
  have hformula (z : ℂ) (hz : 1 < z.re) := (hinit z hz).2
  refine ⟨C, a, ha, hnonneg, hprefix, ?_, hformula⟩
  intro v hv
  by_contra hnot
  let A : Set ℝ := {s | IntegrableOn (fun t : ℝ => adjustedPrimeError C θ (Real.exp t) *
    Real.exp (-s * t)) (Ici a)}
  have hmem (s : ℝ) (hs : 1 < s) : s ∈ A := by
    simpa only [Complex.ofReal_re] using (hinit (s : ℂ) (by simpa only [Complex.ofReal_re])).1
  have hA : A.Nonempty := ⟨2, hmem 2 (by norm_num)⟩
  have hb (s : ℝ) (hs : s ∈ A) : v ≤ s := by
    by_contra! hlt
    exact hnot (mellin_integrable_right (adjustedPrimeError C θ) a s v ha hlt.le
      (measurable_adjustedPrimeError C θ) hs)
  have hbdd : BddBelow A := ⟨v, fun s hs => hb s hs⟩
  let σ := sInf A
  have hvσ : v ≤ σ := le_csInf hA (fun s hs => hb s hs)
  have hσ : σ ≤ 1 := by
    by_contra! hlt
    let w := (1 + σ) / 2
    have hw₁ : 1 < w := by dsimp [w]; linarith
    have hw₂ : w < σ := by dsimp [w]; linarith
    exact (not_le_of_gt hw₂) (csInf_le hbdd (hmem w hw₁))
  have hupper (s : ℝ) (hs : σ < s) : s ∈ A := by
    obtain ⟨r, hr, hrs⟩ := exists_lt_of_csInf_lt hA hs
    exact mellin_integrable_right (adjustedPrimeError C θ) a r s ha hrs.le
      (measurable_adjustedPrimeError C θ) hr
  have hσθ := adjustedPrimeError_abscissa_le C θ a σ hθ0 hθ hσ ha hnonneg hprefix
    hupper (fun s hs => csInf_le hbdd hs) hformula
  exact (not_le_of_gt (hv.trans_le hvσ)) hσθ

/-- A holomorphic representative of the Mellin formula rules out poles
from zeta zeros throughout its right half-plane. -/
theorem riemannZeta_ne_zero_of_analytic_mellin_formula (C θ : ℝ)
    (hθ0 : 0 ≤ θ) (hθ : θ ≤ 1)
    (F : ℂ → ℂ) (hF : AnalyticOnNhd ℂ F {z : ℂ | θ < z.re})
    (hinit : ∀ z : ℂ, 1 < z.re →
      F z = (C : ℂ) / (z - (θ : ℂ)) - 1 / (z - 1) +
        (-deriv riemannZeta z / riemannZeta z) / z)
    (ρ : ℂ) (hρ : θ < ρ.re) : riemannZeta ρ ≠ 0 := by
  intro hzero
  have hρ0 : ρ ≠ 0 := Complex.ne_zero_of_re_pos (hθ0.trans_lt hρ)
  have hρ1 : ρ ≠ 1 := fun he => riemannZeta_ne_zero_of_one_le_re (by simp [he]) hzero
  have hρθ : ρ ≠ (θ : ℂ) := fun he => by simp [he] at hρ
  obtain ⟨m, H, hm, hH, hlocal⟩ :=
    adjustedPrimeError_mellin_at_zeta_zero C θ ρ hzero hρ0 hρ1 hρθ
  have hnear : ∀ᶠ z in 𝓝 ρ, θ < z.re :=
    (isOpen_lt continuous_const Complex.continuous_re).mem_nhds hρ
  have hprod : (fun z => (z - ρ) * (F z - H z)) =ᶠ[𝓝[≠] ρ] fun _ => -(m : ℂ) / ρ := by
    filter_upwards [hnear.filter_mono nhdsWithin_le_nhds, hlocal, regularizedZeta_eventually_ne_zero ρ,
      eventually_ne_nhdsWithin hρ1, self_mem_nhdsWithin] with z hz hHl hUz hz1 hzρ
    have hz0 : z ≠ 0 := Complex.ne_zero_of_re_pos (hθ0.trans_lt hz)
    have hzθ : z ≠ (θ : ℂ) := fun he => by simp [he] at hz
    have hzζ : riemannZeta z ≠ 0 := by
      intro he
      exact hUz (by rw [(regularizedZeta_eventuallyEq z hz1).eq_of_nhds, he, mul_zero])
    have he := adjustedPrimeError_mellin_continuation C θ θ hθ hθ F hF hinit z hz hz0 hzθ hUz
    have he' : F z = -(m : ℂ) / ρ / (z - ρ) + H z := by
      rw [← hHl, he]
      linear_combination regularizedZeta_mellin_eq z hz0 hz1 hzζ
    have hd : z - ρ ≠ 0 := sub_ne_zero.mpr hzρ
    change (z - ρ) * (F z - H z) = -(m : ℂ) / ρ
    rw [he', add_sub_cancel_right, mul_comm, div_mul_cancel₀ _ hd]
  have hlim : Tendsto (fun z => (z - ρ) * (F z - H z)) (𝓝[≠] ρ) (𝓝 (0 : ℂ)) := by
    have hc : ContinuousAt (fun z => (z - ρ) * (F z - H z)) ρ :=
      (continuous_id.sub continuous_const).continuousAt.mul
        ((hF ρ hρ).continuousAt.sub hH.continuousAt)
    simpa only [sub_self, zero_mul] using hc.tendsto.mono_left nhdsWithin_le_nhds
  have hh := tendsto_nhds_unique (hlim.congr' hprod) tendsto_const_nhds
  exact (div_ne_zero (neg_ne_zero.mpr (by exact_mod_cast hm.ne')) hρ0) hh.symm

/-- The forward direction of the v16 one-sided criterion at q = 1:
a one-sided bound at exponent θ excludes every zeta zero to its right. -/
theorem riemannZeta_ne_zero_of_oneSidedBound (θ : ℝ) (hθ0 : 0 ≤ θ) (hθ : θ < 1)
    (h : OneSidedBound θ) (ρ : ℂ) (hρ : θ < ρ.re) : riemannZeta ρ ≠ 0 := by
  obtain ⟨C, a, ha, _, hprefix, htail, hinit⟩ := adjustedPrimeError_tail_converges θ hθ0 hθ h
  let P := complexMellinOn (adjustedPrimeError C θ) (Ico 0 a)
  let T := complexMellinOn (adjustedPrimeError C θ) (Ici a)
  let F := fun z => P z + T z
  have hF : AnalyticOnNhd ℂ F {z : ℂ | θ < z.re} := by
    intro z hz
    change θ < z.re at hz
    let v := (θ + z.re) / 2
    have hθv : θ < v := by dsimp [v]; linarith
    have hvz : v < z.re := by dsimp [v]; linarith
    exact (hprefix z).add (complexMellinOn_tail_analyticOnNhd (adjustedPrimeError C θ)
      a v ha (measurable_adjustedPrimeError C θ) (htail v hθv) z hvz)
  exact riemannZeta_ne_zero_of_analytic_mellin_formula C θ hθ0 hθ.le F hF hinit ρ hρ

#print axioms regularizedZeta_eventually_ne_zero
#print axioms negative_real_pole_tendsto_atBot
#print axioms adjustedPrimeError_abscissa_le
#print axioms adjustedPrimeError_tail_converges
#print axioms riemannZeta_ne_zero_of_oneSidedBound
end RiemannResearch

namespace RiemannResearch

/-- The functional equation carries any nontrivial zero to the left of the
critical line to a zero on its right. The cosine factor can vanish only
at an excluded zero of this form on the left. -/
theorem riemannZeta_reflect_left_zero (ρ : ℂ) (hρ : ρ.re < 1 / 2)
    (hz : riemannZeta ρ = 0) (htrivial : ¬ ∃ n : ℕ, ρ = -2 * (n + 1)) :
    riemannZeta (1 - ρ) = 0 := by
  let w : ℂ := 1 - ρ
  have hwpos : 0 < w.re := by
    simp only [w, Complex.sub_re, Complex.one_re]
    linarith
  have hwneg (n : ℕ) : w ≠ -(n : ℂ) := by
    intro he
    rw [he, Complex.neg_re, Complex.natCast_re] at hwpos
    exact (not_lt_of_ge (neg_nonpos.mpr (Nat.cast_nonneg n))) hwpos
  have hw1 : w ≠ 1 := by
    intro he
    have h0 : ρ = 0 := by dsimp [w] at he; linear_combination -he
    rw [h0, riemannZeta_zero] at hz
    norm_num at hz
  have hcos : Complex.cos (Real.pi * w / 2) ≠ 0 := by
    intro hc
    obtain ⟨k, hk⟩ := Complex.cos_eq_zero_iff.mp hc
    have hπ : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
    have hwk : w = 2 * (k : ℂ) + 1 := by
      apply mul_left_cancel₀ hπ
      linear_combination 2 * hk
    have hρk : ρ = -2 * (k : ℂ) := by
      dsimp [w] at hwk
      linear_combination -hwk
    have hkr := congrArg Complex.re hwk
    simp [Complex.mul_re, Complex.add_re] at hkr
    have hk0 : 0 ≤ k := by
      by_contra! h
      have hkneg : (k : ℝ) ≤ -1 := by exact_mod_cast (show k ≤ -1 by omega)
      linarith
    lift k to ℕ using hk0 with n
    cases n with
    | zero =>
        rw [show ρ = 0 by simpa using hρk, riemannZeta_zero] at hz
        norm_num at hz
    | succ n =>
        exact htrivial ⟨n, by simpa only [Int.cast_add, Int.cast_one, Int.cast_natCast, Nat.cast_succ] using hρk⟩
  have hbase : (2 : ℂ) * Real.pi ≠ 0 :=
    mul_ne_zero (by norm_num) (Complex.ofReal_ne_zero.mpr Real.pi_ne_zero)
  have hfactor : 2 * (2 * (Real.pi : ℂ)) ^ (-w) * Complex.Gamma w *
      Complex.cos (Real.pi * w / 2) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (Complex.cpow_ne_zero_iff.mpr
      (Or.inl hbase))) (Complex.Gamma_ne_zero_of_re_pos hwpos)) hcos
  have hback : 1 - w = ρ := by dsimp [w]; ring
  have hfunc := riemannZeta_one_sub hwneg hw1
  rw [hback, hz] at hfunc
  exact (mul_eq_zero.mp hfunc.symm).resolve_left hfactor

/-- A zero-free right half-plane implies the exact Mathlib proposition
after reflecting potentially left-hand nontrivial zeros. -/
theorem riemannHypothesis_of_right_zero_free
    (hfree : ∀ s : ℂ, 1 / 2 < s.re → riemannZeta s ≠ 0) : RiemannHypothesis := by
  intro ρ hz htriv _
  apply le_antisymm
  · exact le_of_not_gt (fun h => hfree ρ h hz)
  · by_contra! h
    have hright : 1 / 2 < (1 - ρ).re := by
      simp only [Complex.sub_re, Complex.one_re]
      linarith
    exact hfree _ hright (riemannZeta_reflect_left_zero ρ h hz htriv)

/-- The family of one-sided prime-error bounds for exponents strictly
between one half and one implies Mathlib's Riemann hypothesis. -/
theorem riemannHypothesis_of_oneSidedBounds
    (h : ∀ θ : ℝ, 1 / 2 < θ → θ < 1 → OneSidedBound θ) : RiemannHypothesis := by
  apply riemannHypothesis_of_right_zero_free
  intro z hz
  obtain ⟨θ, hhalf, hmin⟩ := exists_between
    (show (1 / 2 : ℝ) < min (1 : ℝ) z.re from lt_min (by norm_num) hz)
  have hθ1 := hmin.trans_le (min_le_left _ _)
  exact riemannZeta_ne_zero_of_oneSidedBound θ (by linarith) hθ1
    (h θ hhalf hθ1) z (hmin.trans_le (min_le_right _ _))

#print axioms riemannZeta_reflect_left_zero
#print axioms riemannHypothesis_of_right_zero_free
#print axioms riemannHypothesis_of_oneSidedBounds
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter Set Asymptotics

/-- The unadjusted prime-error transform on its initial half-plane. -/
theorem primeError_mellin_eq_zeta (z : ℂ) (hz : 1 < z.re) :
    complexMellinOn primeError (Ici 0) z =
      1 / (z - 1) + (deriv riemannZeta z / riemannZeta z) / z := by
  have h := (adjustedPrimeError_mellin 0 0 z zero_le_one hz).2
  simp only [zero_mul, zero_sub, Complex.ofReal_neg, neg_mul, integral_neg,
    Complex.ofReal_zero, zero_div] at h
  unfold complexMellinOn
  simp only [neg_mul]
  linear_combination -h

/-- Mathlib's RH excludes every zero strictly to the right of the critical line. -/
theorem riemannZeta_ne_zero_right_of_riemannHypothesis (h : RiemannHypothesis)
    (z : ℂ) (hz : 1 / 2 < z.re) : riemannZeta z ≠ 0 := by
  intro hzero
  have hz1 : z ≠ 1 := fun h => riemannZeta_ne_zero_of_one_le_re (by simp [h]) hzero
  have hn : ¬ ∃ n : ℕ, z = -2 * (n + 1) := by
    rintro ⟨n, rfl⟩
    norm_num [Complex.mul_re, Complex.add_re] at hz
    linarith [Nat.cast_nonneg (α := ℝ) n]
  exact hz.ne' (h z hzero hn hz1)

/-- RH is equivalent to the existence of a holomorphic continuation of the
prime-error Mellin transform to Re z > 1/2. This concerns analytic
continuation of the transform. -/
theorem riemannHypothesis_iff_primeError_mellin_continuation :
    RiemannHypothesis ↔ ∃ F : ℂ → ℂ, AnalyticOnNhd ℂ F {z : ℂ | 1 / 2 < z.re} ∧
      ∀ z : ℂ, 1 < z.re → F z = complexMellinOn primeError (Ici 0) z := by
  constructor
  · intro h
    let F := fun z : ℂ => (1 + deriv regularizedZeta z / regularizedZeta z) / z
    refine ⟨F, ?_, ?_⟩
    · intro z hz
      have hz' : (1 / 2 : ℝ) < z.re := hz
      have hz0 := Complex.ne_zero_of_re_pos ((by norm_num : 0 < (1 / 2 : ℝ)).trans hz')
      have hU0 : regularizedZeta z ≠ 0 := by
        by_cases hz1 : z = 1
        · simp [hz1]
        · rw [(regularizedZeta_eventuallyEq z hz1).eq_of_nhds]
          exact mul_ne_zero (sub_ne_zero.mpr hz1)
            (riemannZeta_ne_zero_right_of_riemannHypothesis h z hz')
      have hU := regularizedZeta_analyticAt z
      exact (analyticAt_const.add (hU.deriv.div hU hU0)).div analyticAt_id hz0
    · intro z hz
      have hz0 := Complex.ne_zero_of_re_pos (zero_lt_one.trans hz)
      have hz1 : z ≠ 1 := fun he => by simp [he] at hz
      have hζ := riemannZeta_ne_zero_of_one_le_re hz.le
      have he := regularizedZeta_mellin_eq z hz0 hz1 hζ
      rw [primeError_mellin_eq_zeta z hz]
      dsimp [F]
      linear_combination -he
  · rintro ⟨F, hF, hinit⟩
    apply riemannHypothesis_of_right_zero_free
    intro z hz
    apply riemannZeta_ne_zero_of_analytic_mellin_formula 0 (1 / 2) (by norm_num) (by norm_num)
      (fun w => -F w) (fun w hw => (hF w hw).neg) _ z hz
    intro w hw
    change -F w = _
    rw [hinit w hw, primeError_mellin_eq_zeta w hw]
    simp only [Complex.ofReal_zero, zero_div]
    ring

/-- The von Koch error estimate suffices for every exponent strictly
greater than one half in the one-sided criterion. -/
theorem oneSidedBound_of_vonKoch_estimate (θ : ℝ) (hθ : 1 / 2 < θ)
    (h : primeError =O[atTop] fun x => x ^ (1 / 2 : ℝ) * Real.log x ^ 2) :
    OneSidedBound θ := by
  let ε := (θ - 1 / 2) / 2
  have hε : 0 < ε := by dsimp [ε]; linarith
  have hlog := (isLittleO_log_rpow_atTop hε).isBigO
  have hlog₂ : (fun x : ℝ => Real.log x ^ 2) =O[atTop] fun x => (x ^ ε) * (x ^ ε) := by
    simpa only [pow_two] using hlog.mul hlog
  have hweight : (fun x : ℝ => x ^ (1 / 2 : ℝ) * Real.log x ^ 2) =O[atTop] fun x => x ^ θ := by
    refine ((isBigO_refl (fun x : ℝ => x ^ (1 / 2 : ℝ)) atTop).mul hlog₂).congr'
      EventuallyEq.rfl ?_
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
    rw [← Real.rpow_add hx, ← Real.rpow_add hx]
    congr 1
    dsimp [ε]
    ring
  obtain ⟨C, hCpos, hC⟩ := (h.trans hweight).exists_pos
  obtain ⟨x₀, hx₀⟩ := eventually_atTop.mp hC.bound
  refine ⟨C, max 1 x₀, hCpos.le, le_max_left _ _, ?_⟩
  intro x hx
  have hx₁ : 1 ≤ x := (le_max_left 1 x₀).trans hx
  have hh := hx₀ x ((le_max_right 1 x₀).trans hx)
  rw [Real.norm_of_nonneg (Real.rpow_nonneg (zero_le_one.trans hx₁) _)] at hh
  exact (Real.le_norm_self _).trans hh

#print axioms riemannZeta_ne_zero_of_analytic_mellin_formula
#print axioms primeError_mellin_eq_zeta
#print axioms riemannZeta_ne_zero_right_of_riemannHypothesis
#print axioms riemannHypothesis_iff_primeError_mellin_continuation
#print axioms oneSidedBound_of_vonKoch_estimate
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory
open scoped Interval Topology

/-- The oscillatory factor of the Perron kernel on a vertical line. -/
noncomputable def perronOscillatoryKernel (c u t : ℝ) : ℂ :=
  Complex.exp (((u : ℂ) * Complex.I) * (t : ℂ)) / ((c : ℂ) + (t : ℂ) * Complex.I)

theorem continuous_perronOscillatoryKernel (c u : ℝ) (hc : 0 < c) :
    Continuous (perronOscillatoryKernel c u) := by
  unfold perronOscillatoryKernel
  have hden (t : ℝ) : (c : ℂ) + (t : ℂ) * Complex.I ≠ 0 := by
    intro h
    exact hc.ne' (by simpa [Complex.mul_re] using congrArg Complex.re h)
  exact (by fun_prop : Continuous fun t : ℝ => Complex.exp (((u : ℂ) * Complex.I) * (t : ℂ))).div
    (by fun_prop) hden

/-- Integration by parts gives a uniform tail bound for the oscillatory
Perron kernel between any two positive heights. -/
theorem perronOscillatoryKernel_tail_bound (c u a b : ℝ)
    (hc : 0 < c) (hu : u ≠ 0) (ha : 0 < a) (hab : a ≤ b) :
    ‖∫ t in a..b, perronOscillatoryKernel c u t‖ ≤ 2 / (|u| * a) := by
  let D (t : ℝ) : ℂ := (c : ℂ) + (t : ℂ) * Complex.I
  let E (t : ℝ) : ℂ := Complex.exp (((u : ℂ) * Complex.I) * (t : ℂ))
  let K : ℂ := (u : ℂ) * Complex.I
  let U (t : ℝ) : ℂ := (D t)⁻¹
  let V (t : ℝ) : ℂ := E t / K
  let U' (t : ℝ) : ℂ := -Complex.I / (D t) ^ 2
  have hD (t : ℝ) : D t ≠ 0 := by
    intro h
    exact hc.ne' (by simpa [D, Complex.mul_re] using congrArg Complex.re h)
  have hK : K ≠ 0 := mul_ne_zero (Complex.ofReal_ne_zero.mpr hu) Complex.I_ne_zero
  have hU (t : ℝ) : HasDerivAt U (U' t) t := by
    have h : HasDerivAt (fun z : ℂ => (c : ℂ) + z * Complex.I) Complex.I (t : ℂ) := by
      simpa only [id_eq, one_mul] using
        (((hasDerivAt_id (t : ℂ)).mul_const Complex.I).const_add (c : ℂ))
    exact (h.inv (hD t)).comp_ofReal
  have hV (t : ℝ) : HasDerivAt V (E t) t := by
    have h := ((((hasDerivAt_id (t : ℂ)).const_mul K).cexp).div_const K).comp_ofReal
    simpa only [V, E, K, id_eq, mul_one, mul_div_cancel_right₀ _ hK] using h
  have hUc : Continuous U := continuous_iff_continuousAt.mpr fun t => (hU t).continuousAt
  have hVc : Continuous V := continuous_iff_continuousAt.mpr fun t => (hV t).continuousAt
  have hU'c : Continuous U' := by
    exact continuous_const.div (by dsimp [D]; fun_prop) (fun t => pow_ne_zero _ (hD t))
  have hEc : Continuous E := by dsimp [E]; fun_prop
  have hby := intervalIntegral.integral_mul_deriv_eq_deriv_mul_of_hasDerivAt
    hUc.continuousOn hVc.continuousOn (fun t _ => hU t) (fun t _ => hV t)
      (hU'c.intervalIntegrable a b) (hEc.intervalIntegrable a b)
  have heq : (fun t => U t * E t) = perronOscillatoryKernel c u := by
    funext t
    simp only [U, D, E, perronOscillatoryKernel, div_eq_mul_inv]
    exact mul_comm _ _
  simp_rw [heq] at hby
  have hE (t : ℝ) : ‖E t‖ = 1 := by simp [E, Complex.norm_exp, Complex.mul_re, Complex.mul_im]
  have hVnorm (t : ℝ) : ‖V t‖ = |u|⁻¹ := by
    simp [V, norm_div, hE, K, Real.norm_eq_abs, one_div]
  have hDnorm (t : ℝ) (ht : 0 ≤ t) : t ≤ ‖D t‖ := by
    simpa [D, Complex.mul_im, abs_of_nonneg ht] using Complex.abs_im_le_norm (D t)
  have hend (t : ℝ) (ht : 0 < t) : ‖U t * V t‖ ≤ t⁻¹ * |u|⁻¹ := by
    rw [norm_mul, hVnorm]
    apply mul_le_mul_of_nonneg_right _ (inv_nonneg.mpr (abs_nonneg u))
    simp only [U, norm_inv]
    exact inv_anti₀ ht (hDnorm t ht.le)
  have hrem (t : ℝ) (ht : t ∈ Icc a b) : ‖U' t * V t‖ ≤ t ^ (-2 : ℤ) * |u|⁻¹ := by
    have ht0 := ha.trans_le ht.1
    simp only [norm_mul, hVnorm, U', norm_div, norm_neg, Complex.norm_I, norm_pow, one_div, zpow_neg,
      zpow_ofNat]
    apply mul_le_mul_of_nonneg_right _ (inv_nonneg.mpr (abs_nonneg u))
    exact inv_anti₀ (pow_pos ht0 _) (pow_le_pow_left₀ ht0.le (hDnorm t ht0.le) _)
  have hnot : (0 : ℝ) ∉ [[a, b]] := by
    rw [uIcc_of_le hab]
    exact fun hh => (not_le_of_gt ha) hh.1
  have hmono := intervalIntegral.integral_mono_on hab
    ((hU'c.mul hVc).norm.intervalIntegrable a b)
    ((intervalIntegral.intervalIntegrable_zpow (μ := volume) (n := -2) (Or.inr hnot)).mul_const (|u|⁻¹)) hrem
  have hcalc : (∫ t in a..b, t ^ (-2 : ℤ) * |u|⁻¹) =
      (a⁻¹ - b⁻¹) * |u|⁻¹ := by
    rw [intervalIntegral.integral_mul_const, integral_zpow (Or.inr ⟨by norm_num, hnot⟩)]
    norm_num [zpow_neg]
    ring_nf
    simp
  rw [hby]
  calc
    _ ≤ ‖U b * V b‖ + ‖U a * V a‖ + ‖∫ t in a..b, U' t * V t‖ :=
      (norm_sub_le _ _).trans (add_le_add_right (norm_sub_le _ _) _)
    _ ≤ b⁻¹ * |u|⁻¹ + a⁻¹ * |u|⁻¹ + (a⁻¹ - b⁻¹) * |u|⁻¹ := by
      apply add_le_add (add_le_add (hend b (ha.trans_le hab)) (hend a ha))
      exact (intervalIntegral.norm_integral_le_integral_norm hab).trans (hmono.trans_eq hcalc)
    _ = _ := by rw [div_eq_mul_inv, mul_inv_rev]; ring

/-- The positive-height integral of the oscillatory Perron kernel
converges as an improper limit for a nonzero frequency. -/
theorem perronOscillatoryKernel_tendsto_pos (c u : ℝ) (hc : 0 < c) (hu : u ≠ 0) :
    ∃ L : ℂ, Tendsto (fun b : ℝ => ∫ t in (0 : ℝ)..b, perronOscillatoryKernel c u t)
      atTop (𝓝 L) := by
  apply CompleteSpace.complete
  apply Metric.cauchySeq_iff'.mpr
  intro ε hε
  have hu0 : 0 < |u| := abs_pos.mpr hu
  let N := max 1 (3 / (|u| * ε))
  have hN : 0 < N := zero_lt_one.trans_le (le_max_left _ _)
  have hsmall : 2 / (|u| * N) < ε := by
    apply (div_lt_iff₀ (mul_pos hu0 hN)).mpr
    calc
      2 < 3 := by norm_num
      _ ≤ N * (|u| * ε) := (div_le_iff₀ (mul_pos hu0 hε)).mp (le_max_right _ _)
      _ = ε * (|u| * N) := by ring
  refine ⟨N, fun b hb => ?_⟩
  have hcont := continuous_perronOscillatoryKernel c u hc
  rw [dist_eq_norm, ← intervalIntegral.integral_add_adjacent_intervals
    (hcont.intervalIntegrable 0 N) (hcont.intervalIntegrable N b), add_sub_cancel_left]
  exact (perronOscillatoryKernel_tail_bound c u N b hc hu hN hb).trans_lt hsmall

/-- For x > 0, factoring out the positive real power leaves oscillation
with frequency log x. -/
theorem perron_kernel_eq_factor (x c t : ℝ) (hx : 0 < x) :
    (x : ℂ) ^ ((c : ℂ) + (t : ℂ) * Complex.I) / ((c : ℂ) + (t : ℂ) * Complex.I) =
      (x ^ c : ℝ) * perronOscillatoryKernel c (Real.log x) t := by
  have hx0 : (x : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hx.ne'
  rw [perronOscillatoryKernel, Complex.ofReal_cpow hx.le, ← mul_div_assoc]
  simp only [Complex.cpow_def_of_ne_zero hx0, ← Complex.ofReal_log hx.le, ← Complex.exp_add]
  congr 2
  ring

/-- The vertical-line Perron kernel has an explicit truncation bound away
from the threshold x = 1. -/
theorem perron_kernel_tail_bound (x c a b : ℝ) (hx : 0 < x) (hx1 : x ≠ 1)
    (hc : 0 < c) (ha : 0 < a) (hab : a ≤ b) :
    ‖∫ t in a..b, (x : ℂ) ^ ((c : ℂ) + (t : ℂ) * Complex.I) /
      ((c : ℂ) + (t : ℂ) * Complex.I)‖ ≤ (x ^ c : ℝ) * (2 / (|Real.log x| * a)) := by
  simp_rw [perron_kernel_eq_factor x c _ hx, intervalIntegral.integral_const_mul,
    norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.rpow_nonneg hx.le _)]
  have hlog : Real.log x ≠ 0 := by
    intro he
    exact hx1 ((Real.exp_log hx).symm.trans (by simp [he]))
  exact mul_le_mul_of_nonneg_left
    (perronOscillatoryKernel_tail_bound c (Real.log x) a b hc hlog ha hab) (Real.rpow_nonneg hx.le _)

/-- The two halves of a symmetric vertical truncation are conjugate. -/
theorem perronOscillatoryKernel_integral_symm (c u b : ℝ) (hc : 0 < c) :
    (∫ t in -b..b, perronOscillatoryKernel c u t) =
      (starRingEnd ℂ) (∫ t in (0 : ℝ)..b, perronOscillatoryKernel c u t) +
        ∫ t in (0 : ℝ)..b, perronOscillatoryKernel c u t := by
  have hsym (t : ℝ) :
      perronOscillatoryKernel c u (-t) = (starRingEnd ℂ) (perronOscillatoryKernel c u t) := by
    simp only [perronOscillatoryKernel, Complex.ofReal_neg, map_div₀, map_add, map_mul,
      Complex.conj_ofReal, Complex.conj_I, ← Complex.exp_conj, neg_mul, mul_neg]
  have hcont := continuous_perronOscillatoryKernel c u hc
  rw [← intervalIntegral.integral_add_adjacent_intervals
    (hcont.intervalIntegrable (-b) 0) (hcont.intervalIntegrable 0 b)]
  congr 1
  have hneg := intervalIntegral.integral_comp_neg (a := (0 : ℝ)) (b := b)
    (f := perronOscillatoryKernel c u)
  simp only [neg_zero] at hneg
  rw [← hneg]
  simp only [hsym, intervalIntegral, integral_conj, map_sub]

/-- Conjugate symmetry turns the positive-height limit into the
symmetric vertical-line limit used in Perron's formula. -/
theorem perronOscillatoryKernel_tendsto_symmetric (c u : ℝ) (hc : 0 < c) (hu : u ≠ 0) :
    ∃ L : ℂ, Tendsto (fun b : ℝ => ∫ t in -b..b, perronOscillatoryKernel c u t)
      atTop (𝓝 L) := by
  obtain ⟨L, hL⟩ := perronOscillatoryKernel_tendsto_pos c u hc hu
  refine ⟨(starRingEnd ℂ) L + L, ?_⟩
  have hconj : Continuous (starRingEnd ℂ : ℂ → ℂ) := Complex.continuous_conj
  exact ((hconj.continuousAt.tendsto.comp hL).add hL).congr
    (fun b => (perronOscillatoryKernel_integral_symm c u b hc).symm)

/-- The symmetric improper vertical-line Perron integral exists for
positive x away from the step threshold. -/
theorem perron_kernel_tendsto_symmetric (x c : ℝ)
    (hx : 0 < x) (hx1 : x ≠ 1) (hc : 0 < c) :
    ∃ L : ℂ, Tendsto (fun b : ℝ => ∫ t in -b..b,
        (x : ℂ) ^ ((c : ℂ) + (t : ℂ) * Complex.I) / ((c : ℂ) + (t : ℂ) * Complex.I))
      atTop (𝓝 L) := by
  have hlog : Real.log x ≠ 0 := by
    intro he
    exact hx1 ((Real.exp_log hx).symm.trans (by simp [he]))
  obtain ⟨L, hL⟩ := perronOscillatoryKernel_tendsto_symmetric c (Real.log x) hc hlog
  refine ⟨(x ^ c : ℝ) * L, ?_⟩
  simp_rw [perron_kernel_eq_factor x c _ hx, intervalIntegral.integral_const_mul]
  exact hL.const_mul _

#print axioms continuous_perronOscillatoryKernel
#print axioms perronOscillatoryKernel_tail_bound
#print axioms perronOscillatoryKernel_tendsto_pos
#print axioms perron_kernel_eq_factor
#print axioms perron_kernel_tail_bound
#print axioms perronOscillatoryKernel_tendsto_symmetric
#print axioms perron_kernel_tendsto_symmetric
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory
open scoped Interval Topology ComplexConjugate

/-- A rectangular contour identifies two vertical limits once the two
horizontal integrals tend to zero. -/
theorem vertical_integral_limits_eq (f : ℂ → ℂ) (a b : ℝ) (A B : ℂ)
    (hf : ∀ z : ℂ, z.re ∈ [[a, b]] → DifferentiableAt ℂ f z)
    (ha : Tendsto (fun T : ℝ => ∫ t in -T..T, f ((a : ℂ) + (t : ℂ) * Complex.I)) atTop (𝓝 A))
    (hb : Tendsto (fun T : ℝ => ∫ t in -T..T, f ((b : ℂ) + (t : ℂ) * Complex.I)) atTop (𝓝 B))
    (hlo : Tendsto (fun T : ℝ => ∫ t in a..b, f ((t : ℂ) + (-(T : ℂ)) * Complex.I)) atTop (𝓝 0))
    (hhi : Tendsto (fun T : ℝ => ∫ t in a..b, f ((t : ℂ) + (T : ℂ) * Complex.I)) atTop (𝓝 0)) :
    A = B := by
  have heq (T : ℝ) : Complex.I *
      ((∫ t in -T..T, f ((b : ℂ) + (t : ℂ) * Complex.I)) -
        ∫ t in -T..T, f ((a : ℂ) + (t : ℂ) * Complex.I)) =
      (∫ t in a..b, f ((t : ℂ) + (T : ℂ) * Complex.I)) -
        ∫ t in a..b, f ((t : ℂ) + (-(T : ℂ)) * Complex.I) := by
    let z : ℂ := (a : ℂ) - (T : ℂ) * Complex.I
    let w : ℂ := (b : ℂ) + (T : ℂ) * Complex.I
    have hzre : z.re = a := by simp [z, Complex.mul_re]
    have hwre : w.re = b := by simp [w, Complex.mul_re]
    have hzim : z.im = -T := by simp [z, Complex.mul_im]
    have hwim : w.im = T := by simp [w, Complex.mul_im]
    have hd : DifferentiableOn ℂ f ([[z.re, w.re]] ×ℂ [[z.im, w.im]]) := by
      intro v hv
      apply (hf v ?_).differentiableWithinAt
      simpa only [← hzre, ← hwre] using hv.1
    have hrect := Complex.integral_boundary_rect_eq_zero_of_differentiableOn f z w hd
    simp only [hzre, hwre, hzim, hwim, Complex.ofReal_neg, smul_eq_mul] at hrect
    linear_combination hrect
  have hV := (hb.sub ha).const_mul Complex.I
  have hH := (hhi.sub hlo).congr (fun T => (heq T).symm)
  have h := tendsto_nhds_unique hV hH
  exact (sub_eq_zero.mp ((mul_eq_zero.mp (h.trans (sub_self _))).resolve_left Complex.I_ne_zero)).symm

/-- On fixed horizontal segments, the Perron integrand tends to zero
after integration as the absolute height goes to infinity. -/
theorem perron_horizontal_tendsto_zero (u a b k : ℝ) (hk : |k| = 1) :
    Tendsto (fun T : ℝ => ∫ t in a..b,
      Complex.exp ((u : ℂ) * ((t : ℂ) + ((k * T : ℝ) : ℂ) * Complex.I)) /
        ((t : ℂ) + ((k * T : ℝ) : ℂ) * Complex.I)) atTop (𝓝 0) := by
  let M := Real.exp (|u| * (|a| + |b|))
  have hmajor : Tendsto (fun T : ℝ => (M * |b - a|) * T⁻¹) atTop (𝓝 0) := by
    simpa using (tendsto_inv_atTop_zero : Tendsto (fun T : ℝ => T⁻¹) atTop (𝓝 0)).const_mul
      (M * |b - a|)
  refine squeeze_zero_norm' ?_ hmajor
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with T hT
    simp only [← div_eq_mul_inv]
    calc
      _ ≤ (M / T) * |b - a| := by
        apply intervalIntegral.norm_integral_le_of_norm_le_const
        intro t ht
        have ht' : t ∈ [[a, b]] := uIoc_subset_uIcc ht
        have htb : |t| ≤ |a| + |b| := by
          apply abs_le.mpr
          constructor
          · refine (le_min ?_ ?_).trans ht'.1
            · linarith [neg_abs_le a, abs_nonneg b]
            · linarith [neg_abs_le b, abs_nonneg a]
          · refine ht'.2.trans (max_le ?_ ?_)
            · linarith [le_abs_self a, abs_nonneg b]
            · linarith [le_abs_self b, abs_nonneg a]
        have hnum : Real.exp (u * t) ≤ M := by
          apply Real.exp_le_exp.mpr
          refine (le_abs_self (u * t)).trans ?_
          rw [abs_mul]
          exact mul_le_mul_of_nonneg_left htb (abs_nonneg u)
        have hden : T ≤ ‖(t : ℂ) + ((k * T : ℝ) : ℂ) * Complex.I‖ := by
          simpa [Complex.mul_im, abs_mul, hk, abs_of_pos hT] using
            Complex.abs_im_le_norm ((t : ℂ) + ((k * T : ℝ) : ℂ) * Complex.I)
        rw [norm_div, Complex.norm_exp]
        simp only [Complex.mul_re, Complex.add_re, Complex.ofReal_re, Complex.ofReal_im,
          Complex.I_re, Complex.I_im, mul_zero, zero_mul, sub_zero, add_zero]
        exact (div_le_div_of_nonneg_left (Real.exp_pos _).le hT hden).trans
          (div_le_div_of_nonneg_right hnum hT.le)
      _ = (M * |b - a|) / T := by ring

/-- Factoring the real part of the exponential gives the ordinary
oscillatory Perron kernel on any vertical line. -/
theorem perron_exp_vertical_eq (u c t : ℝ) :
    Complex.exp ((u : ℂ) * ((c : ℂ) + (t : ℂ) * Complex.I)) /
      ((c : ℂ) + (t : ℂ) * Complex.I) =
      (Real.exp (u * c) : ℂ) * perronOscillatoryKernel c u t := by
  unfold perronOscillatoryKernel
  rw [Complex.ofReal_exp, Complex.ofReal_mul, ← mul_div_assoc, ← Complex.exp_add]
  congr 2
  ring

/-- A bound uniform in the location of a vertical line with real part at least one. -/
theorem perronOscillatoryKernel_limit_bound (c u : ℝ) (hc : 1 ≤ c) (hu : u ≠ 0) (L : ℂ)
    (hL : Tendsto (fun T : ℝ => ∫ t in -T..T, perronOscillatoryKernel c u t) atTop (𝓝 L)) :
    ‖L‖ ≤ 2 * (1 + 2 / |u|) := by
  have hc0 : 0 < c := zero_lt_one.trans_le hc
  have hcont := continuous_perronOscillatoryKernel c u hc0
  apply le_of_tendsto hL.norm
  filter_upwards [eventually_ge_atTop (1 : ℝ)] with T hT
  have hfirst : ‖∫ t in (0 : ℝ)..1, perronOscillatoryKernel c u t‖ ≤ 1 := by
    simpa using (intervalIntegral.norm_integral_le_of_norm_le_const (C := 1)
      (a := (0 : ℝ)) (b := 1) (f := perronOscillatoryKernel c u) (fun t _ => by
        have hden : c ≤ ‖(c : ℂ) + (t : ℂ) * Complex.I‖ := by
          simpa [Complex.mul_re] using Complex.re_le_norm ((c : ℂ) + (t : ℂ) * Complex.I)
        rw [perronOscillatoryKernel, norm_div, Complex.norm_exp]
        simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
          Complex.I_re, Complex.I_im, mul_zero, zero_mul, zero_sub, neg_zero, sub_zero,
          Real.exp_zero]
        exact (div_le_iff₀ (hc0.trans_le hden)).mpr (by simpa using hc.trans hden)))
  have hpos : ‖∫ t in (0 : ℝ)..T, perronOscillatoryKernel c u t‖ ≤ 1 + 2 / |u| := by
    rw [← intervalIntegral.integral_add_adjacent_intervals (hcont.intervalIntegrable 0 1)
      (hcont.intervalIntegrable 1 T)]
    have htail := perronOscillatoryKernel_tail_bound c u 1 T hc0 hu zero_lt_one hT
    rw [mul_one] at htail
    exact (norm_add_le _ _).trans (add_le_add hfirst htail)
  rw [perronOscillatoryKernel_integral_symm c u T hc0]
  apply (norm_add_le _ _).trans
  rw [RCLike.norm_conj]
  linarith

/-- Below the jump, the symmetric vertical-line Perron integral has limit zero. -/
theorem perron_exp_vertical_tendsto_zero_of_neg (u c : ℝ) (hu : u < 0) (hc : 0 < c) :
    Tendsto (fun T : ℝ => ∫ t in -T..T,
      Complex.exp ((u : ℂ) * ((c : ℂ) + (t : ℂ) * Complex.I)) /
        ((c : ℂ) + (t : ℂ) * Complex.I)) atTop (𝓝 0) := by
  let f : ℂ → ℂ := fun z => Complex.exp ((u : ℂ) * z) / z
  obtain ⟨L, hL⟩ := perronOscillatoryKernel_tendsto_symmetric c u hc hu.ne
  have hV (d : ℝ) (A : ℂ)
      (hA : Tendsto (fun T : ℝ => ∫ t in -T..T, perronOscillatoryKernel d u t) atTop (𝓝 A)) :
      Tendsto (fun T : ℝ => ∫ t in -T..T, f ((d : ℂ) + (t : ℂ) * Complex.I))
        atTop (𝓝 ((Real.exp (u * d) : ℂ) * A)) := by
    simp_rw [f, perron_exp_vertical_eq, intervalIntegral.integral_const_mul]
    exact hA.const_mul _
  have hbound : ∀ᶠ d : ℝ in atTop,
      ‖(Real.exp (u * c) : ℂ) * L‖ ≤ Real.exp (u * d) * (2 * (1 + 2 / |u|)) := by
    filter_upwards [eventually_ge_atTop (max c 1)] with d hd
    have hcd : c ≤ d := (le_max_left _ _).trans hd
    have hd1 : 1 ≤ d := (le_max_right _ _).trans hd
    obtain ⟨B, hB⟩ := perronOscillatoryKernel_tendsto_symmetric d u
      (zero_lt_one.trans_le hd1) hu.ne
    have heq := vertical_integral_limits_eq f c d _ _ ?_ (hV c L hL) (hV d B hB)
      (by simpa [f] using perron_horizontal_tendsto_zero u c d (-1) (by norm_num))
      (by simpa [f] using perron_horizontal_tendsto_zero u c d 1 (by norm_num))
    · rw [heq, norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
      exact mul_le_mul_of_nonneg_left (perronOscillatoryKernel_limit_bound d u hd1 hu.ne B hB)
        (Real.exp_pos _).le
    · intro z hz
      rw [uIcc_of_le hcd] at hz
      have hr : 0 < z.re := hc.trans_le hz.1
      exact (show DifferentiableAt ℂ (fun z : ℂ => Complex.exp ((u : ℂ) * z)) z by fun_prop).div
        differentiableAt_id (Complex.ne_zero_of_re_pos hr)
  have hdecay : Tendsto (fun d : ℝ => Real.exp (u * d) * (2 * (1 + 2 / |u|))) atTop (𝓝 0) := by
    have h := Real.tendsto_exp_atBot.comp
      (Tendsto.const_mul_atTop_of_neg hu (tendsto_id : Tendsto (fun d : ℝ => d) atTop atTop))
    simpa using h.mul_const (2 * (1 + 2 / |u|))
  have hz : (Real.exp (u * c) : ℂ) * L = 0 :=
    norm_le_zero_iff.mp (ge_of_tendsto hdecay hbound)
  simpa only [f, hz] using hV c L hL

/-- The symmetric kernel at zero frequency has an exact finite-height value. -/
theorem perronOscillatoryKernel_integral_zero (c T : ℝ) (hc : 0 < c) :
    (∫ t in -T..T, perronOscillatoryKernel c 0 t) =
      ((2 * Real.arctan (T / c) : ℝ) : ℂ) := by
  have hcont := continuous_perronOscillatoryKernel c 0 hc
  have hreal (T : ℝ) :
      (∫ t in (0 : ℝ)..T, perronOscillatoryKernel c 0 t).re = Real.arctan (T / c) := by
    have hlin := Complex.reCLM.intervalIntegral_comp_comm (hcont.intervalIntegrable (μ := volume) 0 T)
    change (∫ t in (0 : ℝ)..T, (perronOscillatoryKernel c 0 t).re) =
      (∫ t in (0 : ℝ)..T, perronOscillatoryKernel c 0 t).re at hlin
    rw [← hlin]
    have hre (t : ℝ) : (perronOscillatoryKernel c 0 t).re = c⁻¹ * (1 + (t / c) ^ 2)⁻¹ := by
      simp only [perronOscillatoryKernel, Complex.ofReal_zero, zero_mul, Complex.exp_zero, one_div,
        Complex.inv_re, Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
        Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
        mul_zero, zero_mul, sub_zero, zero_add, add_zero, mul_one, ← pow_two]
      field_simp [hc.ne', show c ^ 2 + t ^ 2 ≠ 0 by positivity,
        show 1 + (t / c) ^ 2 ≠ 0 by positivity]
      ring
    simp_rw [hre, intervalIntegral.integral_const_mul]
    rw [intervalIntegral.integral_comp_div (fun t : ℝ => (1 + t ^ 2)⁻¹) hc.ne']
    simp [smul_eq_mul, hc.ne', integral_inv_one_add_sq]
  rw [perronOscillatoryKernel_integral_symm c 0 T hc]
  apply Complex.ext
  · simp only [Complex.add_re, Complex.conj_re, hreal, Complex.ofReal_re]
    ring
  · simp only [Complex.add_im, Complex.conj_im, Complex.ofReal_im, neg_add_cancel]

/-- At the jump, the symmetric Perron integral is π before normalization. -/
theorem perron_exp_vertical_tendsto_at_zero (c : ℝ) (hc : 0 < c) :
    Tendsto (fun T : ℝ => ∫ t in -T..T,
      Complex.exp ((0 : ℂ) * ((c : ℂ) + (t : ℂ) * Complex.I)) /
        ((c : ℂ) + (t : ℂ) * Complex.I)) atTop (𝓝 (Real.pi : ℂ)) := by
  have hlim : Tendsto (fun T : ℝ => Real.arctan (T / c)) atTop (𝓝 (Real.pi / 2)) :=
    (tendsto_nhds_of_tendsto_nhdsWithin Real.tendsto_arctan_atTop).comp
      (tendsto_id.atTop_div_const hc)
  simp_rw [zero_mul, Complex.exp_zero]
  have hnorm (t : ℝ) : 1 / ((c : ℂ) + (t : ℂ) * Complex.I) = perronOscillatoryKernel c 0 t := by
    simp [perronOscillatoryKernel]
  simp_rw [hnorm, fun T => perronOscillatoryKernel_integral_zero c T hc]
  have h := Complex.continuous_ofReal.continuousAt.tendsto.comp (hlim.const_mul (2 : ℝ))
  rw [show (2 : ℝ) * (Real.pi / 2) = Real.pi by ring] at h
  exact h

/-- Reflecting a vertical line reverses both the frequency and the sign
of the unnormalized Perron integral. -/
theorem perron_exp_vertical_reflect (u c T : ℝ) :
    (∫ t in -T..T, Complex.exp ((u : ℂ) * (((-c : ℝ) : ℂ) + (t : ℂ) * Complex.I)) /
      (((-c : ℝ) : ℂ) + (t : ℂ) * Complex.I)) =
    -(∫ t in -T..T, Complex.exp (((-u : ℝ) : ℂ) * ((c : ℂ) + (t : ℂ) * Complex.I)) /
      ((c : ℂ) + (t : ℂ) * Complex.I)) := by
  let f : ℝ → ℂ := fun t => Complex.exp ((u : ℂ) * (((-c : ℝ) : ℂ) + (t : ℂ) * Complex.I)) /
    (((-c : ℝ) : ℂ) + (t : ℂ) * Complex.I)
  have hs := intervalIntegral.integral_comp_neg (a := -T) (b := T) (f := f)
  simp only [neg_neg] at hs
  change (∫ t in -T..T, f t) = _
  rw [← hs, ← intervalIntegral.integral_neg]
  apply intervalIntegral.integral_congr
  intro t _
  have hden : (((-c : ℝ) : ℂ) + ((-t : ℝ) : ℂ) * Complex.I) =
      -((c : ℂ) + (t : ℂ) * Complex.I) := by push_cast; ring
  dsimp only [f]
  rw [hden]
  simp only [Complex.ofReal_neg, mul_neg, neg_mul, div_neg]

/-- Above the jump, subtract the pole at zero and shift the remaining
entire integrand across the imaginary axis. -/
theorem perron_exp_vertical_tendsto_of_pos (u c : ℝ) (hu : 0 < u) (hc : 0 < c) :
    Tendsto (fun T : ℝ => ∫ t in -T..T,
      Complex.exp ((u : ℂ) * ((c : ℂ) + (t : ℂ) * Complex.I)) /
        ((c : ℂ) + (t : ℂ) * Complex.I)) atTop (𝓝 (2 * (Real.pi : ℂ))) := by
  let E (v : ℝ) (z : ℂ) := Complex.exp ((v : ℂ) * z) / z
  let f := dslope (fun z : ℂ => Complex.exp ((u : ℂ) * z)) 0
  have hdiff (z : ℂ) : DifferentiableAt ℂ (fun w : ℂ => Complex.exp ((u : ℂ) * w)) z := by
    fun_prop
  have hf (z : ℂ) : DifferentiableAt ℂ f z := by
    by_cases hz : z = 0
    · subst z
      apply AnalyticAt.differentiableAt
      apply Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt
      · filter_upwards [self_mem_nhdsWithin] with w hw
        exact (differentiableAt_dslope_of_ne hw).mpr (hdiff w)
      · exact continuousAt_dslope_same.mpr (hdiff 0)
    · exact (differentiableAt_dslope_of_ne hz).mpr (hdiff z)
  have hE (z : ℂ) (hz : z ≠ 0) : f z = E u z - E 0 z := by
    simp only [f, dslope_of_ne _ hz, slope_def_field, E, mul_zero, sub_zero, Complex.exp_zero,
      Complex.ofReal_zero, zero_mul, sub_div]
  have hInt (g : ℝ → ℂ) (hg : Continuous g) (hn : ∀ t, g t ≠ 0) (a b : ℝ) :
      (∫ t in a..b, f (g t)) = (∫ t in a..b, E u (g t)) - ∫ t in a..b, E 0 (g t) := by
    have hEc (v : ℝ) : Continuous (fun t => E v (g t)) :=
      ((Complex.continuous_exp.comp (continuous_const.mul hg)).div hg hn)
    simp_rw [hE _ (hn _)]
    exact intervalIntegral.integral_sub ((hEc u).intervalIntegrable a b)
      ((hEc 0).intervalIntegrable a b)
  have hline (d : ℝ) (hd : d ≠ 0) (T : ℝ) :
      (∫ t in -T..T, f ((d : ℂ) + (t : ℂ) * Complex.I)) =
        (∫ t in -T..T, E u ((d : ℂ) + (t : ℂ) * Complex.I)) -
        ∫ t in -T..T, E 0 ((d : ℂ) + (t : ℂ) * Complex.I) :=
    hInt _ (by fun_prop) (fun t hz => hd (by simpa [Complex.mul_re] using congrArg Complex.re hz)) _ _
  have hhorizontal (k : ℝ) (hk : |k| = 1) :
      Tendsto (fun T : ℝ => ∫ t in -c..c, f ((t : ℂ) + ((k * T : ℝ) : ℂ) * Complex.I))
        atTop (𝓝 0) := by
    have hlim := (perron_horizontal_tendsto_zero u (-c) c k hk).sub
      (perron_horizontal_tendsto_zero 0 (-c) c k hk)
    rw [sub_self] at hlim
    apply hlim.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with T hT
    have hk0 : k ≠ 0 := by intro hzero; simp [hzero] at hk
    have heq := hInt (fun t : ℝ => (t : ℂ) + ((k * T : ℝ) : ℂ) * Complex.I) (by fun_prop)
      (fun t hz => (mul_ne_zero hk0 hT.ne') (by simpa [Complex.mul_im] using congrArg Complex.im hz))
      (-c) c
    exact heq.symm
  have hleft (v : ℝ) (A : ℂ)
      (hA : Tendsto (fun T : ℝ => ∫ t in -T..T, E (-v) ((c : ℂ) + (t : ℂ) * Complex.I))
        atTop (𝓝 A)) :
      Tendsto (fun T : ℝ => ∫ t in -T..T, E v (((-c : ℝ) : ℂ) + (t : ℂ) * Complex.I))
        atTop (𝓝 (-A)) :=
    hA.neg.congr (fun T => (perron_exp_vertical_reflect v c T).symm)
  have hzero : Tendsto (fun T : ℝ => ∫ t in -T..T, E 0 ((c : ℂ) + (t : ℂ) * Complex.I))
      atTop (𝓝 (Real.pi : ℂ)) := perron_exp_vertical_tendsto_at_zero c hc
  have hL0 := hleft u 0 (perron_exp_vertical_tendsto_zero_of_neg (-u) c (neg_lt_zero.mpr hu) hc)
  have hLπ := hleft 0 (Real.pi : ℂ) (by simpa only [neg_zero] using hzero)
  have hLf : Tendsto (fun T : ℝ => ∫ t in -T..T, f (((-c : ℝ) : ℂ) + (t : ℂ) * Complex.I))
      atTop (𝓝 (Real.pi : ℂ)) := by
    have h := (hL0.sub hLπ).congr (fun T => (hline (-c) (neg_ne_zero.mpr hc.ne') T).symm)
    simpa only [neg_zero, zero_sub, neg_neg] using h
  obtain ⟨L, hL⟩ := perronOscillatoryKernel_tendsto_symmetric c u hc hu.ne'
  have hR : Tendsto (fun T : ℝ => ∫ t in -T..T, E u ((c : ℂ) + (t : ℂ) * Complex.I))
      atTop (𝓝 ((Real.exp (u * c) : ℂ) * L)) := by
    simp_rw [E, perron_exp_vertical_eq, intervalIntegral.integral_const_mul]
    exact hL.const_mul _
  have hRf := (hR.sub hzero).congr (fun T => (hline c hc.ne' T).symm)
  have heq := vertical_integral_limits_eq f (-c) c _ _ (fun z _ => hf z)
    hLf hRf
    (by simpa only [neg_mul, one_mul, Complex.ofReal_neg] using hhorizontal (-1) (by norm_num))
    (by simpa only [one_mul] using hhorizontal 1 (by norm_num))
  have hvalue : (Real.exp (u * c) : ℂ) * L = 2 * (Real.pi : ℂ) := by
    linear_combination -heq
  simpa only [E, hvalue] using hR

/-- The exact symmetric Perron limit, before division by 2π. -/
theorem perron_kernel_tendsto_step (x c : ℝ) (hx : 0 < x) (hc : 0 < c) :
    Tendsto (fun T : ℝ => ∫ t in -T..T,
      (x : ℂ) ^ ((c : ℂ) + (t : ℂ) * Complex.I) / ((c : ℂ) + (t : ℂ) * Complex.I))
      atTop (𝓝 (if x < 1 then 0 else if x = 1 then (Real.pi : ℂ) else 2 * (Real.pi : ℂ))) := by
  have heq (T : ℝ) : (∫ t in -T..T, (x : ℂ) ^ ((c : ℂ) + (t : ℂ) * Complex.I) /
      ((c : ℂ) + (t : ℂ) * Complex.I)) =
      ∫ t in -T..T, Complex.exp ((Real.log x : ℂ) * ((c : ℂ) + (t : ℂ) * Complex.I)) /
        ((c : ℂ) + (t : ℂ) * Complex.I) := by
    apply intervalIntegral.integral_congr
    intro t _
    simp only [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hx.ne'), ← Complex.ofReal_log hx.le]
  simp_rw [heq]
  rcases lt_trichotomy x 1 with h | rfl | h
  · simpa only [if_pos h] using perron_exp_vertical_tendsto_zero_of_neg (Real.log x) c
      (Real.log_neg hx h) hc
  · simp only [lt_irrefl, if_false, if_true, Real.log_one, Complex.ofReal_zero]
    exact perron_exp_vertical_tendsto_at_zero c hc
  · simpa only [if_neg (not_lt_of_gt h), if_neg h.ne'] using
      perron_exp_vertical_tendsto_of_pos (Real.log x) c (Real.log_pos h) hc

#print axioms vertical_integral_limits_eq
#print axioms perron_horizontal_tendsto_zero
#print axioms perron_exp_vertical_eq
#print axioms perronOscillatoryKernel_integral_symm
#print axioms perronOscillatoryKernel_limit_bound
#print axioms perron_exp_vertical_tendsto_zero_of_neg
#print axioms perronOscillatoryKernel_integral_zero
#print axioms perron_exp_vertical_tendsto_at_zero
#print axioms perron_exp_vertical_reflect
#print axioms perron_exp_vertical_tendsto_of_pos
#print axioms perron_kernel_tendsto_step
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory
open scoped Interval Topology

/-- The symmetric finite-height Perron integral, before normalization. -/
noncomputable def perronTruncatedKernel (x c T : ℝ) : ℂ :=
  ∫ t in -T..T, (x : ℂ) ^ ((c : ℂ) + (t : ℂ) * Complex.I) /
    ((c : ℂ) + (t : ℂ) * Complex.I)

/-- The unnormalized Perron step, taking its half value at the jump. -/
noncomputable def perronStep (x : ℝ) : ℂ :=
  if x < 1 then 0 else if x = 1 then (Real.pi : ℂ) else 2 * (Real.pi : ℂ)

/-- For an absolutely convergent Dirichlet series, the finite-height
integral can be taken term by term. The term of index zero is omitted. -/
theorem LSeries_perron_truncated (f : ℕ → ℂ) (x c T : ℝ)
    (hx : 0 < x) (hc : 0 < c) (hf : LSeriesSummable f (c : ℂ)) :
    (∫ t in -T..T, (x : ℂ) ^ ((c : ℂ) + (t : ℂ) * Complex.I) /
      ((c : ℂ) + (t : ℂ) * Complex.I) * LSeries f ((c : ℂ) + (t : ℂ) * Complex.I)) =
    ∑' n : ℕ, if n = 0 then 0 else f n * perronTruncatedKernel (x / (n : ℝ)) c T := by
  let z (t : ℝ) : ℂ := (c : ℂ) + (t : ℂ) * Complex.I
  let K (y t : ℝ) : ℂ := (y : ℂ) ^ z t / z t
  have hzre (t : ℝ) : (z t).re = c := by simp [z, Complex.mul_re]
  have hKn (t : ℝ) : ‖K x t‖ ≤ x ^ c / c := by
    have hb : c ≤ ‖z t‖ := hzre t ▸ Complex.re_le_norm (z t)
    dsimp only [K]
    rw [norm_div, Complex.norm_cpow_eq_rpow_re_of_pos hx, hzre]
    exact div_le_div_of_nonneg_left (Real.rpow_nonneg hx.le _) hc hb
  have hKc (y : ℝ) (hy : 0 < y) : Continuous (K y) := by
    simp_rw [K, z, perron_kernel_eq_factor y c _ hy]
    exact continuous_const.mul (continuous_perronOscillatoryKernel c (Real.log y) hc)
  let F (n : ℕ) : C(ℝ, ℂ) :=
    ⟨fun t => if n = 0 then 0 else f n * K (x / (n : ℝ)) t, by
      split_ifs with hn
      · exact continuous_const
      · exact continuous_const.mul (hKc _ (div_pos hx (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn))))⟩
  have hcpow (n : ℕ) (hn : n ≠ 0) (t : ℝ) :
      ((x / (n : ℝ) : ℝ) : ℂ) ^ z t * (n : ℂ) ^ z t = (x : ℂ) ^ z t := by
    have hn' : 0 < (n : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn)
    rw [← Complex.ofReal_natCast, ← Complex.mul_cpow_ofReal_nonneg
      (div_nonneg hx.le hn'.le) hn'.le, ← Complex.ofReal_mul, div_mul_cancel₀ _ hn'.ne']
  have hF (n : ℕ) (t : ℝ) : F n t = K x t * LSeries.term f (z t) n := by
    by_cases hn : n = 0
    · simp [F, hn]
    · have hnc : (n : ℂ) ^ z t ≠ 0 := Complex.cpow_ne_zero_iff.mpr (Or.inl (Nat.cast_ne_zero.mpr hn))
      have he := (eq_div_iff hnc).mpr (hcpow n hn t)
      change (if n = 0 then 0 else f n * K (x / (n : ℝ)) t) = _
      rw [if_neg hn, LSeries.term_of_ne_zero hn]
      dsimp only [K]
      rw [he]
      ring
  let I : TopologicalSpace.Compacts ℝ := ⟨uIcc (-T) T, isCompact_uIcc⟩
  have hmajor : Summable (fun n => ‖LSeries.term f (c : ℂ) n‖ * (x ^ c / c)) :=
    (summable_norm_iff.mpr hf).mul_right _
  have hsum : Summable (fun n => ‖(F n).restrict I‖) := by
    refine hmajor.of_nonneg_of_le (fun _ => norm_nonneg _) fun n => ?_
    apply (ContinuousMap.norm_le ((F n).restrict I) (mul_nonneg (norm_nonneg _)
      (div_nonneg (Real.rpow_nonneg hx.le _) hc.le))).mpr
    intro t
    change ‖F n t‖ ≤ _
    rw [hF, norm_mul, mul_comm ‖K x t‖]
    have hn : ‖LSeries.term f (z t) n‖ = ‖LSeries.term f (c : ℂ) n‖ := by
      rw [LSeries.norm_term_eq, LSeries.norm_term_eq, hzre, Complex.ofReal_re]
    rw [hn]
    exact mul_le_mul_of_nonneg_left (hKn t) (norm_nonneg _)
  have hswap := intervalIntegral.tsum_intervalIntegral_eq_of_summable_norm
    (a := -T) (b := T) (f := F) hsum
  change (∫ t in -T..T, K x t * LSeries f (z t)) = _
  calc
    _ = ∫ t in -T..T, ∑' n : ℕ, F n t := by
      simp_rw [hF, tsum_mul_left, LSeries]
    _ = ∑' n : ℕ, ∫ t in -T..T, F n t := hswap.symm
    _ = _ := by
      apply tsum_congr
      intro n
      by_cases hn : n = 0
      · simp [F, hn]
      · simp [F, hn, K, z, perronTruncatedKernel, intervalIntegral.integral_const_mul]

/-- The truncated Perron integral of the negative logarithmic derivative
of zeta is the sum of the von Mangoldt weights times their kernels. -/
theorem vonMangoldt_perron_truncated (x c T : ℝ) (hx : 0 < x) (hc : 1 < c) :
    (∫ t in -T..T, (x : ℂ) ^ ((c : ℂ) + (t : ℂ) * Complex.I) /
      ((c : ℂ) + (t : ℂ) * Complex.I) *
      (-deriv riemannZeta ((c : ℂ) + (t : ℂ) * Complex.I) /
        riemannZeta ((c : ℂ) + (t : ℂ) * Complex.I))) =
    ∑' n : ℕ, (ArithmeticFunction.vonMangoldt n : ℂ) * perronTruncatedKernel (x / (n : ℝ)) c T := by
  have h := LSeries_perron_truncated (fun n => (ArithmeticFunction.vonMangoldt n : ℂ))
    x c T hx (zero_lt_one.trans hc) (ArithmeticFunction.LSeriesSummable_vonMangoldt (by simpa))
  have hL (t : ℝ) : LSeries (fun n => (ArithmeticFunction.vonMangoldt n : ℂ))
      ((c : ℂ) + (t : ℂ) * Complex.I) =
        -deriv riemannZeta ((c : ℂ) + (t : ℂ) * Complex.I) /
          riemannZeta ((c : ℂ) + (t : ℂ) * Complex.I) :=
    ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div (by simpa [Complex.mul_re] using hc)
  simp_rw [hL] at h
  rw [h]
  apply tsum_congr
  intro n
  by_cases hn : n = 0 <;> simp [hn]

/-- The symmetric Perron truncation differs from the step by at most
twice the positive-height tail bound, away from the jump. -/
theorem perronTruncatedKernel_sub_step_bound (x c T : ℝ)
    (hx : 0 < x) (hx1 : x ≠ 1) (hc : 0 < c) (hT : 0 < T) :
    ‖perronTruncatedKernel x c T - perronStep x‖ ≤ (x ^ c : ℝ) * (4 / (|Real.log x| * T)) := by
  let u := Real.log x
  let P : ℝ → ℂ := fun b => ∫ t in (0 : ℝ)..b, perronOscillatoryKernel c u t
  have hu : u ≠ 0 := by
    intro he
    exact hx1 ((Real.exp_log hx).symm.trans (by simp [u, he]))
  have hscale (b : ℝ) : perronTruncatedKernel x c b =
      (x ^ c : ℝ) * ((starRingEnd ℂ) (P b) + P b) := by
    simp_rw [perronTruncatedKernel, perron_kernel_eq_factor x c _ hx, intervalIntegral.integral_const_mul]
    rw [perronOscillatoryKernel_integral_symm c u b hc]
  have hcont := continuous_perronOscillatoryKernel c u hc
  have hdiff (b : ℝ) (hb : T ≤ b) :
      ‖perronTruncatedKernel x c b - perronTruncatedKernel x c T‖ ≤
        (x ^ c : ℝ) * (4 / (|u| * T)) := by
    have hP : P b - P T = ∫ t in T..b, perronOscillatoryKernel c u t := by
      dsimp [P]
      rw [← intervalIntegral.integral_add_adjacent_intervals (hcont.intervalIntegrable 0 T)
        (hcont.intervalIntegrable T b), add_sub_cancel_left]
    have heq : (starRingEnd ℂ) (P b) + P b - ((starRingEnd ℂ) (P T) + P T) =
        (starRingEnd ℂ) (P b - P T) + (P b - P T) := by
      rw [map_sub]
      ring
    rw [hscale, hscale, ← mul_sub, heq, norm_mul, Complex.norm_real,
      Real.norm_of_nonneg (Real.rpow_nonneg hx.le _)]
    apply mul_le_mul_of_nonneg_left _ (Real.rpow_nonneg hx.le _)
    have hBd : ‖P b - P T‖ ≤ 2 / (|u| * T) := by
      rw [hP]
      exact perronOscillatoryKernel_tail_bound c u T b hc hu hT hb
    refine (norm_add_le _ _).trans ?_
    rw [RCLike.norm_conj]
    exact (add_le_add hBd hBd).trans_eq (by rw [← add_div]; norm_num)
  have hlim : Tendsto (perronTruncatedKernel x c) atTop (𝓝 (perronStep x)) :=
    perron_kernel_tendsto_step x c hx hc
  rw [norm_sub_rev]
  exact le_of_tendsto (hlim.sub tendsto_const_nhds).norm
    ((eventually_ge_atTop T).mono hdiff)

/-- When the Dirichlet index is at least twice the cutoff, the Perron
kernel obeys a bound with a fixed logarithmic denominator. -/
theorem perronTruncatedKernel_far_right_bound (x c T : ℝ) (n : ℕ)
    (hx : 0 < x) (hn : 2 * x ≤ (n : ℝ)) (hc : 0 < c) (hT : 0 < T) :
    ‖perronTruncatedKernel (x / (n : ℝ)) c T‖ ≤
      ((x / (n : ℝ)) ^ c : ℝ) * (4 / (Real.log 2 * T)) := by
  have hnpos : 0 < (n : ℝ) := by linarith
  let y := x / (n : ℝ)
  have hy : 0 < y := div_pos hx hnpos
  have hyhalf : y ≤ 1 / 2 := (div_le_iff₀ hnpos).mpr (by linarith)
  have hy1 : y < 1 := hyhalf.trans_lt (by norm_num)
  have hlog : Real.log 2 ≤ |Real.log y| := by
    have h := Real.log_le_log hy hyhalf
    rw [one_div, Real.log_inv] at h
    rw [abs_of_neg (Real.log_neg hy hy1)]
    linarith
  have hbound := perronTruncatedKernel_sub_step_bound y c T hy hy1.ne hc hT
  simp only [perronStep, if_pos hy1, sub_zero] at hbound
  exact hbound.trans (mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_left (by norm_num) (mul_pos (Real.log_pos (by norm_num)) hT)
      (mul_le_mul_of_nonneg_right hlog hT.le)) (Real.rpow_nonneg hy.le _))

#print axioms LSeries_perron_truncated
#print axioms vonMangoldt_perron_truncated
#print axioms perronTruncatedKernel_sub_step_bound
#print axioms perronTruncatedKernel_far_right_bound
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory
open scoped Interval Topology

/-- The jump contributes a half weight with a finite-height error at most 2c/T. -/
theorem perronTruncatedKernel_at_jump_bound (c T : ℝ) (hc : 0 < c) (hT : 0 < T) :
    ‖perronTruncatedKernel 1 c T - perronStep 1‖ ≤ 2 * c / T := by
  have heq : perronTruncatedKernel 1 c T = ((2 * Real.arctan (T / c) : ℝ) : ℂ) := by
    simpa [perronTruncatedKernel, perronOscillatoryKernel] using
      perronOscillatoryKernel_integral_zero c T hc
  rw [heq, show perronStep 1 = (Real.pi : ℂ) by simp [perronStep],
    ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
  have hpos : 0 < T / c := div_pos hT hc
  have hi := Real.arctan_inv_of_pos hpos
  rw [inv_div] at hi
  have harctan (z : ℝ) (hz : 0 ≤ z) : Real.arctan z ≤ z := by
    rw [← sub_zero (Real.arctan z), ← Real.arctan_zero, ← integral_inv_one_add_sq]
    calc
      (∫ t in (0 : ℝ)..z, (1 + t ^ 2)⁻¹) ≤ ∫ _ in (0 : ℝ)..z, (1 : ℝ) :=
        intervalIntegral.integral_mono_on hz
          ((continuous_const.add (continuous_id.pow 2)).inv₀ (fun t => by positivity)
            |>.intervalIntegrable 0 z)
          (intervalIntegrable_const) (fun t _ => inv_le_one_of_one_le₀ (by linarith [sq_nonneg t]))
      _ = z := by simp
  have hn : 0 ≤ Real.arctan (c / T) := by
    simpa using Real.arctan_le_arctan (div_nonneg hc.le hT.le)
  rw [show 2 * Real.arctan (T / c) - Real.pi = -(2 * Real.arctan (c / T)) by linarith,
    abs_neg, abs_of_nonneg (mul_nonneg (by norm_num) hn)]
  rw [mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (harctan _ (div_nonneg hc.le hT.le)) (by norm_num)

/-- The logarithmic separation controls the relative distance on either side of the jump. -/
theorem div_max_le_abs_log_div (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    |x - y| / max x y ≤ |Real.log (x / y)| := by
  rcases le_total x y with h | h
  · have hxy := (div_le_one hy).mpr h
    have hl := Real.log_le_sub_one_of_pos (div_pos hx hy)
    rw [max_eq_right h, abs_of_nonpos (sub_nonpos.mpr h),
      abs_of_nonpos (Real.log_nonpos (div_pos hx hy).le hxy)]
    rw [neg_sub, sub_div, div_self hy.ne']
    linarith
  · have hl := Real.log_le_sub_one_of_pos (div_pos hy hx)
    rw [Real.log_div hy.ne' hx.ne'] at hl
    rw [max_eq_left h, abs_of_nonneg (sub_nonneg.mpr h),
      Real.log_div hx.ne' hy.ne', abs_of_nonneg (sub_nonneg.mpr (Real.log_le_log hy h)),
      sub_div, div_self hx.ne']
    linarith

/-- An explicit coefficient of 1/T for the weighted Perron error. The jump,
the nearby indices, and the infinite right tail have separate bounds. -/
noncomputable def perronSeriesErrorMajorant (f : ℕ → ℂ) (x c : ℝ) (n : ℕ) : ℝ :=
  if n = 0 then 0 else
    if 2 * x ≤ (n : ℝ) then ‖LSeries.term f (c : ℂ) n‖ * (x ^ c * (4 / Real.log 2))
    else if x = (n : ℝ) then ‖f n‖ * (2 * c)
    else ‖f n‖ * ((x / (n : ℝ)) ^ c * (4 / (|x - n| / max x n)))

/-- The infinitely many tail coefficients are summable by absolute convergence
on the original vertical line. -/
theorem summable_perronSeriesErrorMajorant (f : ℕ → ℂ) (x c : ℝ) (hx : 0 < x)
    (hf : LSeriesSummable f (c : ℂ)) : Summable (perronSeriesErrorMajorant f x c) := by
  let N := ⌈2 * x⌉₊
  have hN : 2 * x ≤ (N : ℝ) := Nat.le_ceil _
  have hs := (summable_norm_iff.mpr hf).mul_right (x ^ c * (4 / Real.log 2))
  apply (summable_nat_add_iff N).mp
  apply ((summable_nat_add_iff N).mpr hs).congr
  intro k
  have hfar : 2 * x ≤ ((k + N : ℕ) : ℝ) :=
    hN.trans (Nat.cast_le.mpr (Nat.le_add_left _ _))
  have hn : k + N ≠ 0 := by
    intro h
    rw [h, Nat.cast_zero] at hfar
    linarith
  simp only [perronSeriesErrorMajorant, if_neg hn, if_pos hfar]

/-- The three coefficient bounds apply to every summand, including the jump. -/
theorem perronSeriesError_le_majorant (f : ℕ → ℂ) (x c T : ℝ) (n : ℕ)
    (hx : 0 < x) (hc : 0 < c) (hT : 0 < T) :
    ‖(if n = 0 then 0 else f n *
      (perronTruncatedKernel (x / (n : ℝ)) c T - perronStep (x / (n : ℝ))))‖ ≤
      perronSeriesErrorMajorant f x c n / T := by
  by_cases hn : n = 0
  · simp [hn, perronSeriesErrorMajorant]
  have hnpos : 0 < (n : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn)
  have hy : 0 < x / (n : ℝ) := div_pos hx hnpos
  rw [if_neg hn, norm_mul, perronSeriesErrorMajorant, if_neg hn]
  split_ifs with hfar heq
  · have hlt : x / (n : ℝ) < 1 := (div_lt_one hnpos).mpr (by linarith)
    rw [perronStep, if_pos hlt, sub_zero]
    refine (mul_le_mul_of_nonneg_left
      (perronTruncatedKernel_far_right_bound x c T n hx hfar hc hT) (norm_nonneg _)).trans_eq ?_
    rw [LSeries.norm_term_eq, if_neg hn, Complex.ofReal_re, Real.div_rpow hx.le hnpos.le]
    ring
  · have hdiv : x / (n : ℝ) = 1 := (div_eq_one_iff_eq hnpos.ne').mpr heq
    rw [hdiv, mul_div_assoc]
    exact mul_le_mul_of_nonneg_left (perronTruncatedKernel_at_jump_bound c T hc hT) (norm_nonneg _)
  · have hdiv : x / (n : ℝ) ≠ 1 := fun h => heq ((div_eq_one_iff_eq hnpos.ne').mp h)
    have hd : 0 < |x - (n : ℝ)| / max x (n : ℝ) :=
      div_pos (abs_pos.mpr (sub_ne_zero.mpr heq)) (lt_max_iff.mpr (Or.inl hx))
    have hgap := div_max_le_abs_log_div x n hx hnpos
    refine (mul_le_mul_of_nonneg_left (perronTruncatedKernel_sub_step_bound
      _ c T hy hdiv hc hT) (norm_nonneg _)).trans ?_
    calc
      _ ≤ ‖f n‖ * ((x / (n : ℝ)) ^ c * (4 / ((|x - n| / max x n) * T))) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
          (div_le_div_of_nonneg_left (by norm_num) (mul_pos hd hT)
            (mul_le_mul_of_nonneg_right hgap hT.le)) (Real.rpow_nonneg hy.le _)) (norm_nonneg _)
      _ = _ := by ring

/-- The finite-height series differs from its step sum by at most the
sum of the error coefficients divided by the height. -/
theorem perronSeries_sub_step_bound (f : ℕ → ℂ) (x c T : ℝ)
    (hx : 0 < x) (hc : 0 < c) (hT : 0 < T) (hf : LSeriesSummable f (c : ℂ)) :
    ‖(∑' n : ℕ, if n = 0 then 0 else f n * perronTruncatedKernel (x / (n : ℝ)) c T) -
      (∑' n : ℕ, if n = 0 then 0 else f n * perronStep (x / (n : ℝ)))‖ ≤
      (∑' n : ℕ, perronSeriesErrorMajorant f x c n) / T := by
  let A (n : ℕ) := if n = 0 then 0 else f n * perronTruncatedKernel (x / (n : ℝ)) c T
  let B (n : ℕ) := if n = 0 then 0 else f n * perronStep (x / (n : ℝ))
  have hB : Summable B := by
    apply summable_of_ne_finset_zero (s := Finset.range (⌊x⌋₊ + 1))
    intro n hn
    have hcast : ((⌊x⌋₊ + 1 : ℕ) : ℝ) ≤ n :=
      Nat.cast_le.mpr (Nat.le_of_not_gt (fun h => hn (Finset.mem_range.mpr h)))
    have hxn : x < (n : ℝ) := (Nat.lt_floor_add_one x).trans_le (by simpa using hcast)
    have hy : x / (n : ℝ) < 1 := (div_lt_one (hx.trans hxn)).mpr hxn
    simp [B, perronStep, hy]
  have hM := (summable_perronSeriesErrorMajorant f x c hx hf).hasSum.div_const T
  have hAB (n : ℕ) : ‖A n - B n‖ ≤ perronSeriesErrorMajorant f x c n / T := by
    by_cases hn : n = 0
    · simpa only [A, B, if_pos hn, sub_zero] using
        perronSeriesError_le_majorant f x c T n hx hc hT
    · simpa only [A, B, if_neg hn, ← mul_sub] using
        perronSeriesError_le_majorant f x c T n hx hc hT
  have hD := Summable.of_norm_bounded _ hM.summable hAB
  have hA : Summable A := by simpa only [sub_add_cancel] using hD.add hB
  change ‖(∑' n, A n) - (∑' n, B n)‖ ≤ _
  rw [← hA.tsum_sub hB]
  exact hD.hasSum.norm_le_of_bounded hM hAB

/-- In the Perron step sum, the last von Mangoldt weight is halved exactly
when the real cutoff is an integer. -/
theorem vonMangoldt_perron_step (x : ℝ) (hx : 0 < x) :
    (∑' n : ℕ, (ArithmeticFunction.vonMangoldt n : ℂ) * perronStep (x / (n : ℝ))) =
      2 * (Real.pi : ℂ) * (chebyshevPsi x : ℂ) -
        if x = (⌊x⌋₊ : ℝ) then (Real.pi : ℂ) * (ArithmeticFunction.vonMangoldt ⌊x⌋₊ : ℂ)
        else 0 := by
  rw [tsum_eq_sum (s := Finset.range (⌊x⌋₊ + 1))]
  · have hterm (n : ℕ) (hn : n ∈ Finset.range (⌊x⌋₊ + 1)) :
        (ArithmeticFunction.vonMangoldt n : ℂ) * perronStep (x / (n : ℝ)) =
          2 * (Real.pi : ℂ) * (ArithmeticFunction.vonMangoldt n : ℂ) -
            if x = (⌊x⌋₊ : ℝ) ∧ n = ⌊x⌋₊ then
              (Real.pi : ℂ) * (ArithmeticFunction.vonMangoldt n : ℂ) else 0 := by
      by_cases hzero : n = 0
      · subst n
        simp
      have hnpos : 0 < (n : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hzero)
      have hfloor : n ≤ ⌊x⌋₊ := Nat.le_of_lt_succ (Finset.mem_range.mp hn)
      have hle : (n : ℝ) ≤ x := (Nat.le_floor_iff hx.le).mp hfloor
      have hnotlt : ¬ x / (n : ℝ) < 1 := not_lt.mpr ((one_le_div hnpos).mpr hle)
      have hiff : x / (n : ℝ) = 1 ↔ x = (⌊x⌋₊ : ℝ) ∧ n = ⌊x⌋₊ := by
        rw [div_eq_one_iff_eq hnpos.ne']
        constructor
        · intro he
          have hn' : n = ⌊x⌋₊ := by rw [he, Nat.floor_natCast]
          exact ⟨by rw [← hn', he], hn'⟩
        · rintro ⟨he, rfl⟩
          exact he
      simp only [perronStep, if_neg hnotlt, hiff]
      split_ifs <;> ring
    rw [Finset.sum_congr rfl hterm, Finset.sum_sub_distrib, ← Finset.mul_sum]
    rw [chebyshevPsi, Complex.ofReal_sum]
    by_cases he : x = (⌊x⌋₊ : ℝ)
    · simp only [if_pos he, and_iff_right he, Finset.sum_ite_eq', Finset.mem_range,
        Nat.lt_succ_self, if_true]
    · have hn (n : ℕ) : ¬ (x = (⌊x⌋₊ : ℝ) ∧ n = ⌊x⌋₊) := fun h => he h.1
      simp only [if_neg he, if_neg (hn _), Finset.sum_const_zero, sub_zero]
  · intro n hn
    have hcast : ((⌊x⌋₊ + 1 : ℕ) : ℝ) ≤ n :=
      Nat.cast_le.mpr (Nat.le_of_not_gt (fun h => hn (Finset.mem_range.mpr h)))
    have hxn : x < (n : ℝ) := (Nat.lt_floor_add_one x).trans_le (by simpa using hcast)
    have hy : x / (n : ℝ) < 1 := (div_lt_one (hx.trans hxn)).mpr hxn
    simp [perronStep, hy]

/-- The zeta Perron integrand, before normalizing the contour integral. -/
noncomputable def zetaPerronIntegrand (x : ℝ) (z : ℂ) : ℂ :=
  (x : ℂ) ^ z / z * (-deriv riemannZeta z / riemannZeta z)

/-- The unnormalized vertical zeta integral used in Perron inversion. -/
noncomputable def vonMangoldtPerronIntegral (x c T : ℝ) : ℂ :=
  ∫ t in -T..T, zetaPerronIntegrand x ((c : ℂ) + (t : ℂ) * Complex.I)

/-- The Chebyshev sum with half of the last weight removed at integers. -/
noncomputable def halfWeightedChebyshevPsi (x : ℝ) : ℝ :=
  chebyshevPsi x - if x = (⌊x⌋₊ : ℝ) then ArithmeticFunction.vonMangoldt ⌊x⌋₊ / 2 else 0

/-- For each positive cutoff, the truncated integral recovers the
half-weighted Chebyshev sum with an explicit error coefficient over T. -/
theorem vonMangoldtPerronIntegral_sub_psi_bound (x c T : ℝ)
    (hx : 0 < x) (hc : 1 < c) (hT : 0 < T) :
    ‖vonMangoldtPerronIntegral x c T - 2 * (Real.pi : ℂ) * (halfWeightedChebyshevPsi x : ℂ)‖ ≤
      (∑' n : ℕ, perronSeriesErrorMajorant (fun k => (ArithmeticFunction.vonMangoldt k : ℂ))
        x c n) / T := by
  have h := perronSeries_sub_step_bound (fun n => (ArithmeticFunction.vonMangoldt n : ℂ))
    x c T hx (zero_lt_one.trans hc) hT
    (ArithmeticFunction.LSeriesSummable_vonMangoldt (by simpa))
  have hzero (n : ℕ) (z : ℂ) :
      (if n = 0 then 0 else (ArithmeticFunction.vonMangoldt n : ℂ) * z) =
        (ArithmeticFunction.vonMangoldt n : ℂ) * z := by
    by_cases hn : n = 0 <;> simp [hn]
  simp_rw [hzero, ← vonMangoldt_perron_truncated x c T hx hc, vonMangoldt_perron_step x hx] at h
  unfold vonMangoldtPerronIntegral zetaPerronIntegrand
  convert h using 2
  unfold halfWeightedChebyshevPsi
  split_ifs <;> push_cast <;> ring

/-- Perron inversion converges to the unnormalized half-weighted Chebyshev sum. -/
theorem vonMangoldtPerronIntegral_tendsto_psi (x c : ℝ) (hx : 0 < x) (hc : 1 < c) :
    Tendsto (vonMangoldtPerronIntegral x c) atTop
      (𝓝 (2 * (Real.pi : ℂ) * (halfWeightedChebyshevPsi x : ℂ))) := by
  have hbound := (eventually_gt_atTop (0 : ℝ)).mono
    (fun T hT => vonMangoldtPerronIntegral_sub_psi_bound x c T hx hc hT)
  have hlim (C : ℝ) : Tendsto (fun T : ℝ => C / T) atTop (𝓝 0) := by
    simpa only [div_eq_mul_inv, mul_zero] using (tendsto_inv_atTop_zero.const_mul C)
  exact tendsto_iff_norm_sub_tendsto_zero.mpr (squeeze_zero' (Eventually.of_forall (fun _ =>
    norm_nonneg _)) hbound (hlim _))

#print axioms perronTruncatedKernel_at_jump_bound
#print axioms div_max_le_abs_log_div
#print axioms summable_perronSeriesErrorMajorant
#print axioms perronSeriesError_le_majorant
#print axioms perronSeries_sub_step_bound
#print axioms vonMangoldt_perron_step
#print axioms vonMangoldtPerronIntegral_sub_psi_bound
#print axioms vonMangoldtPerronIntegral_tendsto_psi
end RiemannResearch

namespace RiemannResearch
open Filter Set
open scoped Topology

/-- On the two sides of a half-integer the reciprocal distances run
through the same list, and each is bounded by twice a harmonic summand. -/
theorem halfInteger_reciprocal_distances_le (m : ℕ) :
    (∑ n ∈ Finset.range (2 * (m + 1)), |(m : ℝ) + 1 / 2 - n|⁻¹) ≤
      4 * (1 + Real.log ((m : ℝ) + 1)) := by
  let f (n : ℕ) := |(m : ℝ) + 1 / 2 - n|⁻¹
  have hleft : (∑ n ∈ Finset.range (m + 1), f n) =
      ∑ j ∈ Finset.range (m + 1), ((j : ℝ) + 1 / 2)⁻¹ := by
    rw [← Finset.sum_range_reflect f (m + 1)]
    apply Finset.sum_congr rfl
    intro j hj
    have hle : j ≤ m := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
    have hd : (m : ℝ) + 1 / 2 - ((m + 1 - 1 - j : ℕ) : ℝ) = (j : ℝ) + 1 / 2 := by
      rw [Nat.add_sub_cancel, Nat.cast_sub hle]
      ring
    simp only [f, hd, abs_of_nonneg (show 0 ≤ (j : ℝ) + 1 / 2 by positivity)]
  have hright : (∑ n ∈ Finset.range (m + 1), f (m + 1 + n)) =
      ∑ j ∈ Finset.range (m + 1), ((j : ℝ) + 1 / 2)⁻¹ := by
    apply Finset.sum_congr rfl
    intro j _
    have hd : (m : ℝ) + 1 / 2 - ((m + 1 + j : ℕ) : ℝ) = -((j : ℝ) + 1 / 2) := by
      push_cast
      ring
    simp only [f, hd, abs_neg, abs_of_nonneg (show 0 ≤ (j : ℝ) + 1 / 2 by positivity)]
  have hsum : (∑ j ∈ Finset.range (m + 1), ((j : ℝ) + 1 / 2)⁻¹) ≤
      2 * (1 + Real.log ((m : ℝ) + 1)) := by
    calc
      _ ≤ ∑ j ∈ Finset.range (m + 1), 2 * ((j : ℝ) + 1)⁻¹ := by
        apply Finset.sum_le_sum
        intro j _
        have hj : 0 ≤ (j : ℝ) := Nat.cast_nonneg _
        rw [inv_eq_one_div, inv_eq_one_div, mul_one_div]
        exact (div_le_div_iff₀ (by positivity) (by positivity)).mpr (by linarith)
      _ = 2 * (harmonic (m + 1) : ℝ) := by
        rw [← Finset.mul_sum, harmonic]
        push_cast
        rfl
      _ ≤ _ := by
        simpa only [Nat.cast_add, Nat.cast_one] using
          mul_le_mul_of_nonneg_left (harmonic_le_one_add_log (m + 1)) (by norm_num : (0 : ℝ) ≤ 2)
  change (∑ n ∈ Finset.range (2 * (m + 1)), f n) ≤ _
  rw [two_mul, Finset.sum_range_add, hleft, hright]
  linarith [hsum]

/-- Every half-integer cutoff with nonnegative integer part is positive
and stays off the jump of every positive integer Dirichlet term. -/
theorem halfInteger_ne_natCast (m n : ℕ) : (m : ℝ) + 1 / 2 ≠ (n : ℝ) := by
  intro h
  have hf : ⌊(m : ℝ) + 1 / 2⌋₊ = m := by
    apply (Nat.floor_eq_iff (by positivity)).mpr
    constructor <;> linarith
  rw [h, Nat.floor_natCast] at hf
  rw [hf] at h
  linarith

/-- The finite part of the majorant uses reciprocal distances. The other
indices are controlled directly by the absolutely convergent Dirichlet series. -/
theorem perronMajorant_halfInteger_term_le (m n : ℕ) (c : ℝ) (hc : 1 < c) (hc₂ : c ≤ 2) :
    let x : ℝ := (m : ℝ) + 1 / 2
    let f : ℕ → ℂ := fun k => (ArithmeticFunction.vonMangoldt k : ℂ)
    perronSeriesErrorMajorant f x c n ≤
      ‖LSeries.term f (c : ℂ) n‖ * (x ^ c * (8 + 4 / Real.log 2)) +
      if n < 2 * (m + 1) then (32 * x * Real.log (2 * x)) * |x - n|⁻¹ else 0 := by
  let x : ℝ := (m : ℝ) + 1 / 2
  let f : ℕ → ℂ := fun k => (ArithmeticFunction.vonMangoldt k : ℂ)
  change perronSeriesErrorMajorant f x c n ≤
    ‖LSeries.term f (c : ℂ) n‖ * (x ^ c * (8 + 4 / Real.log 2)) +
    if n < 2 * (m + 1) then (32 * x * Real.log (2 * x)) * |x - n|⁻¹ else 0
  have hx : 0 < x := by dsimp [x]; positivity
  have h2x : 1 ≤ 2 * x := by dsimp [x]; linarith [Nat.cast_nonneg (α := ℝ) m]
  have hlog : 0 ≤ Real.log (2 * x) := Real.log_nonneg h2x
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hmain : 0 ≤ ‖LSeries.term f (c : ℂ) n‖ * (x ^ c * (8 + 4 / Real.log 2)) := by
    positivity
  have hnear : 0 ≤ (if n < 2 * (m + 1) then
      (32 * x * Real.log (2 * x)) * |x - n|⁻¹ else 0) := by
    split_ifs <;> positivity
  by_cases hn : n = 0
  · rw [perronSeriesErrorMajorant, if_pos hn]
    exact add_nonneg hmain hnear
  have hnpos : 0 < (n : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn)
  have hne : x ≠ (n : ℝ) := halfInteger_ne_natCast m n
  rw [perronSeriesErrorMajorant, if_neg hn]
  by_cases hfar : 2 * x ≤ (n : ℝ)
  · rw [if_pos hfar]
    refine le_add_of_le_of_nonneg ?_ hnear
    gcongr
    linarith
  rw [if_neg hfar, if_neg hne]
  by_cases hleft : 2 * (n : ℝ) ≤ x
  · have hnle : (n : ℝ) ≤ x := by linarith
    have hgap : (1 / 2 : ℝ) ≤ |x - (n : ℝ)| / max x (n : ℝ) := by
      rw [max_eq_left hnle, abs_of_nonneg (sub_nonneg.mpr hnle), le_div_iff₀ hx]
      have hh : (n : ℝ) ≤ x / 2 :=
        (le_div_iff₀ (by norm_num)).mpr (by simpa only [mul_comm] using hleft)
      calc
        (1 / 2 : ℝ) * x = x - x / 2 := by ring
        _ ≤ x - (n : ℝ) := sub_le_sub_left hh _
    have hrec : 4 / (|x - (n : ℝ)| / max x (n : ℝ)) ≤ 8 := by
      have h := div_le_div_of_nonneg_left (show (0 : ℝ) ≤ 4 by norm_num)
        (show (0 : ℝ) < 1 / 2 by norm_num) hgap
      norm_num at h ⊢
      exact h
    refine le_add_of_le_of_nonneg ?_ hnear
    calc
      _ ≤ ‖f n‖ * ((x / (n : ℝ)) ^ c * 8) := by gcongr
      _ = ‖LSeries.term f (↑c) n‖ * (x ^ c * 8) := by
        rw [LSeries.norm_term_eq, if_neg hn, Complex.ofReal_re, Real.div_rpow hx.le hnpos.le]
        ring
      _ ≤ _ := by
        gcongr
        exact le_add_of_nonneg_right (div_nonneg (by norm_num) hlog2.le)
  · have hnt : (n : ℝ) < 2 * x := lt_of_not_ge hfar
    have hindex : n < 2 * (m + 1) := by
      have h : (n : ℝ) < ((2 * (m + 1) : ℕ) : ℝ) := by
        push_cast
        dsimp [x] at hnt
        linarith
      exact_mod_cast h
    rw [if_pos hindex]
    refine le_add_of_nonneg_of_le hmain ?_
    have hy : (x / (n : ℝ)) ^ c ≤ 4 := by
      calc
        _ ≤ (2 : ℝ) ^ c := Real.rpow_le_rpow (div_nonneg hx.le hnpos.le)
          ((div_le_iff₀ hnpos).mpr (le_of_not_ge hleft)) (by linarith)
        _ ≤ (2 : ℝ) ^ (2 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by norm_num) hc₂
        _ = 4 := by norm_num
    have hΛ : ‖f n‖ ≤ Real.log (2 * x) := by
      rw [show f n = (ArithmeticFunction.vonMangoldt n : ℂ) by rfl, Complex.norm_real,
        Real.norm_of_nonneg ArithmeticFunction.vonMangoldt_nonneg]
      exact ArithmeticFunction.vonMangoldt_le_log.trans (Real.log_le_log hnpos hnt.le)
    have hmax : max x (n : ℝ) ≤ 2 * x := max_le (by linarith) hnt.le
    calc
      _ = ‖f n‖ * ((x / (n : ℝ)) ^ c * (4 * max x (n : ℝ) * |x - n|⁻¹)) := by
        simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, mul_assoc]
      _ ≤ Real.log (2 * x) * (4 * (4 * (2 * x) * |x - n|⁻¹)) := by gcongr
      _ = _ := by ring

/-- For half-integer cutoffs the sum of the error coefficients is controlled
by the absolute Dirichlet series and an elementary logarithmic term. -/
theorem perronMajorant_halfInteger_tsum_le (m : ℕ) (c : ℝ) (hc : 1 < c) (hc₂ : c ≤ 2) :
    let x : ℝ := (m : ℝ) + 1 / 2
    let f : ℕ → ℂ := fun k => (ArithmeticFunction.vonMangoldt k : ℂ)
    (∑' n : ℕ, perronSeriesErrorMajorant f x c n) ≤
      (∑' n : ℕ, ‖LSeries.term f (c : ℂ) n‖) * (x ^ c * (8 + 4 / Real.log 2)) +
        128 * x * Real.log (2 * x) * (1 + Real.log (2 * x)) := by
  let x : ℝ := (m : ℝ) + 1 / 2
  let f : ℕ → ℂ := fun k => (ArithmeticFunction.vonMangoldt k : ℂ)
  change (∑' n : ℕ, perronSeriesErrorMajorant f x c n) ≤ _
  let A (n : ℕ) := ‖LSeries.term f (c : ℂ) n‖ * (x ^ c * (8 + 4 / Real.log 2))
  let B (n : ℕ) := if n < 2 * (m + 1) then (32 * x * Real.log (2 * x)) * |x - n|⁻¹ else 0
  have hx : 0 < x := by dsimp [x]; positivity
  have hf : LSeriesSummable f (c : ℂ) :=
    ArithmeticFunction.LSeriesSummable_vonMangoldt (by simpa)
  have hA : Summable A := (summable_norm_iff.mpr hf).mul_right _
  have hB0 : ∀ n ∉ Finset.range (2 * (m + 1)), B n = 0 := by
    intro n hn
    simp only [B, ← Finset.mem_range, if_neg hn]
  have hB := summable_of_ne_finset_zero hB0
  have h := (summable_perronSeriesErrorMajorant f x c hx hf).tsum_le_tsum
    (fun n => perronMajorant_halfInteger_term_le m n c hc hc₂) (hA.add hB)
  rw [hA.tsum_add hB, tsum_eq_sum hB0] at h
  have hsum : (∑ n ∈ Finset.range (2 * (m + 1)), B n) =
      (32 * x * Real.log (2 * x)) *
        (∑ n ∈ Finset.range (2 * (m + 1)), |x - n|⁻¹) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ hn => if_pos (Finset.mem_range.mp hn)
  have hlog : 0 ≤ Real.log (2 * x) := Real.log_nonneg (by dsimp [x]; linarith [Nat.cast_nonneg (α := ℝ) m])
  have hlog' : Real.log ((m : ℝ) + 1) ≤ Real.log (2 * x) :=
    Real.log_le_log (by positivity) (by dsimp [x]; linarith [Nat.cast_nonneg (α := ℝ) m])
  have hAeq : (∑' n, A n) = (∑' n, ‖LSeries.term f (c : ℂ) n‖) *
      (x ^ c * (8 + 4 / Real.log 2)) := tsum_mul_right
  rw [hAeq, hsum] at h
  apply h.trans
  apply add_le_add_left
  calc
    _ ≤ (32 * x * Real.log (2 * x)) * (4 * (1 + Real.log ((m : ℝ) + 1))) :=
      mul_le_mul_of_nonneg_left (halfInteger_reciprocal_distances_le m) (by positivity)
    _ ≤ (32 * x * Real.log (2 * x)) * (4 * (1 + Real.log (2 * x))) := by gcongr
    _ = _ := by ring

/-- Half-integer cutoffs give the ordinary Chebyshev sum and a logarithmic
bound on the near-cutoff contribution to the Perron truncation. -/
theorem vonMangoldtPerronIntegral_halfInteger_bound (m : ℕ) (c T : ℝ)
    (hc : 1 < c) (hc₂ : c ≤ 2) (hT : 0 < T) :
    let x : ℝ := (m : ℝ) + 1 / 2
    let f : ℕ → ℂ := fun k => (ArithmeticFunction.vonMangoldt k : ℂ)
    ‖vonMangoldtPerronIntegral x c T - 2 * (Real.pi : ℂ) * (chebyshevPsi x : ℂ)‖ ≤
      ((∑' n : ℕ, ‖LSeries.term f (c : ℂ) n‖) * (x ^ c * (8 + 4 / Real.log 2)) +
        128 * x * Real.log (2 * x) * (1 + Real.log (2 * x))) / T := by
  let x : ℝ := (m : ℝ) + 1 / 2
  change ‖vonMangoldtPerronIntegral x c T - 2 * (Real.pi : ℂ) * (chebyshevPsi x : ℂ)‖ ≤ _
  have hx : 0 < x := by dsimp [x]; positivity
  have hhalf : halfWeightedChebyshevPsi x = chebyshevPsi x := by
    rw [halfWeightedChebyshevPsi, if_neg (halfInteger_ne_natCast m ⌊x⌋₊), sub_zero]
  have h := vonMangoldtPerronIntegral_sub_psi_bound x c T hx hc hT
  rw [hhalf] at h
  exact h.trans (div_le_div_of_nonneg_right (perronMajorant_halfInteger_tsum_le m c hc hc₂) hT.le)

/-- The von Mangoldt Dirichlet series on the real axis is a sum of its
nonnegative term norms. -/
theorem vonMangoldt_tsum_norm_term (c : ℝ) :
    let f : ℕ → ℂ := fun n => (ArithmeticFunction.vonMangoldt n : ℂ)
    ((∑' n : ℕ, ‖LSeries.term f (c : ℂ) n‖ : ℝ) : ℂ) = LSeries f (c : ℂ) := by
  dsimp only
  rw [Complex.ofReal_tsum, LSeries]
  apply tsum_congr
  intro n
  by_cases hn : n = 0
  · simp [hn]
  rw [LSeries.norm_term_eq, if_neg hn, Complex.ofReal_re, LSeries.term_of_ne_zero hn,
    Complex.norm_real, Real.norm_of_nonneg ArithmeticFunction.vonMangoldt_nonneg,
    Complex.ofReal_div, Complex.ofReal_cpow (Nat.cast_nonneg n), Complex.ofReal_natCast]

/-- Removing the simple pole of the zeta logarithmic derivative gives a
bounded function on the real segment from 1 to 2. -/
theorem vonMangoldt_tsum_norm_term_le :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ c : ℝ, 1 < c → c ≤ 2 →
      (∑' n : ℕ, ‖LSeries.term (fun k => (ArithmeticFunction.vonMangoldt k : ℂ))
        (c : ℂ) n‖) ≤ 1 / (c - 1) + K := by
  let U (t : ℝ) := deriv regularizedZeta (t : ℂ) / regularizedZeta (t : ℂ)
  have hne (t : ℝ) (ht : 1 ≤ t) : regularizedZeta (t : ℂ) ≠ 0 := by
    rcases eq_or_lt_of_le ht with h | h
    · rw [← h, Complex.ofReal_one, regularizedZeta_one]
      exact one_ne_zero
    · have ht1 : (t : ℂ) ≠ 1 := by exact_mod_cast h.ne'
      rw [(regularizedZeta_eventuallyEq (t : ℂ) ht1).eq_of_nhds]
      exact mul_ne_zero (sub_ne_zero.mpr ht1)
        (riemannZeta_ne_zero_of_one_le_re (by simpa using ht))
  have hU : ContinuousOn (fun t => ‖U t‖) (Icc (1 : ℝ) 2) := by
    have hd : Continuous (deriv regularizedZeta) :=
      continuous_iff_continuousAt.mpr fun z => (regularizedZeta_analyticAt z).deriv.continuousAt
    have hcont : Continuous regularizedZeta :=
      continuous_iff_continuousAt.mpr fun z => (regularizedZeta_analyticAt z).continuousAt
    exact ((hd.comp Complex.continuous_ofReal).continuousOn.div
      (hcont.comp Complex.continuous_ofReal).continuousOn (fun t ht => hne t ht.1)).norm
  obtain ⟨K, hK⟩ := isCompact_Icc.bddAbove_image hU
  have hBound (t : ℝ) (ht : t ∈ Icc (1 : ℝ) 2) : ‖U t‖ ≤ K :=
    hK (mem_image_of_mem _ ht)
  refine ⟨K, (norm_nonneg _).trans (hBound 1 (by norm_num)), fun c hc hc₂ => ?_⟩
  have hc0 : (c : ℂ) ≠ 0 := by exact_mod_cast (zero_lt_one.trans hc).ne'
  have hc1 : (c : ℂ) ≠ 1 := by exact_mod_cast hc.ne'
  have hζ := riemannZeta_ne_zero_of_one_le_re (show 1 ≤ (c : ℂ).re by simpa using hc.le)
  have hreg := regularizedZeta_mellin_eq (c : ℂ) hc0 hc1 hζ
  have hL : LSeries (fun k => (ArithmeticFunction.vonMangoldt k : ℂ)) (c : ℂ) =
      1 / ((c : ℂ) - 1) - U c := by
    rw [ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div (by simpa using hc)]
    let w := -deriv riemannZeta (c : ℂ) / riemannZeta (c : ℂ)
    change w = _
    change -(1 + U c) / (c : ℂ) = -1 / ((c : ℂ) - 1) + w / (c : ℂ) at hreg
    have hd : (c : ℂ) - 1 ≠ 0 := sub_ne_zero.mpr hc1
    have hscaled : -(1 + U c) = -(c : ℂ) / ((c : ℂ) - 1) + w := by
      have hh := congrArg (fun z : ℂ => z * (c : ℂ)) hreg
      dsimp only at hh
      rw [add_mul, div_mul_cancel₀ _ hc0, div_mul_cancel₀ _ hc0, div_mul_eq_mul_div,
        neg_one_mul] at hh
      exact hh
    have hsplit : (c : ℂ) / ((c : ℂ) - 1) = 1 + 1 / ((c : ℂ) - 1) := by
      field_simp [hd]
    rw [neg_div, hsplit] at hscaled
    linear_combination -hscaled
  have hreal := congrArg Complex.re ((vonMangoldt_tsum_norm_term c).trans hL)
  have hdiv : (1 : ℂ) / ((c : ℂ) - 1) = ((1 / (c - 1) : ℝ) : ℂ) := by push_cast; rfl
  rw [hdiv, Complex.ofReal_re, Complex.sub_re, Complex.ofReal_re] at hreal
  rw [hreal]
  have hRe := Complex.abs_re_le_norm (U c)
  have hKc := hBound c ⟨hc.le, hc₂⟩
  linarith [neg_abs_le (U c).re]

/-- On the moving line c = 1 + 1/log x the half-integer truncation error
is bounded by a constant times x (1 + log (2x))² / T. -/
theorem vonMangoldtPerronIntegral_halfInteger_moving_bound :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (m : ℕ) (T : ℝ), 0 < T →
      let x : ℝ := (m : ℝ) + 1 / 2
      1 ≤ Real.log x →
      ‖vonMangoldtPerronIntegral x (1 + (Real.log x)⁻¹) T -
          2 * (Real.pi : ℂ) * (chebyshevPsi x : ℂ)‖ ≤
        C * x * (1 + Real.log (2 * x)) ^ 2 / T := by
  obtain ⟨K, hK, hn⟩ := vonMangoldt_tsum_norm_term_le
  let A := Real.exp 1 * (8 + 4 / Real.log 2)
  have hlog2 := Real.log_pos (show (1 : ℝ) < 2 by norm_num)
  have hA : 0 ≤ A := by dsimp [A]; positivity
  refine ⟨A * (1 + K) + 128, add_nonneg (mul_nonneg hA (by linarith)) (by norm_num),
    fun m T hT => ?_⟩
  let x : ℝ := (m : ℝ) + 1 / 2
  change 1 ≤ Real.log x → _
  intro hxlog
  have hx : 0 < x := by dsimp [x]; positivity
  have hlog : 0 < Real.log x := zero_lt_one.trans_le hxlog
  let c := 1 + (Real.log x)⁻¹
  have hc : 1 < c := lt_add_of_pos_right 1 (inv_pos.mpr hlog)
  have hc₂ : c ≤ 2 := by
    have h := inv_le_one_of_one_le₀ hxlog
    dsimp [c]
    linarith
  have hcsub : c - 1 = (Real.log x)⁻¹ := by dsimp [c]; ring
  have hp : x ^ c = x * Real.exp 1 := by
    dsimp [c]
    rw [Real.rpow_add hx, Real.rpow_one, Real.rpow_def_of_pos hx,
      mul_inv_cancel₀ hlog.ne']
  let L := Real.log (2 * x)
  have hxL : Real.log x ≤ L := Real.log_le_log hx (by linarith)
  have hL : 0 ≤ L := hlog.le.trans hxL
  have hlogSq : L + K ≤ (1 + K) * (1 + L) ^ 2 := by
    have h₁ : L + K ≤ (1 + K) * (1 + L) := by nlinarith
    refine h₁.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
    nlinarith [sq_nonneg L]
  have hseries := hn c hc hc₂
  rw [hcsub, one_div, inv_inv] at hseries
  refine (vonMangoldtPerronIntegral_halfInteger_bound m c T hc hc₂ hT).trans
    (div_le_div_of_nonneg_right ?_ hT.le)
  change (∑' n : ℕ, ‖LSeries.term (fun k => (ArithmeticFunction.vonMangoldt k : ℂ))
      (c : ℂ) n‖) * (x ^ c * (8 + 4 / Real.log 2)) + 128 * x * L * (1 + L) ≤ _
  rw [hp, mul_assoc, ← show A = Real.exp 1 * (8 + 4 / Real.log 2) from rfl]
  have hmain := mul_le_mul_of_nonneg_right ((hseries.trans (add_le_add_right hxL K)).trans hlogSq)
    (show 0 ≤ x * A by positivity)
  have hnear := mul_le_mul_of_nonneg_left
    (show L * (1 + L) ≤ (1 + L) ^ 2 by nlinarith) (show 0 ≤ 128 * x by positivity)
  calc
    _ ≤ ((1 + K) * (1 + L) ^ 2) * (x * A) + (128 * x) * (1 + L) ^ 2 := by
      rw [mul_assoc (128 * x)]
      exact add_le_add hmain hnear
    _ = _ := by change _ = (A * (1 + K) + 128) * x * (1 + L) ^ 2; ring

#print axioms halfInteger_reciprocal_distances_le
#print axioms halfInteger_ne_natCast
#print axioms perronMajorant_halfInteger_term_le
#print axioms perronMajorant_halfInteger_tsum_le
#print axioms vonMangoldtPerronIntegral_halfInteger_bound
#print axioms vonMangoldt_tsum_norm_term
#print axioms vonMangoldt_tsum_norm_term_le
#print axioms vonMangoldtPerronIntegral_halfInteger_moving_bound
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory
open scoped Interval Topology

/-- A vertical segment parametrized by its imaginary coordinate. -/
noncomputable def perronVertical (f : ℂ → ℂ) (r T : ℝ) : ℂ :=
  ∫ t in -T..T, f ((r : ℂ) + (t : ℂ) * Complex.I)

/-- A horizontal segment parametrized by its real coordinate. -/
noncomputable def perronHorizontal (f : ℂ → ℂ) (a b h : ℝ) : ℂ :=
  ∫ t in a..b, f ((t : ℂ) + (h : ℂ) * Complex.I)

/-- The rectangle boundary integral divided by i, in counterclockwise orientation. -/
noncomputable def perronRectangle (f : ℂ → ℂ) (a b T : ℝ) : ℂ :=
  perronVertical f b T - perronVertical f a T +
    Complex.I * (perronHorizontal f a b T - perronHorizontal f a b (-T))

/-- The oriented rectangle boundary integral divided by i, with arbitrary heights. -/
noncomputable def perronRectangleBetween (f : ℂ → ℂ) (a b u v : ℝ) : ℂ :=
  (∫ t in u..v, f ((b : ℂ) + (t : ℂ) * Complex.I)) -
    (∫ t in u..v, f ((a : ℂ) + (t : ℂ) * Complex.I)) +
    Complex.I * (perronHorizontal f a b v - perronHorizontal f a b u)

theorem perronRectangleBetween_eq_zero (f : ℂ → ℂ) (a b u v : ℝ)
    (hf : DifferentiableOn ℂ f ([[a,b]] ×ℂ [[u,v]])) :
    perronRectangleBetween f a b u v = 0 := by
  let z : ℂ := (a : ℂ) + (u : ℂ) * Complex.I
  let w : ℂ := (b : ℂ) + (v : ℂ) * Complex.I
  have hzre : z.re = a := by simp [z, Complex.mul_re]
  have hwre : w.re = b := by simp [w, Complex.mul_re]
  have hzim : z.im = u := by simp [z, Complex.mul_im]
  have hwim : w.im = v := by simp [w, Complex.mul_im]
  have hd : DifferentiableOn ℂ f ([[z.re, w.re]] ×ℂ [[z.im, w.im]]) := by
    simpa only [hzre, hwre, hzim, hwim] using hf
  have hrect := Complex.integral_boundary_rect_eq_zero_of_differentiableOn f z w hd
  simp only [hzre, hwre, hzim, hwim, smul_eq_mul] at hrect
  have halgebra (L R B U : ℂ) (h : B - U + Complex.I * R - Complex.I * L = 0) :
      R - L + Complex.I * (U - B) = 0 := by
    linear_combination (norm := skip) -Complex.I * h
    ring_nf
    simp [Complex.I_sq]
  exact halgebra _ _ _ _ hrect

/-- Cauchy–Goursat in vertical integral units. -/
theorem perronRectangle_eq_zero (f : ℂ → ℂ) (a b T : ℝ)
    (hf : ∀ z : ℂ, z.re ∈ [[a, b]] → DifferentiableAt ℂ f z) :
    perronRectangle f a b T = 0 :=
  perronRectangleBetween_eq_zero f a b (-T) T
    (fun z hz => (hf z hz.1).differentiableWithinAt)

/-- A reciprocal has the arctangent vertical primitive on a positive line. -/
theorem perronVertical_inv_pos (c T : ℝ) (hc : 0 < c) :
    perronVertical (fun z => z⁻¹) c T = ((2 * Real.arctan (T / c) : ℝ) : ℂ) := by
  simpa [perronVertical, perronOscillatoryKernel, one_div] using
    perronOscillatoryKernel_integral_zero c T hc

/-- Reflection changes the sign of the reciprocal's vertical integral. -/
theorem perronVertical_inv_neg (c T : ℝ) (hc : c < 0) :
    perronVertical (fun z => z⁻¹) c T = -((2 * Real.arctan (T / (-c)) : ℝ) : ℂ) := by
  have he := perron_exp_vertical_reflect 0 (-c) T
  simp only [neg_neg, neg_zero, Complex.ofReal_zero, zero_mul, Complex.exp_zero, one_div] at he
  change perronVertical (fun z => z⁻¹) c T = -perronVertical (fun z => z⁻¹) (-c) T at he
  rw [he, perronVertical_inv_pos _ _ (neg_pos.mpr hc)]

/-- The difference of the two horizontal reciprocal integrals is an
arctangent difference, in vertical units. -/
theorem perronHorizontal_inv_diff (a b T : ℝ) (hT : 0 < T) :
    Complex.I * (perronHorizontal (fun z => z⁻¹) a b T -
      perronHorizontal (fun z => z⁻¹) a b (-T)) =
      ((2 * (Real.arctan (b / T) - Real.arctan (a / T)) : ℝ) : ℂ) := by
  have hcont (h : ℝ) (hh : h ≠ 0) :
      Continuous (fun t : ℝ => ((t : ℂ) + (h : ℂ) * Complex.I)⁻¹) := by
    apply Continuous.inv₀ (by fun_prop)
    intro t hz
    exact hh (by simpa [Complex.mul_im] using congrArg Complex.im hz)
  unfold perronHorizontal
  rw [← intervalIntegral.integral_sub ((hcont T hT.ne').intervalIntegrable a b)
    ((hcont (-T) (neg_ne_zero.mpr hT.ne')).intervalIntegrable a b),
    ← intervalIntegral.integral_const_mul]
  have hpoint (t : ℝ) : Complex.I *
      (((t : ℂ) + (T : ℂ) * Complex.I)⁻¹ - ((t : ℂ) + ((-T : ℝ) : ℂ) * Complex.I)⁻¹) =
      ((2 * (T⁻¹ * (1 + (t / T) ^ 2)⁻¹) : ℝ) : ℂ) := by
    have hd : (t : ℂ) + (T : ℂ) * Complex.I ≠ 0 := fun h => hT.ne' (by
      simpa [Complex.mul_im] using congrArg Complex.im h)
    have he : (t : ℂ) - (T : ℂ) * Complex.I ≠ 0 := fun h => hT.ne' (by
      simpa [Complex.mul_im] using congrArg Complex.im h)
    have hsum : 0 < T ^ 2 + t ^ 2 := by positivity
    have hval : 2 * (T⁻¹ * (1 + (t / T) ^ 2)⁻¹) = 2 * T / (T ^ 2 + t ^ 2) := by
      have hk : (1 : ℝ) + (t / T) ^ 2 = (T ^ 2 + t ^ 2) / T ^ 2 := by
        field_simp
      rw [hk, inv_div]
      field_simp
      ring
    rw [hval]
    push_cast
    rw [neg_mul, ← sub_eq_add_neg]
    have hk : (T : ℂ) ^ 2 + (t : ℂ) ^ 2 ≠ 0 := by exact_mod_cast hsum.ne'
    field_simp [hd, he, hk]
    ring_nf
    simp [Complex.I_sq]
    ring
  simp_rw [hpoint]
  have hreal :
      (∫ t in a..b, T⁻¹ * (1 + (t / T) ^ 2)⁻¹) =
      Real.arctan (b / T) - Real.arctan (a / T) := by
    rw [intervalIntegral.integral_const_mul,
      intervalIntegral.integral_comp_div (fun t : ℝ => (1 + t ^ 2)⁻¹) hT.ne']
    simp [smul_eq_mul, hT.ne', integral_inv_one_add_sq]
  have hc : Continuous (fun t : ℝ => T⁻¹ * (1 + (t / T) ^ 2)⁻¹) :=
    continuous_const.mul ((continuous_const.add ((continuous_id.div_const T).pow 2)).inv₀
      (fun t => by positivity))
  have hlin := Complex.ofRealCLM.intervalIntegral_comp_comm
    (((continuous_const : Continuous (fun _ : ℝ => (2 : ℝ))).mul hc).intervalIntegrable
      (μ := volume) a b)
  change (∫ t in a..b, ((2 * (T⁻¹ * (1 + (t / T) ^ 2)⁻¹) : ℝ) : ℂ)) =
    (↑(∫ t in a..b, (2 : ℝ) * (T⁻¹ * (1 + (t / T) ^ 2)⁻¹)) : ℂ) at hlin
  rw [hlin, intervalIntegral.integral_const_mul, hreal]

/-- A centered rectangular contour encloses the unit residue of 1/z. -/
theorem perronRectangle_inv (a b T : ℝ) (ha : a < 0) (hb : 0 < b) (hT : 0 < T) :
    perronRectangle (fun z => z⁻¹) a b T = 2 * (Real.pi : ℂ) := by
  rw [perronRectangle, perronVertical_inv_pos b T hb, perronVertical_inv_neg a T ha,
    perronHorizontal_inv_diff a b T hT]
  have hleft := Real.arctan_inv_of_pos (div_pos hT (neg_pos.mpr ha))
  have hright := Real.arctan_inv_of_pos (div_pos hT hb)
  rw [inv_div, neg_div, Real.arctan_neg] at hleft
  rw [inv_div] at hright
  exact_mod_cast (show
    2 * Real.arctan (T / b) - -(2 * Real.arctan (T / (-a))) +
      2 * (Real.arctan (b / T) - Real.arctan (a / T)) = 2 * Real.pi by linarith)

/-- Translating the simple pole along the real axis translates the two
horizontal endpoints and the real coordinates of the two vertical edges. -/
theorem perronRectangle_inv_sub_real (p a b T : ℝ) (ha : a < p) (hb : p < b) (hT : 0 < T) :
    perronRectangle (fun z => (z - (p : ℂ))⁻¹) a b T = 2 * (Real.pi : ℂ) := by
  have hv (r : ℝ) :
      perronVertical (fun z => (z - (p : ℂ))⁻¹) r T =
      perronVertical (fun z => z⁻¹) (r - p) T := by
    unfold perronVertical
    simp only [Complex.ofReal_sub]
    congr 1
    ext t
    congr 1
    ring
  have hh (h : ℝ) :
      perronHorizontal (fun z => (z - (p : ℂ))⁻¹) a b h =
      perronHorizontal (fun z => z⁻¹) (a - p) (b - p) h := by
    let g (t : ℝ) := ((t : ℂ) + (h : ℂ) * Complex.I)⁻¹
    rw [perronHorizontal, perronHorizontal, ← intervalIntegral.integral_comp_sub_right g p]
    congr 1
    ext t
    dsimp [g]
    rw [Complex.ofReal_sub]
    congr 1
    ring
  simp_rw [perronRectangle, hv, hh]
  exact perronRectangle_inv (a - p) (b - p) T (sub_neg.mpr ha) (sub_pos.mpr hb) hT

/-- The regular part obtained by subtracting the simple pole of residue x. -/
noncomputable def zetaPerronRegularPart (x : ℝ) (z : ℂ) : ℂ :=
  dslope (fun w : ℂ => Complex.exp ((Real.log x : ℂ) * w)) 1 z -
    Complex.exp ((Real.log x : ℂ) * z) *
      ((1 + deriv regularizedZeta z / regularizedZeta z) / z)

theorem zetaPerronRegularPart_analyticAt (x : ℝ) (z : ℂ)
    (hz : z ≠ 0) (hU : regularizedZeta z ≠ 0) :
    AnalyticAt ℂ (zetaPerronRegularPart x) z := by
  let E : ℂ → ℂ := fun w => Complex.exp ((Real.log x : ℂ) * w)
  have hE (w : ℂ) : AnalyticAt ℂ E w := (analyticAt_const.mul analyticAt_id).cexp
  have hds : AnalyticAt ℂ (dslope E 1) z := by
    by_cases h : z = 1
    · subst z
      apply Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt
      · filter_upwards [self_mem_nhdsWithin] with w hw
        exact (differentiableAt_dslope_of_ne hw).mpr (hE w).differentiableAt
      · exact continuousAt_dslope_same.mpr (hE 1).differentiableAt
    · apply AnalyticAt.congr
        ((((hE z).sub (analyticAt_const (v := E 1))).div (analyticAt_id.sub analyticAt_const))
          (sub_ne_zero.mpr h))
      filter_upwards [eventually_ne_nhds h] with w hw
      rw [dslope_of_ne E hw, slope_def_field]
      rfl
  have hA := regularizedZeta_analyticAt z
  exact hds.sub ((hE z).mul ((analyticAt_const.add (hA.deriv.div hA hU)).div analyticAt_id hz))

/-- Away from the pole, the original integrand equals the regular part
plus x/(z-1). -/
theorem zetaPerronIntegrand_eq_regular_add (x : ℝ) (hx : 0 < x) (z : ℂ)
    (hz0 : z ≠ 0) (hz1 : z ≠ 1) (hζ : riemannZeta z ≠ 0) :
    zetaPerronIntegrand x z = zetaPerronRegularPart x z + (x : ℂ) * (z - 1)⁻¹ := by
  have hE : (x : ℂ) ^ z = Complex.exp ((Real.log x : ℂ) * z) := by
    rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hx.ne'),
      ← Complex.ofReal_log hx.le]
  have hE1 : Complex.exp ((Real.log x : ℂ) * (1 : ℂ)) = (x : ℂ) := by
    rw [mul_one, ← Complex.ofReal_exp, Real.exp_log hx]
  have hm := regularizedZeta_mellin_eq z hz0 hz1 hζ
  rw [zetaPerronIntegrand, zetaPerronRegularPart, dslope_of_ne _ hz1, slope_def_field, hE1, hE]
  linear_combination (norm := ring_nf) -Complex.exp ((Real.log x : ℂ) * z) * hm

/-- The finite rectangle picks up 2π times the coefficient of a real pole
when the remaining integrand is holomorphic on the closed strip. -/
theorem perronRectangle_of_real_pole (f g : ℂ → ℂ) (p a b T : ℝ) (r : ℂ)
    (ha : a < p) (hb : p < b) (hT : 0 < T)
    (hg : ∀ z : ℂ, z.re ∈ [[a, b]] → DifferentiableAt ℂ g z)
    (hf : ∀ z : ℂ, z.re ∈ [[a, b]] → z ≠ (p : ℂ) →
      f z = g z + r * (z - (p : ℂ))⁻¹) :
    perronRectangle f a b T = r * (2 * (Real.pi : ℂ)) := by
  let P (z : ℂ) := (z - (p : ℂ))⁻¹
  have hind (l u : ℝ) (γ : ℝ → ℂ) (hγ : Continuous γ)
      (hstrip : ∀ t ∈ [[l,u]], (γ t).re ∈ [[a,b]])
      (hne : ∀ t ∈ [[l,u]], γ t ≠ (p : ℂ)) :
      (∫ t in l..u, f (γ t)) = (∫ t in l..u, g (γ t)) + r * ∫ t in l..u, P (γ t) := by
    have hg' : ContinuousOn (fun t => g (γ t)) [[l,u]] := by
      intro t ht
      exact (hg _ (hstrip t ht)).continuousAt.comp_continuousWithinAt hγ.continuousWithinAt
    have hp : ContinuousOn (fun t => P (γ t)) [[l,u]] :=
      (hγ.sub continuous_const).continuousOn.inv₀ (fun t ht => sub_ne_zero.mpr (hne t ht))
    calc
      _ = ∫ t in l..u, g (γ t) + r * P (γ t) :=
        intervalIntegral.integral_congr (fun t ht => hf _ (hstrip t ht) (hne t ht))
      _ = _ := by
        rw [intervalIntegral.integral_add hg'.intervalIntegrable (hp.intervalIntegrable.const_mul r),
          intervalIntegral.integral_const_mul]
  have hV (c : ℝ) (hc : c ∈ [[a,b]]) (hcp : c ≠ p) :
      perronVertical f c T = perronVertical g c T + r * perronVertical P c T := by
    apply hind (-T) T _ (by fun_prop)
    · intro t _
      simpa [Complex.mul_re] using hc
    · intro t _ ht
      exact hcp (by simpa [Complex.mul_re] using congrArg Complex.re ht)
  have hH (c : ℝ) (hc : c ≠ 0) :
      perronHorizontal f a b c = perronHorizontal g a b c + r * perronHorizontal P a b c := by
    apply hind a b _ (by fun_prop)
    · intro t ht
      simpa [Complex.mul_re] using ht
    · intro t _ ht
      exact hc (by simpa [Complex.mul_im] using congrArg Complex.im ht)
  calc
    _ = perronRectangle g a b T + r * perronRectangle P a b T := by
      unfold perronRectangle
      rw [hV b right_mem_uIcc hb.ne', hV a left_mem_uIcc ha.ne,
        hH T hT.ne', hH (-T) (neg_ne_zero.mpr hT.ne')]
      ring
    _ = _ := by
      rw [perronRectangle_eq_zero g a b T hg, zero_add, perronRectangle_inv_sub_real p a b T ha hb hT]

/-- On a positive strip free of zeta zeros, crossing 1 contributes the
Perron main term. The formula retains both horizontal edges. -/
theorem vonMangoldtPerronIntegral_shift (x a b T : ℝ) (hx : 0 < x)
    (ha0 : 0 < a) (ha1 : a < 1) (hb : 1 < b) (hT : 0 < T)
    (hζ : ∀ z : ℂ, z.re ∈ [[a, b]] → z ≠ 1 → riemannZeta z ≠ 0) :
    vonMangoldtPerronIntegral x b T - 2 * (Real.pi : ℂ) * (x : ℂ) =
      vonMangoldtPerronIntegral x a T -
        Complex.I * (perronHorizontal (zetaPerronIntegrand x) a b T -
          perronHorizontal (zetaPerronIntegrand x) a b (-T)) := by
  have hab : a ≤ b := (ha1.trans hb).le
  have hz0 (z : ℂ) (hz : z.re ∈ [[a,b]]) : z ≠ 0 := by
    rw [uIcc_of_le hab] at hz
    exact Complex.ne_zero_of_re_pos (ha0.trans_le hz.1)
  have hU (z : ℂ) (hz : z.re ∈ [[a,b]]) : regularizedZeta z ≠ 0 := by
    by_cases h : z = 1
    · simp [h]
    rw [(regularizedZeta_eventuallyEq z h).eq_of_nhds]
    exact mul_ne_zero (sub_ne_zero.mpr h) (hζ z hz h)
  have h := perronRectangle_of_real_pole (zetaPerronIntegrand x) (zetaPerronRegularPart x)
    1 a b T (x : ℂ) ha1 hb hT
    (fun z hz => (zetaPerronRegularPart_analyticAt x z (hz0 z hz) (hU z hz)).differentiableAt)
    (fun z hz h1 => by simpa only [Complex.ofReal_one] using
      zetaPerronIntegrand_eq_regular_add x hx z (hz0 z hz) h1 (hζ z hz h1))
  change vonMangoldtPerronIntegral x b T - vonMangoldtPerronIntegral x a T +
    Complex.I * (perronHorizontal (zetaPerronIntegrand x) a b T -
      perronHorizontal (zetaPerronIntegrand x) a b (-T)) = (x : ℂ) * (2 * (Real.pi : ℂ)) at h
  linear_combination h

/-- Under RH the finite Perron contour may be shifted across the pole at
1 to any line strictly between the critical line and the pole. -/
theorem vonMangoldtPerronIntegral_shift_of_RH (hRH : RiemannHypothesis)
    (x a b T : ℝ) (hx : 0 < x) (ha : 1 / 2 < a) (ha1 : a < 1) (hb : 1 < b) (hT : 0 < T) :
    vonMangoldtPerronIntegral x b T - 2 * (Real.pi : ℂ) * (x : ℂ) =
      vonMangoldtPerronIntegral x a T -
        Complex.I * (perronHorizontal (zetaPerronIntegrand x) a b T -
          perronHorizontal (zetaPerronIntegrand x) a b (-T)) := by
  apply vonMangoldtPerronIntegral_shift x a b T hx ((by norm_num : (0 : ℝ) < 1 / 2).trans ha)
    ha1 hb hT
  intro z hz _
  rw [uIcc_of_le (ha1.trans hb).le] at hz
  exact riemannZeta_ne_zero_right_of_riemannHypothesis hRH z (ha.trans_le hz.1)

/-- A zero-free strip bounds the Chebyshev error by the contour edges and truncation. -/
theorem chebyshevPsi_halfInteger_bound_of_zero_free (θ : ℝ) (hθ : 1 / 2 ≤ θ)
    (hfree : ∀ z : ℂ, θ < z.re → riemannZeta z ≠ 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (m : ℕ) (a T : ℝ), θ < a → a < 1 → 0 < T →
      let x : ℝ := (m : ℝ) + 1 / 2
      let b := 1 + (Real.log x)⁻¹
      1 ≤ Real.log x →
      ‖2 * (Real.pi : ℂ) * ((chebyshevPsi x : ℂ) - (x : ℂ))‖ ≤
        C * x * (1 + Real.log (2 * x)) ^ 2 / T +
          (‖vonMangoldtPerronIntegral x a T‖ +
            ‖perronHorizontal (zetaPerronIntegrand x) a b T‖ +
            ‖perronHorizontal (zetaPerronIntegrand x) a b (-T)‖) := by
  obtain ⟨C, hC, htrunc⟩ := vonMangoldtPerronIntegral_halfInteger_moving_bound
  refine ⟨C, hC, fun m a T ha ha1 hT => ?_⟩
  let x : ℝ := (m : ℝ) + 1 / 2
  let b : ℝ := 1 + (Real.log x)⁻¹
  change 1 ≤ Real.log x → _
  intro hxlog
  have hx : 0 < x := by dsimp [x]; positivity
  have hb : 1 < b := lt_add_of_pos_right 1 (inv_pos.mpr (zero_lt_one.trans_le hxlog))
  have hshift := vonMangoldtPerronIntegral_shift x a b T hx
    (((by norm_num : (0 : ℝ) < 1 / 2).trans_le hθ).trans ha) ha1 hb hT (by
      intro z hz _
      rw [uIcc_of_le (ha1.trans hb).le] at hz
      exact hfree z (ha.trans_le hz.1))
  let V := vonMangoldtPerronIntegral x a T
  let U := perronHorizontal (zetaPerronIntegrand x) a b T
  let L := perronHorizontal (zetaPerronIntegrand x) a b (-T)
  let E := vonMangoldtPerronIntegral x b T - 2 * (Real.pi : ℂ) * (chebyshevPsi x : ℂ)
  change vonMangoldtPerronIntegral x b T - 2 * (Real.pi : ℂ) * (x : ℂ) =
    V - Complex.I * (U - L) at hshift
  have hE : 2 * (Real.pi : ℂ) * ((chebyshevPsi x : ℂ) - (x : ℂ)) =
      -E + (V - Complex.I * (U - L)) := by
    rw [← hshift]
    dsimp only [E]
    ring
  have hEdges : ‖V - Complex.I * (U - L)‖ ≤ ‖V‖ + ‖U‖ + ‖L‖ := by
    calc
      _ ≤ ‖V‖ + ‖Complex.I * (U - L)‖ := norm_sub_le _ _
      _ = ‖V‖ + ‖U - L‖ := by rw [norm_mul, Complex.norm_I, one_mul]
      _ ≤ _ := by rw [add_assoc]; exact add_le_add_left (norm_sub_le _ _) _
  rw [hE]
  exact (norm_add_le _ _).trans (by
    rw [norm_neg]
    exact add_le_add (htrunc m T hT hxlog) hEdges)

theorem chebyshevPsi_halfInteger_bound_of_RH (hRH : RiemannHypothesis) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (m : ℕ) (a T : ℝ), 1 / 2 < a → a < 1 → 0 < T →
      let x : ℝ := (m : ℝ) + 1 / 2
      let b := 1 + (Real.log x)⁻¹
      1 ≤ Real.log x →
      ‖2 * (Real.pi : ℂ) * ((chebyshevPsi x : ℂ) - (x : ℂ))‖ ≤
        C * x * (1 + Real.log (2 * x)) ^ 2 / T +
          (‖vonMangoldtPerronIntegral x a T‖ +
            ‖perronHorizontal (zetaPerronIntegrand x) a b T‖ +
            ‖perronHorizontal (zetaPerronIntegrand x) a b (-T)‖) :=
  chebyshevPsi_halfInteger_bound_of_zero_free (1/2) le_rfl (riemannZeta_ne_zero_right_of_riemannHypothesis hRH)

#print axioms perronRectangleBetween_eq_zero
#print axioms perronRectangle_eq_zero
#print axioms perronVertical_inv_pos
#print axioms perronVertical_inv_neg
#print axioms perronHorizontal_inv_diff
#print axioms perronRectangle_inv
#print axioms perronRectangle_inv_sub_real
#print axioms zetaPerronRegularPart_analyticAt
#print axioms zetaPerronIntegrand_eq_regular_add
#print axioms perronRectangle_of_real_pole
#print axioms vonMangoldtPerronIntegral_shift
#print axioms vonMangoldtPerronIntegral_shift_of_RH
#print axioms chebyshevPsi_halfInteger_bound_of_zero_free
#print axioms chebyshevPsi_halfInteger_bound_of_RH
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory
open scoped Interval Topology

/-- An even reciprocal envelope for the vertical Perron kernel. -/
theorem integral_inv_add_abs (a T : ℝ) (ha : 0 < a) (hT : 0 ≤ T) :
    (∫ t in -T..T, (a + |t|)⁻¹) = 2 * Real.log (1 + T / a) := by
  let F (t : ℝ) := (a + |t|)⁻¹
  have hc : Continuous F :=
    (continuous_const.add continuous_abs).inv₀ (fun t =>
      (add_pos_of_pos_of_nonneg ha (abs_nonneg t)).ne')
  have hsym : (∫ t in -T..(0 : ℝ), F t) = ∫ t in (0 : ℝ)..T, F t := by
    have h := intervalIntegral.integral_comp_neg (a := (0 : ℝ)) (b := T) (f := F)
    simpa only [F, abs_neg, neg_zero] using h.symm
  have hpos : (∫ t in (0 : ℝ)..T, F t) = Real.log (1 + T / a) := by
    calc
      _ = ∫ t in (0 : ℝ)..T, (t + a)⁻¹ := by
        apply intervalIntegral.integral_congr
        intro t ht
        rw [uIcc_of_le hT] at ht
        rw [show F t = (a + t)⁻¹ by simp [F, abs_of_nonneg ht.1], add_comm]
      _ = ∫ t in a..(T + a), t⁻¹ := by
        simpa only [zero_add] using
          (intervalIntegral.integral_comp_add_right (a := (0 : ℝ)) (b := T)
            (fun t : ℝ => t⁻¹) a)
      _ = _ := by
        rw [integral_inv_of_pos ha (by linarith), add_div, div_self ha.ne', add_comm]
  change (∫ t in -T..T, F t) = _
  rw [← intervalIntegral.integral_add_adjacent_intervals (hc.intervalIntegrable (-T) 0)
    (hc.intervalIntegrable 0 T), hsym, hpos, two_mul]

/-- A uniform pointwise bound on the logarithmic derivative gives a
logarithmic bound for the left vertical edge. -/
theorem vonMangoldtPerronIntegral_le_of_logDeriv_bound (x a T M : ℝ)
    (hx : 0 < x) (ha : 0 < a) (hT : 0 ≤ T)
    (hζ : ∀ t ∈ Icc (-T) T, riemannZeta ((a : ℂ) + (t : ℂ) * Complex.I) ≠ 0)
    (ha1 : a ≠ 1)
    (hM : ∀ t ∈ Icc (-T) T,
      ‖deriv riemannZeta ((a : ℂ) + (t : ℂ) * Complex.I) /
        riemannZeta ((a : ℂ) + (t : ℂ) * Complex.I)‖ ≤ M) :
    ‖vonMangoldtPerronIntegral x a T‖ ≤ 4 * x ^ a * M * Real.log (1 + T / a) := by
  let z (t : ℝ) : ℂ := (a : ℂ) + (t : ℂ) * Complex.I
  have hzre (t : ℝ) : (z t).re = a := by simp [z, Complex.mul_re]
  have hzim (t : ℝ) : (z t).im = t := by simp [z, Complex.mul_im]
  have hnorm (t : ℝ) : 0 < ‖z t‖ :=
    ha.trans_le (hzre t ▸ Complex.re_le_norm (z t))
  have hFM : 0 ≤ M := (norm_nonneg _).trans (hM 0 ⟨by linarith, hT⟩)
  let F (t : ℝ) := zetaPerronIntegrand x (z t)
  let G (t : ℝ) := (2 * x ^ a * M) * (a + |t|)⁻¹
  have hG : Continuous G := continuous_const.mul
    ((continuous_const.add continuous_abs).inv₀ (fun t =>
      (add_pos_of_pos_of_nonneg ha (abs_nonneg t)).ne'))
  have hF : ContinuousOn F (Icc (-T) T) := by
    intro t ht
    have h1 : z t ≠ 1 := fun he => ha1 (by simpa [he] using (hzre t).symm)
    have h0 : z t ≠ 0 := norm_pos_iff.mp (hnorm t)
    have hD : AnalyticAt ℂ riemannZeta (z t) := by
      apply DifferentiableOn.analyticAt _ (isOpen_compl_singleton.mem_nhds h1)
      intro w hw
      exact (differentiableAt_riemannZeta hw).differentiableWithinAt
    have hp : ContinuousAt (fun w : ℂ => (x : ℂ) ^ w / w) (z t) :=
      (continuousAt_const_cpow (Complex.ofReal_ne_zero.mpr hx.ne')).div continuousAt_id h0
    have hd : ContinuousAt (zetaPerronIntegrand x) (z t) :=
      hp.mul (hD.deriv.continuousAt.neg.div hD.continuousAt (hζ t ht))
    exact hd.comp_continuousWithinAt (show Continuous z by dsimp [z]; fun_prop).continuousWithinAt
  have hpt (t : ℝ) (ht : t ∈ Icc (-T) T) : ‖F t‖ ≤ G t := by
    have hden : a + |t| ≤ 2 * ‖z t‖ := by
      have hr := Complex.re_le_norm (z t)
      have hi := Complex.abs_im_le_norm (z t)
      rw [hzre] at hr
      rw [hzim] at hi
      linarith
    have hr : (‖z t‖)⁻¹ ≤ 2 * (a + |t|)⁻¹ := by
      rw [← div_eq_mul_inv, inv_eq_one_div]
      exact (div_le_div_iff₀ (hnorm t) (add_pos_of_pos_of_nonneg ha (abs_nonneg t))).mpr (by
        simpa only [one_mul] using hden)
    change ‖(x : ℂ) ^ z t / z t * (-deriv riemannZeta (z t) / riemannZeta (z t))‖ ≤ G t
    rw [norm_mul, norm_div ((x : ℂ) ^ z t), neg_div, norm_neg,
      Complex.norm_cpow_eq_rpow_re_of_pos hx, hzre, div_eq_mul_inv]
    calc
      _ ≤ (x ^ a * (2 * (a + |t|)⁻¹)) * M := by
        exact mul_le_mul (mul_le_mul_of_nonneg_left hr (Real.rpow_nonneg hx.le _)) (hM t ht)
          (norm_nonneg _) (by positivity)
      _ = G t := by dsimp [G]; ring
  have hle : -T ≤ T := by linarith
  have hFU : ContinuousOn (fun t => ‖F t‖) [[-T, T]] := by
    rw [uIcc_of_le hle]
    exact hF.norm
  change ‖∫ t in -T..T, F t‖ ≤ _
  calc
    _ ≤ ∫ t in -T..T, ‖F t‖ := intervalIntegral.norm_integral_le_integral_norm hle
    _ ≤ ∫ t in -T..T, G t :=
      intervalIntegral.integral_mono_on hle hFU.intervalIntegrable (hG.intervalIntegrable (-T) T) hpt
    _ = _ := by
      dsimp [G]
      rw [intervalIntegral.integral_const_mul, integral_inv_add_abs a T ha hT]
      ring

/-- The horizontal edge gains one inverse power of its height. -/
theorem perronHorizontal_le_of_logDeriv_bound (x a b h M : ℝ)
    (hx : 1 ≤ x) (hab : a ≤ b) (hh : h ≠ 0)
    (hM : ∀ t ∈ Icc a b,
      ‖deriv riemannZeta ((t : ℂ) + (h : ℂ) * Complex.I) /
        riemannZeta ((t : ℂ) + (h : ℂ) * Complex.I)‖ ≤ M) :
    ‖perronHorizontal (zetaPerronIntegrand x) a b h‖ ≤ (x ^ b * M / |h|) * (b - a) := by
  rw [← abs_of_nonneg (sub_nonneg.mpr hab)]
  apply intervalIntegral.norm_integral_le_of_norm_le_const
  intro t ht
  have ht' : t ∈ Icc a b := by simpa only [uIcc_of_le hab] using uIoc_subset_uIcc ht
  let z : ℂ := (t : ℂ) + (h : ℂ) * Complex.I
  have hzre : z.re = t := by simp [z, Complex.mul_re]
  have habs : |h| ≤ ‖z‖ := by simpa [z, Complex.mul_im] using Complex.abs_im_le_norm z
  have hn : 0 < |h| := abs_pos.mpr hh
  have hm : 0 ≤ M := (norm_nonneg _).trans (hM t ht')
  change ‖(x : ℂ) ^ z / z * (-deriv riemannZeta z / riemannZeta z)‖ ≤ x ^ b * M / |h|
  rw [norm_mul, norm_div ((x : ℂ) ^ z), neg_div, norm_neg,
    Complex.norm_cpow_eq_rpow_re_of_pos (zero_lt_one.trans_le hx), hzre]
  calc
    _ ≤ (x ^ b / |h|) * M := by
      refine mul_le_mul ?_ (hM t ht') (norm_nonneg _) (by positivity)
      exact (div_le_div_of_nonneg_right (Real.rpow_le_rpow_of_exponent_le hx ht'.2)
        (hn.trans_le habs).le).trans
        (div_le_div_of_nonneg_left (Real.rpow_nonneg (zero_le_one.trans hx) _) hn habs)
    _ = _ := by ring

/-- The edge bounds turn a pointwise strip estimate into an explicit
Chebyshev error estimate at each admissible Perron height. -/
theorem chebyshevPsi_halfInteger_bound_of_zero_free_of_logDeriv_bound (θ : ℝ) (hθ : 1 / 2 ≤ θ)
    (hfree : ∀ z : ℂ, θ < z.re → riemannZeta z ≠ 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (m : ℕ) (a T M : ℝ), θ < a → a < 1 → 0 < T →
      let x : ℝ := (m : ℝ) + 1 / 2
      let b := 1 + (Real.log x)⁻¹
      1 ≤ Real.log x →
      (∀ z : ℂ, z.re ∈ Icc a b → |z.im| ≤ T → (z.re = a ∨ |z.im| = T) →
        ‖deriv riemannZeta z / riemannZeta z‖ ≤ M) →
      ‖2 * (Real.pi : ℂ) * ((chebyshevPsi x : ℂ) - (x : ℂ))‖ ≤
        C * x * (1 + Real.log (2 * x)) ^ 2 / T +
          (4 * x ^ a * M * Real.log (1 + T / a) + 2 * (x ^ b * M / T) * (b - a)) := by
  obtain ⟨C, hC, hbound⟩ := chebyshevPsi_halfInteger_bound_of_zero_free θ hθ hfree
  refine ⟨C, hC, fun m a T M ha ha1 hT => ?_⟩
  let x : ℝ := (m : ℝ) + 1 / 2
  let b : ℝ := 1 + (Real.log x)⁻¹
  change 1 ≤ Real.log x → _
  intro hxlog hM
  change ∀ z : ℂ, z.re ∈ Icc a b → |z.im| ≤ T → (z.re = a ∨ |z.im| = T) →
    ‖deriv riemannZeta z / riemannZeta z‖ ≤ M at hM
  have hx0 : 0 < x := by dsimp [x]; positivity
  have hx : 1 ≤ x := Real.log_nonneg_iff hx0 |>.mp (by linarith)
  have ha0 : 0 < a := ((by norm_num : (0 : ℝ) < 1 / 2).trans_le hθ).trans ha
  have hab : a ≤ b := ha1.le.trans (le_add_of_nonneg_right (by
    exact inv_nonneg.mpr (by linarith)))
  have hv t (ht : t ∈ Icc (-T) T) :
      ‖deriv riemannZeta ((a : ℂ) + (t : ℂ) * Complex.I) /
        riemannZeta ((a : ℂ) + (t : ℂ) * Complex.I)‖ ≤ M := by
    apply hM
    · simpa [Complex.mul_re] using (show a ∈ Icc a b from ⟨le_rfl, hab⟩)
    · simpa [Complex.mul_im] using abs_le.mpr ht
    · left
      simp [Complex.mul_re]
  have hV := vonMangoldtPerronIntegral_le_of_logDeriv_bound x a T M hx0 ha0 hT.le
    (fun t _ => hfree _ (by simpa [Complex.mul_re] using ha))
    ha1.ne hv
  have hH (h : ℝ) (hh : |h| = T) :
      ‖perronHorizontal (zetaPerronIntegrand x) a b h‖ ≤ (x ^ b * M / T) * (b - a) := by
    have hh0 : h ≠ 0 := by
      intro he
      exact hT.ne' (by simpa [he] using hh.symm)
    rw [← hh]
    apply perronHorizontal_le_of_logDeriv_bound x a b h M hx hab hh0
    intro t ht
    exact hM _ (by simpa [Complex.mul_re] using ht)
      (by simp [Complex.mul_im, hh]) (Or.inr (by simp [Complex.mul_im, hh]))
  have hU := hH T (abs_of_pos hT)
  have hL := hH (-T) (by rw [abs_neg, abs_of_pos hT])
  refine (hbound m a T ha ha1 hT hxlog).trans (add_le_add_left ?_ _)
  convert add_le_add (add_le_add hV hU) hL using 1
  ring

theorem chebyshevPsi_halfInteger_bound_of_RH_of_logDeriv_bound (hRH : RiemannHypothesis) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (m : ℕ) (a T M : ℝ), 1 / 2 < a → a < 1 → 0 < T →
      let x : ℝ := (m : ℝ) + 1 / 2
      let b := 1 + (Real.log x)⁻¹
      1 ≤ Real.log x →
      (∀ z : ℂ, z.re ∈ Icc a b → |z.im| ≤ T → (z.re = a ∨ |z.im| = T) →
        ‖deriv riemannZeta z / riemannZeta z‖ ≤ M) →
      ‖2 * (Real.pi : ℂ) * ((chebyshevPsi x : ℂ) - (x : ℂ))‖ ≤
        C * x * (1 + Real.log (2 * x)) ^ 2 / T +
          (4 * x ^ a * M * Real.log (1 + T / a) + 2 * (x ^ b * M / T) * (b - a)) :=
  chebyshevPsi_halfInteger_bound_of_zero_free_of_logDeriv_bound (1/2) le_rfl (riemannZeta_ne_zero_right_of_riemannHypothesis hRH)

/-- The Perron estimate at height x has a constant affine in the
logarithmic derivative constant, uniformly in the left edge. -/
theorem chebyshevPsi_halfInteger_uniform_log_sq_of_zero_free (θ : ℝ) (hθ : 1 / 2 ≤ θ)
    (hfree : ∀ z : ℂ, θ < z.re → riemannZeta z ≠ 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ a K : ℝ, θ < a → a < 1 → 0 ≤ K →
      (∀ z : ℂ, z.re ∈ Icc a 2 → (z.re = a ∨ 1 ≤ |z.im|) →
        ‖deriv riemannZeta z / riemannZeta z‖ ≤ K * (1 + Real.log (1 + |z.im|))) →
      ∀ m : ℕ,
        let x : ℝ := (m : ℝ) + 1 / 2
        1 ≤ Real.log x →
        |chebyshevPsi x - x| ≤
          ((C + 8 * K + 4 * Real.exp 1 * K) / (2 * Real.pi)) *
            x ^ a * (1 + Real.log (2 * x)) ^ 2 := by
  obtain ⟨C, hC, h⟩ := chebyshevPsi_halfInteger_bound_of_zero_free_of_logDeriv_bound θ hθ hfree
  refine ⟨C, hC, fun a K ha ha1 hK hD m => ?_⟩
  have hp : 0 < 2 * Real.pi := by positivity
  let E := Real.exp 1
  have hE : 0 < E := Real.exp_pos _
  let D := C + 8 * K + 4 * E * K
  let x : ℝ := (m : ℝ) + 1 / 2
  let L := 1 + Real.log (2 * x)
  let b := 1 + (Real.log x)⁻¹
  change 1 ≤ Real.log x → |chebyshevPsi x - x| ≤ (D / (2 * Real.pi)) * x ^ a * L ^ 2
  intro hxlog
  have hx0 : 0 < x := by dsimp [x]; positivity
  have hlog : 0 < Real.log x := zero_lt_one.trans_le hxlog
  have hx : 1 ≤ x := (Real.log_nonneg_iff hx0).mp hlog.le
  have hL : 1 ≤ L := le_add_of_nonneg_right (Real.log_nonneg (by linarith))
  have ha0 : 0 < a := ((by norm_num : (0 : ℝ) < 1 / 2).trans_le hθ).trans ha
  have hxa : 1 ≤ x ^ a := Real.one_le_rpow hx ha0.le
  have hb2 : b ≤ 2 := by
    dsimp [b]
    linarith [inv_le_one_of_one_le₀ hxlog]
  have hxb : x ^ b = x * E := by
    dsimp only [b, E]
    rw [Real.rpow_add hx0, Real.rpow_one, Real.rpow_def_of_pos hx0, mul_inv_cancel₀ hlog.ne']
  have hM (z : ℂ) (hz : z.re ∈ Icc a b) (ht : |z.im| ≤ x)
      (he : z.re = a ∨ |z.im| = x) : ‖deriv riemannZeta z / riemannZeta z‖ ≤ K * L := by
    have hHz : z.re = a ∨ 1 ≤ |z.im| := by
      rcases he with he | he
      · exact Or.inl he
      · exact Or.inr (he.symm ▸ hx)
    have hlogz := Real.log_le_log (show 0 < 1 + |z.im| by positivity) (show 1 + |z.im| ≤ 2 * x by linarith)
    exact (hD z ⟨hz.1, hz.2.trans hb2⟩ hHz).trans
      (mul_le_mul_of_nonneg_left (add_le_add_left hlogz 1) hK)
  have hbase := h m a x (K * L) ha ha1 hx0 hxlog hM
  change ‖2 * (Real.pi : ℂ) * ((chebyshevPsi x : ℂ) - (x : ℂ))‖ ≤
    C * x * L ^ 2 / x + (4 * x ^ a * (K * L) * Real.log (1 + x / a) +
      2 * (x ^ b * (K * L) / x) * (b - a)) at hbase
  have hlogB : Real.log (1 + x / a) ≤ 2 * L := by
    have ht : x / a ≤ 2 * x := (div_le_iff₀ ha0).mpr (by nlinarith [mul_nonneg hx0.le (sub_nonneg.mpr ha.le)])
    have h' : 1 + x / a ≤ (2 * x) ^ 2 :=
      (add_le_add_left ht 1).trans (by nlinarith only [hx, sq_nonneg (x - 1)])
    calc
      _ ≤ Real.log ((2 * x) ^ 2) := Real.log_le_log (by positivity) h'
      _ = 2 * Real.log (2 * x) := by rw [Real.log_pow]; norm_num
      _ ≤ _ := by dsimp only [L]; linarith
  have htr : C * x * L ^ 2 / x ≤ C * x ^ a * L ^ 2 := by
    rw [show C * x * L ^ 2 / x = C * L ^ 2 by field_simp; ring]
    exact mul_le_mul_of_nonneg_right (le_mul_of_one_le_right hC hxa) (sq_nonneg L)
  have hv : 4 * x ^ a * (K * L) * Real.log (1 + x / a) ≤ (8 * K) * x ^ a * L ^ 2 := by
    calc
      _ ≤ 4 * x ^ a * (K * L) * (2 * L) := mul_le_mul_of_nonneg_left hlogB (by positivity)
      _ = _ := by ring
  have hh : 2 * (x ^ b * (K * L) / x) * (b - a) ≤ (4 * E * K) * x ^ a * L ^ 2 := by
    have hfac : 2 * (x ^ b * (K * L) / x) = 2 * E * K * L := by
      rw [hxb]
      field_simp
      ring
    rw [hfac]
    calc
      _ ≤ (2 * E * K * L) * 2 := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
      _ = (4 * E * K) * (1 * L) := by ring
      _ ≤ (4 * E * K) * (x ^ a * L ^ 2) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        rw [pow_two, ← mul_assoc]
        have hmul : (1 : ℝ) ≤ x ^ a * L :=
          hxa.trans (le_mul_of_one_le_right (by positivity) hL)
        exact mul_le_mul_of_nonneg_right hmul (by linarith)
      _ = _ := by ring
  have hh' := hbase.trans (add_le_add htr (add_le_add hv hh))
  have hS : ‖2 * (Real.pi : ℂ) * ((chebyshevPsi x : ℂ) - (x : ℂ))‖ =
      (2 * Real.pi) * |chebyshevPsi x - x| := by
    rw [← Complex.ofReal_sub, norm_mul, ← Complex.ofReal_ofNat, ← Complex.ofReal_mul,
      Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg hp.le, Real.norm_eq_abs]
  rw [hS] at hh'
  rw [show D / (2 * Real.pi) * x ^ a * L ^ 2 = (D * x ^ a * L ^ 2) / (2 * Real.pi) by ring]
  apply (le_div_iff₀ hp).mpr
  rw [mul_comm]
  exact hh'.trans_eq (by dsimp only [D]; ring)

theorem chebyshevPsi_halfInteger_uniform_log_sq_of_RH (hRH : RiemannHypothesis) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ a K : ℝ, 1 / 2 < a → a < 1 → 0 ≤ K →
      (∀ z : ℂ, z.re ∈ Icc a 2 → (z.re = a ∨ 1 ≤ |z.im|) →
        ‖deriv riemannZeta z / riemannZeta z‖ ≤ K * (1 + Real.log (1 + |z.im|))) →
      ∀ m : ℕ,
        let x : ℝ := (m : ℝ) + 1 / 2
        1 ≤ Real.log x →
        |chebyshevPsi x - x| ≤
          ((C + 8 * K + 4 * Real.exp 1 * K) / (2 * Real.pi)) *
            x ^ a * (1 + Real.log (2 * x)) ^ 2 :=
  chebyshevPsi_halfInteger_uniform_log_sq_of_zero_free (1/2) le_rfl (riemannZeta_ne_zero_right_of_riemannHypothesis hRH)

/-- A logarithmic pointwise estimate on a fixed right-of-critical strip
gives the expected power and logarithms from the contour with height x. -/
theorem chebyshevPsi_halfInteger_bound_of_RH_of_logDeriv_log_bound
    (hRH : RiemannHypothesis) (a K : ℝ) (ha : 1 / 2 < a) (ha1 : a < 1) (hK : 0 ≤ K)
    (hD : ∀ z : ℂ, z.re ∈ Icc a 2 → (z.re = a ∨ 1 ≤ |z.im|) →
      ‖deriv riemannZeta z / riemannZeta z‖ ≤ K * (1 + Real.log (1 + |z.im|))) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ m : ℕ,
      let x : ℝ := (m : ℝ) + 1 / 2
      1 ≤ Real.log x →
      |chebyshevPsi x - x| ≤ C * x ^ a * (1 + Real.log (2 * x)) ^ 2 := by
  obtain ⟨C, hC, h⟩ := chebyshevPsi_halfInteger_uniform_log_sq_of_RH hRH
  exact ⟨(C + 8 * K + 4 * Real.exp 1 * K) / (2 * Real.pi), by positivity,
    h a K ha ha1 hK hD⟩

#print axioms integral_inv_add_abs
#print axioms vonMangoldtPerronIntegral_le_of_logDeriv_bound
#print axioms perronHorizontal_le_of_logDeriv_bound
#print axioms chebyshevPsi_halfInteger_bound_of_zero_free_of_logDeriv_bound
#print axioms chebyshevPsi_halfInteger_bound_of_RH_of_logDeriv_bound
#print axioms chebyshevPsi_halfInteger_uniform_log_sq_of_zero_free
#print axioms chebyshevPsi_halfInteger_uniform_log_sq_of_RH
#print axioms chebyshevPsi_halfInteger_bound_of_RH_of_logDeriv_log_bound
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory Metric
open scoped Interval Topology

/-- The half-plane to disk map used in the Borel–Carathéodory estimate. -/
private theorem norm_div_two_real_sub_lt_one (u : ℂ) (D : ℝ) (hD : 0 < D) (hu : u.re < D) :
    (2 * (D : ℂ) - u ≠ 0) ∧ ‖u / (2 * (D : ℂ) - u)‖ < 1 := by
  let v := 2 * (D : ℂ) - u
  have hvr : v.re = 2 * D - u.re := by simp [v, Complex.mul_re]
  have hvi : v.im = -u.im := by simp [v, Complex.mul_im]
  have hnorm : ‖u‖ < ‖v‖ := by
    by_contra! h
    have hsq := mul_self_le_mul_self (norm_nonneg v) h
    rw [Complex.norm_mul_self_eq_normSq, Complex.norm_mul_self_eq_normSq,
      Complex.normSq_apply v, Complex.normSq_apply u, hvr, hvi] at hsq
    nlinarith only [hsq, mul_pos hD (sub_pos.mpr hu)]
  have hv : v ≠ 0 := norm_pos_iff.mp ((norm_nonneg u).trans_lt hnorm)
  exact ⟨hv, by rw [norm_div, div_lt_one ((norm_nonneg u).trans_lt hnorm)]; exact hnorm⟩

/-- A strict upper bound on the real part controls the derivative at the
center and the deviation from the center throughout the disk. -/
theorem borelCaratheodory_ball (f : ℂ → ℂ) (c : ℂ) (R A : ℝ) (hR : 0 < R)
    (hf : DifferentiableOn ℂ f (ball c R))
    (hA : ∀ z ∈ ball c R, (f z).re < A) :
    ‖deriv f c‖ ≤ 2 * (A - (f c).re) / R ∧
    ∀ z ∈ ball c R, ‖f z - f c‖ ≤
      2 * (A - (f c).re) * dist z c / (R - dist z c) := by
  let D := A - (f c).re
  let u (z : ℂ) := f z - f c
  let G (z : ℂ) := u z / (2 * (D : ℂ) - u z)
  have hc := mem_ball_self (x := c) hR
  have hD : 0 < D := sub_pos.mpr (hA c hc)
  have hu (z : ℂ) (hz : z ∈ ball c R) : (u z).re < D := by
    dsimp [u, D]
    exact sub_lt_sub_right (hA z hz) _
  have hden (z : ℂ) (hz : z ∈ ball c R) : 2 * (D : ℂ) - u z ≠ 0 :=
    (norm_div_two_real_sub_lt_one (u z) D hD (hu z hz)).1
  have hG : DifferentiableOn ℂ G (ball c R) :=
    (hf.sub_const (f c)).div ((differentiableOn_const (2 * (D : ℂ))).sub (hf.sub_const (f c))) hden
  have hGc : G c = 0 := by simp [G, u]
  have hMaps : MapsTo G (ball c R) (ball (G c) 1) := by
    intro z hz
    simp only [mem_ball, hGc, dist_zero_right]
    exact (norm_div_two_real_sub_lt_one (u z) D hD (hu z hz)).2
  constructor
  · have hSchwarz := Complex.norm_deriv_le_div_of_mapsTo_ball hG hMaps hR
    have hdf := hf.differentiableAt (isOpen_ball.mem_nhds hc)
    have hdc : 2 * (D : ℂ) ≠ 0 := mul_ne_zero (by norm_num) (Complex.ofReal_ne_zero.mpr hD.ne')
    have hnum := hdf.hasDerivAt.sub_const (f c)
    have hq := hnum.div ((hasDerivAt_const c (2 * (D : ℂ))).sub hnum) (hden c hc)
    have he : deriv G c = deriv f c / (2 * (D : ℂ)) := by
      rw [hq.deriv]
      simp only [u, sub_self, zero_mul, sub_zero]
      field_simp [hdc]
      ring
    rw [he, norm_div, norm_mul, Complex.norm_real, Real.norm_of_nonneg hD.le] at hSchwarz
    norm_num at hSchwarz
    exact ((div_le_iff₀ (by positivity : (0 : ℝ) < 2 * D)).mp hSchwarz).trans_eq (by ring)
  · intro z hz
    have hSchwarz := Complex.dist_le_div_mul_dist_of_mapsTo_ball hG hMaps hz
    rw [hGc, dist_zero_right, one_div, inv_mul_eq_div] at hSchwarz
    have hdc : dist z c < R := hz
    have hnorm : ‖u z‖ ≤ (dist z c / R) * (2 * D + ‖u z‖) := by
      have hi := (div_le_iff₀ (norm_pos_iff.mpr (hden z hz))).mp
        (by simpa only [G, norm_div] using hSchwarz)
      have htri := norm_sub_le (2 * (D : ℂ)) (u z)
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hD.le] at htri
      norm_num at htri
      exact hi.trans (mul_le_mul_of_nonneg_left htri (div_nonneg dist_nonneg hR.le))
    apply (le_div_iff₀ (sub_pos.mpr hdc)).mpr
    have hh : ‖u z‖ * R ≤ dist z c * (2 * D + ‖u z‖) := by
      apply (le_div_iff₀ hR).mp
      rwa [div_mul_eq_mul_div] at hnorm
    change ‖u z‖ * (R - dist z c) ≤ 2 * D * dist z c
    nlinarith only [hh]

/-- The interior derivative estimate obtained by recentering the disk. -/
theorem borelCaratheodory_deriv_le (f : ℂ → ℂ) (c z : ℂ) (R A : ℝ)
    (hz : z ∈ ball c R) (hf : DifferentiableOn ℂ f (ball c R))
    (hA : ∀ w ∈ ball c R, (f w).re < A) :
    ‖deriv f z‖ ≤ 2 * (A - (f c).re) * (R + dist z c) / (R - dist z c) ^ 2 := by
  have hd : dist z c < R := hz
  have hR : 0 < R := dist_nonneg.trans_lt hd
  have hr : 0 < R - dist z c := sub_pos.mpr hd
  have hsub : ball z (R - dist z c) ⊆ ball c R := by
    intro w hw
    rw [mem_ball] at hw ⊢
    exact (dist_triangle w z c).trans_lt (by linarith)
  have h := (borelCaratheodory_ball f z (R - dist z c) A hr (hf.mono hsub)
    (fun w hw => hA w (hsub hw))).1
  have hdist := (borelCaratheodory_ball f c R A hR hf hA).2 z hz
  have hre := Complex.abs_re_le_norm (f z - f c)
  rw [Complex.sub_re] at hre
  have hgap : A - (f z).re ≤
      (A - (f c).re) + 2 * (A - (f c).re) * dist z c / (R - dist z c) := by
    linarith [hre.trans hdist, neg_abs_le ((f z).re - (f c).re)]
  refine h.trans ((div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hgap (by norm_num))
    hr.le).trans_eq ?_)
  field_simp
  ring

/-- A holomorphic function on a disk has a primitive obtained by integrating
along the straight segment from the center. -/
theorem exists_primitive_ball (g : ℂ → ℂ) (c : ℂ) (R : ℝ)
    (hg : ∀ w ∈ ball c R, AnalyticAt ℂ g w) :
    ∃ F : ℂ → ℂ, F c = 0 ∧ ∀ z ∈ ball c R, HasDerivAt F (g z) z := by
  let w (y : ℂ) (t : ℝ) : ℂ := c + (t : ℂ) * (y - c)
  let I := Icc (0 : ℝ) 1
  let φ (y : ℂ) (t : ℝ) : ℂ := (y - c) * g (w y t)
  let φ' (y : ℂ) (t : ℝ) : ℂ := g (w y t) + (y - c) * (deriv g (w y t) * (t : ℂ))
  refine ⟨fun y => ∫ t in (0 : ℝ)..1, φ y t, by simp [φ], ?_⟩
  intro z hz
  have hzR : dist z c < R := hz
  let r := (dist z c + R) / 2
  let ε := r - dist z c
  have hrR : r < R := by dsimp [r]; linarith
  have hε : 0 < ε := by dsimp [ε, r]; linarith
  have hloc (y : ℂ) (hy : y ∈ ball z ε) : dist y c < r :=
    (dist_triangle y z c).trans_lt (by have h : dist y z < ε := hy; dsimp [ε] at h; linarith)
  have hzn : z ∈ ball z ε := mem_ball_self hε
  have hb (y : ℂ) (hy : y ∈ ball z ε) (t : ℝ) (ht : t ∈ I) :
      w y t ∈ closedBall c r := by
    have h : ‖y - c‖ < r := by simpa only [dist_eq_norm] using hloc y hy
    have h0 : 0 ≤ t := ht.1
    have h1 : t ≤ 1 := ht.2
    rw [mem_closedBall, dist_eq_norm]
    simp only [w, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg h0]
    exact (mul_le_of_le_one_left (norm_nonneg _) h1).trans h.le
  have hs : closedBall c r ⊆ ball c R := fun y hy => mem_ball.mpr ((mem_closedBall.mp hy).trans_lt hrR)
  have hgc : ContinuousOn g (closedBall c r) :=
    fun y hy => (hg y (hs hy)).continuousAt.continuousWithinAt
  have hdc : ContinuousOn (deriv g) (closedBall c r) :=
    fun y hy => (hg y (hs hy)).deriv.continuousAt.continuousWithinAt
  obtain ⟨B, hB⟩ := (isCompact_closedBall c r).bddAbove_image (hgc.norm.add hdc.norm)
  have hBg (y : ℂ) (hy : y ∈ closedBall c r) : ‖g y‖ ≤ B :=
    (le_add_of_nonneg_right (norm_nonneg _)).trans (hB (mem_image_of_mem _ hy))
  have hBd (y : ℂ) (hy : y ∈ closedBall c r) : ‖deriv g y‖ ≤ B :=
    (le_add_of_nonneg_left (norm_nonneg _)).trans (hB (mem_image_of_mem _ hy))
  have hB0 : 0 ≤ B := (norm_nonneg _).trans (hBg _ (hb z hzn 0 (by norm_num [I])))
  have hφ (y : ℂ) (hy : y ∈ ball z ε) : ContinuousOn (φ y) I :=
    continuousOn_const.mul (hgc.comp (show Continuous (w y) by dsimp [w]; fun_prop).continuousOn
      (fun t ht => hb y hy t ht))
  have hφ' : ContinuousOn (φ' z) I := by
    have hw : ContinuousOn (w z) I := (show Continuous (w z) by dsimp [w]; fun_prop).continuousOn
    have hmap : MapsTo (w z) I (closedBall c r) := fun t ht => hb z hzn t ht
    exact (hgc.comp hw hmap).add (continuousOn_const.mul
      ((hdc.comp hw hmap).mul Complex.continuous_ofReal.continuousOn))
  let μ : Measure ℝ := volume.restrict (Ioc 0 1)
  have hμ : IsFiniteMeasure μ := isFiniteMeasure_restrict.mpr (by simp)
  have hcontInt {H : ℝ → ℂ} (hH : ContinuousOn H I) : Integrable H μ := by
    have hh : ContinuousOn H [[(0 : ℝ), 1]] := by
      rw [uIcc_of_le zero_le_one]
      exact hH
    exact hh.intervalIntegrable.1
  have htμ : ∀ᵐ t ∂μ, t ∈ I := (ae_restrict_mem measurableSet_Ioc).mono
    (fun _ ht => ⟨ht.1.le, ht.2⟩)
  have hmeas : ∀ᶠ y in 𝓝 z, AEStronglyMeasurable (φ y) μ :=
    (show ∀ᶠ y in 𝓝 z, y ∈ ball z ε from ball_mem_nhds z hε).mono (fun y hy => (hcontInt (hφ y hy)).aestronglyMeasurable)
  have hbound : ∀ᵐ t ∂μ, ∀ y ∈ ball z ε, ‖φ' y t‖ ≤ B + r * B := by
    filter_upwards [htμ] with t ht y hy
    have ht' : ‖(t : ℂ)‖ ≤ 1 := by rw [Complex.norm_real, Real.norm_of_nonneg ht.1]; exact ht.2
    have hyr : ‖y - c‖ ≤ r := le_of_lt (by simpa only [dist_eq_norm] using hloc y hy)
    calc
      _ ≤ ‖g (w y t)‖ + ‖y - c‖ * (‖deriv g (w y t)‖ * ‖(t : ℂ)‖) := by
        simpa only [φ', norm_mul] using norm_add_le (g (w y t)) ((y - c) * (deriv g (w y t) * (t : ℂ)))
      _ ≤ B + r * B := by
        apply add_le_add (hBg _ (hb y hy t ht))
        exact mul_le_mul hyr ((mul_le_mul (hBd _ (hb y hy t ht)) ht' (norm_nonneg _) hB0).trans_eq
          (mul_one _)) (mul_nonneg (norm_nonneg _) (norm_nonneg _)) ((norm_nonneg _).trans hyr)
  have hdiff : ∀ᵐ t ∂μ, ∀ y ∈ ball z ε, HasDerivAt (fun v => φ v t) (φ' y t) y := by
    filter_upwards [htμ] with t ht y hy
    have hw : HasDerivAt (fun v => w v t) (t : ℂ) y := by
      simpa [w] using (((hasDerivAt_id y).sub_const c).const_mul (t : ℂ)).const_add c
    have h := ((hasDerivAt_id y).sub_const c).mul ((hg _ (hs (hb y hy t ht))).differentiableAt.hasDerivAt.comp y hw)
    simpa [φ, φ'] using h
  have hderiv := (hasDerivAt_integral_of_dominated_loc_of_deriv_le hε hmeas (hcontInt (hφ z hzn))
    (hcontInt hφ').aestronglyMeasurable hbound (integrable_const _) hdiff).2
  have hFTC : (∫ t in (0 : ℝ)..1, φ' z t) = g z := by
    let H (t : ℝ) := (t : ℂ) * g (w z t)
    have hd (t : ℝ) (ht : t ∈ [[(0 : ℝ), 1]]) : HasDerivAt H (φ' z t) t := by
      rw [uIcc_of_le zero_le_one] at ht
      have htCL : HasDerivAt (fun u : ℝ => (u : ℂ)) 1 t := by
        simpa using (Complex.ofRealCLM.hasDerivAt (x := t))
      have hw : HasDerivAt (w z) (z - c) t := by
        simpa [w] using (htCL.mul_const (z - c)).const_add c
      have hh := htCL.mul ((hg _ (hs (hb z hzn t ht))).differentiableAt.hasDerivAt.scomp t hw)
      convert hh using 1
      simp only [φ', one_mul, smul_eq_mul, Function.comp_apply]
      ring
    have hh : ContinuousOn (φ' z) [[(0 : ℝ), 1]] := by
      rw [uIcc_of_le zero_le_one]
      exact hφ'
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hh.intervalIntegrable]
    simp [H, w]
  have he : (∫ t, φ' z t ∂μ) = g z := by
    simpa only [intervalIntegral.integral_of_le (zero_le_one : (0 : ℝ) ≤ 1), μ] using hFTC
  rw [he] at hderiv
  exact hderiv.congr_of_eventuallyEq (Eventually.of_forall fun y =>
    intervalIntegral.integral_of_le (zero_le_one : (0 : ℝ) ≤ 1))

/-- A zero-free holomorphic function has a normalized logarithm on a disk.
The real part is the logarithm of the ratio of its absolute values. -/
theorem exists_normalized_log_ball (f : ℂ → ℂ) (c : ℂ) (R : ℝ) (hR : 0 < R)
    (ha : ∀ z ∈ ball c R, AnalyticAt ℂ f z) (hn : ∀ z ∈ ball c R, f z ≠ 0) :
    ∃ F : ℂ → ℂ, F c = 0 ∧ ∀ z ∈ ball c R,
      HasDerivAt F (deriv f z / f z) z ∧
        (F z).re = Real.log (‖f z‖ / ‖f c‖) := by
  obtain ⟨F, hFc, hF⟩ := exists_primitive_ball (fun z => deriv f z / f z) c R
    (fun z hz => (ha z hz).deriv.div (ha z hz) (hn z hz))
  let Q (z : ℂ) := f z * Complex.exp (-F z)
  have hQ (z : ℂ) (hz : z ∈ ball c R) : HasDerivAt Q 0 z := by
    have h := (ha z hz).differentiableAt.hasDerivAt.mul ((hF z hz).neg.cexp)
    convert h using 1
    field_simp [hn z hz]
    ring
  have hQeq : EqOn Q (fun _ => f c) (ball c R) := by
    apply isOpen_ball.eqOn_of_deriv_eq (convex_ball c R).isPreconnected
      (fun z hz => (hQ z hz).differentiableAt.differentiableWithinAt) (differentiableOn_const (f c))
      (fun z hz => by simp [(hQ z hz).deriv])
      (mem_ball_self hR)
    simp [Q, hFc]
  refine ⟨F, hFc, fun z hz => ⟨hF z hz, ?_⟩⟩
  have hQz : Q z = f c := hQeq hz
  have hEq : Complex.exp (F z) * f c = f z := by
    have he : Complex.exp (F z) * Complex.exp (-F z) = 1 := by
      rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
    calc
      _ = f z * (Complex.exp (F z) * Complex.exp (-F z)) := by rw [← hQz]; dsimp [Q]; ring
      _ = _ := by rw [he, mul_one]
  have hnorm := congrArg norm hEq
  rw [norm_mul, Complex.norm_exp] at hnorm
  rw [← (eq_div_iff (norm_ne_zero_iff.mpr (hn c (mem_ball_self hR)))).mpr hnorm, Real.log_exp]

/-- A zero-free disk and control of the ratio to its center bound the
logarithmic derivative in the interior. -/
theorem norm_logDeriv_le_of_ball (f : ℂ → ℂ) (c z : ℂ) (R M : ℝ)
    (hz : z ∈ ball c R)
    (ha : ∀ w ∈ ball c R, AnalyticAt ℂ f w) (hn : ∀ w ∈ ball c R, f w ≠ 0)
    (hM : ∀ w ∈ ball c R, ‖f w‖ / ‖f c‖ ≤ M) :
    ‖deriv f z / f z‖ ≤ 2 * (1 + Real.log M) * (R + dist z c) / (R - dist z c) ^ 2 := by
  have hR : 0 < R := dist_nonneg.trans_lt (mem_ball.mp hz)
  obtain ⟨F, hFc, hF⟩ := exists_normalized_log_ball f c R hR ha hn
  have h := borelCaratheodory_deriv_le F c z R (1 + Real.log M) hz
    (fun w hw => ((hF w hw).1.differentiableAt).differentiableWithinAt) (fun w hw => by
      rw [(hF w hw).2]
      exact (Real.log_le_log (div_pos (norm_pos_iff.mpr (hn w hw))
        (norm_pos_iff.mpr (hn c (mem_ball_self hR)))) (hM w hw)).trans_lt (by linarith))
  simpa only [(hF z hz).1.deriv, hFc, Complex.zero_re, sub_zero] using h

/-- With RH, a disk strictly to the right of the critical line allows the
holomorphic estimate for the logarithmic derivative of the regularized zeta. -/
theorem norm_logDeriv_regularizedZeta_le_of_RH (hRH : RiemannHypothesis)
    (c z : ℂ) (R M : ℝ) (hz : z ∈ ball c R) (hR : R ≤ c.re - 1 / 2)
    (hM : ∀ w ∈ ball c R, ‖regularizedZeta w‖ / ‖regularizedZeta c‖ ≤ M) :
    ‖deriv regularizedZeta z / regularizedZeta z‖ ≤
      2 * (1 + Real.log M) * (R + dist z c) / (R - dist z c) ^ 2 := by
  refine norm_logDeriv_le_of_ball regularizedZeta c z R M hz
    (fun w _ => regularizedZeta_analyticAt w) (fun w hw => ?_) hM
  by_cases h : w = 1
  · simp [h]
  have hdist : ‖w - c‖ < R := by simpa only [mem_ball, dist_eq_norm] using hw
  have hre := Complex.abs_re_le_norm (w - c)
  rw [Complex.sub_re] at hre
  have hright : 1 / 2 < w.re := by linarith [neg_abs_le (w.re - c.re)]
  rw [(regularizedZeta_eventuallyEq w h).eq_of_nhds]
  exact mul_ne_zero (sub_ne_zero.mpr h) (riemannZeta_ne_zero_right_of_riemannHypothesis hRH w hright)

/-- The regularization changes the logarithmic derivative by the reciprocal
of the distance to the pole, with its complex sign retained. -/
theorem riemannZeta_logDeriv_eq_regularized (z : ℂ) (hz : z ≠ 1) (hζ : riemannZeta z ≠ 0) :
    deriv riemannZeta z / riemannZeta z =
      deriv regularizedZeta z / regularizedZeta z - (z - 1)⁻¹ := by
  have heq := regularizedZeta_eventuallyEq z hz
  have hsub : HasDerivAt (fun w : ℂ => w - 1) 1 z := (hasDerivAt_id z).sub_const 1
  have hd := (hsub.mul (differentiableAt_riemannZeta hz).hasDerivAt).deriv
  rw [heq.deriv_eq, hd, heq.eq_of_nhds, one_mul]
  field_simp [sub_ne_zero.mpr hz, hζ]
  ring

/-- The same zero-free disk estimate applies to the original logarithmic
derivative, after adding the contribution from the pole. -/
theorem norm_logDeriv_riemannZeta_le_of_RH (hRH : RiemannHypothesis)
    (c z : ℂ) (R M : ℝ) (hz : z ∈ ball c R) (hR : R ≤ c.re - 1 / 2) (h1 : z ≠ 1)
    (hM : ∀ w ∈ ball c R, ‖regularizedZeta w‖ / ‖regularizedZeta c‖ ≤ M) :
    ‖deriv riemannZeta z / riemannZeta z‖ ≤
      2 * (1 + Real.log M) * (R + dist z c) / (R - dist z c) ^ 2 + ‖z - 1‖⁻¹ := by
  have hd : ‖z - c‖ < R := by simpa only [mem_ball, dist_eq_norm] using hz
  have hre := Complex.abs_re_le_norm (z - c)
  rw [Complex.sub_re] at hre
  have hright : 1 / 2 < z.re := by linarith [neg_abs_le (z.re - c.re)]
  rw [riemannZeta_logDeriv_eq_regularized z h1
    (riemannZeta_ne_zero_right_of_riemannHypothesis hRH z hright)]
  exact (norm_sub_le _ _).trans (by
    rw [norm_inv]
    exact add_le_add_right (norm_logDeriv_regularizedZeta_le_of_RH hRH c z R M hz hR hM) _)

/-- The Möbius inverse gives a uniform positive lower bound on the center
line used for zero-free disks, and everywhere to its right. -/
theorem exists_pos_le_norm_riemannZeta_of_two_le_re :
    ∃ δ : ℝ, 0 < δ ∧ ∀ z : ℂ, 2 ≤ z.re → δ ≤ ‖riemannZeta z‖ := by
  let g (n : ℕ) := ‖LSeries.term (1 : ℕ → ℂ) (2 : ℂ) n‖
  have hg : Summable g := summable_norm_iff.mpr
    (LSeriesSummable_one_iff.mpr (by norm_num))
  let B := 1 + ∑' n, g n
  have hB : 0 < B := add_pos_of_pos_of_nonneg zero_lt_one
    (tsum_nonneg (fun _ => norm_nonneg _))
  refine ⟨1 / B, div_pos zero_lt_one hB, fun z hz => ?_⟩
  let f (n : ℕ) := (ArithmeticFunction.moebius n : ℂ)
  have hz1 : 1 < z.re := one_lt_two.trans_le hz
  have hterm (n : ℕ) : ‖LSeries.term f z n‖ ≤ g n := by
    by_cases hn : n = 0
    · simp [hn, g]
    have hn0 : 0 < (n : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn)
    have hn1 : 1 ≤ (n : ℝ) := Nat.one_le_cast.mpr (Nat.pos_of_ne_zero hn)
    have hf : ‖f n‖ ≤ 1 := by
      change ‖(ArithmeticFunction.moebius n : ℂ)‖ ≤ 1
      rw [Complex.norm_intCast]
      exact_mod_cast (ArithmeticFunction.abs_moebius_le_one (n := n))
    simp only [g, LSeries.norm_term_eq, if_neg hn, Complex.re_ofNat, Pi.one_apply, norm_one]
    exact (div_le_div_of_nonneg_right hf (Real.rpow_nonneg hn0.le _)).trans
      (div_le_div_of_nonneg_left zero_le_one (Real.rpow_pos_of_pos hn0 _)
        (Real.rpow_le_rpow_of_exponent_le hn1 hz))
  have hL : ‖LSeries f z‖ ≤ B :=
    (tsum_of_norm_bounded hg.hasSum hterm).trans (le_add_of_nonneg_left zero_le_one)
  have hinv := LSeries_one_mul_Lseries_moebius hz1
  rw [LSeries_one_eq_riemannZeta hz1] at hinv
  change riemannZeta z * LSeries f z = 1 at hinv
  have hnorm := congrArg norm hinv
  rw [norm_mul, norm_one] at hnorm
  apply (div_le_iff₀ hB).mpr
  rw [← hnorm]
  exact mul_le_mul_of_nonneg_left hL (norm_nonneg _)

#print axioms norm_div_two_real_sub_lt_one
#print axioms borelCaratheodory_ball
#print axioms borelCaratheodory_deriv_le
#print axioms exists_primitive_ball
#print axioms exists_normalized_log_ball
#print axioms norm_logDeriv_le_of_ball
#print axioms norm_logDeriv_regularizedZeta_le_of_RH
#print axioms riemannZeta_logDeriv_eq_regularized
#print axioms norm_logDeriv_riemannZeta_le_of_RH
#print axioms exists_pos_le_norm_riemannZeta_of_two_le_re
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory Asymptotics
open scoped Topology

/-- The bounded fractional part has an absolutely convergent Mellin integral
throughout the positive half-plane. -/
theorem fract_mellin_integrable (s : ℂ) (hs : 0 < s.re) :
    IntegrableOn (fun t : ℝ => ((Int.fract (Real.exp t) : ℝ) : ℂ) * Complex.exp (-s * (t : ℂ)))
      (Ici 0) := by
  have hExp : IntegrableOn (fun t : ℝ => Real.exp (-s.re * t)) (Ici 0) :=
    integrableOn_Ici_iff_integrableOn_Ioi.mpr (integrableOn_exp_mul_Ioi (neg_neg_of_pos hs) 0)
  apply Integrable.mono hExp
  · exact ((Complex.continuous_ofReal.measurable.comp
      (measurable_fract.comp Real.continuous_exp.measurable)).mul (by fun_prop)).aestronglyMeasurable
  · apply Eventually.of_forall
    intro t
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (Int.fract_nonneg _),
      mellin_complex_kernel_norm, Real.norm_of_nonneg (Real.exp_pos _).le]
    exact mul_le_of_le_one_left (Real.exp_pos _).le (Int.fract_lt_one _).le

/-- The fractional-part Mellin integral has norm at most the integral
of the positive exponential majorant. -/
theorem norm_fract_mellin_le (s : ℂ) (hs : 0 < s.re) :
    ‖complexMellinOn Int.fract (Ici 0) s‖ ≤ 1 / s.re := by
  have hExp : IntegrableOn (fun t : ℝ => Real.exp (-s.re * t)) (Ici 0) :=
    integrableOn_Ici_iff_integrableOn_Ioi.mpr (integrableOn_exp_mul_Ioi (neg_neg_of_pos hs) 0)
  unfold complexMellinOn
  calc
    _ ≤ ∫ t in Ici (0 : ℝ), Real.exp (-s.re * t) := by
      apply norm_integral_le_of_norm_le hExp
      apply Eventually.of_forall
      intro t
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (Int.fract_nonneg _),
        mellin_complex_kernel_norm]
      exact mul_le_of_le_one_left (Real.exp_pos _).le (Int.fract_lt_one _).le
    _ = _ := by
      rw [integral_Ici_eq_integral_Ioi, integral_exp_mul_Ioi (neg_neg_of_pos hs)]
      simp [one_div]

/-- The unit coefficients give the floor function in the Abel integral. -/
theorem riemannZeta_eq_mul_mellin_floor (s : ℂ) (hs : 1 < s.re) :
    riemannZeta s = s * complexMellinOn (fun t : ℝ => (⌊t⌋₊ : ℝ)) (Ici 0) s := by
  have hg : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, (1 : ℝ))
      =O[atTop] fun n => (n : ℝ) ^ (1 : ℝ) := by
    simpa [Nat.card_Icc] using isBigO_refl (fun n : ℕ => (n : ℝ)) atTop
  have h := LSeries_eq_mul_integral_of_nonneg (fun _ => (1 : ℝ)) zero_le_one hs hg
    (fun _ => zero_le_one)
  simp only [Complex.ofReal_one, ← Pi.one_def, LSeries_one_eq_riemannZeta hs,
    Finset.sum_const, Nat.card_Icc, add_tsub_cancel_right, nsmul_eq_mul, mul_one] at h
  have hm := mellin_integral_comp_exp (fun t : ℝ => (⌊t⌋₊ : ℝ)) s
  simp only [Complex.ofReal_natCast] at hm
  rw [h, hm]
  rfl

/-- Euler summation on the initial half-plane, with the pole removed. -/
theorem regularizedZeta_eq_fract_mellin_of_one_lt_re (s : ℂ) (hs : 1 < s.re) :
    regularizedZeta s = s - s * (s - 1) * complexMellinOn Int.fract (Ici 0) s := by
  have hsp : 0 < s.re := zero_lt_one.trans hs
  have hs1 : s ≠ 1 := fun he => by simp [he] at hs
  have hs1p : 0 < (s - 1).re := by simpa using sub_pos.mpr hs
  have hExp : IntegrableOn (fun t : ℝ => Complex.exp (-(s - 1) * (t : ℂ))) (Ici 0) :=
    integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_complex_Ioi (a := -(s - 1)) (by simpa using hs1p) 0)
  have hfract := fract_mellin_integrable s hsp
  have hkernel (t : ℝ) :
      ((⌊Real.exp t⌋₊ : ℝ) : ℂ) * Complex.exp (-s * (t : ℂ)) =
        Complex.exp (-(s - 1) * (t : ℂ)) -
          ((Int.fract (Real.exp t) : ℝ) : ℂ) * Complex.exp (-s * (t : ℂ)) := by
    have hfloor : (⌊Real.exp t⌋₊ : ℝ) = Real.exp t - Int.fract (Real.exp t) := by
      rw [Int.fract, sub_sub_cancel, ← Int.natCast_floor_eq_floor (Real.exp_pos t).le]
      simp
    rw [hfloor, Complex.ofReal_sub, sub_mul, Complex.ofReal_exp, ← Complex.exp_add]
    congr 2
    ring
  have h := riemannZeta_eq_mul_mellin_floor s hs
  unfold complexMellinOn at h ⊢
  simp_rw [hkernel] at h
  rw [integral_sub hExp hfract, mellin_complex_integral_Ici _ _ hs1p] at h
  simp only [Complex.ofReal_zero, mul_zero, Complex.exp_zero] at h
  rw [(regularizedZeta_eventuallyEq s hs1).eq_of_nhds, h]
  field_simp [sub_ne_zero.mpr hs1]
  ring

/-- The Euler summation formula continues to the entire positive half-plane. -/
theorem regularizedZeta_eq_fract_mellin (s : ℂ) (hs : 0 < s.re) :
    regularizedZeta s = s - s * (s - 1) * complexMellinOn Int.fract (Ici 0) s := by
  have ha : AnalyticOnNhd ℂ (complexMellinOn Int.fract (Ici 0)) {z : ℂ | 0 < z.re} := by
    intro z hz
    change 0 < z.re at hz
    let v := z.re / 2
    have hv : 0 < v := by dsimp [v]; linarith
    have hi := (complexMellinOn_integrable_iff Int.fract (Ici 0) (v : ℂ) measurable_fract).mp
      (fract_mellin_integrable (v : ℂ) (by simpa))
    rw [Complex.ofReal_re] at hi
    exact complexMellinOn_tail_analyticOnNhd Int.fract 0 v le_rfl measurable_fract hi z
      (by dsimp [v]; linarith)
  have hEq : EqOn regularizedZeta
      (fun z => z - z * (z - 1) * complexMellinOn Int.fract (Ici 0) z) {z : ℂ | 0 < z.re} := by
    apply AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (𝕜 := ℂ) (z₀ := (2 : ℂ))
    · exact fun z _ => regularizedZeta_analyticAt z
    · intro z hz
      exact analyticAt_id.sub ((analyticAt_id.mul (analyticAt_id.sub analyticAt_const)).mul (ha z hz))
    · exact (convex_halfSpace_re_gt 0).isPreconnected
    · norm_num
    · have hopen : {z : ℂ | 1 < z.re} ∈ 𝓝 (2 : ℂ) :=
        (isOpen_lt continuous_const Complex.continuous_re).mem_nhds (by norm_num)
      filter_upwards [hopen] with z hz
      exact regularizedZeta_eq_fract_mellin_of_one_lt_re z hz
  exact hEq hs

/-- An explicit growth bound without RH, valid even at the removed pole. -/
theorem norm_regularizedZeta_le (s : ℂ) (hs : 0 < s.re) :
    ‖regularizedZeta s‖ ≤ ‖s‖ + ‖s‖ * ‖s - 1‖ / s.re := by
  rw [regularizedZeta_eq_fract_mellin s hs]
  refine (norm_sub_le _ _).trans ?_
  rw [norm_mul, norm_mul, div_eq_mul_one_div]
  exact add_le_add_left (mul_le_mul_of_nonneg_left (norm_fract_mellin_le s hs) (by positivity)) _

/-- The regularized zeta grows at most quadratically on Re s ≥ 1/2. -/
theorem norm_regularizedZeta_le_quadratic (s : ℂ) (hs : 1 / 2 ≤ s.re) :
    ‖regularizedZeta s‖ ≤ 3 * (1 + ‖s‖) ^ 2 := by
  have hp : 0 < s.re := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hs
  refine (norm_regularizedZeta_le s hp).trans ?_
  have hn := norm_sub_le s (1 : ℂ)
  rw [norm_one] at hn
  have hd : ‖s‖ * ‖s - 1‖ / s.re ≤ 2 * ‖s‖ * (‖s‖ + 1) := by
    calc
      _ ≤ ‖s‖ * ‖s - 1‖ / (1 / 2) :=
        div_le_div_of_nonneg_left (by positivity) (by norm_num) hs
      _ = 2 * ‖s‖ * ‖s - 1‖ := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hn (by positivity)
  nlinarith [norm_nonneg s, sq_nonneg ‖s‖]

/-- A uniform logarithmic derivative estimate displaying the dependence
on the distance of the left edge from the zero cutoff and the pole. -/
theorem norm_logDeriv_riemannZeta_uniform_of_zero_free (θ : ℝ) (hθ : 1 / 2 ≤ θ)
    (hfree : ∀ z : ℂ, θ < z.re → riemannZeta z ≠ 0) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ a : ℝ, θ < a → a < 1 →
      ∀ z : ℂ, z.re ∈ Icc a 2 → (z.re = a ∨ 1 ≤ |z.im|) →
        ‖deriv riemannZeta z / riemannZeta z‖ ≤
          (B / (a - θ) ^ 2 + (1 - a)⁻¹ + 1) * (1 + Real.log (1 + |z.im|)) := by
  obtain ⟨δ, hδ, hlower⟩ := exists_pos_le_norm_riemannZeta_of_two_le_re
  let δ' := min δ 1
  let A := 75 / δ'
  have hδ' : 0 < δ' := lt_min hδ zero_lt_one
  have hA : 1 ≤ A := (le_div_iff₀ hδ').mpr (by
    simpa only [one_mul] using (min_le_right δ (1 : ℝ)).trans (by norm_num : (1 : ℝ) ≤ 75))
  have hK0 : 0 ≤ Real.log A := Real.log_nonneg hA
  refine ⟨6 * (3 + Real.log A), by positivity, fun a ha ha1 z hz hpole => ?_⟩
  let d := a - θ
  have hd : 0 < d := sub_pos.mpr ha
  have hgap : 0 < 1 - a := sub_pos.mpr ha1
  let t := |z.im|
  let c : ℂ := 2 + (z.im : ℂ) * Complex.I
  let R : ℝ := 2 - θ
  let M := A * (1 + t) ^ 2
  let L := 1 + Real.log (1 + t)
  have ht1 : 1 ≤ 1 + t := le_add_of_nonneg_right (abs_nonneg _)
  have hlogt : 0 ≤ Real.log (1 + t) := Real.log_nonneg ht1
  have hL : 1 ≤ L := le_add_of_nonneg_right hlogt
  have hc : c.re = 2 := by simp [c, Complex.mul_re]
  have hc1 : c ≠ 1 := by
    intro he
    rw [he, Complex.one_re] at hc
    norm_num at hc
  have hU : δ' ≤ ‖regularizedZeta c‖ := by
    rw [(regularizedZeta_eventuallyEq c hc1).eq_of_nhds, norm_mul]
    have hdist : 1 ≤ ‖c - 1‖ := by
      have h := Complex.re_le_norm (c - 1)
      rw [Complex.sub_re, Complex.one_re, hc] at h
      norm_num at h ⊢
      exact h
    have hζ := hlower c hc.ge
    exact (min_le_left δ 1).trans (hζ.trans (le_mul_of_one_le_left (norm_nonneg _) hdist))
  have hdist : dist z c = 2 - z.re := by
    have he : z - c = ((z.re - 2 : ℝ) : ℂ) := by
      apply Complex.ext <;> simp [c, Complex.mul_re, Complex.mul_im]
    rw [dist_eq_norm, he, Complex.norm_real, Real.norm_eq_abs, abs_of_nonpos (sub_nonpos.mpr hz.2)]
    ring
  have hzB : z ∈ Metric.ball c R := by
    rw [Metric.mem_ball, hdist]
    dsimp only [R]
    linarith [hz.1]
  have hRpos : 0 < R := dist_nonneg.trans_lt (Metric.mem_ball.mp hzB)
  have hM (w : ℂ) (hw : w ∈ Metric.ball c R) : ‖regularizedZeta w‖ / ‖regularizedZeta c‖ ≤ M := by
    have hnormc : ‖c‖ ≤ 2 + t := by
      simpa [c, t, norm_mul, Complex.norm_real, Real.norm_eq_abs] using
        norm_add_le (2 : ℂ) ((z.im : ℂ) * Complex.I)
    have hnormw := (norm_le_of_mem_closedBall (Metric.ball_subset_closedBall hw)).trans
      (add_le_add_right hnormc R)
    have hdw : ‖w - c‖ < R := by simpa only [Metric.mem_ball, dist_eq_norm] using hw
    have hRe := neg_abs_le (w.re - c.re)
    have hRe' := Complex.abs_re_le_norm (w - c)
    rw [Complex.sub_re] at hRe'
    have hwright : θ < w.re := by dsimp only [R] at hdw; linarith
    have hwre : 1 / 2 ≤ w.re := hθ.trans hwright.le
    have hpow : (1 + ‖w‖) ^ 2 ≤ (5 * (1 + t)) ^ 2 := by
      have h : 1 + ‖w‖ ≤ 5 * (1 + t) := by
        dsimp only [R] at hnormw
        linarith [abs_nonneg z.im]
      exact pow_le_pow_left₀ (by positivity) h 2
    calc
      _ ≤ 3 * (5 * (1 + t)) ^ 2 / δ' := by
        refine (div_le_div_of_nonneg_right ((norm_regularizedZeta_le_quadratic w hwre).trans
          (mul_le_mul_of_nonneg_left hpow (by norm_num))) ((hδ'.trans_le hU).le)).trans ?_
        exact div_le_div_of_nonneg_left (by positivity) hδ' hU
      _ = M := by dsimp only [M, A]; ring
  have h1 : z ≠ 1 := by
    intro he
    rcases hpole with h | h
    · rw [he, Complex.one_re] at h
      linarith
    · norm_num [he] at h
  have hNoZero (w : ℂ) (hw : w ∈ Metric.ball c R) : regularizedZeta w ≠ 0 := by
    by_cases hw1 : w = 1
    · simp [hw1]
    have hdw : ‖w - c‖ < R := by simpa [Metric.mem_ball, dist_eq_norm] using hw
    have hre := Complex.abs_re_le_norm (w-c)
    rw [Complex.sub_re] at hre
    have hright : θ < w.re := by dsimp only [R] at hdw; linarith [neg_abs_le (w.re-c.re)]
    rw [(regularizedZeta_eventuallyEq w hw1).eq_of_nhds]
    exact mul_ne_zero (sub_ne_zero.mpr hw1) (hfree w hright)
  have hζ := hfree z (ha.trans_le hz.1)
  have h := norm_logDeriv_le_of_ball regularizedZeta c z R M hzB
    (fun w _ => regularizedZeta_analyticAt w) hNoZero hM
  rw [riemannZeta_logDeriv_eq_regularized z h1 hζ]
  have htarget : ‖deriv regularizedZeta z / regularizedZeta z - (z-1)⁻¹‖ ≤
      2 * (1 + Real.log M) * (R + dist z c) / (R - dist z c)^2 + ‖z-1‖⁻¹ := by
    rw [← norm_inv]
    exact (norm_sub_le _ _).trans (add_le_add_right h _)
  have hlog : 1 + Real.log M ≤ (3 + Real.log A) * L := by
    have ht : 0 < 1 + t := by dsimp only [t]; positivity
    dsimp only [M, L]
    rw [Real.log_mul (zero_lt_one.trans_le hA).ne' (pow_ne_zero _ ht.ne'), Real.log_pow]
    norm_num only [Nat.cast_ofNat]
    nlinarith only [hK0, hlogt, mul_nonneg hK0 hlogt]
  have hRdist : R - dist z c ≥ d := by
    rw [hdist]
    dsimp [R, d]
    linarith [hz.1]
  have hRn : R + dist z c ≤ 3 := by
    have hh := Metric.mem_ball.mp hzB
    dsimp only [R] at hh ⊢
    linarith
  have hFrac : 2 * (1 + Real.log M) * (R + dist z c) / (R - dist z c) ^ 2 ≤
      (6 * (3 + Real.log A) / d ^ 2) * L := by
    have hlogs : 0 ≤ 1 + Real.log M := by
      have hm : 1 ≤ M := by
        have ht : 1 ≤ 1 + t := le_add_of_nonneg_right (abs_nonneg _)
        exact (le_mul_of_one_le_right (zero_le_one.trans hA) (one_le_pow₀ ht)).trans' hA
      exact le_trans zero_le_one (le_add_of_nonneg_right (Real.log_nonneg hm))
    have hnum : 2 * (1 + Real.log M) * (R + dist z c) ≤ 6 * (3 + Real.log A) * L := by
      calc
        _ ≤ (2 * ((3 + Real.log A) * L)) * 3 :=
          mul_le_mul (mul_le_mul_of_nonneg_left hlog (by norm_num)) hRn
            (add_nonneg hRpos.le dist_nonneg) (by positivity)
        _ = _ := by ring
    calc
      _ ≤ (6 * (3 + Real.log A) * L) / (R - dist z c) ^ 2 :=
        div_le_div_of_nonneg_right hnum (sq_nonneg _)
      _ ≤ (6 * (3 + Real.log A) * L) / d ^ 2 :=
        div_le_div_of_nonneg_left (by positivity) (by positivity)
          (pow_le_pow_left₀ hd.le hRdist 2)
      _ = _ := by ring
  have hp : ‖z - 1‖⁻¹ ≤ (1 - a)⁻¹ + 1 := by
    rcases hpole with hz' | ht
    · have hn := Complex.abs_re_le_norm (z - 1)
      rw [Complex.sub_re, Complex.one_re, hz', abs_of_neg (sub_neg.mpr ha1)] at hn
      have hle : 1 - a ≤ ‖z - 1‖ := by linarith
      exact (inv_anti₀ hgap hle).trans (le_add_of_nonneg_right zero_le_one)
    · have hn := Complex.abs_im_le_norm (z - 1)
      rw [Complex.sub_im, Complex.one_im, sub_zero] at hn
      exact (inv_le_one_of_one_le₀ (ht.trans hn)).trans
        (le_add_of_nonneg_left (inv_nonneg.mpr hgap.le))
  have hp' := hp.trans (le_mul_of_one_le_right (by positivity : 0 ≤ (1 - a)⁻¹ + 1) hL)
  exact htarget.trans ((add_le_add hFrac hp').trans_eq (by change _ = (6 * (3 + Real.log A) / d ^ 2 + (1 - a)⁻¹ + 1) * L; ring))

theorem norm_logDeriv_riemannZeta_uniform_of_RH (hRH : RiemannHypothesis) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ a : ℝ, 1 / 2 < a → a < 1 →
      ∀ z : ℂ, z.re ∈ Icc a 2 → (z.re = a ∨ 1 ≤ |z.im|) →
        ‖deriv riemannZeta z / riemannZeta z‖ ≤
          (B / (a - 1 / 2) ^ 2 + (1 - a)⁻¹ + 1) * (1 + Real.log (1 + |z.im|)) :=
  norm_logDeriv_riemannZeta_uniform_of_zero_free (1/2) le_rfl (riemannZeta_ne_zero_right_of_riemannHypothesis hRH)

/-- Under RH, the zeta logarithmic derivative grows at most logarithmically
on the fixed right-hand strip away from its pole. -/
theorem norm_logDeriv_riemannZeta_log_growth_of_RH (hRH : RiemannHypothesis)
    (a : ℝ) (ha : 1 / 2 < a) (ha1 : a < 1) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ z : ℂ, z.re ∈ Icc a 2 → (z.re = a ∨ 1 ≤ |z.im|) →
      ‖deriv riemannZeta z / riemannZeta z‖ ≤ K * (1 + Real.log (1 + |z.im|)) := by
  obtain ⟨B, hB, h⟩ := norm_logDeriv_riemannZeta_uniform_of_RH hRH
  have hpole : 0 < 1 - a := sub_pos.mpr ha1
  exact ⟨B / (a - 1 / 2) ^ 2 + (1 - a)⁻¹ + 1, by positivity, h a ha ha1⟩

/-- RH alone gives the Chebyshev bound on half-integer cutoffs for every
fixed exponent strictly between 1/2 and 1. -/
theorem chebyshevPsi_halfInteger_log_sq_bound_of_RH (hRH : RiemannHypothesis)
    (a : ℝ) (ha : 1 / 2 < a) (ha1 : a < 1) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ m : ℕ,
      let x : ℝ := (m : ℝ) + 1 / 2
      1 ≤ Real.log x →
      |chebyshevPsi x - x| ≤ C * x ^ a * (1 + Real.log (2 * x)) ^ 2 := by
  obtain ⟨K, hK, hlog⟩ := norm_logDeriv_riemannZeta_log_growth_of_RH hRH a ha ha1
  exact chebyshevPsi_halfInteger_bound_of_RH_of_logDeriv_log_bound hRH a K ha ha1 hK hlog

/-- Transfer a power and logarithm bound from half-integers to all
large real cutoffs, since the Chebyshev sum depends only on the floor. -/
theorem primeError_isBigO_of_halfInteger (a : ℝ) (ha : 0 ≤ a) (k : ℕ)
    (C : ℝ) (hC : 0 ≤ C)
    (h : ∀ m : ℕ,
      let x : ℝ := (m : ℝ) + 1 / 2
      1 ≤ Real.log x →
      |chebyshevPsi x - x| ≤ C * x ^ a * (1 + Real.log (2 * x)) ^ k) :
    primeError =O[atTop] fun x => x ^ a * Real.log x ^ k := by
  let B := 2 + Real.log 4
  have hB : 0 ≤ B := add_nonneg (by norm_num) (Real.log_nonneg (by norm_num))
  apply IsBigO.of_bound (C * (2 : ℝ) ^ a * B ^ k + 1)
  filter_upwards [eventually_ge_atTop (2 * Real.exp 1)] with x hx
  have hxe := Real.one_le_exp_iff.mpr (by norm_num : (0 : ℝ) ≤ 1)
  have hx1 : 1 ≤ x := by linarith
  have hx0 : 0 < x := zero_lt_one.trans_le hx1
  have hxl : 1 ≤ Real.log x := by
    simpa [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) (show Real.exp 1 ≤ x by linarith)
  let m := ⌊x⌋₊
  let y : ℝ := (m : ℝ) + 1 / 2
  have hm : (m : ℝ) ≤ x := Nat.floor_le hx0.le
  have hm' : x < (m : ℝ) + 1 := Nat.lt_floor_add_one x
  have hy0 : 0 < y := by dsimp only [y]; positivity
  have hy2 : y ≤ 2 * x := by dsimp only [y]; linarith
  have hye : Real.exp 1 ≤ y := by dsimp only [y]; linarith
  have hylog : 1 ≤ Real.log y := by simpa [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) hye
  have hfloor : ⌊y⌋₊ = m := by
    apply (Nat.floor_eq_iff hy0.le).mpr
    dsimp only [y]
    constructor <;> linarith
  have hψ : chebyshevPsi y = chebyshevPsi x := by unfold chebyshevPsi; rw [hfloor]
  have hdist : |y - x| ≤ 1 := abs_le.mpr (by dsimp only [y]; constructor <;> linarith)
  have hya : y ^ a ≤ (2 : ℝ) ^ a * x ^ a := by
    rw [← Real.mul_rpow (by norm_num) hx0.le]
    exact Real.rpow_le_rpow hy0.le hy2 (by linarith)
  have hly : 1 + Real.log (2 * y) ≤ B * Real.log x := by
    have hh := Real.log_le_log (show 0 < 2 * y by positivity) (show 2 * y ≤ 4 * x by linarith)
    rw [Real.log_mul (by norm_num) hx0.ne'] at hh
    have h4 : 0 ≤ Real.log 4 := Real.log_nonneg (by norm_num)
    dsimp only [B]
    nlinarith only [hh, hxl, mul_nonneg h4 (sub_nonneg.mpr hxl)]
  have hly0 : 0 ≤ 1 + Real.log (2 * y) := by
    have hh := Real.log_nonneg (show 1 ≤ 2 * y by linarith)
    linarith
  have hype := h m hylog
  change |chebyshevPsi y - y| ≤ C * y ^ a * (1 + Real.log (2 * y)) ^ k at hype
  have hW : 1 ≤ x ^ a * Real.log x ^ k := by
    have hxa := Real.one_le_rpow hx1 (by linarith : 0 ≤ a)
    have hl := one_le_pow₀ hxl (n := k)
    simpa only [one_mul] using (mul_le_mul hxa hl (by norm_num) (by positivity))
  have hh : |x - chebyshevPsi x| ≤ |chebyshevPsi y - y| + 1 := by
    rw [← hψ, abs_sub_comm x]
    have he : chebyshevPsi y - x = (chebyshevPsi y - y) + (y - x) := by ring
    rw [he]
    exact (abs_add_le _ _).trans (add_le_add_left hdist _)
  change ‖x - chebyshevPsi x‖ ≤ _ * ‖x ^ a * Real.log x ^ k‖
  rw [Real.norm_eq_abs, Real.norm_of_nonneg (zero_le_one.trans hW)]
  calc
    _ ≤ C * y ^ a * (1 + Real.log (2 * y)) ^ k + 1 := hh.trans (add_le_add_right hype _)
    _ ≤ (C * ((2 : ℝ) ^ a * x ^ a)) * (B * Real.log x) ^ k + x ^ a * Real.log x ^ k :=
      add_le_add (mul_le_mul (mul_le_mul_of_nonneg_left hya hC)
        (pow_le_pow_left₀ hly0 hly k) (pow_nonneg hly0 _) (by positivity)) hW
    _ = _ := by rw [mul_pow]; ring

/-- Transfer the half-integer estimate to all large real cutoffs, using
the fact that the Chebyshev sum depends only on the natural floor. -/
theorem primeError_isBigO_power_log_sq_of_RH (hRH : RiemannHypothesis)
    (a : ℝ) (ha : 1 / 2 < a) (ha1 : a < 1) :
    primeError =O[atTop] fun x => x ^ a * Real.log x ^ 2 := by
  obtain ⟨C, hC, h⟩ := chebyshevPsi_halfInteger_log_sq_bound_of_RH hRH a ha ha1
  exact primeError_isBigO_of_halfInteger a (by linarith) 2 C hC h

/-- A zero-free half-plane gives Chebyshev's remainder bound at every larger exponent. -/
theorem primeError_isBigO_of_zero_free (θ η : ℝ) (hθ : 1/2 ≤ θ)
    (hθ1 : θ < 1) (hθη : θ < η)
    (hfree : ∀ z : ℂ, θ < z.re → riemannZeta z ≠ 0) :
    primeError =O[atTop] (fun x => x ^ η) := by
  let a := (θ + min η 1) / 2
  have hm : θ < min η 1 := lt_min hθη hθ1
  have ha : θ < a := by dsimp only [a]; linarith
  have haη : a < η := by dsimp only [a]; linarith [min_le_left η 1]
  have ha1 : a < 1 := by dsimp only [a]; linarith [min_le_right η 1]
  obtain ⟨B, hB, hL⟩ := norm_logDeriv_riemannZeta_uniform_of_zero_free θ hθ hfree
  let K := B / (a-θ)^2 + (1-a)⁻¹ + 1
  have hK : 0 ≤ K := add_nonneg
    (add_nonneg (div_nonneg hB (sq_nonneg _)) (inv_nonneg.mpr (sub_nonneg.mpr ha1.le))) zero_le_one
  obtain ⟨C, hC, hP⟩ := chebyshevPsi_halfInteger_uniform_log_sq_of_zero_free θ hθ hfree
  have hco : 0 ≤ (C + 8 * K + 4 * Real.exp 1 * K) / (2 * Real.pi) := by positivity
  have hBig := primeError_isBigO_of_halfInteger a (by linarith) 2 _ hco
    (hP a K ha ha1 hK (hL a ha ha1))
  let ε := (η-a)/2
  have hε : 0 < ε := by dsimp only [ε]; linarith
  have hlog := (isLittleO_log_rpow_atTop hε).isBigO
  have hlog₂ : (fun x : ℝ => Real.log x ^ 2) =O[atTop] fun x => (x ^ ε) * (x ^ ε) := by
    simpa only [pow_two] using hlog.mul hlog
  have hweight : (fun x : ℝ => x ^ a * Real.log x ^ 2) =O[atTop] fun x => x ^ η := by
    refine ((isBigO_refl (fun x : ℝ => x ^ a) atTop).mul hlog₂).congr' EventuallyEq.rfl ?_
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
    rw [← Real.rpow_add hx, ← Real.rpow_add hx]
    congr 1
    dsimp only [ε]
    ring
  exact hBig.trans hweight

#print axioms primeError_isBigO_of_zero_free

/-- RH gives the two-sided Chebyshev error exponent 1/2 + ε for every ε > 0. -/
theorem primeError_isBigO_of_RH (hRH : RiemannHypothesis) (θ : ℝ) (hθ : 1 / 2 < θ) :
    primeError =O[atTop] fun x => x ^ θ :=
  primeError_isBigO_of_zero_free (1/2) θ le_rfl (by norm_num) hθ
    (riemannZeta_ne_zero_right_of_riemannHypothesis hRH)

/-- The one-sided prime-error criterion for q = 1 is equivalent to RH. -/
theorem riemannHypothesis_iff_oneSidedBounds :
    RiemannHypothesis ↔ ∀ θ : ℝ, 1 / 2 < θ → OneSidedBound θ := by
  refine ⟨fun hRH θ hθ => ?_, fun h => riemannHypothesis_of_oneSidedBounds (fun θ hθ _ => h θ hθ)⟩
  obtain ⟨C, hC, hc⟩ := (primeError_isBigO_of_RH hRH θ hθ).exists_pos
  obtain ⟨x₀, hx₀⟩ := eventually_atTop.mp hc.bound
  refine ⟨C, max 1 x₀, hC.le, le_max_left _ _, fun x hx => ?_⟩
  have hx1 := (le_max_left 1 x₀).trans hx
  have hh := hx₀ x ((le_max_right 1 x₀).trans hx)
  rw [Real.norm_of_nonneg (Real.rpow_nonneg (zero_le_one.trans hx1) _)] at hh
  exact (Real.le_norm_self _).trans hh

/-- Moving the contour to 1/2 + 1/(4 log x) gives a square-root error at
half-integers, with four logarithmic factors. -/
theorem chebyshevPsi_halfInteger_sqrt_log_four_of_RH (hRH : RiemannHypothesis) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ m : ℕ,
      let x : ℝ := (m : ℝ) + 1 / 2
      1 ≤ Real.log x →
      |chebyshevPsi x - x| ≤ C * x ^ (1 / 2 : ℝ) * (1 + Real.log (2 * x)) ^ 4 := by
  obtain ⟨B, hB, hderiv⟩ := norm_logDeriv_riemannZeta_uniform_of_RH hRH
  obtain ⟨C, hC, hmain⟩ := chebyshevPsi_halfInteger_uniform_log_sq_of_RH hRH
  let F := 8 + 4 * Real.exp 1
  let K₀ := 16 * B + 5
  let E := Real.exp (1 / 4)
  have hF : 0 ≤ F := by dsimp [F]; positivity
  have hK₀ : 0 ≤ K₀ := by dsimp [K₀]; positivity
  have hE : 0 < E := Real.exp_pos _
  have hπ : 0 < 2 * Real.pi := by positivity
  refine ⟨(C + F * K₀) / (2 * Real.pi) * E, by positivity, fun m => ?_⟩
  let x : ℝ := (m : ℝ) + 1 / 2
  let l := Real.log x
  let L := 1 + Real.log (2 * x)
  let a := 1 / 2 + (4 * l)⁻¹
  change 1 ≤ l → |chebyshevPsi x - x| ≤
    ((C + F * K₀) / (2 * Real.pi) * E) * x ^ (1 / 2 : ℝ) * L ^ 4
  intro hx
  have hl : 0 < l := zero_lt_one.trans_le hx
  have hx0 : 0 < x := by dsimp [x]; positivity
  have hx1 : 1 ≤ x := (Real.log_nonneg_iff hx0).mp hl.le
  have hlogs : l ≤ Real.log (2 * x) := Real.log_le_log hx0 (by linarith)
  have hlL : l ≤ L := hlogs.trans (le_add_of_nonneg_left zero_le_one)
  have hL : 1 ≤ L := hx.trans hlL
  have ha : 1 / 2 < a := lt_add_of_pos_right _ (inv_pos.mpr (by positivity))
  have ha₃ : a ≤ 3 / 4 := by
    have h : (4 * l)⁻¹ ≤ (1 / 4 : ℝ) := by
      rw [one_div]
      exact inv_anti₀ (by norm_num) (by linarith)
    dsimp only [a]
    linarith only [h]
  have ha1 : a < 1 := ha₃.trans_lt (by norm_num)
  have hpow : x ^ a = x ^ (1 / 2 : ℝ) * E := by
    dsimp only [a, E]
    rw [Real.rpow_add hx0, Real.rpow_def_of_pos hx0 ((4 * l)⁻¹)]
    congr 2
    change l * (4 * l)⁻¹ = 1 / 4
    field_simp [hl.ne']
    ring
  let K := B / (a - 1 / 2) ^ 2 + (1 - a)⁻¹ + 1
  have hK : 0 ≤ K := by
    dsimp only [K]
    have h : 0 < 1 - a := sub_pos.mpr ha1
    positivity
  have hKle : K ≤ K₀ * L ^ 2 := by
    have hgap : a - 1 / 2 = (4 * l)⁻¹ := by dsimp [a]; ring
    have he : B / (a - 1 / 2) ^ 2 = 16 * B * l ^ 2 := by
      rw [hgap, inv_pow, div_inv_eq_mul]
      ring
    have hpole : (1 - a)⁻¹ ≤ 4 := by
      have h := inv_anti₀ (by norm_num : (0 : ℝ) < 1 / 4)
        (show 1 / 4 ≤ 1 - a by linarith)
      norm_num at h
      exact h
    have hsq : l ^ 2 ≤ L ^ 2 := pow_le_pow_left₀ hl.le hlL 2
    have hone : 1 ≤ L ^ 2 := one_le_pow₀ hL
    dsimp only [K, K₀]
    rw [he, add_mul, add_assoc]
    apply add_le_add (mul_le_mul_of_nonneg_left hsq (by positivity))
    apply le_trans (show (1 - a)⁻¹ + 1 ≤ 5 by linarith only [hpole])
    exact le_mul_of_one_le_right (by norm_num) hone
  have h := hmain a K ha ha1 hK (hderiv a ha ha1) m hx
  change |chebyshevPsi x - x| ≤
    ((C + 8 * K + 4 * Real.exp 1 * K) / (2 * Real.pi)) * x ^ a * L ^ 2 at h
  have hconst : C + 8 * K + 4 * Real.exp 1 * K ≤ (C + F * K₀) * L ^ 2 := by
    calc
      _ = C + F * K := by dsimp [F]; ring
      _ ≤ C * L ^ 2 + F * (K₀ * L ^ 2) :=
        add_le_add (le_mul_of_one_le_right hC (one_le_pow₀ hL)) (mul_le_mul_of_nonneg_left hKle hF)
      _ = _ := by ring
  refine h.trans ((mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_right hconst hπ.le) (Real.rpow_nonneg hx0.le _)) (sq_nonneg L)).trans_eq ?_)
  rw [hpow]
  ring

/-- Under RH, the Chebyshev error at real cutoffs is O(√x log⁴ x). -/
theorem primeError_isBigO_sqrt_log_four_of_RH (hRH : RiemannHypothesis) :
    primeError =O[atTop] fun x => Real.sqrt x * Real.log x ^ 4 := by
  obtain ⟨C, hC, h⟩ := chebyshevPsi_halfInteger_sqrt_log_four_of_RH hRH
  simpa only [Real.sqrt_eq_rpow] using
    primeError_isBigO_of_halfInteger (1 / 2) (by norm_num) 4 C hC h

#print axioms fract_mellin_integrable
#print axioms norm_fract_mellin_le
#print axioms riemannZeta_eq_mul_mellin_floor
#print axioms regularizedZeta_eq_fract_mellin_of_one_lt_re
#print axioms regularizedZeta_eq_fract_mellin
#print axioms norm_regularizedZeta_le
#print axioms norm_regularizedZeta_le_quadratic
#print axioms norm_logDeriv_riemannZeta_uniform_of_zero_free
#print axioms norm_logDeriv_riemannZeta_uniform_of_RH
#print axioms norm_logDeriv_riemannZeta_log_growth_of_RH
#print axioms chebyshevPsi_halfInteger_log_sq_bound_of_RH
#print axioms primeError_isBigO_of_halfInteger
#print axioms primeError_isBigO_power_log_sq_of_RH
#print axioms primeError_isBigO_of_RH
#print axioms riemannHypothesis_iff_oneSidedBounds
#print axioms chebyshevPsi_halfInteger_sqrt_log_four_of_RH
#print axioms primeError_isBigO_sqrt_log_four_of_RH
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory
open scoped Topology Interval

/-- The signed contribution of a zero in Perron's explicit formula. -/
noncomputable def zetaPerronZeroResidue (x : ℝ) (ρ : ℂ) : ℂ :=
  -(riemannZetaZeroOrder ρ : ℂ) * ((x : ℂ) ^ ρ / ρ)

/-- Multiplying the logarithmic derivative by the Perron kernel
leaves the principal part with the kernel evaluated at the zero. -/
theorem zetaPerronIntegrand_at_zero (x : ℝ) (hx : 0 < x) (ρ : ℂ)
    (hρ : riemannZeta ρ = 0) (hρ0 : ρ ≠ 0) (hρ1 : ρ ≠ 1) :
    ∃ G : ℂ → ℂ, AnalyticAt ℂ G ρ ∧ ∀ᶠ s in 𝓝[≠] ρ,
      zetaPerronIntegrand x s = zetaPerronZeroResidue x ρ / (s - ρ) + G s := by
  obtain ⟨_, H, hH, hlog⟩ := neg_logDeriv_riemannZeta_at_zero ρ hρ hρ1
  let P (s : ℂ) := (x : ℂ) ^ s / s
  have hP : AnalyticAt ℂ P ρ := by
    have he : ∀ s : ℂ, (x : ℂ) ^ s = Complex.exp (Complex.log (x : ℂ) * s) := fun s =>
      Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hx.ne') s
    dsimp only [P]
    simp_rw [he]
    exact ((analyticAt_const.mul analyticAt_id).cexp).div analyticAt_id hρ0
  have hDs : AnalyticAt ℂ (dslope P ρ) ρ := by
    apply Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt
    · filter_upwards [self_mem_nhdsWithin, hP.eventually_analyticAt.filter_mono nhdsWithin_le_nhds] with z hz hzP
      exact (differentiableAt_dslope_of_ne hz).mpr hzP.differentiableAt
    · exact continuousAt_dslope_same.mpr hP.differentiableAt
  let m : ℂ := riemannZetaZeroOrder ρ
  refine ⟨fun s => P s * H s - m * dslope P ρ s, (hP.mul hH).sub (analyticAt_const.mul hDs), ?_⟩
  filter_upwards [hlog, self_mem_nhdsWithin] with s hs hne
  change P s * (-deriv riemannZeta s / riemannZeta s) = (-m * P ρ) / (s - ρ) + _
  rw [hs, dslope_of_ne P hne, slope_def_field]
  field_simp [sub_ne_zero.mpr hne]
  ring

/-- The principal coefficient is the punctured limit of the integrand
multiplied by the distance in the complex variable. -/
theorem zetaPerronIntegrand_residue_tendsto (x : ℝ) (hx : 0 < x) (ρ : ℂ)
    (hρ : riemannZeta ρ = 0) (hρ0 : ρ ≠ 0) (hρ1 : ρ ≠ 1) :
    Tendsto (fun s => (s - ρ) * zetaPerronIntegrand x s) (𝓝[≠] ρ)
      (𝓝 (zetaPerronZeroResidue x ρ)) := by
  obtain ⟨G, hG, h⟩ := zetaPerronIntegrand_at_zero x hx ρ hρ hρ0 hρ1
  have ht : Tendsto (fun s : ℂ => s - ρ) (𝓝[≠] ρ) (𝓝 0) := by
    have hc : Continuous (fun s : ℂ => s - ρ) := by fun_prop
    have h : Tendsto (fun s : ℂ => s - ρ) (𝓝[≠] ρ) (𝓝 (ρ - ρ)) :=
      (hc.continuousAt (x := ρ)).tendsto.mono_left nhdsWithin_le_nhds
    rwa [sub_self] at h
  have htG := ht.mul (hG.continuousAt.continuousWithinAt (s := ({ρ}ᶜ : Set ℂ)))
  have hsum := htG.const_add (zetaPerronZeroResidue x ρ)
  rw [zero_mul, add_zero] at hsum
  apply hsum.congr'
  filter_upwards [h, self_mem_nhdsWithin] with s hs hne
  rw [hs]
  field_simp [sub_ne_zero.mpr hne]
  ring

/-- Under RH each strip zero contributes the square-root numerator
times its multiplicity divided by the modulus of the zero. -/
theorem norm_zetaPerronZeroResidue_of_RH (hRH : RiemannHypothesis) (x : ℝ) (hx : 0 < x)
    (ρ : ℂ) (hρ : riemannZeta ρ = 0) (hre : 0 < ρ.re) (hρ1 : ρ ≠ 1) :
    ‖zetaPerronZeroResidue x ρ‖ = Real.sqrt x * (riemannZetaZeroOrder ρ : ℝ) / ‖ρ‖ := by
  have hn : ¬ ∃ n : ℕ, ρ = -2 * (n + 1) := by
    rintro ⟨n, rfl⟩
    norm_num [Complex.mul_re, Complex.add_re] at hre
    linarith [Nat.cast_nonneg (α := ℝ) n]
  have hhalf := hRH ρ hρ hn hρ1
  rw [zetaPerronZeroResidue, norm_mul, norm_neg, Complex.norm_natCast, norm_div,
    Complex.norm_cpow_eq_rpow_re_of_pos hx, hhalf, Real.sqrt_eq_rpow]
  ring

/-- Integrating around a sufficiently small positively oriented circle picks
up exactly the Perron residue of the zero. -/
theorem zetaPerronIntegrand_circleIntegral_at_zero (x : ℝ) (hx : 0 < x) (ρ : ℂ)
    (hρ : riemannZeta ρ = 0) (hρ0 : ρ ≠ 0) (hρ1 : ρ ≠ 1) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ),
      (∮ s in C(ρ, r), zetaPerronIntegrand x s) =
        2 * (Real.pi : ℂ) * Complex.I * zetaPerronZeroResidue x ρ := by
  obtain ⟨G, hG, heq⟩ := zetaPerronIntegrand_at_zero x hx ρ hρ hρ0 hρ1
  let R := zetaPerronZeroResidue x ρ
  let F (s : ℂ) := R + (s - ρ) * G s
  let U : Set ℂ := {s | AnalyticAt ℂ G s ∧
    (s ≠ ρ → zetaPerronIntegrand x s = R / (s - ρ) + G s)}
  have hU : U ∈ 𝓝 ρ := hG.eventually_analyticAt.and (eventually_nhdsWithin_iff.mp heq)
  have hsmall := (eventually_closedBall_subset hU).filter_mono
    (nhdsWithin_le_nhds : 𝓝[>] (0 : ℝ) ≤ 𝓝 0)
  filter_upwards [hsmall, self_mem_nhdsWithin] with r hr hrpos
  have hpos : 0 < r := hrpos
  have hd : DifferentiableOn ℂ F (Metric.closedBall ρ r) := by
    intro s hs
    exact (analyticAt_const.add ((analyticAt_id.sub analyticAt_const).mul (hr hs).1)).differentiableAt
      |>.differentiableWithinAt
  have hC := hd.circleIntegral_sub_inv_smul (Metric.mem_ball_self hpos)
  have hfρ : F ρ = R := by simp [F]
  rw [hfρ, smul_eq_mul] at hC
  apply Eq.trans _ hC
  apply circleIntegral.integral_congr hpos.le
  intro s hs
  have hne : s ≠ ρ := fun he => by
    subst s
    have hd := Metric.mem_sphere.mp hs
    rw [dist_self] at hd
    exact hpos.ne' hd.symm
  change zetaPerronIntegrand x s = (s - ρ)⁻¹ • F s
  rw [(hr (Metric.sphere_subset_closedBall hs)).2 hne, smul_eq_mul]
  dsimp only [F]
  field_simp [sub_ne_zero.mpr hne]
  ring

/-- Zeros of the entire regularized zeta are finite in every compact set. -/
theorem finite_regularizedZeta_zeros_of_isCompact (K : Set ℂ) (hK : IsCompact K) :
    (K ∩ {z | regularizedZeta z = 0}).Finite := by
  let S := K ∩ {z | regularizedZeta z = 0}
  have hcont : Continuous regularizedZeta :=
    continuous_iff_continuousAt.mpr fun z => (regularizedZeta_analyticAt z).continuousAt
  have hS : IsCompact S := hK.inter_right (isClosed_eq hcont continuous_const)
  by_contra hfin
  obtain ⟨z, _, hne⟩ := exists_nhds_ne_inf_principal_neBot hS hfin
  letI := hne
  have hmem : ∀ᶠ w in 𝓝[≠] z ⊓ 𝓟 S, w ∈ S := mem_inf_of_right (mem_principal_self S)
  have hzero : ∀ᶠ w in 𝓝[≠] z ⊓ 𝓟 S, regularizedZeta w = 0 :=
    hmem.mono (fun _ hw => hw.2)
  have hnonzero := (regularizedZeta_eventually_ne_zero z).filter_mono
    (inf_le_left : 𝓝[≠] z ⊓ 𝓟 S ≤ 𝓝[≠] z)
  exact (hzero.and hnonzero).exists.elim fun _ hw => hw.2 hw.1

/-- Zeta zeros away from the pole are finite in any compact region. -/
theorem finite_riemannZeta_zeros_of_isCompact (K : Set ℂ) (hK : IsCompact K) :
    (K ∩ {z | z ≠ 1 ∧ riemannZeta z = 0}).Finite := by
  apply (finite_regularizedZeta_zeros_of_isCompact K hK).subset
  rintro z ⟨hz, h1, hzero⟩
  refine ⟨hz, ?_⟩
  change regularizedZeta z = 0
  rw [(regularizedZeta_eventuallyEq z h1).eq_of_nhds, hzero, mul_zero]

/-- A finite residue sum under RH is bounded by the square root of x
times the sum of the reciprocal moduli, counted with multiplicity. -/
theorem norm_sum_zetaPerronZeroResidue_of_RH (hRH : RiemannHypothesis) (x : ℝ) (hx : 0 < x)
    (S : Finset ℂ) (hS : ∀ ρ ∈ S, riemannZeta ρ = 0 ∧ 0 < ρ.re ∧ ρ ≠ 1) :
    ‖∑ ρ ∈ S, zetaPerronZeroResidue x ρ‖ ≤
      Real.sqrt x * ∑ ρ ∈ S, (riemannZetaZeroOrder ρ : ℝ) / ‖ρ‖ := by
  refine (norm_sum_le _ _).trans ?_
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro ρ hρ
  obtain ⟨hz, hRe, h1⟩ := hS ρ hρ
  rw [norm_zetaPerronZeroResidue_of_RH hRH x hx ρ hz hRe h1, mul_div_assoc]
#print axioms zetaPerronIntegrand_at_zero
#print axioms zetaPerronIntegrand_residue_tendsto
#print axioms norm_zetaPerronZeroResidue_of_RH
#print axioms zetaPerronIntegrand_circleIntegral_at_zero
#print axioms finite_regularizedZeta_zeros_of_isCompact
#print axioms finite_riemannZeta_zeros_of_isCompact
#print axioms norm_sum_zetaPerronZeroResidue_of_RH
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory
open scoped Interval Topology

/-- Adjacent rectangles cancel on the shared horizontal edge. -/
theorem perronRectangleBetween_add (f : ℂ → ℂ) (a b u v w : ℝ)
    (ha : Continuous fun t : ℝ => f ((a : ℂ) + (t : ℂ) * Complex.I))
    (hb : Continuous fun t : ℝ => f ((b : ℂ) + (t : ℂ) * Complex.I)) :
    perronRectangleBetween f a b u v + perronRectangleBetween f a b v w =
      perronRectangleBetween f a b u w := by
  unfold perronRectangleBetween
  rw [← intervalIntegral.integral_add_adjacent_intervals (ha.intervalIntegrable u v)
    (ha.intervalIntegrable v w), ← intervalIntegral.integral_add_adjacent_intervals
    (hb.intervalIntegrable u v) (hb.intervalIntegrable v w)]
  ring

/-- The reciprocal of the difference from any interior complex point
has boundary integral 2π in vertical units. -/
theorem perronRectangle_inv_sub (p : ℂ) (a b T : ℝ)
    (ha : a < p.re) (hb : p.re < b) (hu : -T < p.im) (hv : p.im < T) :
    perronRectangle (fun z => (z - p)⁻¹) a b T = 2 * (Real.pi : ℂ) := by
  let f (z : ℂ) := (z - p)⁻¹
  let d := min (T + p.im) (T - p.im)
  have hd : 0 < d := lt_min (by linarith) (by linarith)
  have hlu : -T ≤ p.im - d := by
    have h := min_le_left (T + p.im) (T - p.im)
    change d ≤ T + p.im at h
    linarith
  have huv : p.im + d ≤ T := by
    have h := min_le_right (T + p.im) (T - p.im)
    change d ≤ T - p.im at h
    linarith
  have hcont (c : ℝ) (hc : c ≠ p.re) :
      Continuous (fun t : ℝ => f ((c : ℂ) + (t : ℂ) * Complex.I)) := by
    apply Continuous.inv₀ (by fun_prop)
    intro t h
    have he := congrArg Complex.re (sub_eq_zero.mp h)
    exact hc (by simpa [Complex.mul_re] using he)
  have ha' := hcont a ha.ne
  have hb' := hcont b hb.ne'
  have hlo : perronRectangleBetween f a b (-T) (p.im - d) = 0 := by
    apply perronRectangleBetween_eq_zero
    intro z hz
    have hn : z ≠ p := by
      intro he
      have h := hz.2
      rw [uIcc_of_le hlu, he] at h
      linarith [h.2]
    exact ((differentiableAt_id.sub_const p).inv (sub_ne_zero.mpr hn)).differentiableWithinAt
  have hhi : perronRectangleBetween f a b (p.im + d) T = 0 := by
    apply perronRectangleBetween_eq_zero
    intro z hz
    have hn : z ≠ p := by
      intro he
      have h := hz.2
      rw [uIcc_of_le huv, he] at h
      linarith [h.1]
    exact ((differentiableAt_id.sub_const p).inv (sub_ne_zero.mpr hn)).differentiableWithinAt
  have htranslate (c t : ℝ) :
      (c : ℂ) + (t : ℂ) * Complex.I - p =
        (c : ℂ) + ((t - p.im : ℝ) : ℂ) * Complex.I - (p.re : ℂ) := by
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im]
  let g (z : ℂ) := (z - (p.re : ℂ))⁻¹
  have hVert (c : ℝ) :
      (∫ t in p.im - d..p.im + d, f ((c : ℂ) + (t : ℂ) * Complex.I)) =
        perronVertical g c d := by
    simp_rw [f, htranslate]
    rw [intervalIntegral.integral_comp_sub_right (fun t : ℝ => g ((c : ℂ) + (t : ℂ) * Complex.I)) p.im, perronVertical]
    rw [show p.im - d - p.im = -d by ring, show p.im + d - p.im = d by ring]
  have hHoriz (k : ℝ) :
      perronHorizontal f a b (p.im + k) = perronHorizontal g a b k := by
    simp_rw [perronHorizontal, f, htranslate, add_sub_cancel_left]
    rfl
  have hMid : perronRectangleBetween f a b (p.im - d) (p.im + d) = 2 * (Real.pi : ℂ) := by
    have hleft := hHoriz (-d)
    rw [← sub_eq_add_neg] at hleft
    rw [perronRectangleBetween, hVert, hVert, hHoriz, hleft]
    exact perronRectangle_inv_sub_real p.re a b d ha hb hd
  have h1 := perronRectangleBetween_add f a b (-T) (p.im - d) (p.im + d) ha' hb'
  have h2 := perronRectangleBetween_add f a b (-T) (p.im + d) T ha' hb'
  rw [hlo, hMid, zero_add] at h1
  rw [← h1, hhi, add_zero] at h2
  exact h2.symm

/-- Subtracting all the principal parts gives one holomorphic remainder.
At each pole the function is assigned its local regular value. -/
theorem exists_analytic_sub_finset_principal_parts (f : ℂ → ℂ) (K : Set ℂ)
    (S : Finset ℂ) (r : ℂ → ℂ)
    (hf : ∀ z ∈ K, z ∉ S → AnalyticAt ℂ f z)
    (hlocal : ∀ p ∈ S, ∃ H : ℂ → ℂ, AnalyticAt ℂ H p ∧
      ∀ᶠ z in 𝓝[≠] p, f z = r p / (z - p) + H z) :
    ∃ g : ℂ → ℂ, (∀ z ∈ K, AnalyticAt ℂ g z) ∧
      ∀ z : ℂ, z ∉ S → f z = g z + ∑ p ∈ S, r p / (z - p) := by
  classical
  choose H hH hEq using hlocal
  let P (A : Finset ℂ) (z : ℂ) := ∑ p ∈ A, r p / (z - p)
  let g (z : ℂ) := if hz : z ∈ S then H z hz z - P (S.erase z) z else f z - P S z
  have hP (A : Finset ℂ) (z : ℂ) (hz : z ∉ A) : AnalyticAt ℂ (P A) z := by
    apply A.analyticAt_sum
    intro p hp
    exact analyticAt_const.div (analyticAt_id.sub analyticAt_const)
      (sub_ne_zero.mpr (fun he => hz (he.symm ▸ hp)))
  have hopen (A : Finset ℂ) (z : ℂ) (hz : z ∉ A) : ∀ᶠ w in 𝓝 z, w ∉ A :=
    A.finite_toSet.isClosed.isOpen_compl.mem_nhds hz
  refine ⟨g, fun z hz => ?_, fun z hz => ?_⟩
  · by_cases hs : z ∈ S
    · have hErase : z ∉ S.erase z := by simp
      apply ((hH z hs).sub (hP (S.erase z) z hErase)).congr
      filter_upwards [hopen (S.erase z) z hErase, eventually_nhdsWithin_iff.mp (hEq z hs)] with w hw h
      by_cases he : w = z
      · subst w
        simp [g, hs]
      have hw' : w ∉ S := fun hmem => hw (Finset.mem_erase.mpr ⟨he, hmem⟩)
      have hsum : P (S.erase z) w + r z / (w - z) = P S w :=
        Finset.sum_erase_add _ _ hs
      change H z hs w - P (S.erase z) w = g w
      dsimp only [g]
      rw [dif_neg hw', h he, ← hsum]
      ring
    · apply ((hf z hz hs).sub (hP S z hs)).congr
      filter_upwards [hopen S z hs] with w hw
      simp [g, hw]
  · simp only [g, dif_neg hz, sub_add_cancel, P]

/-- Summing the principal parts of finitely many interior poles evaluates
the full rectangular contour. -/
theorem perronRectangle_of_finset_poles (f : ℂ → ℂ) (a b T : ℝ)
    (hab : a ≤ b) (hT : 0 < T) (S : Finset ℂ) (r : ℂ → ℂ)
    (hS : ∀ p ∈ S, p.re ∈ Ioo a b ∧ p.im ∈ Ioo (-T) T)
    (hf : ∀ z ∈ Icc a b ×ℂ Icc (-T) T, z ∉ S → AnalyticAt ℂ f z)
    (hlocal : ∀ p ∈ S, ∃ H : ℂ → ℂ, AnalyticAt ℂ H p ∧
      ∀ᶠ z in 𝓝[≠] p, f z = r p / (z - p) + H z) :
    perronRectangle f a b T = 2 * (Real.pi : ℂ) * ∑ p ∈ S, r p := by
  obtain ⟨g, hg, hEq⟩ := exists_analytic_sub_finset_principal_parts f
    (Icc a b ×ℂ Icc (-T) T) S r hf hlocal
  have hTT : -T ≤ T := by linarith
  let P (p z : ℂ) := (z - p)⁻¹
  have hedge (l u : ℝ) (γ : ℝ → ℂ) (hγ : Continuous γ)
      (hrect : ∀ t ∈ [[l,u]], γ t ∈ Icc a b ×ℂ Icc (-T) T)
      (hne : ∀ t ∈ [[l,u]], γ t ∉ S) :
      (∫ t in l..u, f (γ t)) =
        (∫ t in l..u, g (γ t)) + ∑ p ∈ S, r p * ∫ t in l..u, P p (γ t) := by
    have hCg : ContinuousOn (fun t => g (γ t)) [[l,u]] := by
      intro t ht
      exact (hg _ (hrect t ht)).continuousAt.comp_continuousWithinAt hγ.continuousWithinAt
    have hCp (p : ℂ) (hp : p ∈ S) : ContinuousOn (fun t => P p (γ t)) [[l,u]] :=
      (hγ.sub continuous_const).continuousOn.inv₀ (fun t ht =>
        sub_ne_zero.mpr fun he => hne t ht (he.symm ▸ hp))
    have hIp (p : ℂ) (hp : p ∈ S) : IntervalIntegrable
        (fun t => r p * P p (γ t)) volume l u := (hCp p hp).intervalIntegrable.const_mul _
    calc
      _ = ∫ t in l..u, g (γ t) + ∑ p ∈ S, r p * P p (γ t) := by
        apply intervalIntegral.integral_congr
        intro t ht
        simpa only [div_eq_mul_inv, P] using hEq _ (hne t ht)
      _ = _ := by
        have hsumI : IntervalIntegrable (fun t => ∑ p ∈ S, r p * P p (γ t)) volume l u := by
          convert IntervalIntegrable.sum S hIp using 1
          funext t
          simp only [Finset.sum_apply]
        rw [intervalIntegral.integral_add hCg.intervalIntegrable hsumI,
          intervalIntegral.integral_finset_sum hIp]
        simp only [intervalIntegral.integral_const_mul]
  have hV (c : ℝ) (hc : c ∈ Icc a b) (hbdy : c = a ∨ c = b) :
      perronVertical f c T = perronVertical g c T + ∑ p ∈ S, r p * perronVertical (P p) c T := by
    apply hedge (-T) T _ (by fun_prop)
    · intro t ht
      rw [uIcc_of_le hTT] at ht
      exact ⟨by simpa [Complex.mul_re] using hc, by simpa [Complex.mul_im] using ht⟩
    · intro t _ ht
      have h := (hS _ ht).1
      simp [Complex.mul_re] at h
      rcases hbdy with h' | h' <;> rw [h'] at h <;> exact (lt_irrefl _ (by first | exact h.1 | exact h.2))
  have hH (c : ℝ) (hc : c ∈ Icc (-T) T) (hbdy : c = -T ∨ c = T) :
      perronHorizontal f a b c = perronHorizontal g a b c + ∑ p ∈ S, r p * perronHorizontal (P p) a b c := by
    apply hedge a b _ (by fun_prop)
    · intro t ht
      rw [uIcc_of_le hab] at ht
      exact ⟨by simpa [Complex.mul_re] using ht, by simpa [Complex.mul_im] using hc⟩
    · intro t _ ht
      have h := (hS _ ht).2
      simp [Complex.mul_im] at h
      rcases hbdy with h' | h' <;> rw [h'] at h <;> exact (lt_irrefl _ (by first | exact h.1 | exact h.2))
  have hg0 : perronRectangle g a b T = 0 := by
    apply perronRectangleBetween_eq_zero
    rw [uIcc_of_le hab, uIcc_of_le hTT]
    exact fun z hz => (hg z hz).differentiableAt.differentiableWithinAt
  have hsplit : perronRectangle f a b T =
      perronRectangle g a b T + ∑ p ∈ S, r p * perronRectangle (P p) a b T := by
    conv_lhs =>
      unfold perronRectangle
      rw [hV b ⟨hab, le_rfl⟩ (Or.inr rfl), hV a ⟨le_rfl, hab⟩ (Or.inl rfl),
        hH T ⟨hTT, le_rfl⟩ (Or.inr rfl), hH (-T) ⟨le_rfl, hTT⟩ (Or.inl rfl)]
    have hcomm (V U : ℂ → ℂ) :
        (∑ p ∈ S, r p * (Complex.I * (V p - U p))) =
          Complex.I * ((∑ p ∈ S, r p * V p) - ∑ p ∈ S, r p * U p) := by
      rw [mul_sub, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl (fun p _ => by ring)
    simp only [perronRectangle]
    simp_rw [mul_add, mul_sub (r _), Finset.sum_add_distrib, Finset.sum_sub_distrib, hcomm]
    ring
  rw [hsplit, hg0, zero_add, Finset.mul_sum]
  refine Finset.sum_congr rfl fun p hp => ?_
  obtain ⟨hpR, hpI⟩ := hS p hp
  rw [perronRectangle_inv_sub p a b T hpR.1 hpR.2 hpI.1 hpI.2, mul_comm]

/-- A finite rectangular Perron shift across the pole and all the enclosed
zeta zeros. The boundary must avoid the zeros. -/
theorem vonMangoldtPerronIntegral_shift_across_zeros (x a b T : ℝ)
    (hx : 0 < x) (ha0 : 0 < a) (ha1 : a < 1) (hb : 1 < b) (hT : 0 < T)
    (hBoundary : ∀ z ∈ Icc a b ×ℂ Icc (-T) T, z ≠ 1 → riemannZeta z = 0 →
      z.re ∈ Ioo a b ∧ z.im ∈ Ioo (-T) T) :
    ∃ Z : Finset ℂ,
      (∀ z : ℂ, z ∈ Z ↔ z ∈ Icc a b ×ℂ Icc (-T) T ∧ z ≠ 1 ∧ riemannZeta z = 0) ∧
      vonMangoldtPerronIntegral x b T - vonMangoldtPerronIntegral x a T +
        Complex.I * (perronHorizontal (zetaPerronIntegrand x) a b T -
          perronHorizontal (zetaPerronIntegrand x) a b (-T)) =
          2 * (Real.pi : ℂ) * ((x : ℂ) + ∑ z ∈ Z, zetaPerronZeroResidue x z) := by
  classical
  let K : Set ℂ := Icc a b ×ℂ Icc (-T) T
  have hK : IsCompact K := isCompact_Icc.reProdIm isCompact_Icc
  let hFinite := finite_riemannZeta_zeros_of_isCompact K hK
  let Z := hFinite.toFinset
  have hZ (z : ℂ) : z ∈ Z ↔ z ∈ K ∧ z ≠ 1 ∧ riemannZeta z = 0 := hFinite.mem_toFinset
  have h1Z : (1 : ℂ) ∉ Z := fun hp => (hZ 1 |>.mp hp).2.1 rfl
  let S : Finset ℂ := insert 1 Z
  let r (p : ℂ) := if p = 1 then (x : ℂ) else zetaPerronZeroResidue x p
  have h0 (z : ℂ) (hz : z ∈ K) : z ≠ 0 := Complex.ne_zero_of_re_pos (ha0.trans_le hz.1.1)
  have hS (p : ℂ) (hp : p ∈ S) : p.re ∈ Ioo a b ∧ p.im ∈ Ioo (-T) T := by
    rcases Finset.mem_insert.mp hp with hp | hp
    · subst p
      simpa only [Complex.one_re, Complex.one_im] using
        (show (1 : ℝ) ∈ Ioo a b ∧ (0 : ℝ) ∈ Ioo (-T) T from
          ⟨⟨ha1, hb⟩, ⟨by linarith, hT⟩⟩)
    · obtain ⟨hk, h1, hz⟩ := (hZ p).mp hp
      exact hBoundary p hk h1 hz
  have hOutside (z : ℂ) (hz : z ∈ K) (hs : z ∉ S) :
      AnalyticAt ℂ (zetaPerronIntegrand x) z := by
    have h1 : z ≠ 1 := fun h => hs (Finset.mem_insert.mpr (Or.inl h))
    have hζ : riemannZeta z ≠ 0 := fun h => hs (Finset.mem_insert.mpr
      (Or.inr ((hZ z).mpr ⟨hz, h1, h⟩)))
    have ha := riemannZeta_analyticAt_of_ne_one h1
    have hE : AnalyticAt ℂ (fun s : ℂ => (x : ℂ) ^ s) z := by
      simp_rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hx.ne')]
      exact (analyticAt_const.mul analyticAt_id).cexp
    exact (hE.div analyticAt_id (h0 z hz)).mul (ha.deriv.neg.div ha hζ)
  have hPole (p : ℂ) (hp : p ∈ S) :
      ∃ H : ℂ → ℂ, AnalyticAt ℂ H p ∧
        ∀ᶠ z in 𝓝[≠] p, zetaPerronIntegrand x z = r p / (z - p) + H z := by
    by_cases he : p = 1
    · subst p
      refine ⟨zetaPerronRegularPart x, zetaPerronRegularPart_analyticAt x 1 one_ne_zero (by simp), ?_⟩
      filter_upwards [self_mem_nhdsWithin, eventually_ne_nhdsWithin (by norm_num : (1 : ℂ) ≠ 0),
        regularizedZeta_eventually_ne_zero (1 : ℂ)] with z hz hne hU
      have hζ : riemannZeta z ≠ 0 := by
        intro hzero
        exact hU (by rw [(regularizedZeta_eventuallyEq z hz).eq_of_nhds, hzero, mul_zero])
      rw [zetaPerronIntegrand_eq_regular_add x hx z hne hz hζ]
      simp only [r, if_pos rfl, div_eq_mul_inv]
      ring
    · have hmem := (Finset.mem_insert.mp hp).resolve_left he
      obtain ⟨hk, h1, hzero⟩ := (hZ p).mp hmem
      simpa only [r, if_neg he] using zetaPerronIntegrand_at_zero x hx p hzero (h0 p hk) h1
  have hresult := perronRectangle_of_finset_poles (zetaPerronIntegrand x) a b T
    (ha1.trans hb).le hT S r hS hOutside hPole
  have hsum : (∑ p ∈ S, r p) = (x : ℂ) + ∑ p ∈ Z, zetaPerronZeroResidue x p := by
    rw [show S = insert 1 Z by rfl, Finset.sum_insert h1Z]
    simp only [r, if_pos rfl]
    congr 1
    exact Finset.sum_congr rfl (fun p hp => if_neg (fun (he : p = 1) => h1Z (he ▸ hp)))
  rw [hsum] at hresult
  exact ⟨Z, hZ, hresult⟩

/-- Under RH, a line in (0, 1/2) encloses all critical-line zeros
of modulus of imaginary part less than the chosen height. -/
theorem vonMangoldtPerronIntegral_shift_across_critical_zeros_of_RH
    (hRH : RiemannHypothesis) (x a b T : ℝ) (hx : 0 < x)
    (ha0 : 0 < a) (ha : a < 1 / 2) (hb : 1 < b) (hT : 0 < T)
    (hHeight : ∀ z : ℂ, z.re = 1 / 2 → riemannZeta z = 0 → |z.im| ≠ T) :
    ∃ Z : Finset ℂ,
      (∀ z : ℂ, z ∈ Z ↔ z.re = 1 / 2 ∧ |z.im| < T ∧ riemannZeta z = 0) ∧
      vonMangoldtPerronIntegral x b T - vonMangoldtPerronIntegral x a T +
        Complex.I * (perronHorizontal (zetaPerronIntegrand x) a b T -
          perronHorizontal (zetaPerronIntegrand x) a b (-T)) =
          2 * (Real.pi : ℂ) * ((x : ℂ) + ∑ z ∈ Z, zetaPerronZeroResidue x z) := by
  have hhalf1 : (1 / 2 : ℝ) < 1 := by norm_num
  have hhalf (z : ℂ) (hz : a ≤ z.re) (h1 : z ≠ 1) (h0 : riemannZeta z = 0) :
      z.re = 1 / 2 := by
    have hn : ¬ ∃ n : ℕ, z = -2 * (n + 1) := by
      rintro ⟨n, rfl⟩
      have hz' := ha0.trans_le hz
      norm_num [Complex.mul_re, Complex.add_re] at hz'
      linarith [Nat.cast_nonneg (α := ℝ) n]
    exact hRH z h0 hn h1
  obtain ⟨Z, hZ, hformula⟩ := vonMangoldtPerronIntegral_shift_across_zeros x a b T hx ha0
    (ha.trans hhalf1) hb hT (fun z hz h1 h0 => by
      have hr := hhalf z hz.1.1 h1 h0
      have him : |z.im| < T := (abs_le.mpr hz.2).lt_of_ne (hHeight z hr h0)
      exact ⟨by rw [hr]; exact ⟨ha, hhalf1.trans hb⟩, abs_lt.mp him⟩)
  refine ⟨Z, fun z => ?_, hformula⟩
  rw [hZ]
  constructor
  · rintro ⟨hz, h1, h0⟩
    have hr := hhalf z hz.1.1 h1 h0
    exact ⟨hr, (abs_le.mpr hz.2).lt_of_ne (hHeight z hr h0), h0⟩
  · rintro ⟨hr, hi, h0⟩
    have hre : z.re ∈ Icc a b := by rw [hr]; exact ⟨ha.le, (hhalf1.trans hb).le⟩
    exact ⟨⟨hre, abs_le.mp hi.le⟩, fun he => by rw [he, Complex.one_re] at hr; norm_num at hr, h0⟩

#print axioms perronRectangleBetween_add
#print axioms perronRectangle_inv_sub
#print axioms exists_analytic_sub_finset_principal_parts
#print axioms perronRectangle_of_finset_poles
#print axioms vonMangoldtPerronIntegral_shift_across_zeros
#print axioms vonMangoldtPerronIntegral_shift_across_critical_zeros_of_RH
end RiemannResearch

namespace RiemannResearch
open Filter Set
open scoped Topology

/-- The summand of the v22 relative radial energy, extended by zero to composite indices. -/
noncomputable def primeRadialEnergyTerm (a : ℝ) (n : ℕ) : ℝ :=
  if n.Prime then 4 * (1 / (n : ℝ)) * (Real.sinh (a * Real.log n)) ^ 2 else 0

/-- The inclusive cutoff from v22, using the existing finite energy. -/
theorem primeRadialEnergy_sum_eq (N : ℕ) (a : ℝ) :
    (∑ n ∈ Finset.range (N + 1), primeRadialEnergyTerm a n) =
      radialEnergy (fun n => if n.Prime then 1 / (n : ℝ) else 0) (fun n => Real.log n) (N + 1) a := by
  rw [radialEnergy, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro n _
  by_cases hp : n.Prime <;> simp [primeRadialEnergyTerm, hp, mul_assoc]

/-- Reflection of the radial parameter preserves the auxiliary energy. -/
theorem primeRadialEnergyTerm_neg (a : ℝ) (n : ℕ) :
    primeRadialEnergyTerm (-a) n = primeRadialEnergyTerm a n := by
  simp [primeRadialEnergyTerm, Real.sinh_neg]

/-- The v22 prime energy has finite total mass exactly at zero offset. -/
theorem summable_primeRadialEnergyTerm_iff (a : ℝ) :
    Summable (primeRadialEnergyTerm a) ↔ a = 0 := by
  classical
  refine ⟨?_, fun h => ?_⟩
  swap
  · subst a
    have he : primeRadialEnergyTerm 0 = fun _ : ℕ => (0 : ℝ) := by
      funext n
      simp [primeRadialEnergyTerm]
    rw [he]
    exact summable_zero
  intro hs
  by_contra ha
  let c := 4 * (Real.sinh (|a| * Real.log 2)) ^ 2
  have hc : 0 < c := by
    have ht : 0 < |a| * Real.log 2 := mul_pos (abs_pos.mpr ha) (Real.log_pos (by norm_num))
    dsimp [c]
    have hsinh := Real.sinh_pos_iff.mpr ht
    positivity
  have haAbs (n : ℕ) : primeRadialEnergyTerm |a| n = primeRadialEnergyTerm a n := by
    rcases le_total 0 a with h | h
    · rw [abs_of_nonneg h]
    · rw [abs_of_nonpos h, primeRadialEnergyTerm_neg]
  apply not_summable_one_div_on_primes
  apply (hs.div_const c).of_nonneg_of_le
  · intro n
    by_cases hp : n.Prime <;> simp [Set.indicator, hp]
  · intro n
    rw [← haAbs]
    by_cases hp : n.Prime
    · have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hp.two_le
      have hlog := Real.log_le_log (by norm_num : (0 : ℝ) < 2) h2
      have hh := Real.sinh_le_sinh.mpr (mul_le_mul_of_nonneg_left hlog (abs_nonneg a))
      have hh0 : 0 ≤ Real.sinh (|a| * Real.log 2) :=
        Real.sinh_nonneg_iff.mpr (mul_nonneg (abs_nonneg _) (Real.log_nonneg (by norm_num)))
      simp only [Set.indicator_of_mem (show n ∈ {p : ℕ | p.Prime} from hp),
        primeRadialEnergyTerm, if_pos hp]
      apply (le_div_iff₀ hc).mpr
      dsimp [c]
      have hpow := pow_le_pow_left₀ hh0 hh 2
      calc
        _ = (4 * (1 / (n : ℝ))) * (Real.sinh (|a| * Real.log 2)) ^ 2 := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left hpow (by positivity)
    · simp [primeRadialEnergyTerm, Set.indicator, hp]

/-- Away from the symmetry center the prime-cutoff energies tend to infinity. -/
theorem primeRadialEnergy_sum_tendsto_atTop (a : ℝ) (ha : a ≠ 0) :
    Tendsto (fun N : ℕ => ∑ n ∈ Finset.range (N + 1), primeRadialEnergyTerm a n) atTop atTop := by
  have hn (n : ℕ) : 0 ≤ primeRadialEnergyTerm a n := by
    unfold primeRadialEnergyTerm
    split_ifs <;> positivity
  have h := (not_summable_iff_tendsto_nat_atTop_of_nonneg hn).mp
    (fun h => ha ((summable_primeRadialEnergyTerm_iff a).mp h))
  exact h.comp (tendsto_atTop_mono (fun n : ℕ => Nat.le_succ n) tendsto_id)

/-- Assigning finite v22 radial energy to every nontrivial zeta zero
is equivalent to the target, so it cannot serve as an independent premise. -/
theorem riemannHypothesis_iff_finite_primeRadialEnergy_at_zeros :
    RiemannHypothesis ↔ ∀ ρ : ℂ, riemannZeta ρ = 0 →
      (¬ ∃ n : ℕ, ρ = -2 * (n + 1)) → ρ ≠ 1 →
      Summable (primeRadialEnergyTerm (ρ.re - 1 / 2)) := by
  constructor
  · intro h ρ hρ ht h1
    exact (summable_primeRadialEnergyTerm_iff _).mpr (sub_eq_zero.mpr (h ρ hρ ht h1))
  · intro h ρ hρ ht h1
    exact sub_eq_zero.mp ((summable_primeRadialEnergyTerm_iff _).mp (h ρ hρ ht h1))

/-- The reflection-symmetric pair has strictly larger total positive
energy away from its initial time whenever the radial offset is nonzero. -/
theorem reflected_pair_energy_gt_initial (a u : ℝ) (ha : a ≠ 0) (hu : u ≠ 0) :
    2 < Real.exp (2 * a * u) + Real.exp (-(2 * a * u)) := by
  have ht : 2 * a * u ≠ 0 := mul_ne_zero (mul_ne_zero (by norm_num) ha) hu
  have h : Real.exp (2 * a * u) ≠ 1 := fun he => ht (Real.exp_injective (he.trans Real.exp_zero.symm))
  have hp := Real.exp_pos (2 * a * u)
  have hs := sq_pos_of_ne_zero (sub_ne_zero.mpr h)
  rw [Real.exp_neg]
  have hdiv : 0 < (Real.exp (2 * a * u) - 1) ^ 2 / Real.exp (2 * a * u) := div_pos hs hp
  have he : (Real.exp (2 * a * u) - 1) ^ 2 / Real.exp (2 * a * u) =
      Real.exp (2 * a * u) + (Real.exp (2 * a * u))⁻¹ - 2 := by
    field_simp [hp.ne']
    ring
  rw [he] at hdiv
  linarith


/-- The round-40 contour residue, in the paper's normalized log coordinates. -/
theorem norm_normalizedPerronZeroResidue (u : ℝ) (ρ : ℂ) :
    ‖(Real.exp (-u / 2) : ℂ) * zetaPerronZeroResidue (Real.exp u) ρ‖ =
      ((riemannZetaZeroOrder ρ : ℝ) / ‖ρ‖) * Real.exp ((ρ.re - 1 / 2) * u) := by
  rw [zetaPerronZeroResidue, norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le,
    norm_mul, norm_neg, Complex.norm_natCast, norm_div,
    Complex.norm_cpow_eq_rpow_re_of_pos (Real.exp_pos _), Real.rpow_def_of_pos (Real.exp_pos _),
    Real.log_exp]
  rw [show (ρ.re - 1 / 2) * u = -u / 2 + u * ρ.re by ring, Real.exp_add]
  ring


/-- A hypothetical right-of-critical zeta zero forces growth of its
individual normalized Perron residue, before summing with other modes. -/
theorem norm_normalizedPerronZeroResidue_tendsto_atTop (ρ : ℂ)
    (hzero : riemannZeta ρ = 0) (h1 : ρ ≠ 1) (hρ : 1 / 2 < ρ.re) :
    Tendsto (fun u : ℝ =>
      ‖(Real.exp (-u / 2) : ℂ) * zetaPerronZeroResidue (Real.exp u) ρ‖) atTop atTop := by
  have hm := (neg_logDeriv_riemannZeta_at_zero ρ hzero h1).1
  have hρ0 := Complex.ne_zero_of_re_pos ((by norm_num : (0 : ℝ) < 1 / 2).trans hρ)
  have hc : 0 < ((riemannZetaZeroOrder ρ : ℝ) / ‖ρ‖) :=
    div_pos (Nat.cast_pos.mpr hm) (norm_pos_iff.mpr hρ0)
  simp_rw [norm_normalizedPerronZeroResidue]
  exact (Real.tendsto_exp_atTop.comp
    (tendsto_id.const_mul_atTop (sub_pos.mpr hρ))).const_mul_atTop hc

#print axioms primeRadialEnergy_sum_eq
#print axioms primeRadialEnergyTerm_neg
#print axioms summable_primeRadialEnergyTerm_iff
#print axioms primeRadialEnergy_sum_tendsto_atTop
#print axioms riemannHypothesis_iff_finite_primeRadialEnergy_at_zeros
#print axioms reflected_pair_energy_gt_initial
#print axioms norm_normalizedPerronZeroResidue
#print axioms norm_normalizedPerronZeroResidue_tendsto_atTop
end RiemannResearch

namespace RiemannResearch
open Filter Set MeasureTheory Asymptotics
open scoped Topology

/-- The actual normalized Chebyshev fluctuation of v22 §25. -/
noncomputable def chebyshevWave (u : ℝ) : ℝ :=
  Real.exp (-u / 2) * (chebyshevPsi (Real.exp u) - Real.exp u)

theorem measurable_primeError : Measurable primeError := by
  have hψ : Measurable chebyshevPsi :=
    (measurable_of_countable (f := fun n : ℕ =>
      ∑ k ∈ Finset.range (n + 1), ArithmeticFunction.vonMangoldt k)).comp measurable_id.nat_floor
  exact measurable_id.sub hψ

theorem measurable_chebyshevWave : Measurable chebyshevWave := by
  have h := measurable_primeError.comp Real.continuous_exp.measurable
  have he : chebyshevWave = fun u => Real.exp (-u / 2) * (-primeError (Real.exp u)) := by
    funext u
    simp [chebyshevWave, primeError]
  rw [he]
  exact (by fun_prop : Measurable (fun u : ℝ => Real.exp (-u / 2))).mul h.neg

/-- Energy on compact nonnegative log intervals is an actual Bochner integral. -/
theorem integrableOn_chebyshevWave_sq_Icc (a L : ℝ) (ha : 0 ≤ a) :
    IntegrableOn (fun u => chebyshevWave u ^ 2) (Icc a L) := by
  have hconst : IntegrableOn (fun _ : ℝ => (Real.exp L * (1 + |L|)) ^ 2) (Icc a L) := by
    exact integrableOn_const.mpr (Or.inr measure_Icc_lt_top)
  apply Integrable.mono' hconst ((measurable_chebyshevWave.pow_const 2).aestronglyMeasurable)
  filter_upwards [ae_restrict_mem measurableSet_Icc] with u hu
  have hu0 : 0 ≤ u := ha.trans hu.1
  have he : 1 ≤ Real.exp u := Real.one_le_exp_iff.mpr hu0
  obtain ⟨hψ0, hψ⟩ := chebyshevPsi_bounds (Real.exp u) he
  rw [Real.log_exp] at hψ
  have hsub : |chebyshevPsi (Real.exp u) - Real.exp u| ≤ Real.exp u * (1 + u) := by
    refine (abs_sub _ _).trans ?_
    rw [abs_of_nonneg hψ0, abs_of_pos (Real.exp_pos _)]
    linarith
  have hnorm : |chebyshevWave u| ≤ Real.exp L * (1 + |L|) := by
    rw [chebyshevWave, abs_mul, abs_of_pos (Real.exp_pos _)]
    calc
      _ ≤ |chebyshevPsi (Real.exp u) - Real.exp u| :=
        mul_le_of_le_one_left (abs_nonneg _) (Real.exp_le_one_iff.mpr (by linarith))
      _ ≤ Real.exp u * (1 + u) := hsub
      _ ≤ _ := mul_le_mul (Real.exp_le_exp.mpr hu.2) (add_le_add_left
        (hu.2.trans (le_abs_self _)) _) (by linarith) (Real.exp_pos _).le
  rw [Real.norm_of_nonneg (sq_nonneg _), ← sq_abs (chebyshevWave u)]
  exact pow_le_pow_left₀ (abs_nonneg _) hnorm 2

/-- Polynomial cumulative mass on a ray gives finite exponentially
damped mass. Each unit interval is bounded by the cumulative mass at
its right endpoint. -/
theorem integrableOn_mul_exp_of_cumulative_isBigO (f : ℝ → ℝ) (a : ℝ)
    (hn : ∀ u, 0 ≤ f u) (hf : Measurable f)
    (hloc : ∀ L, IntegrableOn f (Icc a L))
    (k : ℕ) (h : (fun L => ∫ u in Icc a L, f u) =O[atTop] fun L => L ^ k)
    (δ : ℝ) (hδ : 0 < δ) :
    IntegrableOn (fun u => f u * Real.exp (-δ * u)) (Ici a) := by
  obtain ⟨C, hC, hO⟩ := h.exists_pos
  obtain ⟨b₀, hb₀⟩ := eventually_atTop.mp hO.bound
  let b := max (max a 0) b₀
  have hab : a ≤ b := (le_max_left _ _).trans (le_max_left _ _)
  have hb : 0 ≤ b := (le_max_right _ _).trans (le_max_left _ _)
  have hb₁ : b₀ ≤ b := le_max_right _ _
  let F (u : ℝ) := f u * Real.exp (-δ * u)
  have hF : Measurable F := hf.mul (by fun_prop)
  have hint (l L : ℝ) (hl : a ≤ l) : IntegrableOn F (Icc l L) := by
    have hg := (hloc L).mono_set (Icc_subset_Icc_left hl)
    apply Integrable.mono' (hg.mul_const (Real.exp (-δ * l))) hF.aestronglyMeasurable
    filter_upwards [ae_restrict_mem measurableSet_Icc] with u hu
    rw [show F u = f u * Real.exp (-δ * u) by rfl,
      Real.norm_of_nonneg (mul_nonneg (hn u) (Real.exp_nonneg _))]
    exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by
      exact mul_le_mul_of_nonpos_left hu.1 (neg_nonpos.mpr hδ.le))) (hn u)
  let J (n : ℕ) := Icc (b + (n : ℝ)) (b + (n : ℝ) + 1)
  have hcover : (⋃ n, J n) = Ici b := by
    ext u
    simp only [mem_iUnion, mem_Ici]
    constructor
    · rintro ⟨n, hu⟩
      exact (le_add_of_nonneg_right (Nat.cast_nonneg n)).trans hu.1
    · intro hu
      refine ⟨⌊u - b⌋₊, ?_⟩
      exact ⟨by linarith [Nat.floor_le (sub_nonneg.mpr hu)],
        by linarith [Nat.lt_floor_add_one (u - b)]⟩
  have hJi (n : ℕ) : IntegrableOn F (J n) :=
    hint _ _ (hab.trans (le_add_of_nonneg_right (Nat.cast_nonneg n)))
  have hsum : Summable (fun n : ℕ => ∫ u in J n, ‖F u‖) := by
    have hs := (Real.summable_pow_mul_exp_neg_nat_mul k hδ).mul_left (C * (b + 2) ^ k)
    apply Summable.of_norm_bounded_eventually_nat _ hs
    filter_upwards [eventually_ge_atTop (1 : ℕ)] with n hn'
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn'
    have hJn : J n ⊆ Icc a (b + (n : ℝ) + 1) :=
      Icc_subset_Icc_left (hab.trans (le_add_of_nonneg_right (Nat.cast_nonneg n)))
    have hL : b₀ ≤ b + (n : ℝ) + 1 := by linarith
    have hL0 : 0 ≤ b + (n : ℝ) + 1 := by linarith
    have hmass := hb₀ _ hL
    rw [Real.norm_of_nonneg (pow_nonneg hL0 _)] at hmass
    have hmass' : ∫ u in Icc a (b + (n : ℝ) + 1), f u ≤ C * (b + (n : ℝ) + 1) ^ k :=
      (Real.le_norm_self _).trans hmass
    have hg := (hloc (b + (n : ℝ) + 1)).mono_set hJn
    have hpow : (b + (n : ℝ) + 1) ^ k ≤ (b + 2) ^ k * (n : ℝ) ^ k := by
      rw [← mul_pow]
      exact pow_le_pow_left₀ hL0 (by nlinarith [mul_nonneg hb (sub_nonneg.mpr hn1)]) _
    rw [Real.norm_of_nonneg (integral_nonneg (fun _ => norm_nonneg _))]
    calc
      _ ≤ ∫ u in J n, Real.exp (-δ * (n : ℝ)) * f u := by
        apply integral_mono_ae (hJi n).norm (hg.const_mul _)
        filter_upwards [ae_restrict_mem measurableSet_Icc] with u hu
        rw [show F u = f u * Real.exp (-δ * u) by rfl,
          Real.norm_of_nonneg (mul_nonneg (hn u) (Real.exp_nonneg _)), mul_comm (f u)]
        apply mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr ?_) (hn u)
        exact mul_le_mul_of_nonpos_left (by linarith [hu.1]) (neg_nonpos.mpr hδ.le)
      _ = Real.exp (-δ * (n : ℝ)) * ∫ u in J n, f u := integral_const_mul _ _
      _ ≤ Real.exp (-δ * (n : ℝ)) * (C * (b + (n : ℝ) + 1) ^ k) :=
        mul_le_mul_of_nonneg_left ((setIntegral_mono_set (hloc _) (Eventually.of_forall hn)
          hJn.eventuallyLE).trans hmass') (Real.exp_nonneg _)
      _ ≤ _ := by
        calc
          _ ≤ Real.exp (-δ * (n : ℝ)) * (C * ((b + 2) ^ k * (n : ℝ) ^ k)) :=
            mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hpow hC.le) (Real.exp_nonneg _)
          _ = _ := by ring
  have ht := integrableOn_iUnion_of_summable_integral_norm hJi hsum
  rw [hcover] at ht
  rw [← Icc_union_Ici_eq_Ici hab]
  exact (hint a b le_rfl).union ht

/-- Exponential damping preserves local square integrability. -/
theorem integrableOn_chebyshevWave_damped_sq_Icc (a L δ : ℝ) (ha : 0 ≤ a) (hδ : 0 ≤ δ) :
    IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Icc a L) := by
  apply Integrable.mono' (integrableOn_chebyshevWave_sq_Icc a L ha)
    ((measurable_chebyshevWave.pow_const 2).mul (by fun_prop)).aestronglyMeasurable
  filter_upwards [ae_restrict_mem measurableSet_Icc] with u hu
  have he : Real.exp (-δ * u) ≤ 1 := Real.exp_le_one_iff.mpr
    (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hδ) (ha.trans hu.1))
  rw [Real.norm_of_nonneg (mul_nonneg (sq_nonneg _) (Real.exp_nonneg _))]
  exact mul_le_of_le_one_right (sq_nonneg _) he

/-- The damped square and the damped constant dominate the absolute Mellin integrand. -/
theorem integrableOn_primeError_mellin_of_damped_energy (a δ : ℝ) (ha : 0 ≤ a) (hδ : 0 < δ)
    (h : IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Ici a)) :
    IntegrableOn (fun u => primeError (Real.exp u) * Real.exp (-(1 / 2 + δ) * u)) (Ici 0) := by
  have hExp : IntegrableOn (fun t : ℝ => Real.exp (-δ * t)) (Ici 0) :=
    integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_Ioi (neg_neg_of_pos hδ) 0)
  have hsq : IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Ici 0) := by
    rw [← Icc_union_Ici_eq_Ici ha]
    exact (integrableOn_chebyshevWave_damped_sq_Icc 0 a δ le_rfl hδ.le).union h
  have hweight (u : ℝ) :
      primeError (Real.exp u) * Real.exp (-(1 / 2 + δ) * u) =
        -(chebyshevWave u * Real.exp (-δ * u)) := by
    rw [show -(1 / 2 + δ) * u = -u / 2 + -δ * u by ring, Real.exp_add]
    simp only [chebyshevWave, primeError]
    ring
  simp_rw [hweight]
  apply Integrable.neg
  apply Integrable.mono' (hsq.add hExp)
    ((measurable_chebyshevWave.mul (by fun_prop)).aestronglyMeasurable)
  apply Eventually.of_forall
  intro u
  rw [norm_mul, Real.norm_eq_abs, Real.norm_of_nonneg (Real.exp_nonneg _)]
  have hnorm : |chebyshevWave u| ≤ chebyshevWave u ^ 2 + 1 := by
    nlinarith [sq_nonneg (|chebyshevWave u| - 1), sq_abs (chebyshevWave u)]
  exact (mul_le_mul_of_nonneg_right hnorm (Real.exp_nonneg _)).trans_eq (by
    simp only [Pi.add_apply, add_mul, one_mul])

/-- Finiteness of the damped energy for every positive damping exponent
supplies the existing Mellin continuation criterion. -/
theorem riemannHypothesis_of_chebyshevWave_damped_energy (a : ℝ) (ha : 0 ≤ a)
    (h : ∀ δ : ℝ, 0 < δ →
      IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Ici a)) :
    RiemannHypothesis := by
  apply riemannHypothesis_iff_primeError_mellin_continuation.mpr
  refine ⟨complexMellinOn primeError (Ici 0), ?_, fun _ _ => rfl⟩
  intro z hz
  change (1 / 2 : ℝ) < z.re at hz
  let δ := (z.re - 1 / 2) / 2
  have hδ : 0 < δ := by dsimp [δ]; linarith
  have hM := integrableOn_primeError_mellin_of_damped_energy a δ ha hδ (h δ hδ)
  exact complexMellinOn_tail_analyticOnNhd primeError 0 (1 / 2 + δ)
    le_rfl measurable_primeError hM z (by dsimp [δ]; linarith)

/-- The cumulative-energy criterion from v22 §25 in log coordinates,
valid with any fixed polynomial bound. -/
theorem riemannHypothesis_of_chebyshevWave_cumulative_energy (a : ℝ) (ha : 0 ≤ a) (k : ℕ)
    (h : (fun L => ∫ u in Icc a L, chebyshevWave u ^ 2) =O[atTop] fun L => L ^ k) :
    RiemannHypothesis := by
  apply riemannHypothesis_of_chebyshevWave_damped_energy a ha
  intro δ hδ
  exact integrableOn_mul_exp_of_cumulative_isBigO _ a (fun _ => sq_nonneg _)
    (measurable_chebyshevWave.pow_const 2) (fun L => integrableOn_chebyshevWave_sq_Icc a L ha)
    k h δ hδ

/-- Exact substitution from the energy written with the arithmetic cutoff. -/
theorem chebyshevWave_energy_eq_arithmetic_energy (L : ℝ) :
    (∫ u in Icc (Real.log 2) L, chebyshevWave u ^ 2) =
      ∫ x in Icc (2 : ℝ) (Real.exp L), (chebyshevPsi x - x) ^ 2 / x ^ 2 := by
  have hImage : Real.exp '' Icc (Real.log 2) L = Icc (2 : ℝ) (Real.exp L) := by
    ext x
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨(Real.exp_log (by norm_num : (0 : ℝ) < 2)).symm.le.trans (Real.exp_le_exp.mpr hu.1),
        Real.exp_le_exp.mpr hu.2⟩
    · intro hx
      have hx0 : 0 < x := (by norm_num : (0 : ℝ) < 2).trans_le hx.1
      exact ⟨Real.log x, ⟨Real.log_le_log (by norm_num) hx.1,
        (Real.log_le_log hx0 hx.2).trans_eq (Real.log_exp L)⟩, Real.exp_log hx0⟩
  rw [← hImage, integral_image_eq_integral_abs_deriv_smul measurableSet_Icc
    (fun t _ => (Real.hasDerivAt_exp t).hasDerivWithinAt) Real.exp_injective.injOn]
  apply setIntegral_congr_fun measurableSet_Icc
  intro u _
  simp only [chebyshevWave, abs_of_pos (Real.exp_pos u), smul_eq_mul, mul_pow]
  have he : Real.exp (-u / 2) ^ 2 = (Real.exp u)⁻¹ := by
    rw [pow_two, ← Real.exp_add, show -u / 2 + -u / 2 = -u by ring, Real.exp_neg]
  rw [he]
  field_simp [(Real.exp_pos u).ne']
  ring

/-- The exact original-variable energy bound at any fixed logarithmic power implies RH. -/
theorem riemannHypothesis_of_arithmetic_cumulative_energy (k : ℕ)
    (h : (fun Y => ∫ x in Icc (2 : ℝ) Y, (chebyshevPsi x - x) ^ 2 / x ^ 2)
      =O[atTop] fun Y => Real.log Y ^ k) : RiemannHypothesis := by
  apply riemannHypothesis_of_chebyshevWave_cumulative_energy (Real.log 2)
    (Real.log_nonneg (by norm_num)) k
  simpa only [Function.comp_def, Real.log_exp, chebyshevWave_energy_eq_arithmetic_energy]
    using h.comp_tendsto Real.tendsto_exp_atTop

/-- The energy criterion as stated in v22 §25, with the absolute square. -/
theorem riemannHypothesis_of_arithmetic_linear_log_energy
    (h : (fun Y => ∫ x in Icc (2 : ℝ) Y, |chebyshevPsi x - x| ^ 2 * x⁻¹ ^ 2)
      =O[atTop] Real.log) : RiemannHypothesis := by
  apply riemannHypothesis_of_arithmetic_cumulative_energy 1
  simpa only [pow_one, sq_abs, inv_pow, ← div_eq_mul_inv] using h

/-- The already verified RH error bound also gives integrability after
every positive exponential damping. -/
theorem integrableOn_chebyshevWave_damped_energy_of_RH (hRH : RiemannHypothesis)
    (a δ : ℝ) (ha : 0 ≤ a) (hδ : 0 < δ) :
    IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Ici a) := by
  let θ : ℝ := 1 / 2 + δ / 4
  have hθ : 1 / 2 < θ := by dsimp [θ]; linarith
  obtain ⟨C, hC, hO⟩ := (primeError_isBigO_of_RH hRH θ hθ).exists_pos
  obtain ⟨b₀, hb₀⟩ := eventually_atTop.mp hO.bound
  let b := max a (Real.log (max b₀ 1))
  have hab : a ≤ b := le_max_left _ _
  have hpos : 0 < max b₀ 1 := zero_lt_one.trans_le (le_max_right _ _)
  have htail : IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Ici b) := by
    have hExp : IntegrableOn (fun u : ℝ => Real.exp ((-δ / 2) * u)) (Ici b) :=
      integrableOn_Ici_iff_integrableOn_Ioi.mpr
        (integrableOn_exp_mul_Ioi (by linarith) b)
    apply Integrable.mono' (hExp.const_mul (C ^ 2))
      ((measurable_chebyshevWave.pow_const 2).mul (by fun_prop)).aestronglyMeasurable
    filter_upwards [ae_restrict_mem measurableSet_Ici] with u hu
    have he : b₀ ≤ Real.exp u := (le_max_left _ _).trans
      ((Real.exp_log hpos).symm.le.trans (Real.exp_le_exp.mpr ((le_max_right _ _).trans hu)))
    have hB := hb₀ _ he
    rw [Real.norm_eq_abs, Real.norm_of_nonneg (Real.rpow_nonneg (Real.exp_pos u).le _)] at hB
    have hW : |chebyshevWave u| ≤ C * Real.exp ((δ / 4) * u) := by
      rw [chebyshevWave, abs_mul, abs_of_pos (Real.exp_pos _), abs_sub_comm,
        ← show primeError (Real.exp u) = Real.exp u - chebyshevPsi (Real.exp u) by rfl]
      calc
        _ ≤ Real.exp (-u / 2) * (C * (Real.exp u) ^ θ) :=
          mul_le_mul_of_nonneg_left hB (Real.exp_nonneg _)
        _ = C * (Real.exp (-u / 2) * (Real.exp u) ^ θ) := by ring
        _ = _ := by
          rw [Real.rpow_def_of_pos (Real.exp_pos _), Real.log_exp, ← Real.exp_add]
          congr 2
          dsimp [θ]
          ring
    have hp := pow_le_pow_left₀ (abs_nonneg _) hW 2
    rw [sq_abs, mul_pow, pow_two (Real.exp _), ← Real.exp_add] at hp
    rw [Real.norm_of_nonneg (mul_nonneg (sq_nonneg _) (Real.exp_nonneg _))]
    refine (mul_le_mul_of_nonneg_right hp (Real.exp_nonneg _)).trans_eq ?_
    rw [mul_assoc, ← Real.exp_add]
    congr 2
    ring
  rw [← Icc_union_Ici_eq_Ici hab]
  exact (integrableOn_chebyshevWave_damped_sq_Icc a b δ ha hδ.le).union htail

/-- Damped finiteness at every positive rate is itself equivalent to RH.
The polynomial cumulative bound in §25 is a sufficient condition. -/
theorem riemannHypothesis_iff_chebyshevWave_damped_energy (a : ℝ) (ha : 0 ≤ a) :
    RiemannHypothesis ↔ ∀ δ : ℝ, 0 < δ →
      IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Ici a) := by
  exact ⟨fun h δ hδ => integrableOn_chebyshevWave_damped_energy_of_RH h a δ ha hδ,
    riemannHypothesis_of_chebyshevWave_damped_energy a ha⟩

#print axioms measurable_primeError
#print axioms measurable_chebyshevWave
#print axioms integrableOn_chebyshevWave_sq_Icc
#print axioms integrableOn_mul_exp_of_cumulative_isBigO
#print axioms integrableOn_chebyshevWave_damped_sq_Icc
#print axioms integrableOn_primeError_mellin_of_damped_energy
#print axioms riemannHypothesis_of_chebyshevWave_damped_energy
#print axioms riemannHypothesis_of_chebyshevWave_cumulative_energy
#print axioms chebyshevWave_energy_eq_arithmetic_energy
#print axioms riemannHypothesis_of_arithmetic_cumulative_energy
#print axioms riemannHypothesis_of_arithmetic_linear_log_energy
#print axioms integrableOn_chebyshevWave_damped_energy_of_RH
#print axioms riemannHypothesis_iff_chebyshevWave_damped_energy
end RiemannResearch

namespace RiemannResearch
open Set MeasureTheory

private theorem setIntegral_Icc_threshold {a Y r : ℝ} (f : ℝ → ℝ) :
    (∫ x in Icc a Y, (Ici r).indicator f x) = ∫ x in Icc (max a r) Y, f x := by
  rw [integral_indicator measurableSet_Ici, Measure.restrict_restrict measurableSet_Ici]
  have h : Ici r ∩ Icc a Y = Icc (max a r) Y := by
    ext x
    change (r ≤ x ∧ (a ≤ x ∧ x ≤ Y)) ↔ (max a r ≤ x ∧ x ≤ Y)
    rw [max_le_iff]
    tauto
  rw [h]

private theorem setIntegral_Icc_inv_pow_two {a Y : ℝ} (ha : 0 < a) (hY : a ≤ Y) :
    (∫ x in Icc a Y, (x ^ 2)⁻¹) = a⁻¹ - Y⁻¹ := by
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hY]
  have hzero : (0 : ℝ) ∉ uIcc a Y := by
    rw [uIcc_of_le hY]
    exact fun h => (not_le_of_gt ha) h.1
  have h := integral_zpow (a := a) (b := Y) (n := -2) (Or.inr ⟨by norm_num, hzero⟩)
  norm_num [zpow_neg] at h
  calc
    _ = (Y⁻¹ - a⁻¹) / (-1) := h
    _ = _ := by ring

private theorem chebyshevPsi_eq_threshold_sum {x Y : ℝ} (hx : 0 ≤ x) (h : x ≤ Y) :
    chebyshevPsi x =
      ∑ n ∈ Finset.range (⌊Y⌋₊ + 1),
        if (n : ℝ) ≤ x then ArithmeticFunction.vonMangoldt n else 0 := by
  unfold chebyshevPsi
  have hN : Finset.range (⌊x⌋₊ + 1) ⊆ Finset.range (⌊Y⌋₊ + 1) :=
    Finset.range_mono (Nat.add_le_add_right (Nat.floor_mono h) _)
  calc
    _ = ∑ n ∈ Finset.range (⌊x⌋₊ + 1),
        if (n : ℝ) ≤ x then ArithmeticFunction.vonMangoldt n else 0 := by
      refine Finset.sum_congr rfl fun n hn => ?_
      rw [if_pos ((Nat.le_floor_iff hx).mp (Nat.le_of_lt_succ (Finset.mem_range.mp hn)))]
    _ = _ := Finset.sum_subset hN (fun n _ hn => if_neg fun hnx =>
      hn (Finset.mem_range.mpr (Nat.lt_succ_of_le ((Nat.le_floor_iff hx).mpr hnx))))

/-- Exact finite arithmetic expansion of the v22 §25 energy. The double sum contains
both the diagonal and the cross terms. The single sum is the mixed term with the
continuous main term, whose square contributes the interval length. -/
theorem chebyshevEnergy_arithmetic_expansion (Y : ℝ) (hY : 2 ≤ Y) :
    let S := Finset.range (⌊Y⌋₊ + 1)
    let w := ArithmeticFunction.vonMangoldt
    (∫ x in Icc (2 : ℝ) Y, (chebyshevPsi x - x) ^ 2 / x ^ 2) =
      (∑ m ∈ S, ∑ n ∈ S, w m * w n *
        ((max 2 (max (m : ℝ) (n : ℝ)))⁻¹ - Y⁻¹)) -
      2 * (∑ n ∈ S, w n * Real.log (Y / max 2 (n : ℝ))) + (Y - 2) := by
  let S := Finset.range (⌊Y⌋₊ + 1)
  let w := ArithmeticFunction.vonMangoldt
  let p (m n : ℕ) := (Ici (max (m : ℝ) (n : ℝ))).indicator
    (fun x => (w m * w n) * (x ^ 2)⁻¹)
  let q (n : ℕ) := (Ici (n : ℝ)).indicator (fun x => w n * x⁻¹)
  have hpow : IntegrableOn (fun x : ℝ => (x ^ 2)⁻¹) (Icc 2 Y) := by
    apply ContinuousOn.integrableOn_Icc
    exact (continuous_id.pow 2).continuousOn.inv₀ (fun x hx => pow_ne_zero _ (by
      change x ≠ 0
      have := hx.1
      linarith))
  have hinv : IntegrableOn (fun x : ℝ => x⁻¹) (Icc 2 Y) := by
    apply ContinuousOn.integrableOn_Icc
    exact continuous_id.continuousOn.inv₀ (fun x hx => by change x ≠ 0; have := hx.1; linarith)
  have hp (m n : ℕ) : IntegrableOn (p m n) (Icc 2 Y) :=
    (hpow.const_mul _).indicator measurableSet_Ici
  have hq (n : ℕ) : IntegrableOn (q n) (Icc 2 Y) :=
    (hinv.const_mul _).indicator measurableSet_Ici
  have hsumP : IntegrableOn (fun x => ∑ m ∈ S, ∑ n ∈ S, p m n x) (Icc 2 Y) :=
    integrable_finset_sum S (fun m _ => integrable_finset_sum S (fun n _ => hp m n))
  have hsumQ : IntegrableOn (fun x => ∑ n ∈ S, q n x) (Icc 2 Y) :=
    integrable_finset_sum S (fun n _ => hq n)
  have hone : IntegrableOn (fun _ : ℝ => (1 : ℝ)) (Icc 2 Y) :=
    continuous_const.continuousOn.integrableOn_Icc
  have hcut (n : ℕ) (hn : n ∈ S) : (n : ℝ) ≤ Y :=
    (Nat.le_floor_iff (by linarith)).mp (Nat.le_of_lt_succ (Finset.mem_range.mp hn))
  change _ = (∑ m ∈ S, ∑ n ∈ S, w m * w n *
    ((max 2 (max (m : ℝ) (n : ℝ)))⁻¹ - Y⁻¹)) -
    2 * (∑ n ∈ S, w n * Real.log (Y / max 2 (n : ℝ))) + (Y - 2)
  calc
    _ = ∫ x in Icc (2 : ℝ) Y, (∑ m ∈ S, ∑ n ∈ S, p m n x) - 2 * (∑ n ∈ S, q n x) + 1 := by
      apply setIntegral_congr_fun measurableSet_Icc
      intro x hx
      have hx0 : 0 < x := lt_of_lt_of_le (by norm_num) hx.1
      let f (n : ℕ) := if (n : ℝ) ≤ x then w n else 0
      have hpn (m n : ℕ) : p m n x = (f m * f n) * (x ^ 2)⁻¹ := by
        by_cases hm : (m : ℝ) ≤ x <;> by_cases hn : (n : ℝ) ≤ x <;>
          simp [p, f, indicator, max_le_iff, hm, hn]
      have hqn (n : ℕ) : q n x = f n * x⁻¹ := by
        by_cases hn : (n : ℝ) ≤ x <;> simp [q, f, indicator, hn]
      simp_rw [hpn, hqn, ← Finset.sum_mul]
      rw [← Finset.sum_mul_sum, chebyshevPsi_eq_threshold_sum hx0.le hx.2]
      change ((∑ n ∈ S, f n) - x) ^ 2 / x ^ 2 =
        ((∑ n ∈ S, f n) * (∑ n ∈ S, f n)) * (x ^ 2)⁻¹ - 2 * ((∑ n ∈ S, f n) * x⁻¹) + 1
      field_simp [hx0.ne']
      ring
    _ = _ := by
      let P (x : ℝ) := ∑ m ∈ S, ∑ n ∈ S, p m n x
      let Q (x : ℝ) := ∑ n ∈ S, q n x
      let Q₂ (x : ℝ) := 2 * Q x
      have hQ₂ : IntegrableOn Q₂ (Icc 2 Y) := hsumQ.const_mul (2 : ℝ)
      have hPQ : IntegrableOn (fun x => P x - Q₂ x) (Icc 2 Y) := hsumP.sub hQ₂
      refine (integral_add hPQ hone).trans ?_
      rw [integral_sub (f := P) (g := Q₂) hsumP hQ₂]
      dsimp only [P, Q, Q₂]
      rw [integral_const_mul, integral_finset_sum S (fun m _ => integrable_finset_sum S (fun n _ => hp m n)),
        integral_finset_sum S (fun n _ => hq n)]
      congr 1
      · congr 1
        · refine Finset.sum_congr rfl fun m hm => ?_
          rw [integral_finset_sum S (fun n _ => hp m n)]
          refine Finset.sum_congr rfl fun n hn => ?_
          have hr : 0 < max 2 (max (m : ℝ) (n : ℝ)) :=
            lt_of_lt_of_le (by norm_num) (le_max_left _ _)
          have hrY := max_le hY (max_le (hcut m hm) (hcut n hn))
          dsimp only [p]
          rw [setIntegral_Icc_threshold, integral_const_mul, setIntegral_Icc_inv_pow_two hr hrY]
        · congr 1
          refine Finset.sum_congr rfl fun n hn => ?_
          have hr : 0 < max 2 (n : ℝ) := lt_of_lt_of_le (by norm_num) (le_max_left _ _)
          have hrY := max_le hY (hcut n hn)
          dsimp only [q]
          rw [setIntegral_Icc_threshold, integral_const_mul, integral_Icc_eq_integral_Ioc,
            ← intervalIntegral.integral_of_le hrY, integral_inv_of_pos hr (hr.trans_le hrY)]
      · rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hY]
        simp

#print axioms chebyshevEnergy_arithmetic_expansion
end RiemannResearch

namespace RiemannResearch
open Set MeasureTheory

/-- Additive short-window variance of finitely supported real weights.
The off-diagonal weights are the lengths of the overlaps of the two windows. -/
theorem integral_sq_additiveWindow (S : Finset ℕ) (a : ℕ → ℝ) (h : ℝ) :
    (∫ x : ℝ, (∑ n ∈ S, (Ico ((n : ℝ) - h) n).indicator (fun _ => a n) x) ^ 2) =
      ∑ m ∈ S, ∑ n ∈ S, a m * a n * max (h - |(m : ℝ) - n|) 0 := by
  let I (n : ℕ) : Set ℝ := Ico ((n : ℝ) - h) n
  let F (n : ℕ) := (I n).indicator (fun _ => a n)
  let G (m n : ℕ) := (I m ∩ I n).indicator (fun _ => a m * a n)
  have hGF (m n : ℕ) (x : ℝ) : F m x * F n x = G m n x := by
    by_cases hm : x ∈ I m <;> by_cases hn : x ∈ I n <;>
      simp [F, G, indicator, hm, hn]
  have hset (m n : ℕ) :
      I m ∩ I n = Ico (max ((m : ℝ) - h) (n - h)) (min (m : ℝ) n) := by
    ext x
    change ((m : ℝ) - h ≤ x ∧ x < m) ∧ ((n : ℝ) - h ≤ x ∧ x < n) ↔
      max ((m : ℝ) - h) (n - h) ≤ x ∧ x < min (m : ℝ) n
    rw [max_le_iff, lt_min_iff]
    tauto
  have hI (m n : ℕ) : Integrable (G m n) := by
    dsimp only [G]
    rw [hset, integrable_indicator_iff measurableSet_Ico]
    exact integrableOn_const.mpr (Or.inr measure_Ico_lt_top)
  change (∫ x : ℝ, (∑ n ∈ S, F n x) ^ 2) = _
  simp_rw [pow_two, Finset.sum_mul_sum, hGF]
  rw [integral_finset_sum S (fun m _ => integrable_finset_sum S (fun n _ => hI m n))]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [integral_finset_sum S (fun n _ => hI m n)]
  refine Finset.sum_congr rfl fun n _ => ?_
  dsimp only [G]
  rw [hset, integral_indicator measurableSet_Ico, setIntegral_const, Real.volume_real_Ico]
  rw [smul_eq_mul, mul_comm]
  congr 2
  rcases le_total (m : ℝ) n with hmn | hnm
  · rw [min_eq_left hmn, max_eq_right (sub_le_sub_right hmn h), abs_of_nonpos (sub_nonpos.mpr hmn)]
    ring
  · rw [min_eq_right hnm, max_eq_left (sub_le_sub_right hnm h), abs_of_nonneg (sub_nonneg.mpr hnm)]
    ring

#print axioms integral_sq_additiveWindow
end RiemannResearch

namespace RiemannResearch

/-- Translations on the positive-integer basis, extended linearly by pushforward. -/
def additiveBasisShift (h : ℕ) (n : ℕ+) : ℕ+ :=
  ⟨(n : ℕ) + h, Nat.add_pos_left n.pos _⟩

/-- Dilations on the positive-integer basis. -/
def multiplicativeBasisShift (p n : ℕ+) : ℕ+ :=
  ⟨(p : ℕ) * (n : ℕ), Nat.mul_pos p.pos n.pos⟩

/-- The affine relation on finite-support vectors, before Hilbert-space completion. -/
theorem affine_shifts_finsupp (p : ℕ+) (h : ℕ) (v : ℕ+ →₀ ℂ) :
    Finsupp.mapDomain (multiplicativeBasisShift p) (Finsupp.mapDomain (additiveBasisShift h) v) =
      Finsupp.mapDomain (additiveBasisShift ((p : ℕ) * h))
        (Finsupp.mapDomain (multiplicativeBasisShift p) v) := by
  rw [← Finsupp.mapDomain_comp, ← Finsupp.mapDomain_comp]
  congr 1
  funext n
  apply Subtype.ext
  exact Nat.mul_add _ _ _

/-- Arithmetic restriction to the multiples of a prime, as read by its dilation adjoint. -/
theorem vonMangoldt_prime_mul (p n : ℕ) (hp : p.Prime) :
    letI := Classical.propDecidable
    ArithmeticFunction.vonMangoldt (p * n) =
      if ∃ k : ℕ, n = p ^ k then Real.log p else 0 := by
  classical
  by_cases hn : ∃ k : ℕ, n = p ^ k
  · rw [if_pos hn]
    obtain ⟨k, rfl⟩ := hn
    rw [← pow_succ', ArithmeticFunction.vonMangoldt_apply_pow (Nat.succ_ne_zero _),
      ArithmeticFunction.vonMangoldt_apply_prime hp]
  · rw [if_neg hn, ArithmeticFunction.vonMangoldt_eq_zero_iff]
    intro hs
    obtain ⟨q, k, hq, _, hpow⟩ := (isPrimePow_nat_iff _).mp hs
    have hpd : p ∣ q ^ k := ⟨n, hpow⟩
    have he := (Nat.prime_dvd_prime_iff_eq hp hq).mp (hp.dvd_of_dvd_pow hpd)
    rw [← he] at hpow
    have hnd : n ∣ p ^ k := ⟨p, by simpa only [Nat.mul_comm n p] using hpow⟩
    obtain ⟨j, _, hj⟩ := (Nat.dvd_prime_pow hp).mp hnd
    exact hn ⟨j, hj⟩

/-- A nonzero uncentered correlation at an odd gap requires a power of two
at one of the two sites. -/
theorem vonMangoldt_odd_gap_support (n h : ℕ) (hh : h % 2 = 1)
    (hw : ArithmeticFunction.vonMangoldt n * ArithmeticFunction.vonMangoldt (n + h) ≠ 0) :
    ∃ k : ℕ, n = 2 ^ (k + 1) ∨ n + h = 2 ^ (k + 1) := by
  classical
  have hpow (m : ℕ) (hm : 2 ∣ m) (hmw : ArithmeticFunction.vonMangoldt m ≠ 0) :
      ∃ k : ℕ, m = 2 ^ (k + 1) := by
    obtain ⟨r, rfl⟩ := hm
    by_contra hn
    apply hmw
    rw [vonMangoldt_prime_mul 2 r Nat.prime_two]
    apply if_neg
    rintro ⟨k, rfl⟩
    exact hn ⟨k, pow_succ' 2 k |>.symm⟩
  by_cases hn : 2 ∣ n
  · obtain ⟨k, hk⟩ := hpow n hn (left_ne_zero_of_mul hw)
    exact ⟨k, Or.inl hk⟩
  · have he : 2 ∣ n + h := by omega
    obtain ⟨k, hk⟩ := hpow (n + h) he (right_ne_zero_of_mul hw)
    exact ⟨k, Or.inr hk⟩

/-- Dilation scales the triangular correlation weight by the same factor. -/
theorem additive_triangle_weight_dilate (p H m n : ℝ) (hp : 0 ≤ p) :
    max (p * H - |p * m - p * n|) 0 = p * max (H - |m - n|) 0 := by
  rw [← mul_sub, abs_mul, abs_of_nonneg hp, ← mul_sub,
    mul_max_of_nonneg _ _ hp, mul_zero]

#print axioms affine_shifts_finsupp
#print axioms vonMangoldt_prime_mul
#print axioms vonMangoldt_odd_gap_support
#print axioms additive_triangle_weight_dilate
end RiemannResearch

namespace RiemannResearch
open Set MeasureTheory

/-- The change in the normalized Chebyshev wave beyond its factor of square root of two. -/
noncomputable def chebyshevDyadicTransfer (u : ℝ) : ℝ :=
  chebyshevWave (u + Real.log 2) - Real.exp (Real.log 2 / 2) * chebyshevWave u

theorem chebyshevDyadicTransfer_eq (u : ℝ) :
    chebyshevDyadicTransfer u =
      Real.exp (-(u + Real.log 2) / 2) *
        (chebyshevPsi (2 * Real.exp u) - 2 * chebyshevPsi (Real.exp u)) := by
  have he : Real.exp (u + Real.log 2) = 2 * Real.exp u := by
    rw [Real.exp_add, Real.exp_log (by norm_num : (0 : ℝ) < 2), mul_comm]
  have hscale : Real.exp (Real.log 2 / 2) * Real.exp (-u / 2) =
      2 * Real.exp (-(u + Real.log 2) / 2) := by
    calc
      _ = Real.exp (Real.log 2 + (-(u + Real.log 2) / 2)) := by
        rw [← Real.exp_add]
        congr 1
        ring
      _ = _ := by rw [Real.exp_add, Real.exp_log (by norm_num : (0 : ℝ) < 2)]
  unfold chebyshevDyadicTransfer chebyshevWave
  rw [he, ← mul_assoc, hscale]
  ring

/-- Exact signed energy transfer between adjacent log intervals of length log 2. -/
theorem chebyshevWave_adjacent_dyadic_energy (a : ℝ) (ha : 0 ≤ a) :
    (∫ u in Icc (a + Real.log 2) (a + Real.log 2 + Real.log 2), chebyshevWave u ^ 2) =
      2 * (∫ u in Icc a (a + Real.log 2), chebyshevWave u ^ 2) +
        ∫ u in Icc a (a + Real.log 2),
          2 * Real.exp (Real.log 2 / 2) * chebyshevWave u * chebyshevDyadicTransfer u +
            chebyshevDyadicTransfer u ^ 2 := by
  let d : ℝ := Real.log 2
  have hd : 0 ≤ d := Real.log_nonneg (by norm_num)
  have hab : a ≤ a + d := le_add_of_nonneg_right hd
  have hbc : a + d ≤ a + d + d := le_add_of_nonneg_right hd
  have h₂ : Real.exp (d / 2) ^ 2 = 2 := by
    rw [pow_two, ← Real.exp_add, show d / 2 + d / 2 = d by ring]
    exact Real.exp_log (by norm_num)
  change (∫ u in Icc (a + d) (a + d + d), chebyshevWave u ^ 2) = _
  have hshift :
      (∫ u in Icc a (a + d), chebyshevWave (u + d) ^ 2) =
        ∫ u in Icc (a + d) (a + d + d), chebyshevWave u ^ 2 := by
    rw [integral_Icc_eq_integral_Ioc, integral_Icc_eq_integral_Ioc,
      ← intervalIntegral.integral_of_le hab, ← intervalIntegral.integral_of_le hbc]
    exact intervalIntegral.integral_comp_add_right (fun u => chebyshevWave u ^ 2) d
  have hv : IntegrableOn (fun u => chebyshevWave (u + d) ^ 2) (Icc a (a + d)) := by
    rw [← intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    have h : IntervalIntegrable (fun u => chebyshevWave u ^ 2) volume (a + d) (a + d + d) :=
      (intervalIntegrable_iff_integrableOn_Icc_of_le hbc).mpr
        (integrableOn_chebyshevWave_sq_Icc _ _ (add_nonneg ha hd))
    simpa only [add_sub_cancel_right] using h.comp_add_right d
  have hw := (integrableOn_chebyshevWave_sq_Icc a (a + d) ha).const_mul (2 : ℝ)
  have hpoint (u : ℝ) :
      2 * Real.exp (d / 2) * chebyshevWave u * chebyshevDyadicTransfer u +
        chebyshevDyadicTransfer u ^ 2 =
      chebyshevWave (u + d) ^ 2 - 2 * chebyshevWave u ^ 2 := by
    change 2 * Real.exp (d / 2) * chebyshevWave u *
        (chebyshevWave (u + d) - Real.exp (d / 2) * chebyshevWave u) +
          (chebyshevWave (u + d) - Real.exp (d / 2) * chebyshevWave u) ^ 2 = _
    calc
      _ = chebyshevWave (u + d) ^ 2 -
          Real.exp (d / 2) ^ 2 * chebyshevWave u ^ 2 := by ring
      _ = _ := by rw [h₂]
  change _ = 2 * (∫ u in Icc a (a + d), chebyshevWave u ^ 2) +
    ∫ u in Icc a (a + d), 2 * Real.exp (d / 2) * chebyshevWave u * chebyshevDyadicTransfer u +
      chebyshevDyadicTransfer u ^ 2
  simp_rw [hpoint]
  rw [integral_sub hv hw, integral_const_mul, hshift]
  ring

private theorem sum_range_double_pairs (f : ℕ → ℝ) (N : ℕ) :
    (∑ j ∈ Finset.range (2 * N + 1), f j) =
      f 0 + ∑ n ∈ Finset.range N, (f (2 * n + 1) + f (2 * (n + 1))) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [show 2 * (N + 1) + 1 = (2 * N + 1) + 1 + 1 by omega,
      Finset.sum_range_succ, Finset.sum_range_succ, ih]
    rw [Finset.sum_range_succ (n := N)]
    rw [show 2 * N + 1 + 1 = 2 * (N + 1) by omega]
    ring

/-- Integer decimation separates the odd sites and the exact weights of the powers of two. -/
theorem chebyshevPsi_double_sub_twice_nat (N : ℕ) :
    letI := Classical.propDecidable
    chebyshevPsi ((2 * N : ℕ) : ℝ) - 2 * chebyshevPsi (N : ℝ) =
      ∑ n ∈ Finset.range N, (ArithmeticFunction.vonMangoldt (2 * n + 1) +
        (if ∃ k : ℕ, n + 1 = 2 ^ k then Real.log 2 else 0) -
          2 * ArithmeticFunction.vonMangoldt (n + 1)) := by
  classical
  unfold chebyshevPsi
  simp only [Nat.floor_natCast]
  rw [sum_range_double_pairs, Finset.sum_range_succ', ArithmeticFunction.map_zero, zero_add,
    add_zero, Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro n _
  rw [vonMangoldt_prime_mul 2 (n + 1) Nat.prime_two]
  norm_num

#print axioms chebyshevDyadicTransfer_eq
#print axioms chebyshevWave_adjacent_dyadic_energy
#print axioms chebyshevPsi_double_sub_twice_nat
end RiemannResearch

namespace RiemannResearch
open Filter
open scoped Topology

/-- A generic dilation difference, with its linear background cancelled. -/
def scaleDifference (f : ℝ → ℝ) (b x : ℝ) : ℝ := f (b * x) - b * f x

theorem scaleDifference_comp (f : ℝ → ℝ) (b c x : ℝ) :
    scaleDifference f (b * c) x =
      scaleDifference f b (c * x) + b * scaleDifference f c x := by
  simp only [scaleDifference, mul_assoc]
  ring

/-- The infinite reconstruction is an absolutely convergent telescoping series. -/
theorem hasSum_successive_difference_of_summable_norm {E : Type*}
    [NormedAddCommGroup E] [CompleteSpace E] (f : ℕ → E)
    (hf : Summable fun n => ‖f n‖) :
    HasSum (fun n => f (n + 1) - f n) (-f 0) := by
  have hshift : Summable (fun n => ‖f (n + 1)‖) :=
    (summable_nat_add_iff 1).mpr hf
  have hdiff : Summable (fun n => ‖f (n + 1) - f n‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun _ => norm_sub_le _ _)
      (hshift.add hf)
  apply (hasSum_iff_tendsto_nat_of_summable_norm hdiff).mpr
  simp only [Finset.sum_range_sub]
  simpa only [zero_sub] using hf.of_norm.tendsto_atTop_zero.sub_const (f 0)

/-- The relative Chebyshev residual, normalized by the cutoff. -/
noncomputable def relativeChebyshevResidual (x : ℝ) : ℝ := (chebyshevPsi x - x) / x

/-- An explicit inverse-log-squared prime number theorem envelope supplies
absolute reconstruction along every fixed real dilation greater than one. -/
theorem chebyshev_hasSum_backward_scale (b x C : ℝ) (hb : 1 < b) (hx : 1 ≤ x)
    (hC : 0 ≤ C)
    (hpnt : ∀ y : ℝ, 1 ≤ y →
      ‖relativeChebyshevResidual y‖ ≤ C / (1 + Real.log y) ^ 2) :
    HasSum (fun n : ℕ =>
      scaleDifference chebyshevPsi b (x * b ^ n) / (x * b ^ (n + 1)))
      (-relativeChebyshevResidual x) := by
  let f (n : ℕ) := relativeChebyshevResidual (x * b ^ n)
  let c := min (1 : ℝ) (Real.log b)
  have hc : 0 < c := lt_min zero_lt_one (Real.log_pos hb)
  have hb0 : 0 < b := zero_lt_one.trans hb
  have hx0 : 0 < x := zero_lt_one.trans_le hx
  have hs : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) := by
    have h := (Real.summable_one_div_nat_pow (p := 2)).mpr (by decide)
    simpa only [Nat.cast_add, Nat.cast_one] using (summable_nat_add_iff 1).mpr h
  have hnorm : Summable (fun n => ‖f n‖) := by
    apply Summable.of_nonneg_of_le (fun _ => norm_nonneg _) _ (hs.mul_left (C / c ^ 2))
    intro n
    have hn : 1 ≤ x * b ^ n := one_le_mul_of_one_le_of_one_le hx (one_le_pow₀ hb.le)
    have hscale : c * ((n : ℝ) + 1) ≤ 1 + Real.log (x * b ^ n) := by
      rw [Real.log_mul hx0.ne' (pow_ne_zero _ hb0.ne'), Real.log_pow]
      have h₁ : c ≤ 1 := min_le_left _ _
      have h₂ : c ≤ Real.log b := min_le_right _ _
      linarith [mul_le_mul_of_nonneg_left h₂ (Nat.cast_nonneg n), Real.log_nonneg hx]
    calc
      ‖f n‖ ≤ C / (1 + Real.log (x * b ^ n)) ^ 2 := hpnt _ hn
      _ ≤ C / (c * ((n : ℝ) + 1)) ^ 2 := by
        apply div_le_div_of_nonneg_left hC (sq_pos_of_pos (by positivity))
        exact pow_le_pow_left₀ (by positivity) hscale _
      _ = _ := by rw [mul_pow, div_mul_eq_div_div, div_eq_mul_one_div (C / c ^ 2)]
  have hid (n : ℕ) : f (n + 1) - f n =
      scaleDifference chebyshevPsi b (x * b ^ n) / (x * b ^ (n + 1)) := by
    have hy : 0 < x * b ^ n := mul_pos hx0 (pow_pos hb0 _)
    have hpow : x * b ^ (n + 1) = b * (x * b ^ n) := by rw [pow_succ]; ring
    dsimp only [f, relativeChebyshevResidual, scaleDifference]
    rw [hpow]
    field_simp [hb0.ne', hy.ne']
    ring
  simpa only [hid, f, pow_zero, mul_one] using hasSum_successive_difference_of_summable_norm f hnorm

#print axioms scaleDifference_comp
#print axioms hasSum_successive_difference_of_summable_norm
#print axioms chebyshev_hasSum_backward_scale
end RiemannResearch

namespace RiemannResearch

/-- A symmetric affine-invariant kernel on the positive-integer basis
(indexed here by the integer minus one) has a constant diagonal and off-diagonal. -/
theorem affine_invariant_real_kernel (G : ℕ → ℕ → ℝ)
    (hT : ∀ i j, G (i + 1) (j + 1) = G i j)
    (hS : ∀ a : ℕ, 1 ≤ a → ∀ i j,
      G (a * i + (a - 1)) (a * j + (a - 1)) = G i j)
    (hsymm : ∀ i j, G i j = G j i) (i j : ℕ) :
    G i j = if i = j then G 0 0 else G 0 1 := by
  have hshift (i j n : ℕ) : G (i + n) (j + n) = G i j := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [← Nat.add_assoc, ← Nat.add_assoc, hT]
      exact ih
  have hgap (n : ℕ) (hn : 0 < n) : G 0 n = G 0 1 := by
    have hd := hS n hn 0 1
    rw [mul_zero, zero_add, mul_one] at hd
    have ht := hshift 0 n (n - 1)
    rw [zero_add] at ht
    exact ht.symm.trans hd
  rcases lt_trichotomy i j with hij | rfl | hji
  · rw [if_neg hij.ne, ← hgap (j - i) (Nat.sub_pos_of_lt hij)]
    calc
      G i j = G (0 + i) ((j - i) + i) := by rw [zero_add, Nat.sub_add_cancel hij.le]
      _ = _ := hshift 0 (j - i) i
  · rw [if_pos rfl]
    simpa only [zero_add] using hshift 0 0 i
  · rw [if_neg hji.ne.symm, hsymm i j, ← hgap (i - j) (Nat.sub_pos_of_lt hji)]
    calc
      G j i = G (0 + j) ((i - j) + j) := by rw [zero_add, Nat.sub_add_cancel hji.le]
      _ = _ := hshift 0 (i - j) j

/-- On zero-mass real vectors the affine-invariant metric is a scalar
multiple of the usual square-sum, even without a boundedness assumption. -/
theorem affine_invariant_kernel_balanced_energy (G : ℕ → ℕ → ℝ)
    (hT : ∀ i j, G (i + 1) (j + 1) = G i j)
    (hS : ∀ a : ℕ, 1 ≤ a → ∀ i j,
      G (a * i + (a - 1)) (a * j + (a - 1)) = G i j)
    (hsymm : ∀ i j, G i j = G j i)
    (S : Finset ℕ) (v : ℕ → ℝ) (hv : ∑ i ∈ S, v i = 0) :
    (∑ i ∈ S, ∑ j ∈ S, v i * v j * G i j) =
      (G 0 0 - G 0 1) * ∑ i ∈ S, v i ^ 2 := by
  have hentry (i j : ℕ) :
      v i * v j * G i j =
        v i * (v j * G 0 1) + (if j = i then (G 0 0 - G 0 1) * v i ^ 2 else 0) := by
    rw [affine_invariant_real_kernel G hT hS hsymm i j]
    by_cases h : i = j
    · subst j
      simp
      ring
    · rw [if_neg h, if_neg (Ne.symm h), add_zero]
      ring
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  simp_rw [hentry]
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul, hv, zero_mul, mul_zero, zero_add]
  simp [hi]

#print axioms affine_invariant_real_kernel
#print axioms affine_invariant_kernel_balanced_energy
end RiemannResearch

namespace RiemannResearch
open Filter Set
open scoped Topology

/-- A finite-valued observable with open strict sublevels is bounded above
on a compact state space. -/
theorem compact_open_sublevels_bddAbove {K : Type*} [TopologicalSpace K] [CompactSpace K]
    (E : K → ℝ) (hE : ∀ c : ℝ, IsOpen {x | E x < c}) : BddAbove (range E) := by
  let U (n : ℕ) := {x : K | E x < (n : ℝ)}
  have hcover : (univ : Set K) ⊆ ⋃ n, U n := by
    intro x _
    obtain ⟨n, hn⟩ := exists_nat_gt (E x)
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U (fun n => hE n) hcover
  refine ⟨∑ n ∈ s, (n : ℝ), ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact (show E x < (n : ℝ) from hx).le.trans
    (Finset.single_le_sum (fun (m : ℕ) _ => Nat.cast_nonneg m) hn)

/-- The ordinary real multiplication cannot extend jointly continuously
to a sequentially compact nontrivial continuous image of real time. -/
theorem compact_real_mul_image_constant {K : Type*} [TopologicalSpace K] [T2Space K]
    [SeqCompactSpace K] (ι : ℝ → K) (hι : Continuous ι) (mulK : K × K → K)
    (hmul : Continuous mulK) (hcompat : ∀ x y : ℝ, mulK (ι x, ι y) = ι (x * y))
    (r : ℝ) : ι r = ι 0 := by
  let small (n : ℕ) := ((n : ℝ) + 1)⁻¹
  let large (n : ℕ) := ι (((n : ℝ) + 1) * r)
  have hsmall : Tendsto small atTop (𝓝 0) := by
    have h : Tendsto (fun n : ℕ => (n : ℝ) + 1) atTop atTop :=
      tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
    exact tendsto_inv_atTop_zero.comp h
  obtain ⟨a, k, hk, hlarge⟩ := SeqCompactSpace.tendsto_subseq large
  have hs : Tendsto (fun n => ι (small (k n))) atTop (𝓝 (ι 0)) :=
    hι.continuousAt.tendsto.comp (hsmall.comp hk.tendsto_atTop)
  have hzero : mulK (ι 0, a) = ι 0 := by
    have hz : Tendsto (fun n => mulK (ι 0, large (k n))) atTop (𝓝 (mulK (ι 0, a))) :=
      hmul.continuousAt.tendsto.comp (tendsto_const_nhds.prodMk_nhds hlarge)
    have hc (n : ℕ) : mulK (ι 0, large (k n)) = ι 0 := by
      simp only [large, hcompat, zero_mul]
    exact tendsto_nhds_unique hz (by simp only [hc]; exact tendsto_const_nhds)
  have hprod :
      Tendsto (fun n => mulK (ι (small (k n)), large (k n))) atTop (𝓝 (ι 0)) := by
    rw [← hzero]
    exact hmul.continuousAt.tendsto.comp (hs.prodMk_nhds hlarge)
  have hc (n : ℕ) : mulK (ι (small (k n)), large (k n)) = ι r := by
    dsimp [small, large]
    rw [hcompat, ← mul_assoc, inv_mul_cancel₀ (by positivity), one_mul]
  exact tendsto_nhds_unique (by simp only [hc]; exact tendsto_const_nhds) hprod

#print axioms compact_open_sublevels_bddAbove
#print axioms compact_real_mul_image_constant
end RiemannResearch

namespace RiemannResearch

/-- Exact reconstruction from logarithmic convolution defects on a divisor-closed set. -/
theorem vonMangoldt_local_convolution_defect (S : Set ℕ)
    (hS : ∀ d n : ℕ, d ∣ n → n ∈ S → d ∈ S) (hzero : 0 ∉ S)
    (a e : ℕ → ℝ)
    (he : ∀ n ∈ S, (∑ d ∈ n.divisors, a d) = Real.log n + e n)
    (n : ℕ) (hn : n ∈ S) :
    a n - ArithmeticFunction.vonMangoldt n =
      ∑ pair ∈ n.divisorsAntidiagonal, ArithmeticFunction.moebius pair.1 • e pair.2 := by
  have hdiff (m : ℕ) (hm : m ∈ S) :
      (∑ d ∈ m.divisors, (a d - ArithmeticFunction.vonMangoldt d)) = e m := by
    rw [Finset.sum_sub_distrib, he m hm, ArithmeticFunction.vonMangoldt_sum]
    ring
  exact ((ArithmeticFunction.sum_eq_iff_sum_smul_moebius_eq_on'
    (f := fun d => a d - ArithmeticFunction.vonMangoldt d) (g := e) S hS hzero).mp hdiff n hn).symm

/-- The exact logarithmic divisor sums fix all local Mangoldt coefficients. -/
theorem vonMangoldt_local_convolution_unique (S : Set ℕ)
    (hS : ∀ d n : ℕ, d ∣ n → n ∈ S → d ∈ S) (hzero : 0 ∉ S)
    (a : ℕ → ℝ)
    (ha : ∀ n ∈ S, (∑ d ∈ n.divisors, a d) = Real.log n)
    (n : ℕ) (hn : n ∈ S) : a n = ArithmeticFunction.vonMangoldt n := by
  apply sub_eq_zero.mp
  simpa using vonMangoldt_local_convolution_defect S hS hzero a (fun _ => 0)
    (by simpa using ha) n hn

/-- Multiplicative phases twist both factors of the divisor law and its right side. -/
theorem vonMangoldt_phase_divisor_sum (χ : ℕ → ℂ)
    (hχ : ∀ m n, χ (m * n) = χ m * χ n) (n : ℕ) :
    (∑ d ∈ n.divisors, (ArithmeticFunction.vonMangoldt d : ℂ) * χ d * χ (n / d)) =
      (Real.log n : ℂ) * χ n := by
  calc
    _ = ∑ d ∈ n.divisors, (ArithmeticFunction.vonMangoldt d : ℂ) * χ n := by
      apply Finset.sum_congr rfl
      intro d hd
      rw [mul_assoc, ← hχ, Nat.mul_div_cancel' (Nat.dvd_of_mem_divisors hd)]
    _ = _ := by
      rw [← Finset.sum_mul, ← Complex.ofReal_sum, ArithmeticFunction.vonMangoldt_sum]

#print axioms vonMangoldt_local_convolution_defect
#print axioms vonMangoldt_local_convolution_unique
#print axioms vonMangoldt_phase_divisor_sum
end RiemannResearch

namespace RiemannResearch

/-- The multiplier of the causal exponential averaging kernel. -/
noncomputable def exponentialKernelTransfer (a : ℝ) (z : ℂ) : ℂ :=
  (a : ℂ) / ((a : ℂ) + z)

theorem exponentialKernelTransfer_ne_zero (a : ℝ) (ha : 0 < a)
    (z : ℂ) (hz : 0 ≤ z.re) : exponentialKernelTransfer a z ≠ 0 := by
  apply div_ne_zero (by exact_mod_cast ha.ne')
  intro h
  have hre := congrArg Complex.re h
  simp at hre
  linarith

private theorem exponentialKernel_den_normSq (a t : ℝ) :
    Complex.normSq ((a : ℂ) + (t : ℂ) * Complex.I) = a ^ 2 + t ^ 2 := by
  simp [Complex.normSq_apply, Complex.mul_I_re, Complex.mul_I_im, pow_two]

/-- The causal average and its residual split real-frequency energy exactly. -/
theorem exponentialKernel_fourier_energy_partition (a t : ℝ) (ha : 0 < a) :
    ‖exponentialKernelTransfer a ((t : ℂ) * Complex.I)‖ ^ 2 +
      ‖1 - exponentialKernelTransfer a ((t : ℂ) * Complex.I)‖ ^ 2 = 1 := by
  have hd : (a : ℂ) + (t : ℂ) * Complex.I ≠ 0 := by
    intro h
    have hre := congrArg Complex.re h
    simp [Complex.mul_I_re, ha.ne'] at hre
  have hres : 1 - exponentialKernelTransfer a ((t : ℂ) * Complex.I) =
      (t : ℂ) * Complex.I / ((a : ℂ) + (t : ℂ) * Complex.I) := by
    unfold exponentialKernelTransfer
    field_simp [hd]
  rw [hres]
  simp only [exponentialKernelTransfer, Complex.sq_norm, Complex.normSq_div,
    exponentialKernel_den_normSq, Complex.normSq_mul, Complex.normSq_I,
    Complex.normSq_ofReal, mul_one, ← pow_two, ← add_div]
  exact div_self (by positivity)

/-- Inverting the exponential average up to its own rate costs at most two
in squared energy. -/
theorem exponentialKernel_fourier_lower (a t : ℝ) (ha : 0 < a) (ht : |t| ≤ a) :
    1 ≤ 2 * ‖exponentialKernelTransfer a ((t : ℂ) * Complex.I)‖ ^ 2 := by
  simp only [exponentialKernelTransfer, Complex.sq_norm, Complex.normSq_div,
    exponentialKernel_den_normSq, Complex.normSq_ofReal, ← pow_two, ← mul_div_assoc]
  rw [le_div_iff₀ (by positivity)]
  have h := pow_le_pow_left₀ (abs_nonneg t) ht 2
  rw [sq_abs] at h
  linarith

#print axioms exponentialKernelTransfer_ne_zero
#print axioms exponentialKernel_fourier_energy_partition
#print axioms exponentialKernel_fourier_lower
end RiemannResearch

namespace RiemannResearch
open scoped LSeries.notation

/-- The L-series of a Dirichlet convolution power on a common domain of absolute convergence. -/
theorem lseries_dirichlet_power (f : ArithmeticFunction ℂ) (s : ℂ)
    (hf : LSeriesSummable (f : ℕ → ℂ) s) (k : ℕ) :
    LSeriesSummable (⇑(f ^ k)) s ∧ LSeries (⇑(f ^ k)) s = LSeries (f : ℕ → ℂ) s ^ k := by
  induction k with
  | zero =>
    have hδ : (⇑(1 : ArithmeticFunction ℂ)) = LSeries.delta := by
      funext n
      simp [ArithmeticFunction.one_apply, LSeries.delta]
    simpa only [pow_zero, hδ, LSeries_delta, Pi.one_apply] using
      (show LSeriesSummable LSeries.delta s ∧ (1 : ℂ) = 1 from
        ⟨by
          rw [LSeriesSummable]
          apply summable_of_ne_finset_zero (s := {1})
          intro n hn
          rw [LSeries.term_delta, if_neg (by simpa using hn)], rfl⟩)
  | succ k ih =>
    rw [pow_succ f, ← ArithmeticFunction.coe_mul, pow_succ (LSeries (f : ℕ → ℂ) s)]
    exact ⟨ih.1.convolution hf, (LSeries_convolution' ih.1 hf).trans
      (congrArg (fun x => x * LSeries (f : ℕ → ℂ) s) ih.2)⟩

/-- The kth ordinary Mangoldt convolution power has transform
the kth power of the negative zeta logarithmic derivative. -/
theorem vonMangoldt_dirichlet_power_LSeries (s : ℂ) (hs : 1 < s.re) (k : ℕ) :
    let f := toArithmeticFunction (fun n => (ArithmeticFunction.vonMangoldt n : ℂ))
    LSeriesSummable (⇑(f ^ k)) s ∧
      LSeries (⇑(f ^ k)) s = (-deriv riemannZeta s / riemannZeta s) ^ k := by
  let f := toArithmeticFunction (fun n => (ArithmeticFunction.vonMangoldt n : ℂ))
  have hcoe : (f : ℕ → ℂ) = fun n => (ArithmeticFunction.vonMangoldt n : ℂ) := by
    funext n
    by_cases hn : n = 0
    · subst n
      simp [f, toArithmeticFunction]
    · simp [f, toArithmeticFunction, hn]
  have h := lseries_dirichlet_power f s
    (hcoe.symm ▸ ArithmeticFunction.LSeriesSummable_vonMangoldt hs) k
  rw [hcoe, ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div hs] at h
  exact h

/-- Repeating one complementary filter preserves total squared gain when all
exits are included. The parameter p is the squared gain of the retained channel. -/
theorem repeated_filter_energy_partition (p : ℝ) (k : ℕ) :
    p ^ k + ∑ j ∈ Finset.range k, (1 - p) * p ^ j = 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, Finset.sum_range_succ]
    calc
      _ = p ^ k + ∑ j ∈ Finset.range k, (1 - p) * p ^ j := by ring
      _ = 1 := ih

#print axioms lseries_dirichlet_power
#print axioms vonMangoldt_dirichlet_power_LSeries
#print axioms repeated_filter_energy_partition
end RiemannResearch

namespace RiemannResearch

/-- Weighted mean energy and fine residuals exactly partition the energy of a finite cell. -/
theorem weighted_cell_energy_partition {α : Type*} (s : Finset α) (w f : α → ℝ)
    (m : ℝ) (hm : ∑ i ∈ s, w i * f i = m * ∑ i ∈ s, w i) :
    (∑ i ∈ s, w i * f i ^ 2) = (∑ i ∈ s, w i * (f i - m) ^ 2) +
      m ^ 2 * ∑ i ∈ s, w i := by
  have h (i : α) : w i * f i ^ 2 =
      w i * (f i - m) ^ 2 + (2 * m) * (w i * f i) - m ^ 2 * w i := by ring
  simp_rw [h, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, hm]
  ring

/-- The mean-square error of weighted cell averaging is half the within-cell pair variance. -/
theorem weighted_cell_pair_variance {α : Type*} (s : Finset α) (w f : α → ℝ)
    (m : ℝ) (hm : ∑ i ∈ s, w i * f i = m * ∑ i ∈ s, w i) :
    (∑ i ∈ s, ∑ j ∈ s, w i * w j * (f i - f j) ^ 2) =
      (2 * ∑ i ∈ s, w i) * ∑ i ∈ s, w i * (f i - m) ^ 2 := by
  have h (i j : α) : w i * w j * (f i - f j) ^ 2 =
      (w i * f i ^ 2) * w j + w i * (w j * f j ^ 2) -
        (2 * (w i * f i)) * (w j * f j) := by ring
  have hinner (i : α) : (∑ j ∈ s, w i * w j * (f i - f j) ^ 2) =
      (w i * f i ^ 2) * (∑ j ∈ s, w j) + w i * (∑ j ∈ s, w j * f j ^ 2) -
        (2 * (w i * f i)) * (∑ j ∈ s, w j * f j) := by
    simp_rw [h, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum]
  simp_rw [hinner, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.sum_mul,
    ← Finset.mul_sum, hm, weighted_cell_energy_partition s w f m hm]
  ring

#print axioms weighted_cell_energy_partition
#print axioms weighted_cell_pair_variance
end RiemannResearch

namespace RiemannResearch

/-- Merging two weighted means preserves their level energy after adding the sibling contrast. -/
theorem weighted_two_cell_energy_merge (w₀ w₁ a₀ a₁ : ℝ) (hw : w₀ + w₁ ≠ 0) :
    w₀ * a₀ ^ 2 + w₁ * a₁ ^ 2 =
      (w₀ + w₁) * ((w₀ * a₀ + w₁ * a₁) / (w₀ + w₁)) ^ 2 +
        (w₀ * w₁ / (w₀ + w₁)) * (a₀ - a₁) ^ 2 := by
  field_simp [hw]
  ring

/-- Sibling contrasts and the parent mean commute with an affine change of input. -/
theorem weighted_two_cell_affine_mean (w₀ w₁ a₀ a₁ r t : ℝ) (hw : w₀ + w₁ ≠ 0) :
    (w₀ * (r * a₀ + t) + w₁ * (r * a₁ + t)) / (w₀ + w₁) =
      r * ((w₀ * a₀ + w₁ * a₁) / (w₀ + w₁)) + t := by
  field_simp [hw]
  ring

#print axioms weighted_two_cell_energy_merge
#print axioms weighted_two_cell_affine_mean
end RiemannResearch

namespace RiemannResearch

/-- A normalized two-cell node is its own inverse when both outputs are retained. -/
theorem normalized_cell_node_inverse (p q x y : ℝ) (h : p ^ 2 + q ^ 2 = 1) :
    (p * (p * x + q * y) + q * (q * x - p * y),
      q * (p * x + q * y) - p * (q * x - p * y)) = (x, y) := by
  apply Prod.ext
  · calc
      _ = (p ^ 2 + q ^ 2) * x := by ring
      _ = x := by rw [h, one_mul]
  · calc
      _ = (p ^ 2 + q ^ 2) * y := by ring
      _ = y := by rw [h, one_mul]

/-- A mass-normalized message row carries an added constant without attenuation. -/
theorem normalized_message_row_add_constant {ι : Type*} (s : Finset ι) (p a : ι → ℝ)
    (c : ℝ) (h : ∑ i ∈ s, p i = 1) :
    (∑ i ∈ s, p i * (a i + c)) = (∑ i ∈ s, p i * a i) + c := by
  simp_rw [mul_add, Finset.sum_add_distrib]
  rw [← Finset.sum_mul, h, one_mul]

#print axioms normalized_cell_node_inverse
#print axioms normalized_message_row_add_constant
end RiemannResearch

namespace RiemannResearch

/-- A complete squarefree orbit with product weights has the signed Euler factor. -/
theorem weighted_divisor_orbit_signed {ι : Type*} (s : Finset ι) (a : ι → ℝ) :
    (∑ t ∈ s.powerset, (-1 : ℝ) ^ t.card * ∏ i ∈ t, a i) =
      ∏ i ∈ s, (1 - a i) := by
  classical
  have h := (Finset.prod_add (fun i => (-1 : ℝ) * a i) (fun _ => 1) s).symm
  simp only [Finset.prod_mul_distrib, Finset.prod_const, one_pow, mul_one] at h
  rw [h]
  apply Finset.prod_congr rfl
  intro i _
  ring

/-- The unsigned Euler factor counts all product weights in a complete orbit. -/
theorem weighted_divisor_orbit_unsigned {ι : Type*} (s : Finset ι) (a : ι → ℝ) :
    (∑ t ∈ s.powerset, ∏ i ∈ t, a i) = ∏ i ∈ s, (1 + a i) := by
  classical
  simpa only [Finset.prod_const, one_pow, mul_one, add_comm] using
    (Finset.prod_add a (fun _ => 1) s).symm

#print axioms weighted_divisor_orbit_signed
#print axioms weighted_divisor_orbit_unsigned
end RiemannResearch

namespace RiemannResearch

/-- The residual absolute imbalance plus twice the matched charge is the initial charge. -/
theorem buffer_charge_accounting (p n : ℝ) :
    |p - n| + 2 * min p n = p + n := by
  rcases le_total p n with h | h
  · rw [min_eq_left h, abs_of_nonpos (sub_nonpos.mpr h)]
    ring
  · rw [min_eq_right h, abs_of_nonneg (sub_nonneg.mpr h)]
    ring

/-- Merging disjoint groups increases matched charge by precisely half the residual drop. -/
theorem buffer_merge_accounting (p₁ n₁ p₂ n₂ : ℝ) :
    |p₁ - n₁| + |p₂ - n₂| - |(p₁ + p₂) - (n₁ + n₂)| =
      2 * (min (p₁ + p₂) (n₁ + n₂) - (min p₁ n₁ + min p₂ n₂)) := by
  linarith [buffer_charge_accounting p₁ n₁, buffer_charge_accounting p₂ n₂,
    buffer_charge_accounting (p₁ + p₂) (n₁ + n₂)]

#print axioms buffer_charge_accounting
#print axioms buffer_merge_accounting
end RiemannResearch

namespace RiemannResearch

/-- A truncated signed orbit changes its absolute residual by at most the omitted mass. -/
theorem buffer_truncation_abs_error (a b : ℝ) :
    abs (|a + b| - |a|) ≤ |b| := by
  rw [abs_le]
  constructor
  · have h := abs_add_le (a + b) (-b)
    rw [add_neg_cancel_right, abs_neg] at h
    linarith
  · linarith [abs_add_le a b]

/-- Factoring the two-diagonal, two-off-diagonal contribution of each chosen prime. -/
theorem buffer_sawtooth_covariance_factor {ι : Type*} (s : Finset ι) (a : ι → ℝ) :
    (2 : ℝ) ^ s.card * (∑ t ∈ s.powerset, (-1 : ℝ) ^ t.card * ∏ i ∈ t, a i) =
      ∏ i ∈ s, (2 - 2 * a i) := by
  rw [weighted_divisor_orbit_signed]
  calc
    _ = (∏ _ ∈ s, (2 : ℝ)) * ∏ i ∈ s, (1 - a i) := by rw [Finset.prod_const]
    _ = _ := by
      rw [← Finset.prod_mul_distrib]
      apply Finset.prod_congr rfl
      intro i _
      ring

#print axioms buffer_truncation_abs_error
#print axioms buffer_sawtooth_covariance_factor
end RiemannResearch

namespace RiemannResearch

/-- Uniform lower and upper symbol bounds for finite weighted real delay factors. -/
theorem prime_delay_symbol_bounds {ι : Type*} (s : Finset ι) (w a θ : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (ha : ∀ i ∈ s, 0 ≤ a i) :
    (∑ i ∈ s, w i * (1 - a i) ^ 2) ≤
      (∑ i ∈ s, w i * (1 + a i ^ 2 - 2 * a i * Real.cos (θ i))) ∧
    (∑ i ∈ s, w i * (1 + a i ^ 2 - 2 * a i * Real.cos (θ i))) ≤
      ∑ i ∈ s, w i * (1 + a i) ^ 2 := by
  constructor
  · apply Finset.sum_le_sum
    intro i hi
    apply mul_le_mul_of_nonneg_left _ (hw i hi)
    have h := mul_nonneg (ha i hi) (sub_nonneg.mpr (Real.cos_le_one (θ i)))
    nlinarith only [h]
  · apply Finset.sum_le_sum
    intro i hi
    apply mul_le_mul_of_nonneg_left _ (hw i hi)
    have h := mul_nonneg (ha i hi) (add_nonneg
      (by linarith [Real.neg_one_le_cos (θ i)] : 0 ≤ Real.cos (θ i) + 1) (le_refl (0 : ℝ)))
    nlinarith only [h]

/-- The diagonal and signed terms of the squared energy change across a jump. -/
theorem arithmetic_jump_energy_change (x a : ℝ) :
    (x + a) ^ 2 - x ^ 2 = a ^ 2 + 2 * a * x := by
  ring

#print axioms prime_delay_symbol_bounds
#print axioms arithmetic_jump_energy_change
end RiemannResearch

namespace RiemannResearch

open Filter Set MeasureTheory
open scoped Topology BigOperators

/-- Telescoping a damped recurrence controls the accumulated state energy. -/
theorem damped_recurrence_sum (V Q : ℕ → ℝ) (r C : ℝ)
    (hV : ∀ j, 0 ≤ V j) (hstep : ∀ j, V (j + 1) ≤ r * V j + C * Q j)
    (N : ℕ) :
    (1 - r) * (∑ j ∈ Finset.range N, V j) ≤
      V 0 + C * ∑ j ∈ Finset.range N, Q j := by
  have h (n : ℕ) :
      (1 - r) * (∑ j ∈ Finset.range n, V j) + V n ≤
        V 0 + C * ∑ j ∈ Finset.range n, Q j := by
    induction n with
    | zero => simp
    | succ n ih =>
        rw [Finset.sum_range_succ, Finset.sum_range_succ]
        linarith only [ih, hstep n]
  exact (le_add_of_nonneg_right (hV N)).trans (h N)

/-- State and local injection bounds together control the sum of interval energies. -/
theorem damped_recurrence_interval_sum (V Q E : ℕ → ℝ) (r C a b : ℝ)
    (hr : r < 1) (ha : 0 ≤ a) (hV : ∀ j, 0 ≤ V j)
    (hstep : ∀ j, V (j + 1) ≤ r * V j + C * Q j)
    (hE : ∀ j, E j ≤ a * V j + b * Q j) (N : ℕ) :
    (1 - r) * (∑ j ∈ Finset.range N, E j) ≤
      a * V 0 + (a * C + (1 - r) * b) * ∑ j ∈ Finset.range N, Q j := by
  have hs := Finset.sum_le_sum (fun j _ => hE j) (s := Finset.range N)
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum] at hs
  have h := mul_le_mul_of_nonneg_left hs (sub_nonneg.mpr hr.le)
  have hVsum := mul_le_mul_of_nonneg_left (damped_recurrence_sum V Q r C hV hstep N) ha
  linarith only [h, hVsum]

/-- A single exponential upper bound on the injection propagates to the state. -/
theorem damped_recurrence_exp_bound (V Q : ℕ → ℝ) (r C ε B : ℝ)
    (hr0 : 0 ≤ r) (hr : r < 1) (hC : 0 ≤ C) (hε : 0 ≤ ε) (hB : 0 ≤ B)
    (hV : 0 ≤ V 0) (hstep : ∀ j, V (j + 1) ≤ r * V j + C * Q j)
    (hQ : ∀ j, Q j ≤ B * Real.exp (ε * j)) :
    ∃ M : ℝ, 0 ≤ M ∧ ∀ j, V j ≤ M * Real.exp (ε * j) := by
  let M := V 0 + C * B / (1 - r)
  have hr1 : 0 < 1 - r := sub_pos.mpr hr
  have hdiff : 0 ≤ C * B / (1 - r) := div_nonneg (mul_nonneg hC hB) hr1.le
  have hM : 0 ≤ M := add_nonneg hV hdiff
  have hcoeff : r * M + C * B ≤ M := by
    have hmul : (C * B / (1 - r)) * (1 - r) = C * B := div_mul_cancel₀ _ hr1.ne'
    dsimp [M]
    nlinarith only [hmul, mul_nonneg hr1.le hV]
  refine ⟨M, hM, ?_⟩
  intro j
  induction j with
  | zero =>
      simp only [Nat.cast_zero, mul_zero, Real.exp_zero, mul_one, M]
      linarith only [hdiff]
  | succ j ih =>
      calc
        _ ≤ r * V j + C * Q j := hstep j
        _ ≤ r * (M * Real.exp (ε * j)) + C * (B * Real.exp (ε * j)) :=
          add_le_add (mul_le_mul_of_nonneg_left ih hr0) (mul_le_mul_of_nonneg_left (hQ j) hC)
        _ = (r * M + C * B) * Real.exp (ε * j) := by ring
        _ ≤ M * Real.exp (ε * j) := mul_le_mul_of_nonneg_right hcoeff (Real.exp_nonneg _)
        _ ≤ _ := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr
          (mul_le_mul_of_nonneg_left (by exact_mod_cast Nat.le_succ j) hε)) hM

/-- Subexponential bounds on block masses yield integrability at every positive damping rate. -/
theorem integrableOn_chebyshevWave_of_subexponential_blocks
    (h : ∀ ε : ℝ, 0 < ε → ∃ B : ℝ, ∀ᶠ n : ℕ in atTop,
      (∫ u in Icc (n : ℝ) ((n : ℝ) + 1), chebyshevWave u ^ 2) ≤ B * Real.exp (ε * n))
    (δ : ℝ) (hδ : 0 < δ) :
    IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Ici 0) := by
  obtain ⟨B, hB⟩ := h (δ / 2) (by linarith)
  let F (u : ℝ) := chebyshevWave u ^ 2 * Real.exp (-δ * u)
  let J (n : ℕ) := Icc (n : ℝ) ((n : ℝ) + 1)
  have hcover : (⋃ n, J n) = Ici 0 := by
    ext u
    simp only [mem_iUnion, mem_Ici]
    constructor
    · rintro ⟨n, hu⟩
      exact (Nat.cast_nonneg n).trans hu.1
    · intro hu
      exact ⟨⌊u⌋₊, Nat.floor_le hu, (Nat.lt_floor_add_one u).le⟩
  have hJi (n : ℕ) : IntegrableOn F (J n) :=
    integrableOn_chebyshevWave_damped_sq_Icc _ _ δ (Nat.cast_nonneg n) hδ.le
  have hsum : Summable (fun n : ℕ => ∫ u in J n, ‖F u‖) := by
    have hs : Summable (fun n : ℕ => B * Real.exp (-(δ / 2) * (n : ℝ))) := by
      simpa only [pow_zero, one_mul] using
        (Real.summable_pow_mul_exp_neg_nat_mul 0 (show 0 < δ / 2 by linarith)).mul_left B
    apply Summable.of_norm_bounded_eventually_nat _ hs
    filter_upwards [hB] with n hn
    have hi : IntegrableOn (fun u => chebyshevWave u ^ 2) (J n) :=
      integrableOn_chebyshevWave_sq_Icc _ _ (Nat.cast_nonneg n)
    rw [Real.norm_of_nonneg (integral_nonneg (fun _ => norm_nonneg _))]
    calc
      _ ≤ ∫ u in J n, Real.exp (-δ * (n : ℝ)) * chebyshevWave u ^ 2 := by
        apply integral_mono_ae (hJi n).norm (hi.const_mul _)
        filter_upwards [ae_restrict_mem (s := J n) measurableSet_Icc] with u hu
        rw [show F u = chebyshevWave u ^ 2 * Real.exp (-δ * u) by rfl,
          Real.norm_of_nonneg (mul_nonneg (sq_nonneg _) (Real.exp_nonneg _)),
          mul_comm (chebyshevWave u ^ 2)]
        exact mul_le_mul_of_nonneg_right
          (Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left hu.1 (neg_nonpos.mpr hδ.le)))
          (sq_nonneg _)
      _ = Real.exp (-δ * (n : ℝ)) * ∫ u in J n, chebyshevWave u ^ 2 := integral_const_mul _ _
      _ ≤ Real.exp (-δ * (n : ℝ)) * (B * Real.exp (δ / 2 * n)) :=
        mul_le_mul_of_nonneg_left hn (Real.exp_nonneg _)
      _ = _ := by rw [← mul_assoc, mul_comm _ B, mul_assoc, ← Real.exp_add]; congr 2; ring
  rw [← hcover]
  exact integrableOn_iUnion_of_summable_integral_norm hJi hsum

/-- Exponent zero for the continuous cumulative energy of the actual wave. -/
def chebyshevEnergyGrowthZero : Prop :=
  Tendsto (fun L : ℝ => Real.log (1 + ∫ u in Icc 0 L, chebyshevWave u ^ 2) / L)
    atTop (𝓝 0)

/-- Finite positively damped energies are equivalent to zero cumulative logarithmic rate. -/
theorem chebyshevEnergyGrowthZero_iff_damped :
    chebyshevEnergyGrowthZero ↔ ∀ δ : ℝ, 0 < δ →
      IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Ici 0) := by
  constructor
  · intro hg
    apply integrableOn_chebyshevWave_of_subexponential_blocks
    intro ε hε
    have hlim := (tendsto_order.mp hg).2 ε hε
    obtain ⟨L₀, hL₀⟩ := eventually_atTop.mp hlim
    obtain ⟨n₀, hn₀⟩ := exists_nat_ge L₀
    refine ⟨Real.exp ε, ?_⟩
    filter_upwards [eventually_ge_atTop n₀] with n hn
    have hL : 0 < (n : ℝ) + 1 := by positivity
    have hn' : (n₀ : ℝ) ≤ n := by exact_mod_cast hn
    have hlog := (div_lt_iff₀ hL).mp (hL₀ ((n : ℝ) + 1) (by linarith))
    have hmass := Real.exp_lt_exp.mpr hlog
    rw [Real.exp_log (by
      have hi : 0 ≤ ∫ u in Icc (0 : ℝ) ((n : ℝ) + 1), chebyshevWave u ^ 2 :=
        integral_nonneg (fun _ => sq_nonneg _)
      linarith)] at hmass
    have hle : (∫ u in Icc (n : ℝ) ((n : ℝ) + 1), chebyshevWave u ^ 2) ≤
        ∫ u in Icc (0 : ℝ) ((n : ℝ) + 1), chebyshevWave u ^ 2 :=
      setIntegral_mono_set (integrableOn_chebyshevWave_sq_Icc 0 _ le_rfl)
        (Eventually.of_forall fun _ => sq_nonneg _) (Icc_subset_Icc_left (Nat.cast_nonneg n)).eventuallyLE
    calc
      _ ≤ ∫ u in Icc (0 : ℝ) ((n : ℝ) + 1), chebyshevWave u ^ 2 := hle
      _ ≤ Real.exp (ε * ((n : ℝ) + 1)) := by linarith only [hmass]
      _ = _ := by rw [← Real.exp_add]; congr 1; ring
  · intro h
    unfold chebyshevEnergyGrowthZero
    apply tendsto_order.mpr
    constructor
    · intro ε hε
      filter_upwards [eventually_ge_atTop (1 : ℝ)] with L hL
      exact hε.trans_le (div_nonneg (Real.log_nonneg (by
        have hi : 0 ≤ ∫ u in Icc (0 : ℝ) L, chebyshevWave u ^ 2 :=
          integral_nonneg (fun _ => sq_nonneg _)
        linarith)) (by linarith))
    · intro ε hε
      let δ := ε / 2
      have hδ : 0 < δ := by dsimp [δ]; linarith
      let F (u : ℝ) := chebyshevWave u ^ 2 * Real.exp (-δ * u)
      let C := ∫ u in Ici (0 : ℝ), F u
      have hF : IntegrableOn F (Ici 0) := h δ hδ
      have hC : 0 ≤ C := integral_nonneg (fun _ => mul_nonneg (sq_nonneg _) (Real.exp_nonneg _))
      have hthreshold : ∀ᶠ L : ℝ in atTop, max 1 ((Real.log (1 + C) + 1) / δ) ≤ L :=
        eventually_ge_atTop _
      filter_upwards [hthreshold] with L hL
      have hLpos : 0 < L := zero_lt_one.trans_le ((le_max_left _ _).trans hL)
      have hδL : 0 ≤ δ * L := mul_nonneg hδ.le hLpos.le
      have hmass : (∫ u in Icc (0 : ℝ) L, chebyshevWave u ^ 2) ≤ Real.exp (δ * L) * C := by
        have hsubset : Icc (0 : ℝ) L ⊆ Ici 0 := fun _ hu => hu.1
        have hi : IntegrableOn F (Icc (0 : ℝ) L) := hF.mono_set hsubset
        calc
          _ ≤ ∫ u in Icc (0 : ℝ) L, Real.exp (δ * L) * F u := by
            apply integral_mono_ae (integrableOn_chebyshevWave_sq_Icc 0 L le_rfl) (hi.const_mul _)
            filter_upwards [ae_restrict_mem (s := Icc (0 : ℝ) L) measurableSet_Icc] with u hu
            dsimp [F]
            calc
              _ = chebyshevWave u ^ 2 * 1 := by rw [mul_one]
              _ ≤ chebyshevWave u ^ 2 * Real.exp (δ * L + -δ * u) := by
                apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
                apply Real.one_le_exp_iff.mpr
                linarith only [mul_le_mul_of_nonneg_left hu.2 hδ.le]
              _ = _ := by rw [Real.exp_add]; ring
          _ = Real.exp (δ * L) * ∫ u in Icc (0 : ℝ) L, F u := integral_const_mul _ _
          _ ≤ _ := mul_le_mul_of_nonneg_left
            (setIntegral_mono_set hF (Eventually.of_forall fun _ =>
              mul_nonneg (sq_nonneg _) (Real.exp_nonneg _)) hsubset.eventuallyLE) (Real.exp_nonneg _)
      have hlog : Real.log (1 + ∫ u in Icc (0 : ℝ) L, chebyshevWave u ^ 2) ≤
          Real.log (1 + C) + δ * L := by
        rw [← Real.log_exp (δ * L), ← Real.log_mul (by linarith : 1 + C ≠ 0) (Real.exp_ne_zero _)]
        apply Real.log_le_log (by
          have hi : 0 ≤ ∫ u in Icc (0 : ℝ) L, chebyshevWave u ^ 2 :=
            integral_nonneg (fun _ => sq_nonneg _)
          linarith)
        nlinarith only [hmass, Real.one_le_exp_iff.mpr hδL]
      have hstep := (div_le_iff₀ hδ).mp ((le_max_right _ _).trans hL)
      exact (div_lt_iff₀ hLpos).mpr (by dsimp [δ] at *; linarith only [hlog, hstep])

/-- The growth-rate criterion joins the previously verified Mathlib RH equivalence. -/
theorem chebyshevEnergyGrowthZero_iff_RH :
    chebyshevEnergyGrowthZero ↔ RiemannHypothesis :=
  chebyshevEnergyGrowthZero_iff_damped.trans
    (riemannHypothesis_iff_chebyshevWave_damped_energy 0 le_rfl).symm

/-- A damped state recurrence and subexponential injection suffice for zero wave-energy growth. -/
theorem chebyshevEnergyGrowthZero_of_damped_recurrence
    (V Q : ℕ → ℝ) (r C a b : ℝ)
    (hr0 : 0 ≤ r) (hr : r < 1) (hC : 0 ≤ C) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hV : 0 ≤ V 0) (hstep : ∀ j, V (j + 1) ≤ r * V j + C * Q j)
    (hE : ∀ j : ℕ, (∫ u in Icc (j : ℝ) ((j : ℝ) + 1), chebyshevWave u ^ 2) ≤ a * V j + b * Q j)
    (hQ : ∀ ε : ℝ, 0 < ε → ∃ B : ℝ, 0 ≤ B ∧ ∀ j : ℕ, Q j ≤ B * Real.exp (ε * j)) :
    chebyshevEnergyGrowthZero := by
  apply chebyshevEnergyGrowthZero_iff_damped.mpr
  apply integrableOn_chebyshevWave_of_subexponential_blocks
  intro ε hε
  obtain ⟨B, hB, hQB⟩ := hQ ε hε
  obtain ⟨M, _, hM⟩ := damped_recurrence_exp_bound V Q r C ε B hr0 hr hC hε.le hB hV hstep hQB
  exact ⟨a * M + b * B, Eventually.of_forall fun j => (hE j).trans (by
    rw [add_mul, mul_assoc, mul_assoc]
    exact add_le_add (mul_le_mul_of_nonneg_left (hM j) ha)
      (mul_le_mul_of_nonneg_left (hQB j) hb))⟩


/-- The part of the wave in a unit block generated after its left endpoint. -/
noncomputable def chebyshevFreshResponse (j : ℕ) (u : ℝ) : ℝ :=
  chebyshevWave u - Real.exp (-(u - (j : ℝ)) / 2) * chebyshevWave j

/-- The fresh response energy including the terminal state retained after the block. -/
noncomputable def chebyshevFreshEnergy (j : ℕ) : ℝ :=
  (∫ u in Icc (j : ℝ) ((j : ℝ) + 1), chebyshevFreshResponse j u ^ 2) +
    chebyshevFreshResponse j ((j : ℝ) + 1) ^ 2

theorem chebyshevFreshEnergy_bounds (j : ℕ) :
    chebyshevWave ((j : ℝ) + 1) ^ 2 ≤
      (2 * Real.exp (-1)) * chebyshevWave j ^ 2 + 2 * chebyshevFreshEnergy j ∧
    (∫ u in Icc (j : ℝ) ((j : ℝ) + 1), chebyshevWave u ^ 2) ≤
      2 * chebyshevWave j ^ 2 + 2 * chebyshevFreshEnergy j := by
  let I := Icc (j : ℝ) ((j : ℝ) + 1)
  let A (u : ℝ) := Real.exp (-(u - (j : ℝ)) / 2) * chebyshevWave j
  have hA (u : ℝ) (hu : (j : ℝ) ≤ u) : A u ^ 2 ≤ chebyshevWave j ^ 2 := by
    dsimp [A]
    rw [mul_pow]
    apply mul_le_of_le_one_left (sq_nonneg _)
    have hex : Real.exp (-(u - (j : ℝ)) / 2) ≤ 1 :=
      Real.exp_le_one_iff.mpr (by linarith)
    exact pow_le_one₀ (Real.exp_pos _).le hex
  have hW : IntegrableOn (fun u => chebyshevWave u ^ 2) I :=
    integrableOn_chebyshevWave_sq_Icc _ _ (Nat.cast_nonneg j)
  have hc : IntegrableOn (fun _ : ℝ => 2 * chebyshevWave j ^ 2) I :=
    integrableOn_const.2 (Or.inr isCompact_Icc.measure_lt_top)
  have hFresh : IntegrableOn (fun u => chebyshevFreshResponse j u ^ 2) I := by
    have hm : Measurable (chebyshevFreshResponse j) :=
      measurable_chebyshevWave.sub (by fun_prop)
    apply Integrable.mono' ((hW.const_mul (2 : ℝ)).add hc) (hm.pow_const 2).aestronglyMeasurable
    filter_upwards [ae_restrict_mem (s := I) measurableSet_Icc] with u hu
    rw [Real.norm_of_nonneg (sq_nonneg _)]
    change (chebyshevWave u - A u) ^ 2 ≤ 2 * chebyshevWave u ^ 2 + 2 * chebyshevWave j ^ 2
    nlinarith only [sq_nonneg (chebyshevWave u + A u), hA u hu.1]
  have hfi : 0 ≤ ∫ u in I, chebyshevFreshResponse j u ^ 2 :=
    integral_nonneg fun _ => sq_nonneg _
  have hv (u : ℝ) : chebyshevWave u ^ 2 ≤ 2 * A u ^ 2 + 2 * chebyshevFreshResponse j u ^ 2 := by
    change chebyshevWave u ^ 2 ≤ 2 * A u ^ 2 + 2 * (chebyshevWave u - A u) ^ 2
    nlinarith only [sq_nonneg (chebyshevWave u - 2 * A u)]
  constructor
  · have hs := hv ((j : ℝ) + 1)
    have he : A ((j : ℝ) + 1) ^ 2 = Real.exp (-1) * chebyshevWave j ^ 2 := by
      dsimp [A]
      rw [mul_pow, ← Real.exp_nat_mul]
      congr 2
      ring
    rw [he] at hs
    unfold chebyshevFreshEnergy
    linarith only [hs, hfi]
  · change (∫ u in I, chebyshevWave u ^ 2) ≤ _
    calc
      _ ≤ ∫ u in I, (2 * chebyshevWave j ^ 2 + 2 * chebyshevFreshResponse j u ^ 2) := by
        apply integral_mono_ae hW (hc.add (hFresh.const_mul (2 : ℝ)))
        filter_upwards [ae_restrict_mem (s := I) measurableSet_Icc] with u hu
        refine (hv u).trans ?_
        change 2 * A u ^ 2 + 2 * chebyshevFreshResponse j u ^ 2 ≤
          2 * chebyshevWave j ^ 2 + 2 * chebyshevFreshResponse j u ^ 2
        linarith only [hA u hu.1]
      _ = 2 * chebyshevWave j ^ 2 + 2 * ∫ u in I, chebyshevFreshResponse j u ^ 2 := by
        have hvol : volume.real I = 1 := by
          dsimp [I]
          rw [Real.volume_real_Icc_of_le (by linarith)]
          ring
        have hadd := integral_add hc (hFresh.const_mul (2 : ℝ))
        simp only [Pi.add_apply] at hadd
        rw [hadd, setIntegral_const, hvol, integral_const_mul]
        simp
      _ ≤ _ := by
        unfold chebyshevFreshEnergy
        linarith only [sq_nonneg (chebyshevFreshResponse j ((j : ℝ) + 1))]

/-- Decompose the continuous integral into intervals with integer endpoints. -/
private theorem block_integral_sum (f : ℝ → ℝ) (N : ℕ)
    (hf : ∀ j : ℕ, IntegrableOn f (Icc (j : ℝ) ((j : ℝ) + 1))) :
    (∑ j ∈ Finset.range N, ∫ u in Icc (j : ℝ) ((j : ℝ) + 1), f u) =
      ∫ u in Icc (0 : ℝ) (N : ℝ), f u := by
  have hsplit (a b : ℝ) (h : a ≤ b) :
      (∫ u in a..b, f u) = ∫ u in Icc a b, f u := by
    rw [intervalIntegral.integral_of_le h, integral_Icc_eq_integral_Ioc]
  have hs := intervalIntegral.sum_integral_adjacent_intervals
    (a := fun j : ℕ => (j : ℝ)) (n := N) (f := f) (μ := volume) (fun j _ => by
      change IntervalIntegrable f volume (j : ℝ) ((j + 1 : ℕ) : ℝ)
      rw [Nat.cast_add, Nat.cast_one,
        intervalIntegrable_iff_integrableOn_Icc_of_le (le_add_of_nonneg_right zero_le_one)]
      exact hf j)
  calc
    _ = ∑ j ∈ Finset.range N, ∫ u in (j : ℝ)..((j + 1 : ℕ) : ℝ), f u := by
      apply Finset.sum_congr rfl
      intro j _
      rw [Nat.cast_add, Nat.cast_one, hsplit _ _ (le_add_of_nonneg_right zero_le_one)]
    _ = ∫ u in (0 : ℝ)..(N : ℝ), f u := by simpa only [Nat.cast_zero] using hs
    _ = _ := hsplit 0 (N : ℝ) (Nat.cast_nonneg N)

/-- Accumulating the actual block inequalities gives a bound on the continuous integral. -/
theorem chebyshevFreshEnergy_cumulative (N : ℕ) :
    (1 - 2 * Real.exp (-1)) * (∫ u in Icc (0 : ℝ) (N : ℝ), chebyshevWave u ^ 2) ≤
      2 * chebyshevWave 0 ^ 2 +
        (4 + (1 - 2 * Real.exp (-1)) * 2) * ∑ j ∈ Finset.range N, chebyshevFreshEnergy j := by
  have hr : 2 * Real.exp (-1) < 1 := by
    rw [Real.exp_neg, ← div_eq_mul_inv, div_lt_iff₀ (Real.exp_pos _), one_mul]
    linarith only [Real.add_one_lt_exp (x := 1) one_ne_zero]
  have hsum := damped_recurrence_interval_sum (fun j : ℕ => chebyshevWave j ^ 2)
      chebyshevFreshEnergy (fun j : ℕ => ∫ u in Icc (j : ℝ) ((j : ℝ) + 1), chebyshevWave u ^ 2)
      (2 * Real.exp (-1)) 2 2 2 hr (by norm_num)
      (fun _ => sq_nonneg _) (fun j => by
        simpa only [Nat.cast_add, Nat.cast_one] using (chebyshevFreshEnergy_bounds j).1)
      (fun j => (chebyshevFreshEnergy_bounds j).2) N
  have hdecomp := block_integral_sum (fun u => chebyshevWave u ^ 2) N
    (fun j => integrableOn_chebyshevWave_sq_Icc _ _ (Nat.cast_nonneg j))
  rw [hdecomp, Nat.cast_zero, show (2 : ℝ) * 2 = 4 by norm_num] at hsum
  exact hsum

/-- Subexponential fresh injection for the actual wave suffices for Mathlib RH. -/
theorem riemannHypothesis_of_subexponential_fresh_energy
    (h : ∀ ε : ℝ, 0 < ε → ∃ B : ℝ, 0 ≤ B ∧ ∀ j : ℕ,
      chebyshevFreshEnergy j ≤ B * Real.exp (ε * j)) : RiemannHypothesis := by
  apply chebyshevEnergyGrowthZero_iff_RH.mp
  apply chebyshevEnergyGrowthZero_of_damped_recurrence
    (fun j : ℕ => chebyshevWave j ^ 2) chebyshevFreshEnergy (2 * Real.exp (-1)) 2 2 2
  · positivity
  · rw [Real.exp_neg, ← div_eq_mul_inv, div_lt_iff₀ (Real.exp_pos _), one_mul]
    linarith only [Real.add_one_lt_exp (x := 1) one_ne_zero]
  · norm_num
  · norm_num
  · norm_num
  · exact sq_nonneg _
  · intro j
    simpa only [Nat.cast_add, Nat.cast_one] using (chebyshevFreshEnergy_bounds j).1
  · exact fun j => (chebyshevFreshEnergy_bounds j).2
  · exact h

#print axioms damped_recurrence_sum
#print axioms damped_recurrence_interval_sum
#print axioms damped_recurrence_exp_bound
#print axioms integrableOn_chebyshevWave_of_subexponential_blocks
#print axioms chebyshevEnergyGrowthZero_iff_damped
#print axioms chebyshevEnergyGrowthZero_iff_RH
#print axioms chebyshevEnergyGrowthZero_of_damped_recurrence
#print axioms chebyshevFreshEnergy_bounds
#print axioms chebyshevFreshEnergy_cumulative
#print axioms riemannHypothesis_of_subexponential_fresh_energy
end RiemannResearch

namespace RiemannResearch

/-- The log-height of a nonzero integer bounds every collection of local divisibility gains. -/
theorem arithmeticHeight_divisibility_le (a : ℤ) (ha : a ≠ 0)
    (P : Finset ℕ) (e : ℕ → ℕ)
    (hprime : ∀ p ∈ P, p.Prime) (hdvd : ∀ p ∈ P, p ^ e p ∣ a.natAbs) :
    (∑ p ∈ P, (e p : ℝ) * Real.log p) ≤ Real.log a.natAbs := by
  classical
  have hn : a.natAbs ≠ 0 := by simpa using ha
  let f := a.natAbs.factorization
  have hlog (p : ℕ) : 0 ≤ Real.log (p : ℝ) := by
    rcases p.eq_zero_or_pos with rfl | hp
    · simp
    · exact Real.log_nonneg (by exact_mod_cast hp)
  rw [Real.log_nat_eq_sum_factorization, Finsupp.sum]
  change _ ≤ ∑ p ∈ f.support, (f p : ℝ) * Real.log p
  calc
    _ ≤ ∑ p ∈ P, (f p : ℝ) * Real.log p := by
      apply Finset.sum_le_sum
      intro p hp
      exact mul_le_mul_of_nonneg_right
        (by exact_mod_cast ((hprime p hp).pow_dvd_iff_le_factorization hn).mp (hdvd p hp))
        (hlog p)
    _ ≤ ∑ p ∈ f.support, (f p : ℝ) * Real.log p := by
      rw [← Finset.sum_filter_ne_zero]
      apply Finset.sum_le_sum_of_subset_of_nonneg
      · intro p hp
        exact Finsupp.mem_support_iff.mpr (fun h => (Finset.mem_filter.mp hp).2 (by simp [h]))
      · intro p _ _
        exact mul_nonneg (Nat.cast_nonneg _) (hlog p)

/-- Strictly exceeding the Archimedean budget forces an integer to vanish. -/
theorem arithmeticHeight_eq_zero_of_cost_lt (a : ℤ)
    (P : Finset ℕ) (e : ℕ → ℕ)
    (hprime : ∀ p ∈ P, p.Prime) (hdvd : ∀ p ∈ P, p ^ e p ∣ a.natAbs)
    (hcost : Real.log a.natAbs < ∑ p ∈ P, (e p : ℝ) * Real.log p) : a = 0 := by
  by_contra ha
  exact (not_le_of_gt hcost) (arithmeticHeight_divisibility_le a ha P e hprime hdvd)

/-- Leading order only: the four costs and the word-count constraint have optimum 1/2. -/
theorem thetaLift_exponent_feasible_iff (t : ℝ) :
    (∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧
      5 * α + γ ≤ β ∧ 1 - α ≤ t ∧ 1 + α - β ≤ t ∧ α ≤ t ∧ β - 2 * γ ≤ t)
      ↔ 1 / 2 ≤ t := by
  constructor
  · rintro ⟨α, β, γ, _, _, _, _, h₁, _, h₃, _⟩
    linarith
  · intro ht
    refine ⟨1 / 2, 9 / 2, 2, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- A uniform strict improvement contracts any verified initial zero-location bound to 1/2. -/
theorem criticalLine_le_of_iterated_improvement (s θ r : ℝ)
    (hr0 : 0 ≤ r) (hr : r < 1) (hθ : s ≤ θ)
    (hstep : ∀ t : ℝ, s ≤ t → s ≤ 1 / 2 + r * (t - 1 / 2)) : s ≤ 1 / 2 := by
  have hb (n : ℕ) : s ≤ 1 / 2 + r ^ n * (θ - 1 / 2) := by
    induction n with
    | zero => simpa using hθ
    | succ n ih =>
      convert hstep _ ih using 1
      rw [pow_succ]
      ring
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr
  have hlim : Filter.Tendsto (fun n : ℕ => 1 / 2 + r ^ n * (θ - 1 / 2))
      Filter.atTop (nhds (1 / 2 : ℝ)) := by
    simpa using ((ht.mul_const (θ - 1 / 2)).const_add (1 / 2 : ℝ))
  exact le_of_tendsto_of_tendsto' tendsto_const_nhds hlim hb

#print axioms arithmeticHeight_divisibility_le
#print axioms arithmeticHeight_eq_zero_of_cost_lt
#print axioms thetaLift_exponent_feasible_iff
#print axioms criticalLine_le_of_iterated_improvement

end RiemannResearch

namespace RiemannResearch

/-- Pairings in (D_8) and its half-integral coset have an integral numerator after division
by four in doubled coordinates. Integer translates are written using their even sums. -/
theorem e8_doubled_pairing_dvd (a b : Fin 8 → ℤ) (e f : ℤ)
    (ha : Even (∑ i, a i)) (hb : Even (∑ i, b i)) :
    (4 : ℤ) ∣ ∑ i, (2 * a i + e) * (2 * b i + f) := by
  obtain ⟨A, hA⟩ := ha
  obtain ⟨B, hB⟩ := hb
  refine ⟨(∑ i, a i * b i) + f * A + e * B + 2 * e * f, ?_⟩
  calc
    _ = ∑ i : Fin 8, (4 * (a i * b i) + 2 * f * a i + 2 * e * b i + e * f) := by
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = _ := by
      simp only [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const,
        Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, hA, hB]
      ring

/-- Termwise integral pairings provide an integral finite-shell moment in doubled coordinates. -/
theorem e8_shellMoment_integral (shell : Finset (Fin 8 → ℤ)) (b : Fin 8 → ℤ) (f : ℤ)
    (hB : Even (∑ i, b i))
    (hS : ∀ d ∈ shell, ∃ a : Fin 8 → ℤ, ∃ e : ℤ,
      Even (∑ i, a i) ∧ ∀ i, d i = 2 * a i + e)
    (n : ℕ) :
    ∃ c : ℤ, (∑ d ∈ shell, (∑ i, d i * (2 * b i + f)) ^ n) = 4 ^ n * c := by
  classical
  have h (d) (hd : d ∈ shell) : (4 : ℤ) ^ n ∣ (∑ i, d i * (2 * b i + f)) ^ n := by
    obtain ⟨a, e, ha, hcoord⟩ := hS d hd
    simp only [hcoord]
    exact pow_dvd_pow_of_dvd (e8_doubled_pairing_dvd a b e f ha hB) n
  exact Finset.dvd_sum h

#print axioms e8_doubled_pairing_dvd
#print axioms e8_shellMoment_integral

end RiemannResearch

namespace RiemannResearch

open MeasureTheory Set

/-- A finite weighted square excludes zeta zeros to the right of its half-exponent. -/
theorem riemannZeta_ne_zero_of_chebyshevWave_damped_energy (δ : ℝ)
    (hδ : 0 ≤ δ) (hδ₁ : δ ≤ 1)
    (h : IntegrableOn (fun u => chebyshevWave u ^ 2 * Real.exp (-δ * u)) (Ici 0))
    (z : ℂ) (hz : 1 / 2 + δ / 2 < z.re) : riemannZeta z ≠ 0 := by
  let θ : ℝ := 1 / 2 + δ / 2
  have hθ : 0 < θ := by dsimp [θ]; linarith
  have hθ₁ : θ ≤ 1 := by dsimp [θ]; linarith
  let F := complexMellinOn primeError (Ici 0)
  have hF (v : ℂ) (hv : θ < v.re) : AnalyticAt ℂ F v := by
    let ε := (v.re - θ) / 2
    have hε : 0 < ε := div_pos (sub_pos.mpr hv) (by norm_num)
    have hs : IntegrableOn (fun u : ℝ => Real.exp (-(2 * ε) * u)) (Ici 0) :=
      integrableOn_Ici_iff_integrableOn_Ioi.mpr
        (integrableOn_exp_mul_Ioi (by linarith) 0)
    have hw (u : ℝ) :
        primeError (Real.exp u) * Real.exp (-(θ + ε) * u) =
          -((chebyshevWave u * Real.exp (-(δ / 2) * u)) * Real.exp (-ε * u)) := by
      rw [show -(θ + ε) * u = -u / 2 + (-(δ / 2) * u + -ε * u) by dsimp [θ]; ring,
        Real.exp_add, Real.exp_add]
      simp only [chebyshevWave, primeError]
      ring
    have hM : IntegrableOn (fun u => primeError (Real.exp u) * Real.exp (-(θ + ε) * u))
        (Ici 0) := by
      simp_rw [hw]
      apply Integrable.neg
      apply Integrable.mono' ((h.add hs).const_mul (1 / 2 : ℝ))
        ((measurable_chebyshevWave.mul (by fun_prop)).mul (by fun_prop)).aestronglyMeasurable
      apply Filter.Eventually.of_forall
      intro u
      let a := chebyshevWave u * Real.exp (-(δ / 2) * u)
      let b := Real.exp (-ε * u)
      change ‖a * b‖ ≤ (1 / 2 : ℝ) *
        (chebyshevWave u ^ 2 * Real.exp (-δ * u) + Real.exp (-(2 * ε) * u))
      have ha : a ^ 2 = chebyshevWave u ^ 2 * Real.exp (-δ * u) := by
        dsimp [a]
        rw [mul_pow, ← Real.exp_nat_mul]
        congr 2
        ring
      have hb : b ^ 2 = Real.exp (-(2 * ε) * u) := by
        dsimp [b]
        rw [← Real.exp_nat_mul]
        congr 1
        ring
      rw [← ha, ← hb, Real.norm_eq_abs, abs_mul]
      nlinarith only [sq_nonneg (|a| - |b|), sq_abs a, sq_abs b]
    exact complexMellinOn_tail_analyticOnNhd primeError 0 (θ + ε)
      le_rfl measurable_primeError hM v (by
        have he : ε < v.re - θ := half_lt_self (sub_pos.mpr hv)
        simpa only [add_comm] using (lt_sub_iff_add_lt.mp he))
  apply riemannZeta_ne_zero_of_analytic_mellin_formula 0 θ hθ.le hθ₁
    (fun w => -F w) (fun w hw => (hF w hw).neg) _ z hz
  intro w hw
  change -complexMellinOn primeError (Ici 0) w = _
  rw [primeError_mellin_eq_zeta w hw]
  simp only [Complex.ofReal_zero, zero_div]
  ring

#print axioms riemannZeta_ne_zero_of_chebyshevWave_damped_energy

end RiemannResearch

namespace RiemannResearch

open Finset Matrix

/-- A common affine rescaling multiplies the Vandermonde determinant by its full degree. -/
theorem vandermonde_affine_det {R : Type*} [CommRing R] {h : ℕ}
    (u : Fin h → R) (c b : R) :
    (vandermonde (fun i => c + b * u i)).det =
      b ^ h.choose 2 * (vandermonde u).det := by
  rw [show (fun i => c + b * u i) = fun i => b * u i + c by ext i; ring,
    det_vandermonde_add]
  have hm : vandermonde (fun i => b * u i) =
      vandermonde u * diagonal (fun j : Fin h => b ^ (j : ℕ)) := by
    ext i j
    simp [vandermonde_apply, mul_pow, mul_comm]
  have hs : (∑ j : Fin h, (j : ℕ)) = h.choose 2 := by
    simpa only [Finset.sum_range_id, Nat.choose_two_right] using
      (Fin.sum_univ_eq_sum_range (fun j : ℕ => j) h)
  rw [hm, det_mul, det_diagonal, prod_pow_eq_pow_sum, hs, mul_comm]

/-- At the scaling prime, the entire height increase is accounted for by the local valuation. -/
theorem vandermonde_primeScale_balance {h p : ℕ} [hp : Fact p.Prime]
    (u : Fin h → ℤ) (c : ℤ) (a : ℕ) (hu : Function.Injective u) :
    let A := (vandermonde u).det
    let B := (vandermonde (fun i => c + (p : ℤ) ^ a * u i)).det
    padicValInt p B = padicValInt p A + a * h.choose 2 ∧
      Real.log |(B : ℝ)| = Real.log |(A : ℝ)| + (a * h.choose 2 : ℕ) * Real.log p := by
  dsimp
  have hA : (vandermonde u).det ≠ 0 := det_vandermonde_ne_zero_iff.mpr hu
  have hpz : (p : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr hp.out.ne_zero
  rw [vandermonde_affine_det, ← pow_mul]
  constructor
  · rw [padicValInt.mul (pow_ne_zero _ hpz) hA]
    have hpow : padicValInt p ((p : ℤ) ^ (a * h.choose 2)) = a * h.choose 2 := by
      rw [padicValInt, Int.natAbs_pow, Int.natAbs_natCast, padicValNat.pow _ hp.out.ne_zero,
        padicValNat_self, mul_one]
    rw [hpow, add_comm]
  · simp only [Int.cast_mul, Int.cast_pow, Int.cast_natCast, Real.log_abs]
    rw [Real.log_mul (pow_ne_zero _ (Nat.cast_ne_zero.mpr hp.out.ne_zero))
      (Int.cast_ne_zero.mpr hA), Real.log_pow, add_comm]

private theorem padicValInt_finset_prod {ι : Type*} {p : ℕ} [Fact p.Prime]
    (s : Finset ι) (f : ι → ℤ) (hn : ∀ i ∈ s, f i ≠ 0) :
    padicValInt p (∏ i ∈ s, f i) = ∑ i ∈ s, padicValInt p (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    have hs : ∀ j ∈ s, f j ≠ 0 := fun j hj => hn j (Finset.mem_insert_of_mem hj)
    rw [prod_insert hi, sum_insert hi, padicValInt.mul
      (hn _ (Finset.mem_insert_self _ _)) (Finset.prod_ne_zero_iff.mpr hs), ih hs]

/-- Factoring prescribed integral column powers counts each local contribution once. -/
theorem det_padicValInt_column_filtration {ι : Type*} [Fintype ι] [DecidableEq ι]
    {p : ℕ} [hp : Fact p.Prime] (B : Matrix ι ι ℤ) (e : ι → ℕ) (hB : B.det ≠ 0) :
    padicValInt p (B * diagonal (fun j => (p : ℤ) ^ e j)).det =
      padicValInt p B.det + ∑ j, e j := by
  have hpz : (p : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr hp.out.ne_zero
  have hne (j : ι) : (p : ℤ) ^ e j ≠ 0 := pow_ne_zero _ hpz
  rw [det_mul, det_diagonal, padicValInt.mul hB (prod_ne_zero_iff.mpr (fun j _ => hne j)),
    padicValInt_finset_prod _ _ (fun j _ => hne j)]
  simp only [padicValInt, Int.natAbs_pow, Int.natAbs_natCast,
    padicValNat.pow _ hp.out.ne_zero, padicValNat_self, mul_one]

/-- An injective tuple makes the determinant valuation the sum of pair multiplicities. -/
theorem vandermonde_padicValInt {h p : ℕ} [Fact p.Prime]
    (u : Fin h → ℤ) (hu : Function.Injective u) :
    padicValInt p (vandermonde u).det =
      ∑ i : Fin h, ∑ j ∈ Ioi i, padicValInt p (u j - u i) := by
  have hne (i j : Fin h) (hj : j ∈ Ioi i) : u j - u i ≠ 0 :=
    sub_ne_zero.mpr (fun he => (Finset.mem_Ioi.mp hj).ne' (hu he))
  rw [det_vandermonde, padicValInt_finset_prod _ _ (fun i _ => prod_ne_zero_iff.mpr (hne i))]
  exact sum_congr rfl fun i _ => padicValInt_finset_prod _ _ (hne i)

/-- A finite layer cutoff above all pair valuations gives the exact count of congruent pairs. -/
theorem vandermonde_padicValInt_layers {h p : ℕ} [Fact p.Prime]
    (u : Fin h → ℤ) (hu : Function.Injective u) (L : ℕ)
    (hL : ∀ i j : Fin h, i < j → padicValInt p (u j - u i) ≤ L) :
    padicValInt p (vandermonde u).det =
      ∑ k ∈ range L, ∑ i : Fin h,
        ((Ioi i).filter (fun j => (p : ℤ) ^ (k + 1) ∣ u j - u i)).card := by
  classical
  rw [vandermonde_padicValInt u hu]
  simp_rw [Finset.card_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  have hij : i < j := Finset.mem_Ioi.mp hj
  have hne : u j - u i ≠ 0 := sub_ne_zero.mpr (fun he => hij.ne' (hu he))
  simp_rw [padicValInt_dvd_iff, or_iff_right hne, Nat.succ_le_iff]
  rw [← Finset.card_filter]
  have hset : (range L).filter (fun k => k < padicValInt p (u j - u i)) =
      range (padicValInt p (u j - u i)) := by
    ext k
    simp only [mem_filter, mem_range]
    exact ⟨And.right, fun h => ⟨lt_of_lt_of_le h (hL i j hij), h⟩⟩
  rw [hset, card_range]

/-- The specified low-order moments factor as two diagonal matrices and a Vandermonde matrix. -/
theorem lowShellMoments_det (m σ : Fin 3 → ℤ) (K : Fin 3 → ℤ) :
    (Matrix.of (fun i j : Fin 3 => K j * m i ^ ((j : ℕ) + 1) * σ i)).det =
      (∏ i, m i * σ i) * (vandermonde m).det * ∏ j, K j := by
  have hm : Matrix.of (fun i j : Fin 3 => K j * m i ^ ((j : ℕ) + 1) * σ i) =
      diagonal (fun i => m i * σ i) * vandermonde m * diagonal K := by
    ext i j
    simp [vandermonde_apply, pow_succ]
    ring
  rw [hm, det_mul, det_mul, det_diagonal, det_diagonal]

/-- Over the reals an evaluation Gram matrix is positive, and has exactly the same kernel
as the evaluation map. -/
theorem shellGram_posSemidef_and_kernel {s h : Type*} [Fintype s] [Fintype h]
    (E : Matrix s h ℝ) :
    (Eᴴ * E).PosSemidef ∧ ∀ x : h → ℝ, (Eᴴ * E) *ᵥ x = 0 ↔ E *ᵥ x = 0 := by
  refine ⟨posSemidef_conjTranspose_mul_self E, fun x => ⟨?_, ?_⟩⟩
  · intro hx
    have hzero : star x ⬝ᵥ (Eᴴ * E) *ᵥ x = 0 := by rw [hx, dotProduct_zero]
    rwa [← Matrix.mulVec_mulVec, dotProduct_mulVec, vecMul_conjTranspose, star_star,
      dotProduct_star_self_eq_zero] at hzero
  · intro hx
    rw [← Matrix.mulVec_mulVec, hx, mulVec_zero]

/-- The full Gram determinant is nonzero exactly when the evaluation columns are independent. -/
theorem shellGram_det_ne_zero_iff {s h : Type*} [Fintype s] [Fintype h] [DecidableEq h]
    (E : Matrix s h ℝ) : (Eᴴ * E).det ≠ 0 ↔ Function.Injective E.mulVec := by
  rw [← isUnit_iff_ne_zero, ← Matrix.isUnit_iff_isUnit_det, ← Matrix.mulVec_injective_iff_isUnit]
  have hker := (shellGram_posSemidef_and_kernel E).2
  constructor
  · intro h x y hxy
    apply sub_eq_zero.mp
    apply h
    rw [Matrix.mulVec_zero]
    apply (hker (x - y)).mpr
    rw [Matrix.mulVec_sub, hxy, sub_self]
  · intro h x y hxy
    apply sub_eq_zero.mp
    apply h
    rw [Matrix.mulVec_zero]
    apply (hker (x - y)).mp
    rw [Matrix.mulVec_sub, hxy, sub_self]

#print axioms vandermonde_affine_det
#print axioms det_padicValInt_column_filtration
#print axioms vandermonde_primeScale_balance
#print axioms vandermonde_padicValInt
#print axioms vandermonde_padicValInt_layers
#print axioms lowShellMoments_det
#print axioms shellGram_posSemidef_and_kernel
#print axioms shellGram_det_ne_zero_iff

end RiemannResearch

namespace RiemannResearch

open Filter

/-- The normalized zero coordinate at log-base t. -/
noncomputable def circleCoordinate (t : ℝ) (z : ℂ) : ℂ :=
  Complex.exp ((t : ℂ) * (z - (1 / 2 : ℂ)))

theorem circleCoordinate_norm (t : ℝ) (z : ℂ) :
    ‖circleCoordinate t z‖ = Real.exp (t * (z.re - 1 / 2)) := by
  rw [circleCoordinate, Complex.norm_exp]
  congr 1
  simp [Complex.mul_re, Complex.sub_re]

theorem circleCoordinate_pow (t : ℝ) (z : ℂ) (n : ℕ) :
    circleCoordinate t z ^ n = circleCoordinate ((n : ℝ) * t) z := by
  rw [circleCoordinate, ← Complex.exp_nat_mul, circleCoordinate]
  push_cast
  ring_nf

theorem circlePower_comp (m n : ℕ) (w : ℂ) : (w ^ n) ^ m = w ^ (m * n) := by
  rw [← pow_mul, Nat.mul_comm]

theorem circleCoordinate_reflect (t : ℝ) (z : ℂ) :
    circleCoordinate t (1 - (star z)) = (star (circleCoordinate t z))⁻¹ := by
  simp only [circleCoordinate, ← Complex.exp_conj, ← Complex.exp_neg, Complex.star_def,
    map_mul, Complex.conj_ofReal, map_sub, map_div₀, map_one, map_ofNat]
  congr 1
  ring

theorem circleCoordinate_reflect_pow (t : ℝ) (z : ℂ) (n : ℕ) :
    circleCoordinate t (1 - star z) ^ n = (star (circleCoordinate t z ^ n))⁻¹ := by
  rw [circleCoordinate_reflect, inv_pow, star_pow]

/-- Two log-bases with no common nonzero period distinguish the complex parameters. -/
theorem circleCoordinate_pair_injective (t u : ℝ) (ht : t ≠ 0)
    (hperiod : ∀ k l : ℤ, (k : ℝ) * u = (l : ℝ) * t → k = 0) :
    Function.Injective (fun z : ℂ => (circleCoordinate t z, circleCoordinate u z)) := by
  intro z w h
  obtain ⟨k, hk⟩ := Complex.exp_eq_exp_iff_exists_int.mp (congrArg Prod.fst h)
  obtain ⟨l, hl⟩ := Complex.exp_eq_exp_iff_exists_int.mp (congrArg Prod.snd h)
  change (t : ℂ) * (z - 1 / 2) = (t : ℂ) * (w - 1 / 2) +
    (k : ℂ) * (2 * Real.pi * Complex.I) at hk
  change (u : ℂ) * (z - 1 / 2) = (u : ℂ) * (w - 1 / 2) +
    (l : ℂ) * (2 * Real.pi * Complex.I) at hl
  have hku : ((k : ℂ) * u - (l : ℂ) * t) * (2 * Real.pi * Complex.I) = 0 := by
    linear_combination -(u : ℂ) * hk + (t : ℂ) * hl
  have hc : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by norm_num) (Complex.ofReal_ne_zero.mpr Real.pi_ne_zero))
      Complex.I_ne_zero
  have hh := sub_eq_zero.mp ((mul_eq_zero.mp hku).resolve_right hc)
  have hk0 : k = 0 := hperiod k l (by exact_mod_cast hh)
  rw [hk0] at hk
  simp only [Int.cast_zero, zero_mul, add_zero] at hk
  exact sub_left_injective (mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr ht) hk)

/-- Distinct prime bases have no common nonzero imaginary period. -/
theorem circleCoordinate_prime_pair_injective {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hpq : p ≠ q) :
    Function.Injective (fun z : ℂ =>
      (circleCoordinate (Real.log p) z, circleCoordinate (Real.log q) z)) := by
  have hpl : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
  have hql : 0 < Real.log (q : ℝ) := Real.log_pos (by exact_mod_cast hq.one_lt)
  apply circleCoordinate_pair_injective _ _ hpl.ne'
  intro k l h
  have ha := congrArg abs h
  simp only [abs_mul, abs_of_pos hpl, abs_of_pos hql, ← Int.cast_abs,
    ← Int.cast_natAbs] at ha
  have he : ((q : ℝ) ^ k.natAbs) = (p : ℝ) ^ l.natAbs := by
    have hqR : 0 < (q : ℝ) := by exact_mod_cast hq.pos
    have hpR : 0 < (p : ℝ) := by exact_mod_cast hp.pos
    apply Real.log_injOn_pos (Set.mem_Ioi.mpr (pow_pos hqR _))
      (Set.mem_Ioi.mpr (pow_pos hpR _))
    simpa only [Real.log_pow] using ha
  have hn : q ^ k.natAbs = p ^ l.natAbs := by exact_mod_cast he
  have hf := congrArg (fun n : ℕ => n.factorization q) hn
  simp only [hq.factorization_pow, hp.factorization_pow, Finsupp.single_eq_same,
    Finsupp.single_eq_of_ne hpq, mul_one, mul_zero] at hf
  exact Int.natAbs_eq_zero.mp hf

/-- A log-norm bound with sublinear error restricts the real exponent without taking traces. -/
theorem circleCoordinate_re_le_of_sublinear_power (t η : ℝ) (ht : 0 < t) (z : ℂ)
    (err : ℕ → ℝ) (he : Tendsto (fun n : ℕ => err n / (n : ℝ)) atTop (nhds 0))
    (h : ∀ᶠ n : ℕ in atTop, Real.log ‖circleCoordinate t z ^ n‖ ≤ η * (n : ℝ) * t + err n) :
    z.re ≤ 1 / 2 + η := by
  have hb : ∀ᶠ n : ℕ in atTop, t * (z.re - 1 / 2 - η) ≤ err n / (n : ℝ) := by
    filter_upwards [h, eventually_gt_atTop (0 : ℕ)] with n hn hn0
    rw [circleCoordinate_pow, circleCoordinate_norm, Real.log_exp] at hn
    apply (le_div_iff₀ (Nat.cast_pos.mpr hn0)).mpr
    linarith only [hn,
      show t * (z.re - 1 / 2 - η) * (n : ℝ) =
        ((n : ℝ) * t) * (z.re - 1 / 2) - η * (n : ℝ) * t by ring]
  have hh := ge_of_tendsto he hb
  by_contra! htoo
  exact (not_lt_of_ge hh) (mul_pos ht (by linarith only [htoo]))

/-- A two-sided reflected spectrum with sublinear log-norm bounds lies on the critical line. -/
theorem circleCoordinate_re_eq_of_reflected_sublinear_power
    (t : ℝ) (ht : 0 < t) (z : ℂ)
    (h : ∀ w ∈ ({z, 1 - star z} : Set ℂ), ∃ err : ℕ → ℝ,
      Tendsto (fun n : ℕ => err n / (n : ℝ)) atTop (nhds 0) ∧
      ∀ᶠ n : ℕ in atTop, Real.log ‖circleCoordinate t w ^ n‖ ≤ err n) :
    z.re = 1 / 2 := by
  have bound (w : ℂ) (hw : w ∈ ({z, 1 - star z} : Set ℂ)) : w.re ≤ 1 / 2 := by
    obtain ⟨err, he, hb⟩ := h w hw
    simpa using circleCoordinate_re_le_of_sublinear_power t 0 ht w err he (by simpa using hb)
  have hz := bound z (by simp)
  have hr := bound (1 - star z) (by simp)
  simp only [Complex.sub_re, Complex.one_re, Complex.star_def, Complex.conj_re] at hr
  linarith

/-- The unit-circle formulation uses the exact Mathlib predicate for nontrivial zeros. -/
theorem riemannHypothesis_iff_circleCoordinate_norm_one (t : ℝ) (ht : 0 < t) :
    RiemannHypothesis ↔ ∀ z : ℂ, riemannZeta z = 0 →
      (¬ ∃ n : ℕ, z = -2 * (n + 1)) → z ≠ 1 → ‖circleCoordinate t z‖ = 1 := by
  constructor
  · intro h z hz hn h1
    simp [circleCoordinate_norm, h z hz hn h1]
  · intro h z hz hn h1
    have hw := h z hz hn h1
    rw [circleCoordinate_norm, Real.exp_eq_one_iff,
      mul_eq_zero, or_iff_right ht.ne', sub_eq_zero] at hw
    exact hw

#print axioms circleCoordinate_norm
#print axioms circleCoordinate_pow
#print axioms circlePower_comp
#print axioms circleCoordinate_reflect
#print axioms circleCoordinate_reflect_pow
#print axioms circleCoordinate_pair_injective
#print axioms circleCoordinate_prime_pair_injective
#print axioms circleCoordinate_re_le_of_sublinear_power
#print axioms circleCoordinate_re_eq_of_reflected_sublinear_power
#print axioms riemannHypothesis_iff_circleCoordinate_norm_one

end RiemannResearch

namespace RiemannResearch

open Filter

section Readout
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- A nonzero input readout charges both the functional norm and the absolute error. -/
theorem norm_circleCoordinate_pow_le_of_approximate_readout
    (t : ℝ) (z : ℂ) (n : ℕ) (ell : E →L[ℂ] ℂ) (v out : E)
    (hSignal : ell v ≠ 0) (err : ℝ)
    (hErr : ‖circleCoordinate t z ^ n * ell v - ell out‖ ≤ err) :
    ‖circleCoordinate t z ^ n‖ ≤ (‖ell‖ * ‖out‖ + err) / ‖ell v‖ := by
  apply (le_div_iff₀ (norm_pos_iff.mpr hSignal)).mpr
  rw [← norm_mul]
  have hdecomp : circleCoordinate t z ^ n * ell v =
      (circleCoordinate t z ^ n * ell v - ell out) + ell out := by ring
  rw [hdecomp]
  exact (norm_add_le _ _).trans ((add_le_add hErr (ell.le_opNorm out)).trans_eq (add_comm _ _))

/-- Scale-dependent approximate comparisons suffice when their total normalized cost is sublinear
in the logarithm after removing the prescribed growth allowance. -/
theorem circleCoordinate_re_le_of_approximate_readouts
    (t η : ℝ) (ht : 0 < t) (z : ℂ) (ell : ℕ → E →L[ℂ] ℂ) (v out : ℕ → E)
    (err slack : ℕ → ℝ)
    (hslack : Tendsto (fun n : ℕ => slack n / (n : ℝ)) atTop (nhds 0))
    (hSignal : ∀ᶠ n : ℕ in atTop, ell n (v n) ≠ 0)
    (hErr : ∀ᶠ n : ℕ in atTop, ‖circleCoordinate t z ^ n * ell n (v n) - ell n (out n)‖ ≤ err n)
    (hCost : ∀ᶠ n : ℕ in atTop,
      ‖ell n‖ * ‖out n‖ + err n ≤ ‖ell n (v n)‖ * Real.exp (η * (n : ℝ) * t + slack n)) :
    z.re ≤ 1 / 2 + η := by
  apply circleCoordinate_re_le_of_sublinear_power t η ht z slack hslack
  filter_upwards [hSignal, hErr, hCost] with n hsig he hc
  have hm := norm_circleCoordinate_pow_le_of_approximate_readout t z n
    (ell n) (v n) (out n) hsig (err n) he
  have hb : ‖circleCoordinate t z ^ n‖ ≤ Real.exp (η * (n : ℝ) * t + slack n) := by
    apply hm.trans
    apply (div_le_iff₀ (norm_pos_iff.mpr hsig)).mpr
    simpa only [mul_comm] using hc
  have hp : 0 < ‖circleCoordinate t z ^ n‖ := by
    rw [circleCoordinate_pow, circleCoordinate_norm]
    exact Real.exp_pos _
  simpa only [Real.log_exp] using Real.log_le_log hp hb

/-- A fixed nonzero continuous observation transfers a vector growth bound to its zero mode. -/
theorem circleCoordinate_re_le_of_exact_readout
    (t η : ℝ) (ht : 0 < t) (z : ℂ) (ell : E →L[ℂ] ℂ) (v : E) (out : ℕ → E)
    (hSignal : ell v ≠ 0)
    (hEq : ∀ᶠ n : ℕ in atTop, ell (out n) = circleCoordinate t z ^ n * ell v)
    (slack : ℕ → ℝ)
    (hslack : Tendsto (fun n : ℕ => slack n / (n : ℝ)) atTop (nhds 0))
    (hGrowth : ∀ᶠ n : ℕ in atTop, ‖out n‖ ≤ Real.exp (η * (n : ℝ) * t + slack n)) :
    z.re ≤ 1 / 2 + η := by
  have hEll : 0 < ‖ell‖ := norm_pos_iff.mpr (fun hz => hSignal (by simp [hz]))
  have hC : 0 < ‖ell‖ / ‖ell v‖ := div_pos hEll (norm_pos_iff.mpr hSignal)
  let c := Real.log (‖ell‖ / ‖ell v‖)
  have hc : Tendsto (fun n : ℕ => c / (n : ℝ)) atTop (nhds 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have hs : Tendsto (fun n : ℕ => (slack n + c) / (n : ℝ)) atTop (nhds 0) := by
    simpa only [add_div, add_zero] using hslack.add hc
  apply circleCoordinate_re_le_of_approximate_readouts t η ht z (fun _ => ell)
      (fun _ => v) out (fun _ => 0) (fun n => slack n + c) hs
  · exact Eventually.of_forall fun _ => hSignal
  · filter_upwards [hEq] with n hn
    simp [hn]
  · filter_upwards [hGrowth] with n hn
    simp only [add_zero]
    rw [← add_assoc, Real.exp_add, Real.exp_log hC]
    have he : ‖ell v‖ * (Real.exp (η * (n : ℝ) * t + slack n) * (‖ell‖ / ‖ell v‖)) =
        ‖ell‖ * Real.exp (η * (n : ℝ) * t + slack n) := by
      field_simp [norm_ne_zero_iff.mpr hSignal]
      ring
    rw [he]
    exact mul_le_mul_of_nonneg_left hn (norm_nonneg _)

/-- A positive norm preserved on a nonzero eigenvector forces unit modulus. -/
theorem norm_eigenvalue_eq_one_of_norm_conservation
    (V : E →L[ℂ] E) (v : E) (lambda : ℂ) (hv : v ≠ 0)
    (he : V v = lambda • v) (hNorm : ‖V v‖ = ‖v‖) : ‖lambda‖ = 1 := by
  rw [he, norm_smul, ← one_mul ‖v‖] at hNorm
  exact (mul_right_cancel₀ (norm_ne_zero_iff.mpr hv) (by simpa only [one_mul] using hNorm))

/-- A contraction cannot approximate an expansive dual eigenvalue with a vanishing
relative functional residual. -/
theorem dual_eigenvalue_residual_lower_bound (V : E →L[ℂ] E) (ell : E →L[ℂ] ℂ)
    (lambda : ℂ) (hV : ‖V‖ ≤ 1) :
    (‖lambda‖ - 1) * ‖ell‖ ≤ ‖lambda • ell - ell.comp V‖ := by
  have hcomp : ‖ell.comp V‖ ≤ ‖ell‖ := by
    calc
      _ ≤ ‖ell‖ * ‖V‖ := ell.opNorm_comp_le V
      _ ≤ ‖ell‖ * 1 := mul_le_mul_of_nonneg_left hV (norm_nonneg _)
      _ = _ := mul_one _
  have hsum : ‖lambda‖ * ‖ell‖ ≤ ‖lambda • ell - ell.comp V‖ + ‖ell.comp V‖ := by
    calc
      _ = ‖lambda • ell‖ := (norm_smul lambda ell).symm
      _ = ‖(lambda • ell - ell.comp V) + ell.comp V‖ := by rw [sub_add_cancel]
      _ ≤ _ := norm_add_le _ _
  linarith only [sub_mul ‖lambda‖ 1 ‖ell‖, one_mul ‖ell‖, hsum, hcomp]

end Readout

/-- The exponential of a cumulative dissipation bound controls the energy. The
primitive formulation separates the differential estimate from construction of the flow. -/
theorem energy_le_exp_of_deriv_le (energy energy' budget rate : ℝ → ℝ)
    (hE : ∀ t, HasDerivAt energy (energy' t) t)
    (hB : ∀ t, HasDerivAt budget (rate t) t) (hB0 : budget 0 = 0)
    (hI : ∀ t, 0 ≤ t → energy' t ≤ 2 * rate t * energy t)
    (t : ℝ) (ht : 0 ≤ t) :
    energy t ≤ energy 0 * Real.exp (2 * budget t) := by
  let f := fun u => Real.exp (-2 * budget u) * energy u
  let d := fun u => Real.exp (-2 * budget u) *
    (energy' u - 2 * rate u * energy u)
  have hd (u : ℝ) : HasDerivAt f (d u) u := by
    have hc := ((hB u).const_mul (-2)).exp.mul (hE u)
    convert hc using 1
    dsimp [d]
    ring
  have hf : ContinuousOn f (Set.Ici (0 : ℝ)) :=
    fun u _ => (hd u).continuousAt.continuousWithinAt
  have hm : AntitoneOn f (Set.Ici (0 : ℝ)) := by
    apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici _) hf
    · intro u _
      exact (hd u).hasDerivWithinAt
    · intro u hu
      have hu0 : 0 ≤ u := Set.mem_Ici.mp (interior_subset hu)
      exact mul_nonpos_of_nonneg_of_nonpos (Real.exp_nonneg _) (sub_nonpos.mpr (hI u hu0))
  have hb := hm (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr ht) ht
  have hb' : Real.exp (-2 * budget t) * energy t ≤ energy 0 := by
    simpa [f, hB0] using hb
  rw [show -2 * budget t = -(2 * budget t) by ring, Real.exp_neg,
    ← div_eq_inv_mul] at hb'
  exact (div_le_iff₀ (Real.exp_pos _)).mp hb'

#print axioms norm_circleCoordinate_pow_le_of_approximate_readout
#print axioms circleCoordinate_re_le_of_approximate_readouts
#print axioms circleCoordinate_re_le_of_exact_readout
#print axioms norm_eigenvalue_eq_one_of_norm_conservation
#print axioms dual_eigenvalue_residual_lower_bound
#print axioms energy_le_exp_of_deriv_le

end RiemannResearch

namespace RiemannResearch

open Finset

/-- The strict upper dyadic prime product divides the central binomial coefficient. -/
theorem dyadicPrimeProduct_dvd_centralBinom (n : ℕ) :
    (∏ p ∈ Ico (n + 1) (2 * n + 1) with p.Prime, p) ∣ n.centralBinom := by
  apply Finset.prod_primes_dvd
  · intro p hp
    exact (mem_filter.mp hp).2.prime
  · intro p hp
    obtain ⟨hpI, hpPrime⟩ := mem_filter.mp hp
    have hlo : n < p := by have := (mem_Ico.mp hpI).1; omega
    have hhi : p ≤ n + n := by have := (mem_Ico.mp hpI).2; omega
    simpa only [Nat.centralBinom_eq_two_mul_choose, two_mul] using
      hpPrime.dvd_choose_add hlo hlo hhi

/-- The elementary Chebyshev budget and both endpoints of the dyadic interval. -/
theorem dyadicPrimeProduct_le_four_pow (n : ℕ) :
    (∏ p ∈ Ico (n + 1) (2 * n + 1) with p.Prime, p) ≤ n.centralBinom ∧
      n.centralBinom ≤ 4 ^ n := by
  refine ⟨Nat.le_of_dvd (Nat.centralBinom_pos n) (dyadicPrimeProduct_dvd_centralBinom n), ?_⟩
  rcases n.eq_zero_or_pos with rfl | hn
  · simp
  · have he : (2 : ℕ) ^ (2*n) = 4 ^ n := by rw [pow_mul]; rfl
    simpa only [Nat.centralBinom_eq_two_mul_choose, he] using
      (Nat.choose_le_two_pow (2 * n) n (by omega)).le

/-- Each prime in the strict upper dyadic interval contributes exactly one. -/
theorem factorization_centralBinom_of_dyadic {n p : ℕ} (hp : p.Prime)
    (hlo : n < p) (hhi : p ≤ 2 * n) : n.centralBinom.factorization p = 1 := by
  have hd : p ∣ n.centralBinom := by
    simpa only [Nat.centralBinom_eq_two_mul_choose, two_mul] using
      hp.dvd_choose_add hlo hlo (by omega : p ≤ n+n)
  have hlo' := (hp.dvd_iff_one_le_factorization (Nat.centralBinom_ne_zero n)).mp hd
  have hp2 := hp.two_le
  have hlarge : 2 * n < p ^ 2 := by nlinarith
  exact le_antisymm (Nat.factorization_choose_le_one hlarge) hlo'

/-- The archimedean cost and all local natural-number multiplicities scale together. -/
theorem centralBinom_power_height (n m p : ℕ) :
    Real.log ((n.centralBinom ^ m : ℕ) : ℝ) = (m : ℝ) * Real.log n.centralBinom ∧
      (n.centralBinom ^ m).factorization p = m * n.centralBinom.factorization p := by
  simp [Nat.factorization_pow, Real.log_pow]

/-- A circle power relabels integral Laurent exponents. -/
noncomputable def laurentCirclePower (R : Type*) [CommRing R] (m : ℕ) :
    AddMonoidAlgebra R ℤ →+* AddMonoidAlgebra R ℤ :=
  AddMonoidAlgebra.mapDomainRingHom R
    ({ toFun := fun i : ℤ => m • i
       map_zero' := by simp
       map_add' := fun a b => nsmul_add _ _ _ } : ℤ →+ ℤ)

theorem laurentCirclePower_constantCoeff (R : Type*) [CommRing R] (m : ℕ)
    (hm : 0 < m) (P : AddMonoidAlgebra R ℤ) :
    laurentCirclePower R m P 0 = P 0 := by
  have hinj : Function.Injective (fun i : ℤ => m • i) := by
    intro a b h
    simp only [nsmul_eq_mul] at h
    exact mul_left_cancel₀ (Nat.cast_ne_zero.mpr hm.ne') h
  change Finsupp.mapDomain (fun i : ℤ => m • i) P 0 = P 0
  simpa only [smul_zero] using Finsupp.mapDomain_apply hinj P 0

/-- In residue characteristic p the Laurent exponent map agrees with Frobenius. -/
theorem laurentCirclePower_eq_frobenius (p : ℕ) [Fact p.Prime]
    (P : AddMonoidAlgebra (ZMod p) ℤ) :
    laurentCirclePower (ZMod p) p P = P ^ p := by
  let f : ZMod p →+* AddMonoidAlgebra (ZMod p) ℤ := AddMonoidAlgebra.singleZeroRingHom
  have hf : Function.Injective f := by
    intro a b h
    simpa [f, AddMonoidAlgebra.singleZeroRingHom] using congrArg (fun Q : AddMonoidAlgebra _ ℤ => Q 0) h
  letI : CharP (AddMonoidAlgebra (ZMod p) ℤ) p := charP_of_injective_ringHom hf p
  induction P using Finsupp.induction_linear with
  | zero => simp [Fact.out (p := p.Prime).ne_zero]
  | add P Q hP hQ =>
    rw [map_add, hP, hQ, add_pow_char]
  | single j a =>
    change laurentCirclePower (ZMod p) p (AddMonoidAlgebra.single j a) =
      (AddMonoidAlgebra.single j a) ^ p
    rw [AddMonoidAlgebra.single_pow, ZMod.pow_card]
    exact Finsupp.mapDomain_single

/-- One p-power increases an existing p-adic congruence at positive depth. -/
theorem primePower_dvd_pow_sub_pow_succ {R : Type*} [CommRing R] {p k : ℕ}
    (hp : p.Prime) (hk : 0 < k) {x y : R} (h : (p : R)^k ∣ x-y) :
    (p : R)^(k+1) ∣ x^p-y^p := by
  have hle : k + 1 ≤ k * p := by
    have := Nat.mul_le_mul_left k hp.two_le
    omega
  have h₁ : (p : R)^(k+1) ∣ (x-y)^p := by
    apply (pow_dvd_pow _ hle).trans
    simpa only [pow_mul] using pow_dvd_pow_of_dvd h p
  have h₂ : (p : R)^(k+1) ∣ (p : R) * (x-y) := by
    rw [pow_succ, mul_comm ((p : R)^k)]
    exact mul_dvd_mul_left _ h
  simpa only [sub_add_cancel] using Nat.Prime.dvd_add_pow_sub_pow_of_dvd (x-y) y hp h₁ h₂

/-- Iteration lifts a first Frobenius congruence before applying any coefficient readout. -/
theorem frobeniusDifference_primePower_dvd {R : Type*} [CommRing R] {p : ℕ}
    (hp : p.Prime) (a b : R) (h : (p : R) ∣ a^p-b) (k : ℕ) :
    (p : R)^(k+1) ∣ a^(p^(k+1))-b^(p^k) := by
  induction k with
  | zero => simpa using h
  | succ k ih =>
    change (p : R) ^ (k+1+1) ∣ a^(p^(k+1+1))-b^(p^(k+1))
    rw [pow_succ p (k+1), pow_mul a, pow_succ p k, pow_mul b]
    exact primePower_dvd_pow_sub_pow_succ hp (Nat.succ_pos k) ih

/-- A finite height certificate gives its proposed dyadic budget after dividing by the multiplicity. -/
theorem dyadic_logBudget_of_height_certificate (n m : ℕ) (hm : 0 < m)
    (A : ℤ) (hA : A ≠ 0) (C : ℝ)
    (hdvd : ∀ p ∈ ((Ico (n + 1) (2 * n + 1)).filter Nat.Prime), p ^ m ∣ A.natAbs)
    (hHeight : Real.log A.natAbs ≤ (m : ℝ) * n + C * ((n : ℝ) + (m : ℝ)^2)) :
    (∑ p ∈ Ico (n + 1) (2 * n + 1) with p.Prime, Real.log p) ≤
      (n : ℝ) + C * ((n : ℝ) / (m : ℝ) + (m : ℝ)) := by
  have h := (arithmeticHeight_divisibility_le A hA
    ((Ico (n + 1) (2 * n + 1)).filter Nat.Prime) (fun _ => m)
    (fun _ hp => (mem_filter.mp hp).2) hdvd).trans hHeight
  rw [← Finset.mul_sum] at h
  have hmR : 0 < (m : ℝ) := Nat.cast_pos.mpr hm
  apply (mul_le_mul_left hmR).mp
  convert h using 1
  field_simp [hmR.ne']
  <;> ring

#print axioms dyadicPrimeProduct_dvd_centralBinom
#print axioms dyadicPrimeProduct_le_four_pow
#print axioms factorization_centralBinom_of_dyadic
#print axioms centralBinom_power_height
#print axioms laurentCirclePower_constantCoeff
#print axioms laurentCirclePower_eq_frobenius
#print axioms primePower_dvd_pow_sub_pow_succ
#print axioms frobeniusDifference_primePower_dvd
#print axioms dyadic_logBudget_of_height_certificate

end RiemannResearch

namespace RiemannResearch

open Finset

/-- The radial logarithm is linear in logarithmic scale, with opposite slopes at reflected points. -/
theorem log_circleCoordinate_norm_deriv (z : ℂ) (t : ℝ) :
    HasDerivAt (fun u => Real.log ‖circleCoordinate u z‖) (z.re - 1 / 2) t := by
  simp only [circleCoordinate_norm, Real.log_exp]
  simpa only [id_eq, one_mul] using (hasDerivAt_id t).mul_const (z.re - 1 / 2)

theorem log_circleCoordinate_reflected_sum (t : ℝ) (z : ℂ) :
    Real.log ‖circleCoordinate t z‖ + Real.log ‖circleCoordinate t (1 - star z)‖ = 0 := by
  simp only [circleCoordinate_norm, Real.log_exp, Complex.sub_re, Complex.one_re,
    Complex.star_def, Complex.conj_re]
  ring

/-- The numerator and denominator determine the places needed for the rational product formula. -/
def rationalLedgerSupport (a : ℚ) : Finset ℕ :=
  a.num.natAbs.factorization.support ∪ a.den.factorization.support

theorem rationalLedgerSupport_prime {a : ℚ} {p : ℕ} (hp : p ∈ rationalLedgerSupport a) :
    p.Prime := by
  rcases mem_union.mp hp with hn | hd
  · exact Nat.prime_of_mem_primeFactors hn
  · exact Nat.prime_of_mem_primeFactors hd

/-- A rational step balances its signed valuations, with denominator contributions retained. -/
theorem rationalLedger_product_formula (a : ℚ) (ha : a ≠ 0) (P : Finset ℕ)
    (hP : rationalLedgerSupport a ⊆ P) (hprime : ∀ p ∈ P, p.Prime) :
    Real.log |(a : ℝ)| = ∑ p ∈ P, (padicValRat p a : ℝ) * Real.log p := by
  have hn : (a.num : ℝ) ≠ 0 := by
    exact_mod_cast (show a.num ≠ 0 by simpa using ha)
  have hd : (a.den : ℝ) ≠ 0 := by exact_mod_cast a.den_nz
  have hnum : a.num.natAbs.factorization.support ⊆ P := fun _ hp =>
    hP (mem_union_left _ hp)
  have hden : a.den.factorization.support ⊆ P := fun _ hp =>
    hP (mem_union_right _ hp)
  rw [Rat.cast_def, Real.log_abs, Real.log_div hn hd,
    ← Real.log_abs (a.num : ℝ), ← Int.cast_abs, ← Int.cast_natAbs, Real.log_nat_eq_sum_factorization,
    Real.log_nat_eq_sum_factorization, Finsupp.sum_of_support_subset _ hnum _ (by simp),
    Finsupp.sum_of_support_subset _ hden _ (by simp), ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro p hp
  rw [padicValRat_def, padicValInt, ← Nat.factorization_def _ (hprime p hp),
    ← Nat.factorization_def _ (hprime p hp), Int.cast_sub, Int.cast_natCast, Int.cast_natCast,
    sub_mul]

/-- Archimedean impulses telescope along a nonzero rational chain. -/
theorem rationalLedger_archImpulse_sum (a : ℕ → ℚ) (ha : ∀ j, a j ≠ 0) (m : ℕ) :
    (∑ j ∈ range m, Real.log |((a (j + 1) / a j : ℚ) : ℝ)|) =
      Real.log |(a m : ℝ)| - Real.log |(a 0 : ℝ)| := by
  simp_rw [Rat.cast_div, Real.log_abs, Real.log_div
    (Rat.cast_ne_zero.mpr (ha _)) (Rat.cast_ne_zero.mpr (ha _))]
  exact Finset.sum_range_sub (fun j => Real.log (a j : ℝ)) m

/-- At each prime the increments telescope, including negative increments. -/
theorem rationalLedger_localImpulse_sum (p : ℕ) [Fact p.Prime]
    (a : ℕ → ℚ) (ha : ∀ j, a j ≠ 0) (m : ℕ) :
    (∑ j ∈ range m, padicValRat p (a (j + 1) / a j)) =
      padicValRat p (a m) - padicValRat p (a 0) := by
  simp_rw [padicValRat.div (ha _) (ha _)]
  exact Finset.sum_range_sub (fun j => padicValRat p (a j)) m

/-- Closed finite impulse balance for one common set of prime places. -/
theorem rationalLedger_totalImpulse (a : ℕ → ℚ) (ha : ∀ j, a j ≠ 0) (m : ℕ)
    (P : Finset ℕ) (hp : ∀ p ∈ P, p.Prime)
    (hP : ∀ j ∈ range m, rationalLedgerSupport (a (j + 1) / a j) ⊆ P) :
    (∑ j ∈ range m, (Real.log |((a (j + 1) / a j : ℚ) : ℝ)| -
      ∑ p ∈ P, (padicValRat p (a (j + 1) / a j) : ℝ) * Real.log p)) = 0 := by
  apply Finset.sum_eq_zero
  intro j hj
  rw [rationalLedger_product_formula _ (div_ne_zero (ha _) (ha _)) P (hP j hj) hp, sub_self]

/-- Unit determinant permits an expanding diagonal mode. -/
theorem reciprocal_determinant_one_with_expanding_mode (d : ℝ) (hd : 0 < d) :
    (Matrix.diagonal (![Real.exp d, Real.exp (-d)] : Fin 2 → ℝ)).det = 1 ∧
      1 < (Matrix.diagonal (![Real.exp d, Real.exp (-d)] : Fin 2 → ℝ)) 0 0 := by
  constructor
  · rw [Matrix.det_diagonal, Fin.prod_univ_two]
    change Real.exp d * Real.exp (-d) = 1
    rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
  · simpa [Matrix.diagonal_apply] using Real.one_lt_exp_iff.mpr hd

/-- Numerator divisibility is one-sided once the full rational denominator is charged. -/
theorem rationalLedger_numerator_budget (a : ℚ) (ha : a ≠ 0) (P : Finset ℕ)
    (e : ℕ → ℕ) (hp : ∀ p ∈ P, p.Prime)
    (hdvd : ∀ p ∈ P, p ^ e p ∣ a.num.natAbs) :
    (∑ p ∈ P, (e p : ℝ) * Real.log p) ≤ Real.log |(a : ℝ)| + Real.log a.den := by
  have hn : a.num ≠ 0 := by simpa using ha
  have hnR : (a.num : ℝ) ≠ 0 := by exact_mod_cast hn
  have hdR : (a.den : ℝ) ≠ 0 := by exact_mod_cast a.den_nz
  rw [Rat.cast_def, Real.log_abs, Real.log_div hnR hdR, sub_add_cancel,
    ← Real.log_abs (a.num : ℝ), ← Int.cast_abs, ← Int.cast_natAbs]
  exact arithmeticHeight_divisibility_le a.num hn P e hp hdvd

#print axioms log_circleCoordinate_norm_deriv
#print axioms log_circleCoordinate_reflected_sum
#print axioms rationalLedgerSupport_prime
#print axioms rationalLedger_product_formula
#print axioms rationalLedger_archImpulse_sum
#print axioms rationalLedger_localImpulse_sum
#print axioms rationalLedger_totalImpulse
#print axioms reciprocal_determinant_one_with_expanding_mode
#print axioms rationalLedger_numerator_budget

end RiemannResearch

namespace RiemannResearch

/-- The two signed radial rates change by opposite amounts under an antisymmetric coupling. -/
theorem radialCoupling_sum_deriv {P Q : ℝ → ℝ} {K : ℝ → ℝ} {t : ℝ}
    (hp : HasDerivAt P (-K (P t - Q t)) t) (hq : HasDerivAt Q (K (P t - Q t)) t) :
    HasDerivAt (fun u => P u + Q u) 0 t := by
  simpa only [neg_add_cancel] using hp.add hq

/-- At a fixed reflected pair, strict attraction would force zero radial rates. -/
theorem radialFixedPair_eq_zero {p q : ℝ} (K : ℝ → ℝ)
    (hs : p + q = 0) (hK : ∀ d, d ≠ 0 → 0 < d * K d) (hfixed : K (p - q) = 0) :
    p = 0 ∧ q = 0 := by
  have h : p - q = 0 := by
    by_contra hn
    have := hK (p - q) hn
    rw [hfixed, mul_zero] at this
    exact (lt_irrefl 0) this
  constructor <;> linarith

/-- The vertical component of the backward-heat interaction kernel. -/
theorem heatKernel_im (z w : ℂ) :
    (2 / (z - w)).im =
      -(2 * (z.im - w.im)) / ((z.re - w.re)^2 + (z.im - w.im)^2) := by
  rw [Complex.div_im]
  simp [Complex.normSq_apply, pow_two, neg_div]

/-- A conjugate neighbour pair changes the vertical speed by an explicit signed amount. -/
theorem heatConjugateNeighbours (d b c : ℝ)
    (hp : d^2 + (b - c)^2 ≠ 0) (hm : d^2 + (b + c)^2 ≠ 0) :
    -(2 * (b - c)) / (d^2 + (b - c)^2) -
      (2 * (b + c)) / (d^2 + (b + c)^2) =
    -(4 * b * (d^2 + b^2 - c^2)) / ((d^2 + (b - c)^2) * (d^2 + (b + c)^2)) := by
  field_simp
  ring

/-- For the topmost member all individual vertical contributions are inward. -/
theorem heatOtherRoot_vertical_nonpos (d b c : ℝ) (hc : c ≤ b) :
    -(2 * (b - c)) / (d^2 + (b - c)^2) ≤ 0 := by
  apply div_nonpos_of_nonpos_of_nonneg
  · linarith
  · positivity

/-- In the polynomial with roots ±i and ±2i, the inner upper root initially moves up. -/
theorem heatQuartic_inner_vertical_gain :
    - (1 : ℝ) - (2 * (1 - 2)) / ((1 - 2)^2) -
      (2 * (1 + 2)) / ((1 + 2)^2) = 1 / 3 := by norm_num

/-- Antisymmetrizing a pair of vertical impulses yields a nonpositive quadratic contribution. -/
theorem heatPair_radialEnergy_identity (d b c : ℝ) :
    (2 * b) * (-(2 * (b - c)) / (d^2 + (b - c)^2)) +
      (2 * c) * ((2 * (b - c)) / (d^2 + (b - c)^2)) =
    -(4 * (b - c)^2) / (d^2 + (b - c)^2) := by
  simp only [← mul_div_assoc, ← add_div]
  congr 1
  ring

open Polynomial in
/-- On a quadratic, the backward heat exponential stops after the second derivative. -/
theorem heatQuadratic_polynomial (a b t : ℝ) :
    ((X - C a)^2 + C (b^2) : ℝ[X]) -
      C t * derivative (derivative ((X - C a)^2 + C (b^2))) =
      (X - C a)^2 + C (b^2 - 2*t) := by
  have h : derivative ((X - C a)^2 + C (b^2) : ℝ[X]) =
      C 2 * (X - C a) := by
    simp [derivative_pow, mul_comm]
  have h₂ : derivative (derivative ((X - C a)^2 + C (b^2) : ℝ[X])) = C 2 := by
    rw [h, derivative_C_mul]
    simp
  rw [h₂, ← C_mul, add_sub_assoc, ← C_sub, mul_comm t 2]

/-- Coefficientwise Dirichlet heat weights fail multiplicativity at any nonzero time. -/
theorem dirichletHeatWeight_mul_ne {t x y : ℝ} (ht : t ≠ 0) (hx : 1 < x) (hy : 1 < y) :
    Real.exp (t * Real.log (x*y)^2 / 4) ≠
      Real.exp (t * Real.log x^2 / 4) * Real.exp (t * Real.log y^2 / 4) := by
  intro he
  rw [Real.log_mul (by linarith : x ≠ 0) (by linarith : y ≠ 0), ← Real.exp_add] at he
  have h := Real.exp_injective he
  have hpoly : t * (Real.log x + Real.log y)^2 / 4 -
      (t * Real.log x^2 / 4 + t * Real.log y^2 / 4) =
        (t * Real.log x * Real.log y) / 2 := by ring
  have hxy : t * Real.log x * Real.log y = 0 := by linarith
  exact (mul_ne_zero (mul_ne_zero ht (Real.log_pos hx).ne') (Real.log_pos hy).ne') hxy

#print axioms radialCoupling_sum_deriv
#print axioms radialFixedPair_eq_zero
#print axioms heatKernel_im
#print axioms heatConjugateNeighbours
#print axioms heatOtherRoot_vertical_nonpos
#print axioms heatQuartic_inner_vertical_gain
#print axioms heatPair_radialEnergy_identity
#print axioms heatQuadratic_polynomial
#print axioms dirichletHeatWeight_mul_ne

end RiemannResearch

namespace RiemannResearch

/-- A divisor can be removed precisely when its valuation fits in the local surplus. -/
theorem capacity_quotient_preserves_prime_iff {a b p h : ℕ}
    (ha : a ≠ 0) (hp : p.Prime) (hb : b ∣ a) :
    p ^ h ∣ a / b ↔ h + b.factorization p ≤ a.factorization p := by
  have hb0 : b ≠ 0 := by rintro rfl; exact ha (zero_dvd_iff.mp hb)
  have hq : a / b ≠ 0 := (Nat.div_pos (Nat.le_of_dvd ha.bot_lt hb) hb0.bot_lt).ne'
  have hl : b.factorization p ≤ a.factorization p :=
    (Nat.factorization_le_iff_dvd hb0 ha).mpr hb p
  rw [hp.pow_dvd_iff_le_factorization hq, Nat.factorization_div hb, Finsupp.tsub_apply]
  omega

/-- Removing common content supported on small primes leaves all large-prime exponents. -/
theorem capacity_remove_factorial_content {a n k p : ℕ} (hp : p.Prime) (hpn : n < p) :
    (a / Nat.gcd a (n.factorial ^ k)).factorization p = a.factorization p := by
  have hfac : n.factorial.factorization p = 0 := by
    apply Nat.factorization_eq_zero_of_not_dvd
    exact fun h => Nat.not_le_of_lt hpn (hp.dvd_factorial.mp h)
  have hg : (Nat.gcd a (n.factorial ^ k)).factorization p = 0 := by
    have hk : n.factorial ^ k ≠ 0 := pow_ne_zero k (Nat.factorial_ne_zero n)
    have hl := (Nat.factorization_le_iff_dvd (Nat.gcd_ne_zero_right hk) hk).mpr
      (Nat.gcd_dvd_right a (n.factorial ^ k)) p
    simpa [Nat.factorization_pow, hfac] using hl
  simp [Nat.factorization_div (Nat.gcd_dvd_left a _), Finsupp.tsub_apply, hg]

/-- The jump in the Gauss-valuation model is linear in the unramified range. -/
theorem heightTwo_min_eq_succ {q x : ℝ} (hq : 2 ≤ q) (hx : 1 ≤ x) :
    min (1 + x) (q*x) = 1 + x := by
  apply min_eq_left
  nlinarith [mul_nonneg (sub_nonneg.mpr hq) (sub_nonneg.mpr hx)]

/-- Exact reduction of every truncated polynomial iterate when its reduction is a monomial. -/
theorem heightTwo_truncated_iterate_reduce
    {R S : Type*} [CommSemiring R] [CommSemiring S] (f : R →+* S)
    (P : Polynomial R) (q : ℕ) (hP : P.map f = Polynomial.X ^ q) (a : ℕ) :
    (((fun Q : Polynomial R => P.comp Q)^[a]) Polynomial.X).map f =
      Polynomial.X ^ (q ^ a) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [Function.iterate_succ_apply', Polynomial.map_comp, hP, ih,
      Polynomial.X_pow_comp, ← pow_mul, Nat.pow_succ]

/-- A normalized three-variable kernel gains the sum of the three input depths. -/
theorem cmMixedKernel_specialization_dvd {R : Type*} [CommRing R] (p x y z k : R)
    (a b c : ℕ) (hx : p^a ∣ x) (hy : p^b ∣ y) (hz : p^c ∣ z) :
    p^(a+b+c) ∣ x*y*z*k := by
  rw [pow_add, pow_add]
  exact dvd_mul_of_dvd_left (mul_dvd_mul (mul_dvd_mul hx hy) hz) k

#print axioms capacity_quotient_preserves_prime_iff
#print axioms capacity_remove_factorial_content
#print axioms heightTwo_min_eq_succ
#print axioms heightTwo_truncated_iterate_reduce
#print axioms cmMixedKernel_specialization_dvd

end RiemannResearch

namespace RiemannResearch

open MeasureTheory Filter Set Asymptotics
open scoped Topology

theorem regularizedZeta_deriv_one_eq_euler :
    deriv regularizedZeta 1 = (Real.eulerMascheroniConstant : ℂ) := by
  have h := (regularizedZeta_analyticAt 1).differentiableAt.hasDerivAt
  apply tendsto_nhds_unique (hasDerivAt_iff_tendsto_slope.mp h)
  apply tendsto_riemannZeta_sub_one_div.congr'
  filter_upwards [self_mem_nhdsWithin] with z hz
  have hne : z ≠ 1 := hz
  rw [slope_fun_def_field]
  change riemannZeta z - 1 / (z-1) = (regularizedZeta z - regularizedZeta 1) / (z-1)
  rw [(regularizedZeta_eventuallyEq z hne).eq_of_nhds, regularizedZeta_one]
  field_simp [sub_ne_zero.mpr hne]
  ring

/-- Fractional-part summation gives a positive regularized zeta on the positive real axis. -/
theorem regularizedZeta_ne_zero_pos_real (x : ℝ) (hx : 0 < x) :
    regularizedZeta (x : ℂ) ≠ 0 := by
  rcases lt_trichotomy x 1 with hl | rfl | hu
  · rw [regularizedZeta_eq_fract_mellin _ (by simpa using hx)]
    have hInt : complexMellinOn Int.fract (Ici 0) (x : ℂ) =
        ((∫ t in Ici (0 : ℝ), Int.fract (Real.exp t) * Real.exp (-x*t)) : ℂ) := by
      simp only [complexMellinOn, ← integral_complex_ofReal, Complex.ofReal_mul,
        Complex.ofReal_exp, Complex.ofReal_neg]
    have hInt' : complexMellinOn Int.fract (Ici 0) (x : ℂ) =
        Complex.ofReal (∫ t in Ici (0 : ℝ), Int.fract (Real.exp t) * Real.exp (-x*t)) := by rw [hInt]; simp_rw [← Complex.ofReal_mul]; exact integral_complex_ofReal
    rw [hInt', ← Complex.ofReal_one, ← Complex.ofReal_sub, ← Complex.ofReal_mul,
      ← Complex.ofReal_mul, ← Complex.ofReal_sub]
    apply Complex.ofReal_ne_zero.mpr (ne_of_gt ?_)
    have hpos : 0 ≤ ∫ t in Ici (0 : ℝ), Int.fract (Real.exp t) * Real.exp (-x*t) :=
      integral_nonneg fun _ => mul_nonneg (Int.fract_nonneg _) (Real.exp_pos _).le
    nlinarith [mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos hx.le
      (sub_nonpos.mpr hl.le)) hpos]
  · simp
  · have hne : (x : ℂ) ≠ 1 := by exact_mod_cast hu.ne'
    rw [(regularizedZeta_eventuallyEq _ hne).eq_of_nhds]
    exact mul_ne_zero (sub_ne_zero.mpr hne)
      (riemannZeta_ne_zero_of_one_le_re (by simpa using hu.le))

/-- Mellin-side continuation of the smoothed signal. At one the indicated singularity is removable. -/
noncomputable def smoothPrimeTransform (z : ℂ) : ℂ :=
  (1 + (Real.eulerMascheroniConstant : ℂ) -
    (1 + deriv regularizedZeta z / regularizedZeta z) / z) / (z - 1)

theorem smoothPrimeTransform_formula (z : ℂ) (hz0 : z ≠ 0) (hz1 : z ≠ 1)
    (hζ : riemannZeta z ≠ 0) :
    smoothPrimeTransform z =
      (-deriv riemannZeta z / riemannZeta z) / (z*(z-1)) -
      1 / (z-1)^2 + (1 + (Real.eulerMascheroniConstant : ℂ)) / (z-1) := by
  unfold smoothPrimeTransform
  rw [sub_eq_add_neg, ← neg_div, regularizedZeta_mellin_eq z hz0 hz1 hζ]
  simp only [add_div, sub_div, div_div, pow_two]
  ring

private noncomputable def smoothPrimeNumerator (z : ℂ) : ℂ :=
  1 + (Real.eulerMascheroniConstant : ℂ) -
    (1 + deriv regularizedZeta z / regularizedZeta z) / z

private theorem smoothPrimeNumerator_analytic {z : ℂ} (h0 : z ≠ 0)
    (hU : regularizedZeta z ≠ 0) : AnalyticAt ℂ smoothPrimeNumerator z := by
  exact analyticAt_const.sub ((analyticAt_const.add ((regularizedZeta_analyticAt z).deriv.div
    (regularizedZeta_analyticAt z) hU)).div analyticAt_id h0)

theorem smoothPrimeTransform_removable_one :
    ∃ F : ℂ → ℂ, AnalyticAt ℂ F 1 ∧ F =ᶠ[𝓝[≠] 1] smoothPrimeTransform := by
  have hN := smoothPrimeNumerator_analytic (z := 1) one_ne_zero (by simp)
  have hzero : smoothPrimeNumerator 1 = 0 := by
    simp [smoothPrimeNumerator, regularizedZeta_deriv_one_eq_euler]
  by_cases hloc : ∀ᶠ z in 𝓝 (1 : ℂ), smoothPrimeNumerator z = 0
  · refine ⟨0, analyticAt_const, ?_⟩
    filter_upwards [hloc.filter_mono nhdsWithin_le_nhds] with z hz
    change 0 = smoothPrimeNumerator z / (z-1)
    rw [hz, zero_div]
  obtain ⟨n, U, hU, hU0, hEq⟩ := hN.exists_eventuallyEq_pow_smul_nonzero_iff.mpr hloc
  have hn : n ≠ 0 := by
    intro hn
    have h := (show smoothPrimeNumerator =ᶠ[𝓝 (1 : ℂ)] fun z => (z-1)^n • U z from hEq).eq_of_nhds
    simp [hzero, hn] at h
    exact hU0 h.symm
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
  refine ⟨fun z => (z-1)^n * U z, ((analyticAt_id.sub analyticAt_const).pow n).mul hU, ?_⟩
  filter_upwards [hEq.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with z hz hne
  change (z-1)^n * U z = smoothPrimeNumerator z / (z-1)
  rw [hz, smul_eq_mul]
  have hne' : z ≠ (1 : ℂ) := hne
  field_simp [sub_ne_zero.mpr hne', pow_succ]
  ring

#print axioms regularizedZeta_deriv_one_eq_euler
#print axioms regularizedZeta_ne_zero_pos_real
#print axioms smoothPrimeTransform_formula
#print axioms smoothPrimeTransform_removable_one
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter Set Asymptotics
open scoped Topology

/-- Laplace transform of a primitive on the positive ray, with absolute convergence. -/
theorem laplace_primitive (g : ℝ → ℝ) (hg : Measurable g) (z : ℂ) (hz : 0 < z.re)
    (hgInt : IntegrableOn (fun u => g u * Real.exp (-z.re*u)) (Ici 0)) :
    IntegrableOn (fun t => ((∫ u in (0:ℝ)..t, g u) : ℂ) * Complex.exp (-z * (t:ℂ))) (Ici 0) ∧
    (∫ t in Ici (0 : ℝ), ((∫ u in (0:ℝ)..t, g u) : ℂ) * Complex.exp (-z * (t:ℂ))) =
      (∫ u in Ici (0 : ℝ), (g u : ℂ) * Complex.exp (-z*(u:ℂ))) / z := by
  let μ := volume.restrict (Ici (0 : ℝ))
  let H (u t : ℝ) : ℂ :=
    (Ici u).indicator (fun t => (g u : ℂ) * Complex.exp (-z*(t:ℂ))) t
  have hmeas : Measurable (Function.uncurry H) := by
    let S : Set (ℝ × ℝ) := {w | w.1 ≤ w.2}
    have hS : MeasurableSet S := measurableSet_le measurable_fst measurable_snd
    change Measurable (S.indicator (fun w : ℝ × ℝ =>
      (g w.1 : ℂ) * Complex.exp (-z * (w.2 : ℂ))))
    exact ((Complex.continuous_ofReal.measurable.comp (hg.comp measurable_fst)).mul
      (by fun_prop)).indicator hS
  have hExp : ∀ u : ℝ, IntegrableOn (fun t : ℝ => Complex.exp (-z*(t:ℂ))) (Ici u) := fun u =>
    integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_complex_Ioi (a := -z) (by simpa using hz) u)
  have hNorm (u : ℝ) (hu : 0 ≤ u) :
      (∫ t, ‖H u t‖ ∂μ) = |g u * Real.exp (-z.re*u)| / z.re := by
    have hEq : (fun t => ‖H u t‖) =
        (Ici u).indicator (fun t => |g u| * Real.exp (-z.re*t)) := by
      funext t
      by_cases ht : t ∈ Ici u
      · simp [H, ht, norm_mul, Complex.norm_exp, Complex.mul_re, Real.norm_eq_abs]
      · simp [H, ht]
    rw [hEq, integral_indicator measurableSet_Ici, Measure.restrict_restrict measurableSet_Ici,
      inter_eq_left.mpr (Ici_subset_Ici.mpr hu), integral_const_mul, integral_Ici_eq_integral_Ioi]
    rw [integral_exp_mul_Ioi (a := -z.re) (by linarith) u, abs_mul,
      abs_of_pos (Real.exp_pos _)]
    ring
  have hH : Integrable (Function.uncurry H) (μ.prod μ) := by
    refine (integrable_prod_iff hmeas.aestronglyMeasurable).mpr ⟨?_, ?_⟩
    · filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ici] with u hu
      change Integrable (H u) μ
      rw [show H u = (Ici u).indicator (fun t => (g u : ℂ) * Complex.exp (-z*(t:ℂ))) by rfl,
        integrable_indicator_iff measurableSet_Ici]
      change Integrable _ ((volume.restrict (Ici (0:ℝ))).restrict (Ici u))
      rw [Measure.restrict_restrict measurableSet_Ici, inter_eq_left.mpr (Ici_subset_Ici.mpr hu)]
      exact (hExp u).const_mul (g u : ℂ)
    · apply ((hgInt.norm).div_const z.re).congr
      filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ici] with u hu
      simpa [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _)] using (hNorm u hu).symm
  have hInner (t : ℝ) (ht : 0 ≤ t) :
      (∫ u, H u t ∂μ) = ((∫ u in (0:ℝ)..t, g u) : ℂ) * Complex.exp (-z * (t:ℂ)) := by
    have hEq : (fun u => H u t) = (Iic t).indicator
        (fun u => (g u : ℂ) * Complex.exp (-z*(t:ℂ))) := by
      funext u
      by_cases hu : u ≤ t <;> simp [H, hu]
    rw [hEq, integral_indicator measurableSet_Iic, Measure.restrict_restrict measurableSet_Iic,
      Iic_inter_Ici, integral_mul_const, integral_complex_ofReal,
      intervalIntegral.integral_of_le ht]
    rw [← integral_complex_ofReal, integral_Icc_eq_integral_Ioc]
  have hOuter (u : ℝ) (hu : 0 ≤ u) :
      (∫ t, H u t ∂μ) = ((g u : ℂ) * Complex.exp (-z * (u:ℂ))) / z := by
    change (∫ t, (Ici u).indicator _ t ∂μ) = _
    rw [integral_indicator measurableSet_Ici, Measure.restrict_restrict measurableSet_Ici,
      inter_eq_left.mpr (Ici_subset_Ici.mpr hu), integral_const_mul,
      mellin_complex_integral_Ici _ _ hz, mul_div_assoc]
  have hA : (fun t => ∫ u, H u t ∂μ) =ᵐ[μ]
      (fun t => ((∫ u in (0:ℝ)..t, g u) : ℂ) * Complex.exp (-z * (t:ℂ))) := by
    filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ici] with t ht
    exact hInner t ht
  have hB : (fun u => ∫ t, H u t ∂μ) =ᵐ[μ]
      (fun u => ((g u : ℂ) * Complex.exp (-z*(u:ℂ))) / z) := by
    filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ici] with u hu
    exact hOuter u hu
  refine ⟨hH.swap.integral_prod_left.congr hA, ?_⟩
  change (∫ t, _ ∂μ) = (∫ u, _ ∂μ) / z
  rw [← integral_congr_ae hA, ← integral_integral_swap hH, integral_congr_ae hB, integral_div]

#print axioms laplace_primitive
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter Set Asymptotics
open scoped Topology

/-- The logarithmic density of the Chebyshev remainder. -/
noncomputable def smoothPrimeDensity (u : ℝ) : ℝ :=
  -primeError (Real.exp u) * Real.exp (-u)

/-- The smoothed Chebyshev sum in integral coordinates. -/
noncomputable def smoothedPrimeSum (x : ℝ) : ℝ :=
  x * ((∫ u in (0:ℝ)..Real.log x, smoothPrimeDensity u) + (1 + Real.eulerMascheroniConstant))

theorem measurable_smoothPrimeDensity : Measurable smoothPrimeDensity :=
  (measurable_primeError.neg.comp Real.continuous_exp.measurable).mul (by fun_prop)

theorem measurable_smoothedPrimeSum : Measurable smoothedPrimeSum := by
  have hmeas : Measurable (fun t : ℝ => ∫ u in (0:ℝ)..t, smoothPrimeDensity u) := by
    let A : Set (ℝ × ℝ) := {p | 0 < p.1 ∧ p.1 ≤ p.2}
    let B : Set (ℝ × ℝ) := {p | p.2 < p.1 ∧ p.1 ≤ 0}
    have hA : MeasurableSet A :=
      (measurableSet_lt measurable_const measurable_fst).inter (measurableSet_le measurable_fst measurable_snd)
    have hB : MeasurableSet B :=
      (measurableSet_lt measurable_snd measurable_fst).inter (measurableSet_le measurable_fst measurable_const)
    have ha := ((measurable_smoothPrimeDensity.comp measurable_fst).indicator hA).stronglyMeasurable.integral_prod_left' (μ := (volume : Measure ℝ))
    have hb := ((measurable_smoothPrimeDensity.comp measurable_fst).indicator hB).stronglyMeasurable.integral_prod_left' (μ := (volume : Measure ℝ))
    convert ha.measurable.sub hb.measurable using 1
    funext t
    change intervalIntegral smoothPrimeDensity 0 t volume = _
    simp only [intervalIntegral]
    rw [← integral_indicator measurableSet_Ioc, ← integral_indicator measurableSet_Ioc]
    rfl
  exact measurable_id.mul ((hmeas.comp Real.measurable_log).add measurable_const)

theorem smoothedPrimeSum_mellin (z : ℂ) (hz : 1 < z.re) :
    IntegrableOn (fun t => (smoothedPrimeSum (Real.exp t) : ℂ) *
      Complex.exp (-z * (t:ℂ))) (Ici 0) ∧
    complexMellinOn smoothedPrimeSum (Ici 0) z = smoothPrimeTransform z := by
  have hw : 0 < (z-1).re := by simpa using sub_pos.mpr hz
  have hi : IntegrableOn (fun t => primeError (Real.exp t) * Real.exp (-z.re*t)) (Ici 0) := by
    apply (complexMellinOn_integrable_iff primeError (Ici 0) z
      measurable_primeError).mp
    have h := (adjustedPrimeError_mellin 0 0 z zero_le_one hz).1.neg
    apply h.congr
    apply Eventually.of_forall
    intro t
    simp
  have hReal (t : ℝ) : smoothPrimeDensity t * Real.exp (-(z-1).re*t) =
      -(primeError (Real.exp t) * Real.exp (-z.re*t)) := by
    rw [smoothPrimeDensity, neg_mul, neg_mul, mul_assoc, ← Real.exp_add]
    congr 2
    simp only [Complex.sub_re, Complex.one_re]
    ring
  have hInt := hi.neg.congr (Eventually.of_forall fun t => (hReal t).symm)
  obtain ⟨hA, hB⟩ := laplace_primitive smoothPrimeDensity measurable_smoothPrimeDensity (z-1) hw hInt
  have hExp : IntegrableOn (fun t : ℝ => (1 + (Real.eulerMascheroniConstant : ℂ)) *
      Complex.exp (-(z-1)*(t:ℂ))) (Ici 0) :=
    (integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_complex_Ioi (a := -(z-1)) (by simpa using hw) 0)).const_mul _
  have hkernel (t : ℝ) :
      (smoothedPrimeSum (Real.exp t) : ℂ) * Complex.exp (-z*(t:ℂ)) =
      ((∫ u in (0:ℝ)..t, smoothPrimeDensity u) : ℂ) * Complex.exp (-(z-1)*(t:ℂ)) +
      (1 + (Real.eulerMascheroniConstant : ℂ)) * Complex.exp (-(z-1)*(t:ℂ)) := by
    simp only [smoothedPrimeSum, Real.log_exp, Complex.ofReal_mul, Complex.ofReal_add, Complex.ofReal_one]
    have hE : Complex.exp (-(z-1)*(t:ℂ)) =
        Complex.exp (t:ℂ) * Complex.exp (-z*(t:ℂ)) := by
      rw [← Complex.exp_add]; congr 1; ring
    rw [hE, Complex.ofReal_exp, ← intervalIntegral.integral_ofReal]
    ring
  have hker2 (t : ℝ) : (smoothPrimeDensity t : ℂ) * Complex.exp (-(z-1)*(t:ℂ)) =
      -((primeError (Real.exp t) : ℂ) * Complex.exp (-z*(t:ℂ))) := by
    simp only [smoothPrimeDensity, Complex.ofReal_mul, Complex.ofReal_neg, Complex.ofReal_exp]
    rw [neg_mul, neg_mul, mul_assoc, ← Complex.exp_add]
    congr 2
    ring
  refine ⟨(hA.add hExp).congr (Eventually.of_forall fun t => (hkernel t).symm), ?_⟩
  unfold complexMellinOn
  simp_rw [hkernel]
  rw [integral_add hA hExp, hB, integral_const_mul, mellin_complex_integral_Ici _ _ hw]
  simp_rw [hker2, integral_neg]
  rw [← complexMellinOn, primeError_mellin_eq_zeta z hz]
  have hz0 : z ≠ 0 := Complex.ne_zero_of_re_pos (zero_lt_one.trans hz)
  have hz1 : z ≠ 1 := fun he => by simp [he] at hz
  have h := regularizedZeta_mellin_eq z hz0 hz1 (riemannZeta_ne_zero_of_one_le_re hz.le)
  have h' : (1/(z-1) + (deriv riemannZeta z / riemannZeta z)/z) =
      (1 + deriv regularizedZeta z / regularizedZeta z) / z := by
    linear_combination h
  rw [h']
  simp only [Complex.ofReal_zero, mul_zero, Complex.exp_zero, mul_one]
  unfold smoothPrimeTransform
  simp only [sub_div, div_eq_mul_inv, one_mul]
  ring

#print axioms measurable_smoothPrimeDensity
#print axioms measurable_smoothedPrimeSum
#print axioms smoothedPrimeSum_mellin
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Set

/-- The arithmetic-variable Mellin identity for the smoothed Mangoldt sum. -/
theorem smoothedPrimeSum_mellin_arithmetic (z : ℂ) (hz : 1 < z.re) :
    (∫ x in Ioi (1 : ℝ), (smoothedPrimeSum x : ℂ) * (x : ℂ) ^ (-(z+1))) =
      (-deriv riemannZeta z / riemannZeta z) / (z*(z-1)) -
      1/(z-1)^2 + (1+(Real.eulerMascheroniConstant:ℂ))/(z-1) := by
  rw [mellin_integral_comp_exp]
  change complexMellinOn smoothedPrimeSum (Ici 0) z = _
  rw [(smoothedPrimeSum_mellin z hz).2]
  exact smoothPrimeTransform_formula z (Complex.ne_zero_of_re_pos (zero_lt_one.trans hz))
    (fun he => by simp [he] at hz) (riemannZeta_ne_zero_of_one_le_re hz.le)

#print axioms smoothedPrimeSum_mellin_arithmetic
end RiemannResearch

namespace RiemannResearch
open Filter Set
open scoped Topology

set_option maxHeartbeats 800000 in
/-- The smoothed transform has a simple pole at a zeta zero of any positive order. -/
theorem smoothPrimeTransform_at_zero (ρ : ℂ) (hρ : riemannZeta ρ = 0)
    (hρ0 : ρ ≠ 0) (hρ1 : ρ ≠ 1) :
    -((riemannZetaZeroOrder ρ : ℂ) / (ρ*(ρ-1))) ≠ 0 ∧
      ∃ H : ℂ → ℂ, AnalyticAt ℂ H ρ ∧ ∀ᶠ z in 𝓝[≠] ρ,
        smoothPrimeTransform z =
          -((riemannZetaZeroOrder ρ : ℂ) / (ρ*(ρ-1))) / (z-ρ) + H z := by
  obtain ⟨hm, H, hH, hh⟩ := neg_logDeriv_riemannZeta_at_zero ρ hρ hρ1
  let m : ℂ := riemannZetaZeroOrder ρ
  let d (z : ℂ) := z*(z-1)
  have hd : AnalyticAt ℂ d ρ := analyticAt_id.mul (analyticAt_id.sub analyticAt_const)
  have hd0 : d ρ ≠ 0 := mul_ne_zero hρ0 (sub_ne_zero.mpr hρ1)
  have hm0 : m ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hm)
  refine ⟨neg_ne_zero.mpr (div_ne_zero hm0 hd0),
    fun z => H z / d z + m*(z+ρ-1)/(d z*d ρ) - 1/(z-1)^2 +
      (1+(Real.eulerMascheroniConstant : ℂ))/(z-1), ?_, ?_⟩
  · have hlin : AnalyticAt ℂ (fun z : ℂ => z-1) ρ := analyticAt_id.sub analyticAt_const
    exact (((hH.div hd hd0).add ((analyticAt_const.mul
      ((analyticAt_id.add analyticAt_const).sub analyticAt_const)).div
      (hd.mul analyticAt_const) (mul_ne_zero hd0 hd0))).sub
      (analyticAt_const.div (hlin.pow 2) (pow_ne_zero _ (sub_ne_zero.mpr hρ1)))).add
      (analyticAt_const.div hlin (sub_ne_zero.mpr hρ1))
  filter_upwards [hh, self_mem_nhdsWithin, regularizedZeta_eventually_ne_zero ρ,
    eventually_ne_nhdsWithin hρ0, eventually_ne_nhdsWithin hρ1] with z hz hne hU h0 h1
  have hzeta : riemannZeta z ≠ 0 := by
    rw [(regularizedZeta_eventuallyEq z h1).eq_of_nhds] at hU
    exact right_ne_zero_of_mul hU
  rw [smoothPrimeTransform_formula z h0 h1 hzeta, hz]
  have hne' : z ≠ ρ := hne
  have hden : d z ≠ 0 := mul_ne_zero h0 (sub_ne_zero.mpr h1)
  have hdiff : z - ρ ≠ 0 := sub_ne_zero.mpr hne'
  have he : -(m / d ρ) / (z-ρ) + m*(z+ρ-1)/(d z*d ρ) =
      (-m / (z-ρ)) / d z := by
    field_simp [hd0, hden, hdiff]
    dsimp [d]
    ring
  change ((-m / (z-ρ) + H z)/d z) - 1/(z-1)^2 +
    (1+(Real.eulerMascheroniConstant:ℂ))/(z-1) =
    -(m/d ρ)/(z-ρ) + (H z/d z + m*(z+ρ-1)/(d z*d ρ) - 1/(z-1)^2 +
      (1+(Real.eulerMascheroniConstant:ℂ))/(z-1))
  rw [add_div]
  linear_combination -he

#print axioms smoothPrimeTransform_at_zero
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter Set Asymptotics

/-- At all real cutoffs the integral definition is precisely the finite Mangoldt ramp. -/
theorem smoothedPrimeSum_eq_ramp (x : ℝ) (hx : 1 ≤ x) :
    smoothedPrimeSum x =
      (∑ n ∈ Finset.range (⌊x⌋₊ + 1), ArithmeticFunction.vonMangoldt n * (x/n-1)) -
        x * Real.log x + (1+Real.eulerMascheroniConstant)*x := by
  let t := Real.log x
  have ht : 0 ≤ t := Real.log_nonneg hx
  have hxt : x = Real.exp t := (Real.exp_log (zero_lt_one.trans_le hx)).symm
  let S := Finset.range (⌊x⌋₊ + 1)
  let w := ArithmeticFunction.vonMangoldt
  let f (n : ℕ) : ℝ → ℝ :=
    (Ici (Real.log (n:ℝ))).indicator (fun u => w n * Real.exp (-u))
  have hi (n : ℕ) : IntegrableOn (f n) (Icc 0 t) :=
    ((continuous_const.mul (Real.continuous_exp.comp continuous_neg)).continuousOn.integrableOn_Icc).indicator
      measurableSet_Ici
  have hf (u : ℝ) (hu : u ∈ Icc 0 t) :
      smoothPrimeDensity u = (∑ n ∈ S, f n u) - 1 := by
    have hψ := chebyshevPsi_eq_threshold_sum (Real.exp_pos u).le
      ((Real.exp_le_exp.mpr hu.2).trans hxt.symm.le)
    have hE : Real.exp u * Real.exp (-u) = 1 := by rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
    simp only [smoothPrimeDensity, primeError]
    rw [neg_sub, sub_mul, hE, hψ, Finset.sum_mul]
    congr 1
    apply Finset.sum_congr rfl
    intro n _
    rcases n.eq_zero_or_pos with rfl | hn
    · simp [f, w]
    · have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr hn
      have hle : Real.log (n:ℝ) ≤ u ↔ (n:ℝ) ≤ Real.exp u := by
        have h := Real.log_le_log_iff hn' (Real.exp_pos u)
        rwa [Real.log_exp] at h
      by_cases h : Real.log (n:ℝ) ≤ u
      · simp [f, w, h, hle.mp h]
      · have h' : ¬ (n:ℝ) ≤ Real.exp u := fun hh => h (hle.mpr hh)
        simp [f, h, h']
  have hcalc (n : ℕ) (hn : n ∈ S) :
      x * (∫ u in Icc 0 t, f n u) = w n * (x/n-1) := by
    rcases n.eq_zero_or_pos with rfl | hn0
    · simp [w, f]
    have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr hn0
    have hnx : (n:ℝ) ≤ x :=
      (Nat.le_floor_iff (zero_le_one.trans hx)).mp (Nat.le_of_lt_succ (Finset.mem_range.mp hn))
    have hlog : Real.log (n:ℝ) ≤ t := Real.log_le_log hn' hnx
    have hn1 : (1:ℝ) ≤ n := by exact_mod_cast hn0
    change x * (∫ u in Icc 0 t, (Ici (Real.log (n:ℝ))).indicator
      (fun u => w n * Real.exp (-u)) u) = _
    rw [setIntegral_Icc_threshold,
      max_eq_right (Real.log_nonneg hn1), integral_const_mul, integral_Icc_eq_integral_Ioc,
      ← intervalIntegral.integral_of_le hlog]
    have he (u : ℝ) : Real.exp (-u) = Real.exp (-(1:ℝ)*u) := by ring_nf
    simp_rw [he]
    rw [mellin_exp_interval 1 _ _ one_ne_zero]
    simp only [neg_mul, one_mul, Real.exp_neg, Real.exp_log hn', ← hxt]
    have hx0 : x ≠ 0 := (zero_lt_one.trans_le hx).ne'
    field_simp [hx0, hn'.ne']
    ring
  have hs := integrable_finset_sum S (fun n _ => hi n)
  have h1 : IntegrableOn (fun _ : ℝ => (1:ℝ)) (Icc 0 t) :=
    continuous_const.continuousOn.integrableOn_Icc
  have hI :
      (∫ u in (0:ℝ)..t, smoothPrimeDensity u) =
        (∑ n ∈ S, ∫ u in Icc 0 t, f n u) - t := by
    rw [intervalIntegral.integral_of_le ht, ← integral_Icc_eq_integral_Ioc,
      setIntegral_congr_fun measurableSet_Icc hf, integral_sub hs h1,
      integral_finset_sum S (fun n _ => hi n), setIntegral_const, Real.volume_real_Icc]
    simp [max_eq_left ht]
  rw [smoothedPrimeSum, hI]
  have hsum : x * (∑ n ∈ S, ∫ u in Icc 0 t, f n u) =
      ∑ n ∈ S, w n * (x/n-1) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl hcalc
  change x * ((_ - t) + _) = (∑ n ∈ S, w n * (x/n-1)) - x*t + _
  linear_combination hsum

#print axioms smoothedPrimeSum_eq_ramp
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter Set Asymptotics
open scoped Topology

/-- Either choice of sign can be used to obtain a nonnegative adjusted tail. -/
noncomputable def smoothedAdjustment (k C θ : ℝ) (x : ℝ) : ℝ :=
  C * x ^ θ + k * smoothedPrimeSum x

theorem smoothedAdjustment_mellin (k C θ : ℝ) (hθ : θ ≤ 1) (z : ℂ) (hz : 1 < z.re) :
    IntegrableOn (fun t : ℝ => (smoothedAdjustment k C θ (Real.exp t) : ℂ) *
      Complex.exp (-z*(t:ℂ))) (Ici 0) ∧
      complexMellinOn (smoothedAdjustment k C θ) (Ici 0) z =
        (C:ℂ)/(z-(θ:ℂ)) + (k:ℂ)*smoothPrimeTransform z := by
  have hθz : 0 < (z-(θ:ℂ)).re := by simp only [Complex.sub_re, Complex.ofReal_re]; linarith
  have hExp : IntegrableOn (fun t : ℝ => (C:ℂ) * Complex.exp (-(z-(θ:ℂ))*(t:ℂ))) (Ici 0) :=
    (integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_complex_Ioi (a := -(z-(θ:ℂ))) (by simpa using hθz) 0)).const_mul _
  obtain ⟨hi, he⟩ := smoothedPrimeSum_mellin z hz
  have hkernel (t : ℝ) :
      (smoothedAdjustment k C θ (Real.exp t) : ℂ) * Complex.exp (-z*(t:ℂ)) =
      (C:ℂ) * Complex.exp (-(z-(θ:ℂ))*(t:ℂ)) +
      (k:ℂ) * ((smoothedPrimeSum (Real.exp t) : ℂ)*Complex.exp (-z*(t:ℂ))) := by
    simp only [smoothedAdjustment, Complex.ofReal_add, Complex.ofReal_mul, ← Real.exp_mul,
      Complex.ofReal_exp, add_mul, mul_assoc, ← Complex.exp_add]
    congr 4
    ring
  refine ⟨(hExp.add (hi.const_mul (k:ℂ))).congr (Eventually.of_forall fun t => (hkernel t).symm), ?_⟩
  unfold complexMellinOn at he ⊢
  simp_rw [hkernel]
  rw [integral_add hExp (hi.const_mul _), integral_const_mul, integral_const_mul, he,
    mellin_complex_integral_Ici _ _ hθz]
  simp [div_eq_mul_inv]

private theorem regularizedZeta_eq_log_smoothed_adjustment (k C θ : ℝ) (hk : k ≠ 0)
    (z : ℂ) (hθ : θ ≤ 1) (hz : 1 < z.re) :
    (z-1)*(complexMellinOn (smoothedAdjustment k C θ) (Ici 0) z - (C:ℂ)/(z-(θ:ℂ))) /
      (k:ℂ) - (1 + (Real.eulerMascheroniConstant : ℂ)) =
      -1/(z-1) + (-deriv riemannZeta z / riemannZeta z)/z := by
  have hz1 : z ≠ 1 := fun he => by simp [he] at hz
  have h0 := Complex.ne_zero_of_re_pos (zero_lt_one.trans hz)
  have hζ := riemannZeta_ne_zero_of_one_le_re hz.le
  have hK := Complex.ofReal_ne_zero.mpr hk
  rw [(smoothedAdjustment_mellin k C θ hθ z hz).2, add_sub_cancel_left, smoothPrimeTransform]
  rw [← mul_div_assoc, mul_comm (z-1) _, div_mul_cancel₀ _ (sub_ne_zero.mpr hz1),
    mul_div_cancel_left₀ _ hK]
  rw [show (1 + (Real.eulerMascheroniConstant : ℂ) -
      (1 + deriv regularizedZeta z / regularizedZeta z) / z) -
      (1 + (Real.eulerMascheroniConstant : ℂ)) =
      -(1 + deriv regularizedZeta z / regularizedZeta z)/z by ring]
  rw [regularizedZeta_mellin_eq z h0 hz1 hζ]

/-- Either global smoothed one-sided bound excludes all zeta zeros to its right. -/
theorem riemannZeta_ne_zero_of_smoothed_bound (k C θ x₀ : ℝ) (hk : k ≠ 0)
    (hθ0 : 0 ≤ θ) (hθ : θ < 1) (hx₀ : 1 ≤ x₀)
    (hbound : ∀ x ≥ x₀, 0 ≤ smoothedAdjustment k C θ x)
    (ρ : ℂ) (hρ : θ < ρ.re) : riemannZeta ρ ≠ 0 := by
  classical
  let a := Real.log x₀
  have ha : 0 ≤ a := Real.log_nonneg hx₀
  let g := smoothedAdjustment k C θ
  have hg : Measurable g :=
    ((show Measurable (fun x : ℝ => x ^ θ) by fun_prop).const_mul C).add
      (measurable_smoothedPrimeSum.const_mul k)
  have hnonneg : ∀ t ≥ a, 0 ≤ g (Real.exp t) := by
    intro t ht
    apply hbound
    exact (Real.exp_log (zero_lt_one.trans_le hx₀)).symm.le.trans (Real.exp_le_exp.mpr ht)
  have h0a : Ico (0 : ℝ) a ⊆ Ici 0 := fun _ ht => ht.1
  have haa : Ici a ⊆ Ici 0 := Ici_subset_Ici.mpr ha
  let P := complexMellinOn g (Ico 0 a)
  let T := complexMellinOn g (Ici a)
  let F := fun z => P z + T z
  have hp : ∀ z, AnalyticAt ℂ P z := complexMellinOn_prefix_entire g a 2 hg
    (((complexMellinOn_integrable_iff g (Ici 0) (2:ℂ) hg).mp
      (smoothedAdjustment_mellin k C θ hθ.le 2 (by norm_num)).1).mono_set h0a)
  have hfull (z : ℂ) (hz : 1 < z.re) : F z = complexMellinOn g (Ici 0) z := by
    have hI := (smoothedAdjustment_mellin k C θ hθ.le z hz).1
    have hd : Disjoint (Ico (0 : ℝ) a) (Ici a) :=
      Set.disjoint_left.mpr fun _ ht₁ ht₂ => not_lt_of_ge ht₂ ht₁.2
    dsimp [F, P, T, complexMellinOn]
    rw [← setIntegral_union hd measurableSet_Ici (hI.mono_set h0a) (hI.mono_set haa),
      Ico_union_Ici_eq_Ici ha]
  let V (z : ℂ) := (z-1)*(F z - (C:ℂ)/(z-(θ:ℂ))) / (k:ℂ) -
    (1 + (Real.eulerMascheroniConstant : ℂ))
  have hVinit (z : ℂ) (hz : 1 < z.re) :
      V z = (0:ℂ) / (z-(0:ℂ)) - 1/(z-1) + (-deriv riemannZeta z / riemannZeta z)/z := by
    simp only [V, zero_div, zero_sub]
    rw [hfull z hz]
    simpa only [neg_div] using regularizedZeta_eq_log_smoothed_adjustment k C θ hk z hθ.le hz
  have hVana (β : ℝ) (hβ : θ ≤ β) (hf : AnalyticOnNhd ℂ F {z : ℂ | β < z.re}) :
      AnalyticOnNhd ℂ V {z : ℂ | β < z.re} := by
    intro z hz
    have hne : z ≠ (θ:ℂ) := fun he => (not_lt_of_ge hβ) (by simpa [he] using hz)
    exact (((analyticAt_id.sub analyticAt_const).mul ((hf z hz).sub
      (analyticAt_const.div (analyticAt_id.sub analyticAt_const) (sub_ne_zero.mpr hne)))).div
      analyticAt_const (Complex.ofReal_ne_zero.mpr hk)).sub analyticAt_const
  have hana (β : ℝ)
      (hh : ∀ s > β, IntegrableOn (fun t => g (Real.exp t) * Real.exp (-s*t)) (Ici a)) :
      AnalyticOnNhd ℂ F {z : ℂ | β < z.re} := by
    intro z hz
    obtain ⟨s, hs, hsz⟩ := exists_between (show β < z.re from hz)
    exact (hp z).add (complexMellinOn_tail_analyticOnNhd g a s ha hg (hh s hs) z hsz)
  have hc (v : ℝ) (hv : θ < v) :
      IntegrableOn (fun t => g (Real.exp t) * Real.exp (-v*t)) (Ici a) := by
    by_contra hnot
    let S : Set ℝ := {s | IntegrableOn (fun t => g (Real.exp t) * Real.exp (-s*t)) (Ici a)}
    have hS (s : ℝ) (hs : 1 < s) : s ∈ S := by
      simpa only [Complex.ofReal_re] using
        (complexMellinOn_integrable_iff g (Ici a) (s:ℂ) hg).mp
          ((smoothedAdjustment_mellin k C θ hθ.le s (by simpa)).1.mono_set haa)
    have hne : S.Nonempty := ⟨2, hS 2 (by norm_num)⟩
    have hlow (s : ℝ) (hs : s ∈ S) : v ≤ s := by
      by_contra! h
      exact hnot (mellin_integrable_right g a s v ha h.le hg hs)
    have hbdd : BddBelow S := ⟨v, hlow⟩
    let β := sInf S
    have hβv : v ≤ β := le_csInf hne hlow
    have hβθ : θ < β := hv.trans_le hβv
    have hβ1 : β ≤ 1 := by
      apply le_of_not_gt
      intro h
      obtain ⟨s, hs, hs'⟩ := exists_between h
      exact (not_le_of_gt hs') (csInf_le hbdd (hS s hs))
    have hupper (s : ℝ) (hs : β < s) : s ∈ S := by
      obtain ⟨r, hr, hrs⟩ := exists_lt_of_csInf_lt hne hs
      exact mellin_integrable_right g a r s ha hrs.le hg hr
    have hbpos : 0 < β := hθ0.trans_lt hβθ
    have hV := hVana β hβθ.le (hana β hupper)
    have hboundary : ∃ W : ℂ → ℂ, AnalyticAt ℂ W (β:ℂ) ∧ W =ᶠ[𝓝[≠] (β:ℂ)] smoothPrimeTransform := by
      by_cases h : β = 1
      · rw [h, Complex.ofReal_one]
        exact smoothPrimeTransform_removable_one
      · have h0 := Complex.ofReal_ne_zero.mpr hbpos.ne'
        have h1 : (β:ℂ) ≠ 1 := by exact_mod_cast h
        exact ⟨smoothPrimeTransform, (smoothPrimeNumerator_analytic h0
          (regularizedZeta_ne_zero_pos_real β hbpos)).div (analyticAt_id.sub analyticAt_const)
          (sub_ne_zero.mpr h1), EventuallyEq.rfl⟩
    obtain ⟨W, hW, hWeq⟩ := hboundary
    have h_axis : Tendsto (fun s : ℝ => (s:ℂ)) (𝓝[>] β) (𝓝[≠] (β:ℂ)) := by
      apply tendsto_nhdsWithin_iff.mpr
      refine ⟨Complex.continuous_ofReal.continuousAt.tendsto.mono_left nhdsWithin_le_nhds, ?_⟩
      filter_upwards [self_mem_nhdsWithin] with s hs
      exact fun he => (show β < s from hs).ne' (Complex.ofReal_injective he)
    have h_axis1 : ∀ᶠ s : ℝ in 𝓝[>] β, (s:ℂ) ≠ 1 := by
      have hN : ∀ᶠ z : ℂ in 𝓝[≠] (β:ℂ), z ≠ 1 := by
        by_cases h : (β:ℂ) = 1
        · rw [← h]; exact self_mem_nhdsWithin
        · exact eventually_ne_nhdsWithin h
      exact h_axis.eventually hN
    apply mellinTail_not_complex_analyticAt_abscissa g a β ha hg hnonneg hupper
      (fun s hs => csInf_le hbdd hs)
    refine ⟨fun z => (C:ℂ)/(z-(θ:ℂ)) + (k:ℂ)*W z - P z, ?_, ?_⟩
    · have hbne : (β:ℂ) ≠ (θ:ℂ) := by exact_mod_cast hβθ.ne'
      exact ((analyticAt_const.div (analyticAt_id.sub analyticAt_const)
        (sub_ne_zero.mpr hbne)).add (analyticAt_const.mul hW)).sub (hp _)
    · filter_upwards [self_mem_nhdsWithin, h_axis.eventually hWeq, h_axis1] with s hs hWs hs1
      have hbs : β < s := hs
      have hsp : 0 < s := hbpos.trans hbs
      have h0 := Complex.ofReal_ne_zero.mpr hsp.ne'
      have hU := regularizedZeta_ne_zero_pos_real s hsp
      have hEq := adjustedPrimeError_mellin_continuation 0 0 β zero_le_one hβ1 V hV hVinit
        (s:ℂ) (by simpa) h0 h0 hU
      change _ = T (s:ℂ)
      rw [hWs]
      simp only [Complex.ofReal_zero, zero_div, zero_sub, sub_zero, V] at hEq
      unfold smoothPrimeTransform
      have hne : (s:ℂ) ≠ 1 := hs1
      have hK : (k:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hk
      let c := (C:ℂ)/((s:ℂ)-(θ:ℂ))
      let d := (s:ℂ)-1
      let N := 1 + (Real.eulerMascheroniConstant : ℂ) -
        (1 + deriv regularizedZeta (s:ℂ) / regularizedZeta (s:ℂ)) / (s:ℂ)
      have hprod : d * (F (s:ℂ) - c) = (k:ℂ)*N := by
        have h' : d * (F (s:ℂ) - c) / (k:ℂ) = N := by
          dsimp [d,c,N]
          linear_combination hEq
        simpa [mul_comm] using (div_eq_iff hK).mp h'
      have hF : F (s:ℂ) = c + (k:ℂ)*(N/d) := by
        apply mul_left_cancel₀ (sub_ne_zero.mpr hne : d ≠ 0)
        calc
          d * F (s:ℂ) = d*c + (k:ℂ)*N := by linear_combination hprod
          _ = d*(c + (k:ℂ)*(N/d)) := by
            rw [mul_add]
            congr 1
            calc
              (k:ℂ)*N = (k:ℂ)*(N/d*d) := by rw [div_mul_cancel₀ _ (sub_ne_zero.mpr hne : d ≠ 0)]
              _ = d*((k:ℂ)*(N/d)) := by ring
      change c + (k:ℂ)*(N/d) - P (s:ℂ) = T (s:ℂ)
      rw [← hF]
      exact add_sub_cancel_left _ _
  let U (z : ℂ) := (1:ℂ)/(z-(θ:ℂ)) + V z
  have hU : AnalyticOnNhd ℂ U {z : ℂ | θ < z.re} := by
    intro z hz
    have hn : z ≠ (θ:ℂ) := by rintro rfl; simpa using hz
    exact (analyticAt_const.div (analyticAt_id.sub analyticAt_const) (sub_ne_zero.mpr hn)).add
      (hVana θ le_rfl (hana θ hc) z hz)
  refine riemannZeta_ne_zero_of_analytic_mellin_formula 1 θ hθ0 hθ.le U hU ?_ ρ hρ
  intro z hz
  dsimp [U]
  rw [hVinit z hz]
  ring

end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter Set Asymptotics
open scoped Topology

/-- The cancellation at one identifies the total when the remainder is integrable
slightly to the left of one. This hypothesis is automatic under the prime error bound from RH. -/
theorem smoothPrimeDensity_total_of_integrable (v : ℝ) (hv : v < 1)
    (hi : IntegrableOn (fun t => primeError (Real.exp t) * Real.exp (-v*t)) (Ici 0)) :
    (∫ u in Ici (0:ℝ), smoothPrimeDensity u) = -(1 + Real.eulerMascheroniConstant) := by
  let F := complexMellinOn primeError (Ici 0)
  let U (s : ℂ) := (1 + deriv regularizedZeta s / regularizedZeta s) / s
  have hF : ContinuousAt F 1 :=
    (complexMellinOn_tail_analyticOnNhd primeError 0 v le_rfl measurable_primeError hi
      1 (by simpa using hv)).continuousAt
  have hU : ContinuousAt U 1 := by
    exact ((analyticAt_const.add ((regularizedZeta_analyticAt 1).deriv.div
      (regularizedZeta_analyticAt 1) (by simp))).div analyticAt_id one_ne_zero).continuousAt
  have hfU : F =ᶠ[𝓝[{s : ℂ | 1 < s.re}] 1] U := by
    filter_upwards [self_mem_nhdsWithin] with s hs
    change 1 < s.re at hs
    have hn : s ≠ 1 := fun he => by simp [he] at hs
    rw [show F s = _ from primeError_mellin_eq_zeta s hs]
    have h := regularizedZeta_mellin_eq s (Complex.ne_zero_of_re_pos (zero_lt_one.trans hs))
      hn (riemannZeta_ne_zero_of_one_le_re hs.le)
    dsimp [U]
    linear_combination h
  have haxis : Tendsto (fun x : ℝ => (x:ℂ)) (𝓝[>] (1:ℝ)) (𝓝[{s : ℂ | 1 < s.re}] 1) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · simpa only [Complex.ofReal_one] using
        (Complex.continuous_ofReal.tendsto (1:ℝ)).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx
      simpa only [mem_setOf_eq, Complex.ofReal_re] using hx
  have heq := tendsto_nhds_unique
    (((hF.tendsto.mono_left nhdsWithin_le_nhds).congr' hfU).comp haxis)
    ((hU.tendsto.mono_left nhdsWithin_le_nhds).comp haxis)
  have hval : F 1 = (-(∫ u in Ici (0:ℝ), smoothPrimeDensity u) : ℂ) := by
    unfold F complexMellinOn
    rw [← Complex.ofReal_neg, ← integral_neg, ← integral_complex_ofReal]
    apply setIntegral_congr_fun measurableSet_Ici
    intro t _
    simp [smoothPrimeDensity, Complex.ofReal_mul, Complex.ofReal_exp]
  rw [hval] at heq
  simp [U, regularizedZeta_deriv_one_eq_euler] at heq
  exact neg_eq_iff_eq_neg.mp (by exact_mod_cast heq)

theorem smoothedPrimeSum_tail_log (t : ℝ) (ht : 0 ≤ t)
    (hi : IntegrableOn smoothPrimeDensity (Ici 0))
    (hC : (∫ u in Ici (0:ℝ), smoothPrimeDensity u) = -(1 + Real.eulerMascheroniConstant)) :
    smoothedPrimeSum (Real.exp t) = -Real.exp t * (∫ u in Ici t, smoothPrimeDensity u) := by
  have hd : Disjoint (Ico (0:ℝ) t) (Ici t) :=
    Set.disjoint_left.mpr fun _ ha hb => not_lt_of_ge hb ha.2
  have h := setIntegral_union hd measurableSet_Ici
    (hi.mono_set (fun _ hx => hx.1)) (hi.mono_set (Ici_subset_Ici.mpr ht))
  rw [Ico_union_Ici_eq_Ici ht, hC] at h
  rw [smoothedPrimeSum, Real.log_exp, intervalIntegral.integral_of_le ht,
    ← integral_Icc_eq_integral_Ioc, integral_Icc_eq_integral_Ico]
  have he : (∫ u in Ico (0:ℝ) t, smoothPrimeDensity u) +
      (1+Real.eulerMascheroniConstant) = -(∫ u in Ici t, smoothPrimeDensity u) := by linarith
  rw [he]
  ring

set_option maxHeartbeats 600000 in
/-- A two-sided power bound on the remainder transfers to the smoothed sum. -/
theorem smoothedPrimeSum_isBigO_of_primeError (η : ℝ) (hη1 : η < 1)
    (hError : primeError =O[atTop] (fun x => x ^ η)) :
    smoothedPrimeSum =O[atTop] (fun x => x ^ η) := by
  obtain ⟨C, hC, hc⟩ := hError.exists_pos
  obtain ⟨b, hb⟩ := eventually_atTop.mp hc.bound
  let a := Real.log (max 1 b)
  have ha : 0 ≤ a := Real.log_nonneg (le_max_left _ _)
  have hlarge (t : ℝ) (ht : a ≤ t) :
      ‖primeError (Real.exp t)‖ ≤ C * Real.exp (η*t) := by
    have hr := (Real.exp_log (zero_lt_one.trans_le (le_max_left 1 b))).symm.le.trans
      (Real.exp_le_exp.mpr ht)
    have h := hb _ ((le_max_right 1 b).trans hr)
    rwa [Real.norm_of_nonneg (Real.rpow_nonneg (Real.exp_pos _).le _), ← Real.exp_mul, mul_comm t η] at h
  have hweighted (v : ℝ) (hv : η < v) :
      IntegrableOn (fun t => primeError (Real.exp t) * Real.exp (-v*t)) (Ici 0) := by
    have htail : IntegrableOn (fun t => primeError (Real.exp t) * Real.exp (-v*t)) (Ici a) := by
      have hExp := (integrableOn_Ici_iff_integrableOn_Ioi.mpr
        (integrableOn_exp_mul_Ioi (a := η-v) (by linarith) a)).const_mul C
      apply hExp.mono' (((measurable_primeError.comp Real.continuous_exp.measurable).mul
        (by fun_prop)).aestronglyMeasurable)
      filter_upwards [ae_restrict_mem measurableSet_Ici] with t ht
      rw [norm_mul, Real.norm_of_nonneg (Real.exp_pos _).le]
      have h := mul_le_mul_of_nonneg_right (hlarge t ht) (Real.exp_pos (-v*t)).le
      simpa only [mul_assoc, ← Real.exp_add, show η*t + -v*t = (η-v)*t by ring] using h
    have hud : IntegrableOn (fun t => (primeError (Real.exp t):ℂ) * Complex.exp (-(2:ℂ)*(t:ℂ))) (Ici 0) := by
      have h := (adjustedPrimeError_mellin 0 0 2 zero_le_one (by norm_num)).1.neg
      apply h.congr
      exact Eventually.of_forall fun t => by simp
    have hInit : IntegrableOn (fun t => primeError (Real.exp t) * Real.exp (-2*t)) (Ici 0) := by
      convert (complexMellinOn_integrable_iff primeError (Ici 0) (2:ℂ)
        measurable_primeError).mp hud using 1
    have hLocal : IntegrableOn (fun t => primeError (Real.exp t) * Real.exp (-2*t)) (Ico 0 a) :=
      hInit.mono_set (fun _ hx => hx.1)
    have hPrefix : IntegrableOn (fun t => primeError (Real.exp t) * Real.exp (-v*t)) (Ico 0 a) := by
      simpa only [pow_zero, mul_one] using mellin_prefix_moment_integrable primeError a 2 v 0 hLocal
    rw [← Ico_union_Ici_eq_Ici ha]
    exact hPrefix.union htail
  have hInt : IntegrableOn smoothPrimeDensity (Ici 0) := (hweighted 1 hη1).neg.congr
    (Eventually.of_forall fun _ => by simp [smoothPrimeDensity, neg_mul])
  have hTot := smoothPrimeDensity_total_of_integrable ((η+1)/2) (by linarith)
    (hweighted _ (by linarith))
  apply IsBigO.of_bound (C/(1-η))
  filter_upwards [eventually_ge_atTop (Real.exp a)] with x hx
  have hx0 : 0 < x := (Real.exp_pos _).trans_le hx
  let t := Real.log x
  have ht : a ≤ t := by
    apply Real.exp_le_exp.mp
    simpa [t, Real.exp_log hx0] using hx
  change ‖smoothedPrimeSum x‖ ≤ (C/(1-η)) * ‖x^η‖
  have hxt : Real.exp t = x := Real.exp_log hx0
  rw [← hxt, smoothedPrimeSum_tail_log t (ha.trans ht) hInt hTot]
  have hExp : IntegrableOn (fun u : ℝ => C * Real.exp ((η-1)*u)) (Ici t) :=
    (integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_Ioi (a := η-1) (by linarith) t)).const_mul C
  have hle : ‖∫ u in Ici t, smoothPrimeDensity u‖ ≤ C*Real.exp ((η-1)*t)/(1-η) := by
    refine (norm_integral_le_integral_norm _).trans ?_
    refine (setIntegral_mono_on (hInt.mono_set (Ici_subset_Ici.mpr (ha.trans ht))).norm hExp
      measurableSet_Ici ?_).trans_eq ?_
    · intro u hu
      have h := mul_le_mul_of_nonneg_right (hlarge u (ht.trans hu)) (Real.exp_pos (-u)).le
      simpa [smoothPrimeDensity, norm_mul, mul_assoc, ← Real.exp_add,
        show η*u + -u = (η-1)*u by ring] using h
    · rw [integral_const_mul, integral_Ici_eq_integral_Ioi,
        integral_exp_mul_Ioi (a := η-1) (by linarith) t]
      rw [show 1-η = -(η-1) by ring, div_neg]
      ring
  rw [norm_mul, norm_neg, Real.norm_of_nonneg (Real.exp_pos t).le,
    Real.norm_of_nonneg (Real.rpow_nonneg (Real.exp_pos t).le _), ← Real.exp_mul]
  refine (mul_le_mul_of_nonneg_left hle (Real.exp_pos t).le).trans_eq ?_
  rw [show Real.exp t * (C*Real.exp ((η-1)*t)/(1-η)) =
    (C/(1-η)) * (Real.exp t * Real.exp ((η-1)*t)) by ring,
    ← Real.exp_add, show t+(η-1)*t=t*η by ring]

theorem smoothedPrimeSum_isBigO_of_RH (hRH : RiemannHypothesis)
    (η : ℝ) (hη : 1/2 < η) (hη1 : η < 1) :
    smoothedPrimeSum =O[atTop] (fun x => x ^ η) :=
  smoothedPrimeSum_isBigO_of_primeError η hη1 (primeError_isBigO_of_RH hRH η hη)

#print axioms smoothedPrimeSum_isBigO_of_primeError
end RiemannResearch

namespace RiemannResearch
open MeasureTheory Filter Set Asymptotics
open scoped Topology

/-- A small-exponent formulation. With k=-1 this is an upper bound and
with k=1 a lower bound on the smoothed arithmetic sum. -/
def SmoothedGlobalBound (k θ : ℝ) : Prop :=
  ∀ σ : ℝ, θ < σ → σ < 1 → ∃ C x₀ : ℝ, 0 ≤ C ∧ 1 ≤ x₀ ∧
    ∀ x ≥ x₀, 0 ≤ smoothedAdjustment k C σ x

def SmoothedWindowBound (k θ : ℝ) : Prop :=
  ∀ σ : ℝ, θ < σ → σ < 1 → ∃ C : ℝ, 0 ≤ C ∧
    ∀ X > 1, ∃ Y ≥ X, ∀ x ∈ Icc Y (Y ^ (3/2:ℝ)), 0 ≤ smoothedAdjustment k C σ x

theorem riemannZeta_ne_zero_of_smoothedGlobalBound (k θ : ℝ) (hk : k ≠ 0)
    (hθ : 0 ≤ θ) (hθ1 : θ < 1) (h : SmoothedGlobalBound k θ) (ρ : ℂ)
    (hρ : θ < ρ.re) : riemannZeta ρ ≠ 0 := by
  obtain ⟨σ, hσ, hσ'⟩ := exists_between (lt_min hθ1 hρ)
  have hσ1 := hσ'.trans_le (min_le_left _ _)
  obtain ⟨C, x₀, _, hx₀, hbound⟩ := h σ hσ hσ1
  exact riemannZeta_ne_zero_of_smoothed_bound k C σ x₀ hk
    (hθ.trans hσ.le) hσ1 hx₀ hbound ρ (hσ'.trans_le (min_le_right _ _))

theorem smoothedGlobalBound_of_asymptotic (k θ : ℝ)
    (hG : ∀ σ : ℝ, θ < σ → σ < 1 → smoothedPrimeSum =O[atTop] (fun x => x ^ σ)) :
    SmoothedGlobalBound k θ := by
  intro σ hσ hσ1
  obtain ⟨C, hC, hc⟩ := (hG σ hσ hσ1).exists_pos
  obtain ⟨b, hb⟩ := eventually_atTop.mp hc.bound
  refine ⟨|k| * C, max 1 b, mul_nonneg (abs_nonneg _) hC.le, le_max_left _ _, ?_⟩
  intro x hx
  have hx0 : 0 ≤ x := zero_le_one.trans ((le_max_left 1 b).trans hx)
  have h := hb x ((le_max_right 1 b).trans hx)
  rw [Real.norm_of_nonneg (Real.rpow_nonneg hx0 _), Real.norm_eq_abs] at h
  have h' : -(k * smoothedPrimeSum x) ≤ (|k| * C) * x^σ := by
    calc
      _ ≤ |k * smoothedPrimeSum x| := neg_le_abs _
      _ = |k| * |smoothedPrimeSum x| := abs_mul _ _
      _ ≤ _ := by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left h (abs_nonneg _)
  dsimp [smoothedAdjustment]
  linarith

theorem smoothedGlobalBound_of_RH (hRH : RiemannHypothesis) (k : ℝ) :
    SmoothedGlobalBound k (1/2) :=
  smoothedGlobalBound_of_asymptotic k (1/2) (smoothedPrimeSum_isBigO_of_RH hRH)

theorem riemannHypothesis_iff_smoothedGlobalBound (k : ℝ) (hk : k ≠ 0) :
    RiemannHypothesis ↔ SmoothedGlobalBound k (1/2) := by
  refine ⟨fun h => smoothedGlobalBound_of_RH h k, fun h => riemannHypothesis_of_right_zero_free ?_⟩
  exact riemannZeta_ne_zero_of_smoothedGlobalBound k (1/2) hk (by norm_num) (by norm_num) h

theorem smoothedWindowBound_of_global (k θ : ℝ) (h : SmoothedGlobalBound k θ) :
    SmoothedWindowBound k θ := by
  intro σ hσ hσ1
  obtain ⟨C, x₀, hC, _, ht⟩ := h σ hσ hσ1
  refine ⟨C, hC, fun X _ => ⟨max x₀ X, le_max_right _ _, ?_⟩⟩
  intro x hx
  exact ht x ((le_max_left x₀ X).trans hx.1)

/-- Quantifier transfer only. The required eventual window oscillation is an explicit premise. -/
theorem right_zero_free_of_smoothedWindowBound_of_oscillation (k θ : ℝ)
    (hθ : θ < 1) (h : SmoothedWindowBound k θ)
    (hosc : ∀ ρ : ℂ, riemannZeta ρ = 0 → ∀ σ : ℝ, θ < σ → σ < 1 → σ < ρ.re →
      ∀ C ≥ 0, ∃ X > 1, ∀ Y ≥ X, ∃ x ∈ Icc Y (Y ^ (3/2:ℝ)),
        smoothedAdjustment k C σ x < 0) :
    ∀ ρ : ℂ, θ < ρ.re → riemannZeta ρ ≠ 0 := by
  intro ρ hρ hz
  obtain ⟨σ, hσ, hσ'⟩ := exists_between (lt_min hθ hρ)
  have hσ1 := hσ'.trans_le (min_le_left _ _)
  obtain ⟨C, hC, hwin⟩ := h σ hσ hσ1
  obtain ⟨X, hX, hbad⟩ := hosc ρ hz σ hσ hσ1 (hσ'.trans_le (min_le_right _ _)) C hC
  obtain ⟨Y, hY, hy⟩ := hwin X hX
  obtain ⟨x, hx, hx'⟩ := hbad Y hY
  exact (not_lt_of_ge (hy x hx)) hx'

#print axioms riemannZeta_ne_zero_of_smoothed_bound
#print axioms smoothPrimeDensity_total_of_integrable
#print axioms smoothedPrimeSum_tail_log
#print axioms smoothedPrimeSum_isBigO_of_RH
#print axioms riemannZeta_ne_zero_of_smoothedGlobalBound
#print axioms smoothedGlobalBound_of_RH
#print axioms riemannHypothesis_iff_smoothedGlobalBound
#print axioms smoothedWindowBound_of_global
#print axioms right_zero_free_of_smoothedWindowBound_of_oscillation
end RiemannResearch

namespace RiemannResearch
open Set Filter Asymptotics

/-- The two orientations of the global smoothed criterion at an arbitrary cutoff. -/
theorem rightZeroFree_iff_smoothedGlobalBound (k θ : ℝ) (hk : k ≠ 0)
    (hθ : 1/2 ≤ θ) (hθ1 : θ < 1) :
    (∀ ρ : ℂ, θ < ρ.re → riemannZeta ρ ≠ 0) ↔ SmoothedGlobalBound k θ := by
  refine ⟨fun h => smoothedGlobalBound_of_asymptotic k θ (fun σ hσ hσ1 => ?_), ?_⟩
  · exact smoothedPrimeSum_isBigO_of_primeError σ hσ1
      (primeError_isBigO_of_zero_free θ σ hθ hθ1 hσ h)
  · exact fun h => riemannZeta_ne_zero_of_smoothedGlobalBound k θ hk (by linarith) hθ1 h

#print axioms rightZeroFree_iff_smoothedGlobalBound
end RiemannResearch

namespace RiemannResearch

open Filter Set
open scoped Topology BigOperators

/-- The local germ of a function with at most a simple pole. -/
def SimplePrincipalPart (f : ℂ → ℂ) (z r : ℂ) : Prop :=
  ∃ H : ℂ → ℂ, AnalyticAt ℂ H z ∧
    ∀ᶠ s in 𝓝[≠] z, f s = r / (s-z) + H s

theorem SimplePrincipalPart.residue_limit {f : ℂ → ℂ} {z r : ℂ}
    (h : SimplePrincipalPart f z r) :
    Tendsto (fun s => (s-z)*f s) (𝓝[≠] z) (𝓝 r) := by
  obtain ⟨H, hH, h⟩ := h
  have ht : Tendsto (fun s : ℂ => s-z) (𝓝[≠] z) (𝓝 0) := by
    have hc : Continuous (fun s : ℂ => s-z) := by fun_prop
    simpa only [sub_self] using hc.continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (s := ({z}ᶜ : Set ℂ)) (a := z))
  have hlim := (ht.mul (hH.continuousAt.continuousWithinAt (s := ({z}ᶜ : Set ℂ)))).const_add r
  rw [zero_mul, add_zero] at hlim
  apply hlim.congr'
  filter_upwards [h, self_mem_nhdsWithin] with s hs hn
  have hn' : s ≠ z := hn
  rw [hs, mul_add, mul_div_cancel₀ _ (sub_ne_zero.mpr hn')]

theorem SimplePrincipalPart.unique {f : ℂ → ℂ} {z r v : ℂ}
    (hr : SimplePrincipalPart f z r) (hv : SimplePrincipalPart f z v) : r = v :=
  tendsto_nhds_unique hr.residue_limit hv.residue_limit

theorem SimplePrincipalPart.removable_iff {f : ℂ → ℂ} {z r : ℂ}
    (h : SimplePrincipalPart f z r) : SimplePrincipalPart f z 0 ↔ r = 0 :=
  ⟨h.unique, fun he => he ▸ h⟩

theorem SimplePrincipalPart.smul {f : ℂ → ℂ} {z r : ℂ}
    (h : SimplePrincipalPart f z r) (a : ℂ) :
    SimplePrincipalPart (fun s => a*f s) z (a*r) := by
  obtain ⟨H, hH, he⟩ := h
  refine ⟨fun s => a*H s, analyticAt_const.mul hH, ?_⟩
  filter_upwards [he] with s hs
  rw [hs, mul_add, mul_div_assoc]

theorem SimplePrincipalPart.add {f g : ℂ → ℂ} {z r v : ℂ}
    (hf : SimplePrincipalPart f z r) (hg : SimplePrincipalPart g z v) :
    SimplePrincipalPart (fun s => f s + g s) z (r+v) := by
  obtain ⟨H, hH, hf⟩ := hf
  obtain ⟨K, hK, hg⟩ := hg
  refine ⟨fun s => H s + K s, hH.add hK, ?_⟩
  filter_upwards [hf,hg] with s hs ht
  rw [hs, ht, add_div]
  ring

theorem simplePrincipalPart_of_analyticAt {f : ℂ → ℂ} {z : ℂ} (h : AnalyticAt ℂ f z) :
    SimplePrincipalPart f z 0 :=
  ⟨f, h, Eventually.of_forall fun s => by simp⟩

/-- The logarithmic derivative of a local factor with exact vanishing order. -/
theorem negLogDeriv_principalPart_of_factor (f H : ℂ → ℂ) (z : ℂ) (m : ℕ)
    (hH : AnalyticAt ℂ H z) (hn : H z ≠ 0)
    (hfactor : f =ᶠ[𝓝 z] fun s => (s-z)^m * H s) :
    SimplePrincipalPart (fun s => -deriv f s / f s) z (-(m : ℂ)) := by
  refine ⟨fun s => -(deriv H s / H s), (hH.deriv.div hH hn).neg, ?_⟩
  filter_upwards [self_mem_nhdsWithin, hfactor.eventuallyEq_nhds.filter_mono nhdsWithin_le_nhds,
    (hH.continuousAt.eventually_ne hn).filter_mono nhdsWithin_le_nhds,
    hH.eventually_analyticAt.filter_mono nhdsWithin_le_nhds] with s hs hseq hHs hHa
  have hd : s-z ≠ 0 := sub_ne_zero.mpr hs
  cases m with
  | zero =>
      have hh : f =ᶠ[𝓝 s] H := by simpa using hseq
      rw [hh.deriv_eq, hh.eq_of_nhds]
      simp [neg_div]
  | succ k =>
      have hsub : HasDerivAt (fun v : ℂ => v-z) 1 s := (hasDerivAt_id s).sub_const z
      have hprod := (hsub.pow (k + 1)).mul hHa.differentiableAt.hasDerivAt
      rw [hseq.deriv_eq, hprod.deriv, hseq.eq_of_nhds]
      simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel, mul_one, pow_succ]
      field_simp
      ring

theorem negLogDeriv_principalPart_order {f : ℂ → ℂ} {z : ℂ}
    (hf : AnalyticAt ℂ f z) (hn : ¬ f =ᶠ[𝓝 z] 0) :
    SimplePrincipalPart (fun s => -deriv f s / f s) z (-(hf.order.toNat : ℂ)) := by
  obtain ⟨m, H, hH, hHn, hfact⟩ := hf.exists_eventuallyEq_pow_smul_nonzero_iff.mpr hn
  have horder := hf.order_eq_nat_iff.mpr ⟨H, hH, hHn, hfact⟩
  have he : hf.order.toNat = m := by rw [horder]; rfl
  rw [he]
  exact negLogDeriv_principalPart_of_factor f H z m hH hHn (by simpa only [smul_eq_mul] using hfact)

/-- Finite linear measurements yield the signed dot product of the orders. -/
theorem weightedNegLogDeriv_principalPart {ι : Type*} [Fintype ι] (a : ι → ℂ)
    (f : ι → ℂ → ℂ) (m : ι → ℕ) (z : ℂ)
    (h : ∀ i, SimplePrincipalPart (fun s => -deriv (f i) s / f i s) z (-(m i : ℂ))) :
    SimplePrincipalPart (fun s => ∑ i, a i * (-deriv (f i) s / f i s)) z
      (-(∑ i, a i * (m i : ℂ))) := by
  classical
  have hs (S : Finset ι) : SimplePrincipalPart
      (fun s => ∑ i ∈ S, a i * (-deriv (f i) s / f i s)) z
      (∑ i ∈ S, a i * (-(m i : ℂ))) := by
    induction S using Finset.induction_on with
    | empty => simpa using simplePrincipalPart_of_analyticAt (f := fun _ => 0) analyticAt_const
    | insert i S hi ih =>
        simpa only [Finset.sum_insert hi] using ((h i).smul (a i)).add ih
  simpa only [mul_neg, Finset.sum_neg_distrib] using hs Finset.univ

/-- The announced cancellation criterion for the weight `1 − χ`, at a zeta zero. -/
theorem zeta_sub_twist_removable_iff {L : ℂ → ℂ} {ρ : ℂ}
    (hρ : riemannZeta ρ = 0) (hρ1 : ρ ≠ 1) (hL : AnalyticAt ℂ L ρ)
    (hLn : ¬ L =ᶠ[𝓝 ρ] 0) :
    SimplePrincipalPart (fun s => -deriv riemannZeta s / riemannZeta s + deriv L s / L s)
        ρ 0 ↔ riemannZetaZeroOrder ρ = hL.order.toNat := by
  obtain ⟨_, hζ⟩ := neg_logDeriv_riemannZeta_at_zero ρ hρ hρ1
  have hζ' : SimplePrincipalPart (fun s => -deriv riemannZeta s / riemannZeta s)
      ρ (-(riemannZetaZeroOrder ρ : ℂ)) := hζ
  have hTw := (negLogDeriv_principalPart_order hL hLn).smul (-1)
  simp only [neg_mul, one_mul, neg_div, neg_neg] at hTw
  have h := (hζ'.add hTw).removable_iff
  rw [h, neg_add_eq_sub, sub_eq_zero]
  exact ⟨fun he => by exact_mod_cast he.symm, fun he => by exact_mod_cast he.symm⟩

/-- Analytic smoothing and analytic corrections preserve the principal coefficient. -/
theorem SimplePrincipalPart.mul_analytic {f P : ℂ → ℂ} {z r : ℂ}
    (hf : SimplePrincipalPart f z r) (hP : AnalyticAt ℂ P z) :
    SimplePrincipalPart (fun s => P s * f s) z (P z * r) := by
  obtain ⟨H, hH, he⟩ := hf
  have hDs : AnalyticAt ℂ (dslope P z) z := by
    apply Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt
    · filter_upwards [self_mem_nhdsWithin, hP.eventually_analyticAt.filter_mono
        nhdsWithin_le_nhds] with s hs hPs
      exact (differentiableAt_dslope_of_ne hs).mpr hPs.differentiableAt
    · exact continuousAt_dslope_same.mpr hP.differentiableAt
  refine ⟨fun s => P s * H s + r * dslope P z s,
    (hP.mul hH).add (analyticAt_const.mul hDs), ?_⟩
  filter_upwards [he, self_mem_nhdsWithin] with s hs hn
  have hn' : s ≠ z := hn
  rw [hs, dslope_of_ne P hn', slope_def_field]
  field_simp [sub_ne_zero.mpr hn']
  ring

theorem smoothedWeightedTransform_principalPart {F : ℂ → ℂ} {z r a b : ℂ}
    (h : SimplePrincipalPart F z r) (h0 : z ≠ 0) (h1 : z ≠ 1) :
    SimplePrincipalPart (fun s => F s / (s*(s-1)) - a/(s-1)^2 + (a-b)/(s-1))
      z (r/(z*(z-1))) := by
  let P (s : ℂ) := (s*(s-1))⁻¹
  have hlin : AnalyticAt ℂ (fun s : ℂ => s-1) z := analyticAt_id.sub analyticAt_const
  have hP : AnalyticAt ℂ P z :=
    (analyticAt_id.mul hlin).inv (mul_ne_zero h0 (sub_ne_zero.mpr h1))
  have hA : AnalyticAt ℂ (fun s : ℂ => -(a/(s-1)^2) + (a-b)/(s-1)) z :=
    ((analyticAt_const.div (hlin.pow 2) (pow_ne_zero _ (sub_ne_zero.mpr h1))).neg).add
      (analyticAt_const.div hlin (sub_ne_zero.mpr h1))
  convert (h.mul_analytic hP).add (simplePrincipalPart_of_analyticAt hA) using 1
  · funext s
    dsimp [P]
    simp only [div_eq_mul_inv]
    ring
  · simp [P, div_eq_mul_inv, mul_comm]

/-- A measurement matrix detects the principal coordinate if its common kernel
misses the positive-principal part of the nonnegative cone. -/
def DetectsPrincipal {ι κ : Type*} [Fintype ι] (A : κ → ι → ℂ) (i₀ : ι) : Prop :=
  ∀ m : ι → ℕ, 0 < m i₀ → ∃ j, (∑ i, A j i * (m i : ℂ)) ≠ 0

theorem not_detectsPrincipal_of_identity_vanishing {ι κ : Type*} [Fintype ι]
    (A : κ → ι → ℂ) (i₀ : ι) (d : ι → ℕ) (hd : 0 < d i₀)
    (h : ∀ j, (∑ i, A j i * (d i : ℂ)) = 0) : ¬ DetectsPrincipal A i₀ := by
  intro hD
  obtain ⟨j,hj⟩ := hD d hd
  exact hj (h j)

theorem principal_detected_of_nonneg_coefficients {ι : Type*} [Fintype ι]
    (a : ι → ℝ) (i₀ : ι) (m : ι → ℕ)
    (ha : ∀ i, 0 ≤ a i) (hp : 0 < a i₀) (hm : 0 < m i₀) :
    (∑ i, (a i : ℂ) * (m i : ℂ)) ≠ 0 := by
  have h : 0 < ∑ i, a i * (m i : ℝ) :=
    Finset.sum_pos' (fun i _ => mul_nonneg (ha i) (Nat.cast_nonneg _))
      ⟨i₀, Finset.mem_univ _, mul_pos hp (Nat.cast_pos.mpr hm)⟩
  intro he
  have hh := congrArg Complex.re he
  simp [Complex.mul_re] at hh
  exact h.ne' hh

theorem principal_detected_of_row_reconstruction {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι]
    (A : κ → ι → ℂ) (i₀ : ι) (c : κ → ℂ) (m : ι → ℕ)
    (hm : 0 < m i₀)
    (hr : ∀ i, (∑ j, c j * A j i) = if i = i₀ then 1 else 0) :
    ∃ j, ∑ i, A j i * (m i : ℂ) ≠ 0 := by
  classical
  by_contra h
  push_neg at h
  have he : (∑ j, c j * (∑ i, A j i * (m i : ℂ))) = (m i₀ : ℂ) := by
    simp_rw [Finset.mul_sum, ← mul_assoc]
    rw [Finset.sum_comm]
    simp_rw [← Finset.sum_mul, hr, ite_mul, zero_mul, one_mul]
    simp
  simp [h] at he
  exact (Nat.cast_ne_zero.mpr hm.ne') he.symm

/-- The zero-detection half-plane follows from preservation and removability.
The arithmetic estimates that give removability are separate inputs. -/
theorem right_zero_free_of_pole_preservation {κ : Type*} (T : κ → ℂ → ℂ) (θ : ℝ)
    (hRemove : ∀ j z, θ < z.re → SimplePrincipalPart (T j) z 0)
    (hDetect : ∀ z, θ < z.re → riemannZeta z = 0 →
      ∃ j r, r ≠ 0 ∧ SimplePrincipalPart (T j) z r) :
    ∀ z, θ < z.re → riemannZeta z ≠ 0 := by
  intro z hz hζ
  obtain ⟨j,r,hr,hpart⟩ := hDetect z hz hζ
  exact hr (hpart.unique (hRemove j z hz))

theorem riemannHypothesis_of_pole_preservation {κ : Type*} (T : κ → ℂ → ℂ)
    (hRemove : ∀ j z, 1/2 < z.re → SimplePrincipalPart (T j) z 0)
    (hDetect : ∀ z, 1/2 < z.re → riemannZeta z = 0 →
      ∃ j r, r ≠ 0 ∧ SimplePrincipalPart (T j) z r) :
    RiemannHypothesis :=
  riemannHypothesis_of_right_zero_free (right_zero_free_of_pole_preservation T (1/2) hRemove hDetect)

#print axioms SimplePrincipalPart.residue_limit
#print axioms SimplePrincipalPart.removable_iff
#print axioms negLogDeriv_principalPart_order
#print axioms weightedNegLogDeriv_principalPart
#print axioms zeta_sub_twist_removable_iff
#print axioms smoothedWeightedTransform_principalPart
#print axioms not_detectsPrincipal_of_identity_vanishing
#print axioms principal_detected_of_nonneg_coefficients
#print axioms principal_detected_of_row_reconstruction
#print axioms right_zero_free_of_pole_preservation
#print axioms riemannHypothesis_of_pole_preservation

end RiemannResearch

namespace RiemannResearch

open Filter Set ArithmeticFunction
open scoped Topology BigOperators

theorem dirichletL_analyticAt_of_ne_one {q : ℕ} [NeZero q]
    (χ : DirichletCharacter ℂ q) {z : ℂ} (hz : z ≠ 1) :
    AnalyticAt ℂ (DirichletCharacter.LFunction χ) z :=
  DifferentiableOn.analyticAt
    (fun s hs => (χ.differentiableAt_LFunction s (.inl hs)).differentiableWithinAt)
    (isOpen_compl_singleton.mem_nhds (show z ∈ ({1}ᶜ : Set ℂ) from hz))

theorem dirichletL_negLogDeriv_principalPart {q : ℕ} [NeZero q]
    (χ : DirichletCharacter ℂ q) {z : ℂ} (hz : z ≠ 1) :
    SimplePrincipalPart (fun s => -deriv (DirichletCharacter.LFunction χ) s /
      DirichletCharacter.LFunction χ s) z
      (-((dirichletL_analyticAt_of_ne_one χ hz).order.toNat : ℂ)) := by
  apply negLogDeriv_principalPart_order
  intro he
  have hχa : AnalyticOnNhd ℂ (DirichletCharacter.LFunction χ) ({1}ᶜ : Set ℂ) :=
    fun _ hs => dirichletL_analyticAt_of_ne_one χ hs
  have hcon : IsPreconnected ({1}ᶜ : Set ℂ) :=
    (isConnected_compl_singleton_of_one_lt_rank (by simp) (1 : ℂ)).isPreconnected
  have ht : (2 : ℂ) ∈ ({1}ᶜ : Set ℂ) := by norm_num
  exact χ.LFunction_ne_zero_of_one_le_re (.inr ht) (by norm_num)
    (hχa.eqOn_zero_of_preconnected_of_eventuallyEq_zero hcon hz he ht)

/-- The order criterion specialized to the actual Dirichlet L-function in Mathlib. -/
theorem zeta_sub_dirichletTwist_removable_iff {q : ℕ} [NeZero q]
    (χ : DirichletCharacter ℂ q) {z : ℂ} (hζ : riemannZeta z = 0) (hz : z ≠ 1) :
    SimplePrincipalPart (fun s => -deriv riemannZeta s / riemannZeta s +
        deriv (DirichletCharacter.LFunction χ) s / DirichletCharacter.LFunction χ s) z 0 ↔
        riemannZetaZeroOrder z = (dirichletL_analyticAt_of_ne_one χ hz).order.toNat := by
  obtain ⟨_, hpart⟩ := neg_logDeriv_riemannZeta_at_zero z hζ hz
  have hζpart : SimplePrincipalPart (fun s => -deriv riemannZeta s / riemannZeta s)
      z (-(riemannZetaZeroOrder z : ℂ)) := hpart
  have ht := (dirichletL_negLogDeriv_principalPart χ hz).smul (-1)
  simp only [neg_mul, one_mul, neg_div, neg_neg] at ht
  rw [(hζpart.add ht).removable_iff, neg_add_eq_sub, sub_eq_zero]
  exact ⟨fun he => by exact_mod_cast he.symm, fun he => by exact_mod_cast he.symm⟩

theorem weightedDirichletSeries_eq_logDeriv {ι : Type*} [Fintype ι] {q : ℕ} [NeZero q]
    (a : ι → ℂ) (χ : ι → DirichletCharacter ℂ q) {s : ℂ} (hs : 1 < s.re) :
    LSeries (fun n : ℕ => (∑ i, a i * χ i n) * (vonMangoldt n : ℂ)) s =
      ∑ i, a i * (-deriv (DirichletCharacter.LFunction (χ i)) s /
        DirichletCharacter.LFunction (χ i) s) := by
  classical
  let term (i : ι) : ℕ → ℂ := (fun n : ℕ => χ i n) * (fun n : ℕ => (vonMangoldt n : ℂ))
  calc
    _ = LSeries (∑ i, a i • term i) s := by
      apply LSeries_congr s
      intro n _
      rw [Finset.sum_mul]
      simp only [Finset.sum_apply, Pi.smul_apply, Pi.mul_apply, smul_eq_mul, term, mul_assoc]
    _ = ∑ i, a i * LSeries (term i) s := by
      have hsum (i : ι) (_ : i ∈ (Finset.univ : Finset ι)) :
          LSeriesSummable (a i • term i) s :=
        (DirichletCharacter.LSeriesSummable_twist_vonMangoldt (χ i) hs).smul (a i)
      rw [LSeries_sum hsum]
      simp only [LSeries_smul]
    _ = _ := by
      apply Finset.sum_congr rfl
      intro i _
      rw [DirichletCharacter.deriv_LFunction_eq_deriv_LSeries _ hs,
        DirichletCharacter.LFunction_eq_LSeries _ hs]
      exact congrArg (a i * ·) (DirichletCharacter.LSeries_twist_vonMangoldt_eq _ hs)

theorem weightedDirichletLogDeriv_principalPart {ι : Type*} [Fintype ι] {q : ℕ} [NeZero q]
    (a : ι → ℂ) (χ : ι → DirichletCharacter ℂ q) {z : ℂ} (hz : z ≠ 1) :
    SimplePrincipalPart (fun s => ∑ i, a i * (-deriv (DirichletCharacter.LFunction (χ i)) s /
        DirichletCharacter.LFunction (χ i) s)) z
      (-(∑ i, a i * ((dirichletL_analyticAt_of_ne_one (χ i) hz).order.toNat : ℂ))) :=
  weightedNegLogDeriv_principalPart a _ _ z (fun i => dirichletL_negLogDeriv_principalPart (χ i) hz)

#print axioms weightedDirichletLogDeriv_principalPart

#print axioms dirichletL_negLogDeriv_principalPart
#print axioms zeta_sub_dirichletTwist_removable_iff
#print axioms weightedDirichletSeries_eq_logDeriv

end RiemannResearch

namespace RiemannResearch

open Filter Set
open scoped Topology

/-- The two Laurent terms of the arithmetic series determine the centering
that removes the singularity at one. -/
theorem smoothedWeightedTransform_removable_one {F H : ℂ → ℂ} {a b : ℂ}
    (hH : AnalyticAt ℂ H 1) (hb : H 1 = b)
    (he : ∀ᶠ s in 𝓝[≠] (1 : ℂ), F s = a/(s-1) + H s) :
    SimplePrincipalPart (fun s => F s/(s*(s-1)) - a/(s-1)^2 + (a-b)/(s-1)) 1 0 := by
  let P (s : ℂ) := (H s-a)/s + (a-b)
  have hP : AnalyticAt ℂ P 1 :=
    ((hH.sub analyticAt_const).div analyticAt_id one_ne_zero).add analyticAt_const
  have hP1 : P 1 = 0 := by simp [P, hb]
  have hDs : AnalyticAt ℂ (dslope P 1) 1 := by
    apply Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt
    · filter_upwards [self_mem_nhdsWithin, hP.eventually_analyticAt.filter_mono
        nhdsWithin_le_nhds] with s hs hPs
      exact (differentiableAt_dslope_of_ne hs).mpr hPs.differentiableAt
    · exact continuousAt_dslope_same.mpr hP.differentiableAt
  refine ⟨_, hDs, ?_⟩
  filter_upwards [he, self_mem_nhdsWithin,
    eventually_ne_nhdsWithin (one_ne_zero : (1 : ℂ) ≠ 0)] with s hs h1 h0
  have hne : s ≠ (1 : ℂ) := h1
  rw [zero_div, zero_add, hs, dslope_of_ne P hne, slope_def_field, hP1, sub_zero]
  dsimp [P]
  have hd : s-1 ≠ 0 := sub_ne_zero.mpr hne
  field_simp [h0, hd, mul_ne_zero h0 hd]
  ring

#print axioms smoothedWeightedTransform_removable_one

end RiemannResearch

namespace RiemannResearch

open Filter Set MeasureTheory Asymptotics ArithmeticFunction
open scoped Topology Interval BigOperators

noncomputable def weightedChebyshevPsi (w : ℕ → ℝ) (x : ℝ) : ℝ :=
  ∑ n ∈ Finset.Icc 1 ⌊x⌋₊, w n * vonMangoldt n

/-- The weighted ramp in logarithmic coordinates. -/
noncomputable def smoothedWeightedPrimeSum (w : ℕ → ℝ) (a b x : ℝ) : ℝ :=
  x * ((∫ u in (0:ℝ)..Real.log x, weightedChebyshevPsi w (Real.exp u) * Real.exp (-u) - a)
    + (a-b))

private theorem weightedPsi_bounds (w : ℕ → ℝ) (M : ℝ) (hw : ∀ n, 0 ≤ w n ∧ w n ≤ M)
    (x : ℝ) : 0 ≤ weightedChebyshevPsi w x ∧ weightedChebyshevPsi w x ≤ M*chebyshevPsi x := by
  unfold weightedChebyshevPsi
  rw [chebyshevPsi_eq_sum_Icc, Finset.mul_sum]
  exact ⟨Finset.sum_nonneg (fun i _ => mul_nonneg (hw i).1 vonMangoldt_nonneg),
    Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_right (hw i).2 vonMangoldt_nonneg⟩

/-- Weighted prime-sum Mellin identity. The input stores the Laurent
coefficients as parameters so the formula also applies before centering. -/
theorem smoothedWeightedPrimeSum_mellin (w : ℕ → ℝ) (M a b : ℝ)
    (hw : ∀ n, 0 ≤ w n ∧ w n ≤ M) (s : ℂ) (hs : 1 < s.re) :
    IntegrableOn (fun u => (smoothedWeightedPrimeSum w a b (Real.exp u) : ℂ) *
      Complex.exp (-s * (u:ℂ))) (Ici 0) ∧
    complexMellinOn (smoothedWeightedPrimeSum w a b) (Ici 0) s =
      LSeries (fun n => ((w n * vonMangoldt n : ℝ) : ℂ)) s/(s*(s-1)) -
      (a:ℂ)/(s-1)^2 + ((a:ℂ)-b)/(s-1) := by
  have hm : 0 ≤ M := (hw 0).1.trans (hw 0).2
  let g := weightedChebyshevPsi w
  let D (u : ℝ) := g (Real.exp u) * Real.exp (-u) - a
  have hg : Measurable g :=
    (measurable_of_countable (f := fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, w k * vonMangoldt k)).comp
      measurable_id.nat_floor
  have hD : Measurable D := ((hg.comp Real.continuous_exp.measurable).mul (by fun_prop)).sub_const _
  have hh : 0 < (s-1).re := by simpa using sub_pos.mpr hs
  have hInt : IntegrableOn (fun u => g (Real.exp u) * Real.exp (-s.re*u)) (Ici 0) := by
    have hbase := (complexMellinOn_integrable_iff chebyshevPsi (Ici 0) s
      (by
        unfold chebyshevPsi
        exact (measurable_of_countable (f := fun n : ℕ => ∑ k ∈ Finset.range (n+1),
          vonMangoldt k)).comp measurable_id.nat_floor)).mp (mellin_chebyshevPsi_log_integrable s hs)
    apply (hbase.const_mul M).mono' (((hg.comp Real.continuous_exp.measurable).mul
      (by fun_prop)).aestronglyMeasurable)
    filter_upwards with u
    have h := weightedPsi_bounds w M hw (Real.exp u)
    change ‖g (Real.exp u) * Real.exp (-s.re*u)‖ ≤ _
    rw [Real.norm_of_nonneg (mul_nonneg h.1 (Real.exp_pos _).le), ← mul_assoc]
    exact mul_le_mul_of_nonneg_right h.2 (Real.exp_pos _).le
  have hE : IntegrableOn (fun u : ℝ => a * Real.exp (-(s-1).re*u)) (Ici 0) :=
    (integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_Ioi (a := -(s-1).re) (neg_lt_zero.mpr hh) 0)).const_mul _
  have hker (u : ℝ) : Real.exp (-u)*Real.exp (-(s-1).re*u) = Real.exp (-s.re*u) := by
    rw [← Real.exp_add]
    congr 1
    simp only [Complex.sub_re, Complex.one_re]
    ring
  have hID : IntegrableOn (fun u => D u * Real.exp (-(s-1).re*u)) (Ici 0) := by
    apply (hInt.sub hE).congr
    exact Eventually.of_forall fun u => by simp only [Pi.sub_apply, D, sub_mul, mul_assoc, hker]
  obtain ⟨hA, hB⟩ := laplace_primitive D hD (s-1) hh hID
  have hConst (c : ℂ) : IntegrableOn (fun u : ℝ => c * Complex.exp (-(s-1)*(u:ℂ))) (Ici 0) :=
    (integrableOn_Ici_iff_integrableOn_Ioi.mpr
      (integrableOn_exp_mul_complex_Ioi (a := -(s-1)) (by simpa using hh) 0)).const_mul _
  have hK (u : ℝ) : Complex.exp (-(s-1)*(u:ℂ)) =
      Complex.exp (u:ℂ)*Complex.exp (-s*(u:ℂ)) := by
    rw [← Complex.exp_add]
    congr 1
    ring
  have hsignal (u : ℝ) : (smoothedWeightedPrimeSum w a b (Real.exp u) : ℂ) *
      Complex.exp (-s*(u:ℂ)) =
      ((∫ v in (0:ℝ)..u, D v) : ℂ)*Complex.exp (-(s-1)*(u:ℂ)) +
        ((a:ℂ)-b)*Complex.exp (-(s-1)*(u:ℂ)) := by
    simp only [smoothedWeightedPrimeSum, Real.log_exp, Complex.ofReal_mul, Complex.ofReal_add,
      Complex.ofReal_sub, hK, Complex.ofReal_exp]
    rw [← intervalIntegral.integral_ofReal]
    change Complex.exp (u:ℂ) * (((∫ v in (0:ℝ)..u, D v) : ℂ) + _) * _ = _
    ring
  have hden (u : ℝ) : (D u : ℂ)*Complex.exp (-(s-1)*(u:ℂ)) =
      (g (Real.exp u) : ℂ)*Complex.exp (-s*(u:ℂ)) - (a:ℂ)*Complex.exp (-(s-1)*(u:ℂ)) := by
    simp only [D, Complex.ofReal_sub, Complex.ofReal_mul, Complex.ofReal_neg, Complex.ofReal_exp,
      sub_mul, mul_assoc, hK, ← Complex.exp_add]
    simp
  have hG : IntegrableOn (fun u => (g (Real.exp u) : ℂ)*Complex.exp (-s*(u:ℂ))) (Ici 0) :=
    (complexMellinOn_integrable_iff g (Ici 0) s hg).mpr hInt
  have hSeries : LSeries (fun n => ((w n * vonMangoldt n : ℝ) : ℂ)) s =
      s * complexMellinOn g (Ici 0) s := by
    let ε := (s.re - 1)/2
    have hε : 0 < ε := by dsimp [ε]; linarith
    have hgrowth : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, w k * vonMangoldt k)
        =O[atTop] fun n => (n : ℝ) * Real.log n := by
      apply IsBigO.of_bound M
      filter_upwards [eventually_ge_atTop (1:ℕ)] with n hn
      have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
      have hp := weightedPsi_bounds w M hw (n:ℝ)
      rw [weightedChebyshevPsi, Nat.floor_natCast] at hp
      dsimp
      rw [abs_of_nonneg hp.1, abs_of_nonneg
        (mul_nonneg (Nat.cast_nonneg _) (Real.log_nonneg hn'))]
      exact hp.2.trans (mul_le_mul_of_nonneg_left (chebyshevPsi_bounds _ hn').2 hm)
    have hLog := (isLittleO_log_rpow_atTop hε).isBigO.natCast_atTop
    have hpow : (fun n : ℕ => (n:ℝ) * Real.log n) =O[atTop] fun n => (n:ℝ)^(1+ε) := by
      refine ((isBigO_refl (fun n : ℕ => (n:ℝ)) atTop).mul hLog).congr' EventuallyEq.rfl ?_
      filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
      rw [Real.rpow_add (Nat.cast_pos.mpr hn), Real.rpow_one]
    have h := LSeries_eq_mul_integral_of_nonneg (fun n => w n * vonMangoldt n)
      (show 0 ≤ 1+ε by linarith) (show 1+ε < s.re by dsimp [ε]; linarith)
      (hgrowth.trans hpow) (fun n => mul_nonneg (hw n).1 vonMangoldt_nonneg)
    simpa only [← Complex.ofReal_sum, weightedChebyshevPsi, g,
      mellin_integral_comp_exp, complexMellinOn] using h
  refine ⟨(hA.add (hConst ((a:ℂ)-b))).congr (Eventually.of_forall fun u => (hsignal u).symm), ?_⟩
  rw [complexMellinOn]
  simp_rw [hsignal]
  rw [integral_add hA (hConst _), hB, integral_const_mul]
  simp_rw [hden]
  rw [integral_sub hG (hConst _), integral_const_mul, mellin_complex_integral_Ici _ _ hh,
    ← complexMellinOn, hSeries]
  simp only [Complex.ofReal_zero, mul_zero, Complex.exp_zero, one_div]
  have h0 : s ≠ 0 := Complex.ne_zero_of_re_pos (zero_lt_one.trans hs)
  have h1 : s-1 ≠ 0 := Complex.ne_zero_of_re_pos hh
  field_simp [h0, h1, mul_ne_zero h0 h1]
  ring

#print axioms smoothedWeightedPrimeSum_mellin

end RiemannResearch

namespace RiemannResearch

open Filter Set MeasureTheory ArithmeticFunction
open scoped Topology Interval BigOperators

private theorem weightedPsi_eq_threshold_sum (w : ℕ → ℝ) {x Y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ Y) :
    weightedChebyshevPsi w x =
      ∑ n ∈ Finset.Icc 1 ⌊Y⌋₊, if (n:ℝ) ≤ x then w n * vonMangoldt n else 0 := by
  have hS : Finset.Icc 1 ⌊x⌋₊ ⊆ Finset.Icc 1 ⌊Y⌋₊ :=
    Finset.Icc_subset_Icc le_rfl (Nat.floor_mono hxy)
  unfold weightedChebyshevPsi
  calc
    _ = ∑ n ∈ Finset.Icc 1 ⌊x⌋₊, if (n:ℝ) ≤ x then w n * vonMangoldt n else 0 := by
      refine Finset.sum_congr rfl fun n hn => ?_
      rw [if_pos ((Nat.le_floor_iff hx).mp (Finset.mem_Icc.mp hn).2)]
    _ = _ := Finset.sum_subset hS (fun n hn hout => if_neg fun hp =>
      hout (Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hn).1, (Nat.le_floor_iff hx).mpr hp⟩))

theorem smoothedWeightedPrimeSum_eq_ramp (w : ℕ → ℝ) (a b x : ℝ) (hx : 1 ≤ x) :
    smoothedWeightedPrimeSum w a b x =
      (∑ n ∈ Finset.Icc 1 ⌊x⌋₊, w n * vonMangoldt n * (x/n-1)) -
        a*x*Real.log x + (a-b)*x := by
  let t := Real.log x
  have ht : 0 ≤ t := Real.log_nonneg hx
  have hxt : x = Real.exp t := (Real.exp_log (zero_lt_one.trans_le hx)).symm
  let S := Finset.Icc 1 ⌊x⌋₊
  let f (n : ℕ) : ℝ → ℝ :=
    (Ici (Real.log (n:ℝ))).indicator (fun u => w n * vonMangoldt n * Real.exp (-u))
  have hi (n : ℕ) : IntegrableOn (f n) (Icc 0 t) :=
    ((continuous_const.mul (Real.continuous_exp.comp continuous_neg)).continuousOn.integrableOn_Icc).indicator
      measurableSet_Ici
  have hf (u : ℝ) (hu : u ∈ Icc 0 t) :
      weightedChebyshevPsi w (Real.exp u) * Real.exp (-u) - a = (∑ n ∈ S, f n u) - a := by
    rw [weightedPsi_eq_threshold_sum w (Real.exp_pos u).le
      ((Real.exp_le_exp.mpr hu.2).trans hxt.symm.le), Finset.sum_mul]
    congr 1
    apply Finset.sum_congr rfl
    intro n hn
    have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr ((Finset.mem_Icc.mp hn).1)
    have hl : Real.log (n:ℝ) ≤ u ↔ (n:ℝ) ≤ Real.exp u := by
      have hh := Real.log_le_log_iff hn' (Real.exp_pos u)
      rwa [Real.log_exp] at hh
    by_cases h : Real.log (n:ℝ) ≤ u
    · simp [f, h, hl.mp h]
    · have h' : ¬ (n:ℝ) ≤ Real.exp u := fun hh => h (hl.mpr hh)
      simp [f, h, h']
  have hcalc (n : ℕ) (hn : n ∈ S) :
      x * (∫ u in Icc 0 t, f n u) = w n * vonMangoldt n * (x/n-1) := by
    have hn0 : 0 < n := (Finset.mem_Icc.mp hn).1
    have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr hn0
    have hnx : (n:ℝ) ≤ x := (Nat.le_floor_iff (zero_le_one.trans hx)).mp (Finset.mem_Icc.mp hn).2
    have hlog : Real.log (n:ℝ) ≤ t := Real.log_le_log hn' hnx
    have hn1 : (1:ℝ) ≤ n := by exact_mod_cast hn0
    change x * (∫ u in Icc 0 t, (Ici (Real.log (n:ℝ))).indicator
      (fun u => w n * vonMangoldt n * Real.exp (-u)) u) = _
    rw [setIntegral_Icc_threshold, max_eq_right (Real.log_nonneg hn1), integral_const_mul,
      integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hlog]
    have he (u : ℝ) : Real.exp (-u) = Real.exp (-(1:ℝ)*u) := by ring_nf
    simp_rw [he]
    rw [mellin_exp_interval 1 _ _ one_ne_zero]
    simp only [neg_mul, one_mul, Real.exp_neg, Real.exp_log hn', ← hxt]
    field_simp [(zero_lt_one.trans_le hx).ne', hn'.ne']
    ring
  have hs := integrable_finset_sum S (fun n _ => hi n)
  have hc : IntegrableOn (fun _ : ℝ => a) (Icc 0 t) :=
    continuous_const.continuousOn.integrableOn_Icc
  have hI :
      (∫ u in (0:ℝ)..t, weightedChebyshevPsi w (Real.exp u) * Real.exp (-u) - a) =
        (∑ n ∈ S, ∫ u in Icc 0 t, f n u) - t*a := by
    rw [intervalIntegral.integral_of_le ht, ← integral_Icc_eq_integral_Ioc,
      setIntegral_congr_fun measurableSet_Icc hf, integral_sub hs hc,
      integral_finset_sum S (fun n _ => hi n), setIntegral_const, Real.volume_real_Icc]
    simp [max_eq_left ht, smul_eq_mul]
  rw [smoothedWeightedPrimeSum, hI]
  have hsum : x * (∑ n ∈ S, ∫ u in Icc 0 t, f n u) =
      ∑ n ∈ S, w n * vonMangoldt n * (x/n-1) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl hcalc
  change x * ((_ - t*a) + _) = (∑ n ∈ S, w n * vonMangoldt n * (x/n-1)) - a*x*t + _
  linear_combination hsum

#print axioms smoothedWeightedPrimeSum_eq_ramp
end RiemannResearch

namespace RiemannResearch

open Set MeasureTheory ArithmeticFunction
open scoped BigOperators

/-- The identity obstruction applied to a character expansion at the group identity. -/
theorem identityVanish_weights_blind {G ι κ : Type*} [Fintype ι]
    (e : G) (χ : ι → G → ℂ) (d : ι → ℕ) (i₀ : ι) (hd : 0 < d i₀)
    (hdeg : ∀ i, χ i e = (d i : ℂ))
    (A : κ → ι → ℂ) (w : κ → G → ℂ)
    (hexp : ∀ j g, w j g = ∑ i, A j i * χ i g)
    (hvan : ∀ j, w j e = 0) : ¬ DetectsPrincipal A i₀ := by
  apply not_detectsPrincipal_of_identity_vanishing A i₀ d hd
  intro j
  simpa only [hdeg] using (hexp j e).symm.trans (hvan j)

theorem smoothedWeightedPrimeSum_one (x : ℝ) :
    smoothedWeightedPrimeSum (fun _ => 1) 1 (-Real.eulerMascheroniConstant) x =
      smoothedPrimeSum x := by
  have hD (u : ℝ) : weightedChebyshevPsi (fun _ => 1) (Real.exp u) * Real.exp (-u) - 1 =
      smoothPrimeDensity u := by
    rw [smoothPrimeDensity, primeError, neg_sub, sub_mul, ← Real.exp_add, add_neg_cancel,
      Real.exp_zero]
    simp [weightedChebyshevPsi, chebyshevPsi_eq_sum_Icc]
  simp only [smoothedWeightedPrimeSum, smoothedPrimeSum, hD, sub_neg_eq_add]

/-- The arithmetic-variable Mellin formula for a fixed Dirichlet family. -/
theorem smoothedWeightedPrimeSum_mellin_dirichlet {ι : Type*} [Fintype ι] {q : ℕ} [NeZero q]
    (w : ℕ → ℝ) (M a b : ℝ) (hw : ∀ n, 0 ≤ w n ∧ w n ≤ M)
    (c : ι → ℂ) (χ : ι → DirichletCharacter ℂ q)
    (hexp : ∀ n : ℕ, (w n : ℂ) = ∑ i, c i * χ i n) (s : ℂ) (hs : 1 < s.re) :
    (∫ x in Ioi (1 : ℝ), (smoothedWeightedPrimeSum w a b x : ℂ) * (x:ℂ)^(-(s+1))) =
      (∑ i, c i * (-deriv (DirichletCharacter.LFunction (χ i)) s /
        DirichletCharacter.LFunction (χ i) s))/(s*(s-1)) -
        (a:ℂ)/(s-1)^2 + ((a:ℂ)-b)/(s-1) := by
  rw [mellin_integral_comp_exp]
  change complexMellinOn (smoothedWeightedPrimeSum w a b) (Ici 0) s = _
  rw [(smoothedWeightedPrimeSum_mellin w M a b hw s hs).2]
  have hseq : (fun n => ((w n * vonMangoldt n : ℝ) : ℂ)) =
      fun n : ℕ => (∑ i, c i * χ i n) * (vonMangoldt n : ℂ) := by
    funext n
    rw [Complex.ofReal_mul, hexp]
  rw [hseq, weightedDirichletSeries_eq_logDeriv c χ hs]

#print axioms identityVanish_weights_blind
#print axioms smoothedWeightedPrimeSum_one
#print axioms smoothedWeightedPrimeSum_mellin_dirichlet

/-- The reciprocal and increasing multiplicity costs have a sharp balance. -/
theorem multiplicityCapacity_gap {x m : ℝ} (hx : 0 ≤ x) (hm : 0 < m) :
    x / m + m - 2 * Real.sqrt x = (m - Real.sqrt x)^2 / m := by
  have hs := Real.sq_sqrt hx
  field_simp
  nlinarith

theorem multiplicityCapacity_sqrt_le {x m : ℝ} (hx : 0 ≤ x) (hm : 0 < m) :
    2 * Real.sqrt x ≤ x / m + m := by
  have h := multiplicityCapacity_gap hx hm
  have h₀ : 0 ≤ (m - Real.sqrt x)^2 / m := by positivity
  linarith

theorem multiplicityCapacity_eq_iff {x m : ℝ} (hx : 0 ≤ x) (hm : 0 < m) :
    x / m + m = 2 * Real.sqrt x ↔ m = Real.sqrt x := by
  have h := multiplicityCapacity_gap hx hm
  constructor
  · intro he
    rw [he, sub_self, eq_comm, div_eq_zero_iff, pow_eq_zero_iff (by decide : 2 ≠ 0)] at h
    exact sub_eq_zero.mp (h.resolve_right hm.ne')
  · intro he
    rw [he, sub_self, zero_pow (by decide : 2 ≠ 0), zero_div] at h
    rw [he]
    linarith

/-- Necessity for fitting the level-loss majorant into the stated budget. -/
theorem multiplicity_level_budget {x m f b L logN C : ℝ}
    (hm : 0 ≤ m) (hf : 0 < f) (hb : 0 < b) (hL : 0 < L)
    (hN : m * L ≤ logN) (hCap : 2 * m * f * b * logN ≤ C * f * (x * b) * L^3) :
    2 * m^2 ≤ C * x * L^2 := by
  have h := (mul_le_mul_of_nonneg_left hN (by positivity : 0 ≤ 2 * m * f * b)).trans hCap
  have h' : (2 * m^2) * (f * b * L) ≤ (C * x * L^2) * (f * b * L) := by
    convert h using 1 <;> ring
  exact le_of_mul_le_mul_right h' (by positivity)

/-- Least width for the leading M9 exponents with the word-supply constraint. -/
theorem multiplicity_four_cost_feasible {α γ T : ℝ} :
    (∃ β : ℝ, 1 - α ≤ T ∧ 1 + α - β ≤ T ∧ α ≤ T ∧
      β - 2 * γ ≤ T ∧ 5 * α + γ ≤ β) ↔
    (1 - α ≤ T ∧ α ≤ T ∧ 1 + α ≤ 2 * γ + 2 * T ∧ 5 * α ≤ γ + T) := by
  constructor
  · rintro ⟨β, h₁, h₂, h₃, h₄, hw⟩
    exact ⟨h₁, h₃, by linarith, by linarith⟩
  · rintro ⟨h₁, h₃, h₂, hw⟩
    refine ⟨2 * γ + T, h₁, ?_, h₃, ?_, ?_⟩ <;> linarith

/-- The signed main term may be discarded when the surviving dimension is at most the target. -/
theorem multiplicity_remainder_budget {q m R M S C I : ℝ}
    (hq : 1 ≤ q) (hm : 0 < m) (hM : 0 ≤ M)
    (h : m * R ≤ (1 - q) * M + S + q * (C + 2 * I)) :
    R ≤ (S + q * (C + 2 * I)) / m := by
  have hdrop : (1 - q) * M ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) hM
  apply (le_div_iff₀ hm).2
  linarith

/-- Either global bound below the real part of a known zeta zero is impossible. -/
theorem not_smoothed_bound_below_zero {ρ : ℂ} (hρ : riemannZeta ρ = 0)
    (k C θ x₀ : ℝ) (hk : k ≠ 0) (hθ0 : 0 ≤ θ) (hθ : θ < 1)
    (hx₀ : 1 ≤ x₀) (hre : θ < ρ.re) :
    ¬ ∀ x ≥ x₀, 0 ≤ smoothedAdjustment k C θ x := by
  intro h
  exact riemannZeta_ne_zero_of_smoothed_bound k C θ x₀ hk hθ0 hθ hx₀ h ρ hre hρ

/-- A protected critical pole contradicts any verified removal cutoff below one half. -/
theorem not_removable_below_protected_critical_pole {κ : Type*} (T : κ → ℂ → ℂ)
    {ρ r : ℂ} {θ : ℝ} (j : κ) (hre : ρ.re = 1 / 2) (hθ : θ < 1 / 2)
    (hr : r ≠ 0) (hP : SimplePrincipalPart (T j) ρ r) :
    ¬ ∀ k z, θ < z.re → SimplePrincipalPart (T k) z 0 := by
  intro hRemove
  exact hr (hP.unique (hRemove j ρ (hre ▸ hθ)))

/-- An established bound on the magnitude of the real displacement gives the annulus. -/
theorem circleCoordinate_annulus_of_re_displacement {ρ : ℂ} {t η : ℝ}
    (ht : 0 ≤ t) (hρ : |ρ.re - 1 / 2| ≤ η) :
    Real.exp (-(t * η)) ≤ ‖circleCoordinate t ρ‖ ∧
      ‖circleCoordinate t ρ‖ ≤ Real.exp (t * η) := by
  rcases abs_le.mp hρ with ⟨hl, hu⟩
  rw [circleCoordinate_norm]
  constructor
  · apply Real.exp_le_exp.mpr
    simpa only [mul_neg] using mul_le_mul_of_nonneg_left hl ht
  · exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hu ht)

#print axioms multiplicityCapacity_gap
#print axioms multiplicityCapacity_sqrt_le
#print axioms multiplicityCapacity_eq_iff
#print axioms multiplicity_level_budget
#print axioms multiplicity_four_cost_feasible
#print axioms multiplicity_remainder_budget

#print axioms not_smoothed_bound_below_zero
#print axioms not_removable_below_protected_critical_pole
#print axioms circleCoordinate_annulus_of_re_displacement

end RiemannResearch
