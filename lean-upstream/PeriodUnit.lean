/-
Round 136D period-unit theorem, stage A (restricted domain), formalized against the pinned upstream
leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c.

Statement (explorations/review-round136d.md, "Period correction is a unit"). The jet conjugation of
the pin has scale `t = σ(PF) / Ω * areaScale`, where `PF = periodFactor`, and `Ω` is the period of
the conjugate CM lattice `D = cmCurve.galConjugate σ`. The source scale is
`J = jetScale = PF * areaScale / Ω₀`, with `Ω₀ = cmPeriod`. So `t / J = σ(PF) / PF * Ω₀ / Ω`.

Stage A assumes:
* `hσ`: `σ` is an isometry for `‖ιₚ ·‖`, and
* `h_to`, `h_from`: multiplication by `m Ω / Ω₀` maps the lattice of `cmCurve` into that of `D`, and
  multiplication by `m' Ω₀ / Ω` maps it back, with `m`, `m'` units for `‖ιₚ ·‖`.
It proves `‖ιₚ (Ω / Ω₀)‖ = 1` and `‖ιₚ (t / J)‖ = 1`, using the pinned
`CMLattice.norm_le_one_of_mapsTo_lattice`.

Not claimed here (stage B). The pin constructs `Ω` inside the proof of
`CMLattice.complex_multiplication_theta`, with lattice `w 𝔠²` and `Ω = w N(𝔠)`. Deriving `h_to` and
`h_from` from that construction at an inert `p` is not done here.
-/
import Lib.CM.Integrality.IsogenyIntegrality
import Lib.CM.ChowlaSelberg
import New.Derivatives.Vacuum.TightFrames
import New.Derivatives.Vacuum.IntegralVacuum

namespace LeanUpstream.PeriodUnit

open New New.Parameters

section Ratio

variable {d : ℕ} [PrimeSevenModEight d] {p : ℕ} [Fact p.Prime] [PadicPlace p]

/-- Lattice maps in both directions, with multipliers that are units for `‖ιₚ ·‖`, make the period
ratio a unit for `‖ιₚ ·‖`. -/
theorem norm_period_ratio_eq_one (C D : CMLattice d) {Ω₀ Ω m m' : ℂ} (hΩ₀ : Ω₀ ≠ 0) (hΩ : Ω ≠ 0)
    (hm : ‖ιₚ m‖ = 1) (hm' : ‖ιₚ m'‖ = 1)
    (h_to : ∀ x ∈ C.Λ, m * (Ω / Ω₀) * x ∈ D.Λ)
    (h_from : ∀ x ∈ D.Λ, m' * (Ω₀ / Ω) * x ∈ C.Λ) :
    ‖ιₚ (Ω / Ω₀)‖ = 1 := by
  have h1 : ‖ιₚ (m * (Ω / Ω₀))‖ ≤ 1 := C.norm_le_one_of_mapsTo_lattice h_to
  have h2 : ‖ιₚ (m' * (Ω₀ / Ω))‖ ≤ 1 := D.norm_le_one_of_mapsTo_lattice h_from
  rw [map_mul, norm_mul, hm, one_mul] at h1
  rw [map_mul, norm_mul, hm', one_mul] at h2
  have hinv : ιₚ (Ω₀ / Ω) = (ιₚ (Ω / Ω₀))⁻¹ := by rw [← map_inv₀, inv_div]
  rw [hinv, norm_inv] at h2
  have hpos : 0 < ‖ιₚ (Ω / Ω₀)‖ := norm_pos_iff.2 ((map_ne_zero _).2 (div_ne_zero hΩ hΩ₀))
  exact le_antisymm h1 ((inv_le_one₀ hpos).1 h2)

end Ratio

section Scale

variable {p : ℕ} [Fact p.Prime] [PadicPlace p]

/-- **Round 136D period-unit theorem, stage A.** The scale correction `t / J` of the jet conjugation
is a unit for `‖ιₚ ·‖`. -/
theorem norm_scale_ratio_eq_one (P : New.Parameters) (s : ℕ) (σ : Gal(ℂ/K P))
    (D : CMLattice P.d) {Ω m m' : ℂ} (hΩ : Ω ≠ 0) (hσ : ∀ z : ℂ, ‖ιₚ (σ z)‖ = ‖ιₚ z‖)
    (hm : ‖ιₚ m‖ = 1) (hm' : ‖ιₚ m'‖ = 1)
    (h_to : ∀ x ∈ P.cmCurve.Λ, m * (Ω / P.cmPeriod) * x ∈ D.Λ)
    (h_from : ∀ x ∈ D.Λ, m' * (P.cmPeriod / Ω) * x ∈ P.cmCurve.Λ) :
    ‖ιₚ ((σ (P.periodFactor s) / Ω * P.areaScale) / P.jetScale s)‖ = 1 := by
  have hJ : P.jetScale s ≠ 0 := jetScale_ne_zero
  have hPF : P.periodFactor s ≠ 0 := by
    intro h; apply hJ; simp [jetScale, h]
  have hA : (P.areaScale : ℂ) ≠ 0 := Units.ne_zero _
  have hC : (P.cmPeriod : ℂ) ≠ 0 := Units.ne_zero _
  have h_ratio := norm_period_ratio_eq_one P.cmCurve D hC hΩ hm hm' h_to h_from
  have heq : (σ (P.periodFactor s) / Ω * P.areaScale) / P.jetScale s =
      σ (P.periodFactor s) / P.periodFactor s * (Ω / P.cmPeriod)⁻¹ := by
    rw [jetScale, inv_div]
    field_simp
  have hPFn : ‖ιₚ (P.periodFactor s)‖ ≠ 0 := norm_ne_zero_iff.2 ((map_ne_zero _).2 hPF)
  rw [heq, map_mul, map_div₀, map_inv₀, norm_mul, norm_div, norm_inv, hσ, h_ratio,
    div_self hPFn, inv_one, mul_one]

end Scale

end LeanUpstream.PeriodUnit

#print axioms LeanUpstream.PeriodUnit.norm_period_ratio_eq_one
#print axioms LeanUpstream.PeriodUnit.norm_scale_ratio_eq_one
