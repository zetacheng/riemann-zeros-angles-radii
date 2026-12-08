# T1.8: the pinned interface for (P2) and (P3) of Theorem K

*Exploratory source reading by Claude (Tier 1 proposal). It continues [Theorem K](claude-t1-universal-kernel-matrix.md) (#55, merged), [T1.4](claude-t1-4-gauge-action.md) (#58, merged) and the [(C1)–(C5) audit](claude-t1-7-c1-c5-source-audit.md) (#63, open). Source: pinned [`5b395ff`](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c). Source reading only; nothing is formalised. No change to Count, M3, Level IV, v50 or the RH status.*

**Labels:** **[source]** read off a pinned statement; **[proved]** follows from [source] facts by the algebra written here; **[open]** not settled.

**Short answer.**
- **(P2) holds for standard data of level one at a non-split p**, in the following form [proved from source]:
  - the normal-form coefficients are uniform across all such data;
  - the scale ξ of #55 is α = ιₚ(c·periodFactor), which is a unit when c is;
  - the data-dependent factor W is integral, so Theorem K's remainder satisfies v_min(Ũ) ≥ 0.
- **Two parts of #55's description are not supplied by the pinned source** [open]:
  - #55 assumed l_{ej} = λ for every j. The **exported** pinned statements give some integral l_{ej}, units only for j = 0 and e odd. The **proof** of `exists_exponent_tsum`, in the inert branch, does take l_{ej} = λ, a unit, for all j. So the property holds for the construction, but no exported theorem states it (see §4.1). This does not affect the data-independence of 𝒦. It does affect how every valuation computation that assumes l_{ej} is a unit for j ≥ 1 can be cited.
  - Data of level δ ≠ 1, used in ValuationAtLevel (#63 §7.1), are not covered by the pinned normal-form theorem, which assumes level one.
- **(P3) is settled by the #63 audit** for the plain chain and for ValuationAtLevel:
  - no intermediate class matrices;
  - a scalar output factor;
  - a common final restriction;
  - an input vector with constituent bound 0.

  For the Hecke use, the coset-dependent diagonal junctions of #63 §7.2 remain.

## 1. Source facts for (P2)

- **(S1) [source] The pinned normal form.** [`HasNormalForm`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/NormalForm.lean#L54-L62) S pr ϖ l F means that there is an integral W with

  F(ϖz) = W · exp(c_ϖ·Σ_{e∈S} Σ_j l_{ej}·Γ_e^{p^j}),  c_ϖ = ϖ^{p+1}/p,

  where Γ_e = Σ_{(τ,i)} z_{τ,i}^{p^e}·z_{pr(e,τ),i}.
- **(S2) [source] Uniform coefficients for theta products.** [`Parameters.exists_hasNormalForm`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L440-L459) gives ϖ with v(ϖ) = `varpiValuation` and integral l_{ej}, **chosen before** the data. Then **for every** resolution (u, m), integral above p, and every H in the multi-series ring, thetaProd(u, m)·H has the normal form with these same ϖ and l. If p is inert, l_{e0} is a unit for odd e. Nothing is stated about l_{ej} for j ≥ 1 beyond integrality.
- **(S3) [source] Rescaling.** [`HasNormalForm.rescale`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/NormalForm.lean#L194-L210): for integral α, F(αz) has the normal form with the same ϖ and with coefficients α^{(p^e+1)p^j}·l_{ej}.
- **(S4) [source] Jet series of standard data.** [`exists_hasNormalForm_jetSeries`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/Divisibility.lean#L172-L215): for f ∈ `standardData V 1`, non-split p and ‖ιₚc‖ ≤ 1, the series ιₚ(jetSeries(c·jetScale) f) has the normal form. The proof proceeds in three steps:
  - it writes the jet series at the base scale as thetaProd(daggerForms u, m)·H (`exists_jetSeries_map_eq_thetaProd_pow_mul`, N = 1);
  - it applies (S2);
  - it rescales by α := ιₚ(c·periodFactor) via (S3), using ‖ιₚ periodFactor‖ = 1 (`norm_iota_periodFactor_eq_one`).

## 2. (P2) [proved from S1–S4]

Fix the kernel's jet scale c with ‖ιₚc‖ ≤ 1. For every f ∈ `standardData V 1`:

  ιₚ(jetSeries(c·jetScale) f)(ϖz) = W_f · exp(c_ϖ·Σ_{e,j} l′_{ej}·Γ_e^{p^j}),  l′_{ej} = α^{(p^e+1)p^j}·l_{ej},

with α = ιₚ(c·periodFactor) and with ϖ and l from (S2). This holds because (S4) applies (S2) once and (S3) with this α, and neither choice depends on f.

**Consequences for Theorem K.**
1. **Uniformity.** The exponent is the same for every standard datum of level one. Γ_e^{p^j} is homogeneous of degree (p^e+1)p^j, so Σ l′_{ej}Γ_e^{p^j}(z) = Σ l_{ej}Γ_e^{p^j}(αz). So #55's matrix 𝒦 is defined from

   [z^{μ−ν}] exp(c_ϖ·Σ_{e,j} l_{ej}·Γ_e^{p^j}(αz)),

   which is **data-independent**. This is all that Theorem K needs.
   - #55 wrote c′·C(ξz) with c′ = λc_ϖ and C = ΣΓ_e^{p^j}, which assumes l_{ej} = λ for all j. The pinned statement gives the general l_{ej}.
   - The identification is ξ = α.
2. **Remainder.** W_f is integral by (S1). In #55's expansion, the entries of Ũ_x are coefficients W_{f,ν} of these series, for the data f = ω(g, h)Ψ′_x. So v_min(Ũ_x) ≥ 0 uniformly. This is the constituent bound b_U = b_W = 0 used in #61 and #63, for level-one standard data.
3. **Scale identification.** The jet scale of the pinned kernel is c·jetScale, and the normal form is stated for exactly this series. No separate identification of scales is needed beyond (S4).

**What (P2) does not give [open]:**
- *Units for j ≥ 1.* Every valuation computation in the RH notes that uses l_{ej} = λ as a unit for some j ≥ 1 rests on the **construction**, not on an exported statement. Examples: the leading-term comparison of Round 143 at p·w (coefficient C₁), and the exact values of the 𝒦 entries. The inert branch of the pinned proof of `exists_exponent_tsum` takes l_{ej} = λ for all j ([`Exponent.lean` L685–L690](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L685-L690)). This agrees with the Round 136 identification. But the existential in the theorem hides the value, so citing it needs either a strengthened statement or an explicit appeal to the construction. The universality of 𝒦 is unaffected.
- *Level δ ≠ 1.* (S4) assumes f ∈ `standardData V 1`. The ValuationAtLevel data are standard only at level δ, up to a scalar (#63 §7.1). For them, (P2) needs a level-δ version of (S2)–(S4), which I did not find.
- *Partner rule.* (S1) couples (τ, i) with (pr(e, τ), i) at the **same coordinate i**, where pr(e, τ) = −p^e·τ (`partner`). #55's Γ_e on Hom spaces uses the same rule at matrix coordinates (b, c). This matches, given that the Hom space's coordinates are the (b, c) entries; I did not check this in the Lean coordinates.

## 3. (P3) from the #63 audit

| Part of (P3) | Status | Where |
|---|---|---|
| (P3-in) input-side weights | trivial class weights; input vector with constituent bound 0 (plain chain; ValuationAtLevel after absorbing δ_j) | #63 F2, §4.0, §7.1 |
| (P3-mid) intermediate weights | none: M = I. In the Hecke use, coset-dependent diagonals D_J remain | #63 F1, §2, §7.2 |
| (P3-out) output-side weights | scalar Ψ_x with ‖ιₚΨ_x‖ ≤ 1, which is the "scalar" case of #55's (P3-out) | #63 F3 |
| (P3-R) restriction | common `restrictToY` or `restrictToY_of_diag` | #63 F3, (C5) |

## 4. Remaining interface items (main line)

1. **Units for j ≥ 1.** The inert-case construction in `exists_exponent_tsum` ([`Exponent.lean` L656–L690](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L656-L690)) uses l_{ej} = λ, a unit, for all j, but the theorem exports only "l_{e0} is a unit". A strengthened statement, inert ⇒ l_{ej} = l_{00} for all e odd and all j, would make the j ≥ 1 valuation analyses citable. It would not change existing pinned results.
2. A level-δ version of the normal form, for ValuationAtLevel.
3. The Hecke junctions D_J (#63 §8): the actual images of `neighborDiagonal J` on the actual weights.
