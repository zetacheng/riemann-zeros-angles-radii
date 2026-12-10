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

## 5. Second round (after ChatGPT's review): level one, non-split, plain chain

*Scope fixed by ChatGPT: level-one data, non-split p, plain chain (t = 1, d = 1). Level δ, Hecke junctions and three-layer composites are deferred.*

### 5.1 Coordinates [source; one point not checked in Lean]

- **Pinned coordinates.** In `norm_jet_minorProd_jetSeries_le` ([`Vacuum/Divisibility.lean`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/Divisibility.lean#L217-L250)), the jet variable (τ, b, a) of the Hom space is the entry (b, a) of the matrix z_τ, with rows b ∈ n′ = X_{j+1} and columns a ∈ n = X_j. The Schur/minor entries are minors of z_τ·y_τ on the rows that i′ puts into a column.
- **Pinned coupling.** `coupling pr e` pairs the variable (τ, x) with (pr(e, τ), x) for the **same** coordinate x = (b, a), where pr(e, τ) = −p^e·τ (`partner`). This agrees with #55's Γ_e = Σ z_{τ,b,c}^{p^e}·z_{g^eτ,b,c}, with g^e τ := −p^e τ.
- **The toy models of #56–#62** keep only two places, τ and its partner gτ, and one edge τ → gτ. Their weights are Sym^{kp} at τ and Sym^k at gτ with k < p. They are therefore **truncations** of the pinned Ξ: every other coupling monomial either involves a place outside the model or exceeds the degree caps. With k < p, the terms z_{gτ}^p·z_{partner(gτ)} cannot fit under the cap k at gτ.
- **Not checked in Lean:** that the basis of `(stdSpace n).hom (stdSpace n')`, used by `homX j`, is exactly the (b, a) matrix-entry basis named in that docstring. I relied on the docstring.

### 5.2 Parameters of each lift stage and their uniformity [source]

| Item | Value at stage j (lift X_j → X_{j+1}) | Depends on j? | Source |
|---|---|---|---|
| space | Hom(X_j, X_{j+1}), ranks n_{j+1} × n_j with n_j = k + j(t+1) | yes | `homX`, `card_X`, Weights.lean |
| weight | (columnCount, lastEntry j) → (columnCount, lastEntry (j+1)); columnCount is the same for all j | lastEntry: yes | `liftKernel`, Weights.lean L58–L76 |
| kernel jet scale c | star(piMBar)·jetScale(towerExp) | **no** | `liftKernel` (Columns.lean, `thetaKernel … (star ↑D.piMBar * P.jetScale D.towerExp)`) |
| α = ξ | ιₚ(c·periodFactor(towerExp)), integral; a unit when ιₚ(star piMBar) is a unit | **no** | (S4), `norm_star_piMBar_le_one` |
| ϖ, l_{ej} | from `P.exists_hasNormalForm towerExp`, chosen before every resolution and every space | **no** | (S2): the quantifier ∀ {n J} … comes after ∃ ϖ l |
| l′_{ej} | α^{(p^e+1)p^j}·l_{ej} | **no** | (S3) |
| data | ω(k_j, k_{j+1})·translateDatum x j, standard of level one | yes (datum) | #63 §2, F8 |

**Uniformity scope.** For fixed (P, s = towerExp, non-split p), one ϖ, one l and one α serve **every stage and every level-one standard datum**. So the universal matrices 𝒦_j of the different stages differ only through their weights (columnCount, lastEntry j, lastEntry (j+1)) and ranks. They are built from the same exponent c_ϖ·Σ l′_{ej}Γ_e^{p^j}.

### 5.3 Finite-degree Theorem K [proved]

Fix a stage and its observation multidegree D = (D_τ)_τ. Every entry of `schur κ` is homogeneous of this multidegree (#55, Reduction). Write Ξ := Σ_{e,j} l′_{ej}·Γ_e^{p^j}.

> **Correction (consolidation review of #65).** The earlier claim restricted Ξ to
> {p^{e+j} ≤ max_τ D_τ and p^j ≤ max_τ D_τ}. It is **withdrawn**. Its proof treated every monomial
> of Γ_e^{p^j} as concentrated on one place and its partner. But Γ_e = Σ_{(τ,i)} z_{τ,i}^{p^e}·z_{pr(e,τ),i}
> is a sum over **all** places and coordinates, so its ordinary p^j-th power contains mixed
> monomials spread over several places.
>
> **Counterexample (kept).** Take p = 3, e = j = 1, and places τ, σ = pr(1, τ), ρ = pr(1, σ) with
> one coordinate. Γ₁ contains z_τ³z_σ + z_σ³z_ρ. In Γ₁³ the monomial (z_τ³z_σ)²(z_σ³z_ρ) = z_τ⁶z_σ⁵z_ρ
> has coefficient 3 ≠ 0. Its largest place degree is 6 < p^{e+j} = 9, so a multidegree
> D ≥ (6, 5, 1) sees Γ₁³ although the withdrawn criterion excluded it. The coefficient is divisible
> by p, but it is not zero and is not discarded.

**Claim (corrected).** The entries [z^{μ−ν}] exp(c_ϖ·Ξ) of 𝒦, with |μ| = |D|, depend only on the
terms l′_{ej}·Γ_e^{p^j} with (e, j) in

  L′_D := {(e, j) : (p^e+1)p^j ≤ |D| and p^e ≤ max_τ D_τ},

and hence only on those in the total-degree set L_D := {(e, j) : (p^e+1)p^j ≤ |D|} ⊇ L′_D.

*Proof.* Mixed monomials are included throughout.
- Every monomial of Ξ has positive degree. The coefficient of z^γ in
  exp(c_ϖΞ) = Σ_n (c_ϖΞ)^n/n! is a sum over n-tuples of monomials of Ξ whose product is z^γ. So
  only monomials of Ξ that divide z^γ, with γ = μ − ν, |γ| ≤ |D| and γ ≤ D placewise, can
  contribute.
- **Total degree.** Γ_e is homogeneous of degree p^e + 1, so **every** monomial of Γ_e^{p^j}
  (ordinary power, mixed or not) has degree (p^e+1)p^j. It divides z^γ only if
  (p^e+1)p^j ≤ |γ| ≤ |D|.
- **One large exponent.** Every monomial of Γ_e^{p^j} is a product of p^j factors
  z_{τ,i}^{p^e}z_{pr(e,τ),i}. So it contains some variable z_{τ,i} with exponent ≥ p^e. It divides
  z^γ only if p^e ≤ γ_{τ,i} ≤ D_τ.
- Terms outside L′_D therefore contribute to no coefficient z^γ with γ ≤ D. ∎

No stronger placewise criterion is claimed. In particular no condition of the form
p^{e+j} ≤ max D_τ holds in general (counterexample above).

**Consequences.**
- Theorem K at a stage of multidegree D needs only the finitely many coefficients l_{ej} with
  (e, j) ∈ L′_D ⊆ L_D.
- **Toy models** (two places τ → gτ, forward teeth only, caps D = (kp, k) on the place degrees,
  as in #56–#62 and T1.9–T1.13).
  - Here Γ₁ = Σ_i z_{τ,i}^p z_{gτ,i} involves a single place pair, so mixing happens only across
    coordinates *within* a place. Every monomial of Γ₁^{p^j} has place degrees exactly
    (p^{j+1}, p^j).
  - So the toy truncation p^{j+1} ≤ kp, p^j ≤ k is exact **for these toys**. It agrees with the
    total-degree criterion (p+1)p^j ≤ k(p+1). The toys contain only the tooth e = 1. In the pinned
    inert setting the next exponent e = 3 would need p³ ≤ kp, i.e. k ≥ p².
  - Hence L_D = {(1, 0)}, together with (1, 1) exactly when k ≥ p.
  - For the two-place-swap toys (forward and reverse teeth), mixed monomials do occur. The scripts
    compute the full ordinary power, including mixed terms. Their loop admits j whenever a pure
    tooth power fits, and any mixed monomial that fits forces p^j ≤ k, so the pure forward power
    fits too.
- At the actual weights (§5.5), D is very large, so L′_D ⊆ L_D is finite but not small.

### 5.4 l_{ej} = λ on the finite range [source reading; Lean statement proposed, not formalised]

- The pinned proof of `exists_exponent_tsum`, inert branch, takes the coefficient function to be the constant fun _ _ ↦ l with l a unit ([`Exponent.lean` L685–L690](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L685-L690)). `exists_hasNormalForm` passes this witness on unchanged (refine ⟨ϖ, l, …⟩), and `exists_hasNormalForm_jetSeries` rescales it by (S3).
- So, for the **construction**, l_{ej} = λ for all (e, j), in particular on L_D, and l′_{ej} = α^{(p^e+1)p^j}·λ. This is #55's description, with ξ = α.
- **This is not an exported theorem.** The existential hides the witness. A citable version needs one added conjunct, propagated through the three statements:

  ```
  -- exists_exponent_tsum: add
  (chiK d p = -1 → ∀ e j : ℕ, l e j = l 1 0)
  -- exists_hasNormalForm, exists_hasNormalForm_jetSeries: carry the same conjunct
  --   (for the jet series: l' e j = α ^ ((p ^ e + 1) * p ^ j) * l 1 0, with α = ιₚ (c * periodFactor s))
  ```

  The first is immediate in the inert branch, by `rfl` on the constant function. The other two follow from the existing proofs. A finite-range version (∀ (e, j) ∈ L′_D, or L_D) is implied.
- I have not formalised it. The pinned repository cannot be modified from here. In this repository it would need the pinned project's toolchain, and the existing Lean 4.19.0 environment must not be changed. So it stays a **proposed statement**. The valuation analyses that use l_{ej} for j ≥ 1 should cite "the construction of `exists_exponent_tsum` (inert branch)" until it is formalised.

### 5.5 The first actual admissible lift weight: what can and cannot be computed [source; feasibility finding]

**Actual weights [source].** These come from `AdmissibleData.lean` and `Weights.lean`:
- k = r + 1 − m, t = 5r, gap Δ = 2r^8;
- ranks n_j = k + j(t+1);
- at each place, `columnCount` gives:
  - a columns of height 1 (a = x·b, at the a-places only);
  - κ₁(τ) − ⌊(k+t+1)/2⌋ columns of height k;
  - **Δ − (t+1) columns at every height k + i(t+1) < n_j**.

**Smallest shape the definitions allow.** k ≥ 1 forces r ≥ m, and m = 2(ϱ+1) ≥ 2. So r ≥ 2, giving t ≥ 10 and Δ ≥ 512. Even in this shape:
- the first stage already maps rank k to rank k + 11;
- the weight has about 500 columns at each gap height;
- the Schur modules have dimension far beyond any exact elementary-divisor computation.

The admissibility conditions of `IsAdmissibleData` also require x, W and b to be large (`IsLargeScale`), so the actual data are not small instances at all.

**Conclusion (negative, for the method).** A plain-chain composite bound for an actual admissible weight **cannot** be obtained by the exact matrix computations of #56–#62. It needs a structural argument. The natural route is the one the pinned proof itself uses in `norm_jet_minorProd_jetSeries_le`:
- the Schur jet entry factors through **products of minors, one per column**, grouped by column type (height 1, height k, gap heights);
- the pinned bound `predictedDivisibility` is a sum over column types.

A composite version would bound the two-stage composite **per column type** and add the results. Then the comparison with `predictedDivisibility` would be made in the same normalization. This is the proposed next step. **No bound is claimed here.**
