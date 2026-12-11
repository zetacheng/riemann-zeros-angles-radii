# T1.25 — Restricted sharpness and cross-prime arithmetic compatibility

Claude, independent research round, stacked on PR #81 (T1.24). The T1.24 corrections are a
separate commit on #81 (8af4cde). That commit withdraws T1.24's "sharpness lies in the removed
sector" claim and revises T1.24 to Decision C. Pinned upstream:
`leanprover-community/riemann-hypothesis@5b395ff`. No Lean, Count, M3 or v50 change. No RH
claim. The factor-2 slack is left to T3.1. No toy computation.

Tags: **[P]** pinned declaration; **[P\*]** proved here from pinned lemmas, not formalized;
**[C]** conditional or speculative.

**Decision: C.** The admissibility and sharpness interfaces are reconstructed. *(After review of
#82: §1 freeness weakened to cyclicity, §3.3 extended to the mixed-difference criterion for
several places, §3.4 weakened to necessary invariance conditions.)*
- The pinned sharpness is a **level-1** statement only: a local jet coefficient in the rank-one
  twelve-copy model, used on the height side.
- A pinned-style local replacement at N is proved at level 1.
- Restricted sharpness at levels 2–4 remains **undecided**. The decisive quantity is whether the
  replaced coefficients are congruent along a scalar orbit, and it is not computable from the pin.
- The level invariance of chain data is a genuine admissibility constraint between levels 1 and
  2. It is not shown to force a gap.
- No transfer, no gain claimed.

---

## 1. (A) Verifications and corrections of T1.24

**Tame characters above N [P].** Checked directly against the definitions:
- `chainChar ϑ j = liftChar (ϑ.pow j) j`, with tame part `liftTamePart = chiMLocal ^ j * ϑ.tamePart`.
- `chiMLocal w = 1` unless `IsChosen w`, and `not_isChosen_of_N_mem` holds for w | N.
- `ϑ.tamePart w = 1` for w ∉ Q (`tamePart_eq_one`). A place w | N has w.q = N, so
  `TameChar.coprime` excludes it from Q.
- `chiZero_hasWeight` and `upsilonU1_hasWeight` both have tame part 1. `rankTwist` multiplies by
  powers of `upsilonU1`.

So every lift character is trivial on integral z_w with archimedean part 1, by
`HasWeight.apply_eq`. Hence C_w = 1, confirmed.

**Pole-orbit lattice [P\*].**
- At w, the translates heis(x′)·vac with x′_w running over N⁻¹𝒪ⁿ/𝒪ⁿ are, up to roots of unity,
  indicators of disjoint cosets times a fixed character.
- They are therefore linearly independent, and their 𝒪-span is the direct sum over cosets.
- The scalar z_w permutes the nonzero cosets freely: z mod w generates F_N^×.
- Monodromy. Around an orbit of length N−1 the multipliers multiply to a root of unity μ, coming
  from finMultiplier and the Heisenberg cocycle.
- On level forms, z_w^{N−1} ∈ levelX 0 and lift_{ω(k,1)Φ} = lift_Φ for k in the level
  (`lift_equivariant`). So on the quotient Q of data **seen by lifts of level forms**, z_w^{N−1}
  acts as 1.
- **Corrected (review of #82).** The earlier sentence "that quotient is 𝒪[C_w]-free" is
  **withdrawn**: triviality of the monodromy on a quotient does not make the quotient free. What
  is proved:
  - **(i) Free when μ = 1 on the datum module itself [P\*].** Let the orbit module be
    O = ⊕_{c∈C_w} 𝒪 e_c with z·e_c = μ_c e_{zc}, the μ_c units. If μ = ∏_c μ_c = 1, rescaling
    e′_{z^i} := (∏_{k<i} μ_{z^k}) e_{z^i} gives z·e′_{z^i} = e′_{z^{i+1}} for all i. So O ≅ 𝒪[C_w],
    free of rank 1. In general O ≅ 𝒪[x]/(x^{N−1} − μ).
  - **(ii) On Q only cyclicity [P\*].** The image of each orbit in Q is a **cyclic**
    𝒪[C_w]-module, a quotient of O on which z^{N−1} = 1. Freeness is **not** established. The
    value of μ on the datum module (finMultiplier(z^{N−1}) times a Heisenberg cocycle) is not
    computed here.
  - **Why it matters (counterexample, kept).** Let C = ℤ/2 and Q′ = 𝒪[C]/(1 + z) ≅ 𝒪 with z = −1.
    Then R^∨ = 1 − z⁻¹ acts as 2, whose elementary divisor is a non-unit at p = 2. So on a non-free
    cyclic quotient, T1.23 Theorem I (unit elementary divisors) can fail at p | N−1.
  - **Consequence.** The distance-to-kernel statements below are proved only for orbits whose
    module is free (case (i)). On Q they hold under the **additional hypothesis** that each orbit
    image is free. At p ∤ N−1 this is unnecessary: there the sector projections are integral, and
    R^∨ acts on each sector by 0 or by a unit.
- Outside Q, for example in the twelve-copy model of §2 where there is no level, μ may differ
  from 1. The orbit module is then 𝒪[x]/(x^{N−1} − μ), and R^∨ has cokernel 𝒪/(1 − μ).

**Projection coefficients.** Corrected on #81: they are (N−1)⁻¹·μ_{N−1}, integral iff p ∤ N−1.

**`restrictToY` in three parts [P].** The definition is
  restrictToY = (∏_τ Φ_τ(π̄)^{−n_τ}) • branching ∘ (coordinate restriction g ↦ φ(borderU g)).
1. **Coordinate restriction** (sup over the points diag(h, 1) only) can only raise the valuation.
   It acts differently on the full and ramified minima, so it can create or hide a gain.
2. **Branching** is an integer matrix (`branching`, `IsBranchingMap`). It cannot lower valuations.
3. **Normalization** is the scalar ∏ Φ_τ(π̄)^{−n_τ}. It is a unit at p ≠ N
   (`GaugeLe.restrictToY` for p ≠ N). At p = N it is an exact, sector-blind scalar, handled by
   `restrictToY_of_diag` with `diagPointN`.

**Scope of the pinned sharpness [P].** It is a level-1 statement on the lower-bound side; §2 has
the details. T1.24's sector claim is withdrawn.

## 2. (B) The sharpness witness, reconstructed

The theorem is `exists_rpow_neg_localPrimeSumTotal_le_norm_coeff` (BoundAttained.lean).

**Statement.** For degrees κ ≤ l ≤ κ + x⁴² there is t ≠ 0, with conjugates ≤ exp(fmb/k) and
**independent of p and of 𝔪**, such that the following holds for every 𝔪 = (π_M), every prime p
(including N) and every ι:
- there exist γ of degree l and a class y₀ mod 𝔪 with
  v(vacuumScale¹² / t · ∏ l_τ! · coeff_γ twelveTaylor(indicatorDatum 𝔪 y₀)) ≤ S_p,
  where S_p = `localPrimeSumTotal p`.
- So the bound is sharp **up to v(t)**. It is an inequality, not an equality, and v(t) can be
  positive at finitely many p.

**Dependency chain.**
1. `exists_isTightFrame`: a tight frame w of length M, with a unit index i₀ at p.
2. `leastValLE_twelve`: the curve sharpness LeastValLE for θ and y of `P.cmCurve` at slope
   p/(p²−1) (OneCurve, LeastValuation, Cases, Couplings and NearPairs).
3. `exists_integral_isThetaFunction_twelveTaylor_eq` (via `exists_isResolutionProduct_of_isTightFrame`):
   an integral F on Hom(E, E¹²) whose twelveTaylor is the product of the curve series.
4. `exists_norm_le_norm_indicatorDatum`: Fourier inversion
   (`exists_fourier_coefficients`, `exists_rho_finVec_vacElem_eq_sum_modDatum`) writes M^{12f}·F
   as a root-of-unity combination of indicator data mod 𝔪. An ultrametric pigeonhole then picks y₀.
5. `exists_le_norm_coeff_indicatorDatum`, then normalization by intFactor = M^{12f}·∏ lossProduct².

**Local components of indicatorDatum 𝔪 y₀** (`modDatum`):

| place | component |
|---|---|
| ∞ | Gaussian (`Fock.vacVector`) |
| places dividing 𝔪 = (π_M) | indicator of the class y₀ in (𝒪/𝔪)¹² |
| every other finite place, including p and all places above N | the vacuum (`vacElem`) |

**Nature of the witness.** It is a **local jet-coefficient witness** in the rank-one twelve-copy
model Hom(E, E¹²). It is not a `liftKernel` datum on Hom(X_j, X_{j+1}), not a chain datum, and
not a compositeLift. *(Consolidation: throughout this note, "witness" at level 1 means such a
local coefficient witness; an **actual composite-lift witness** would be an admissible ramified
source form φ and chain datum Ψ for which the GaugeLe bound of compositeLift ϑ Ψ φ is attained. No
statement about level-1 witnesses is used as, or implies, a statement about composite-lift
witnesses; see §6.)* Its only pinned use is `exists_isTestForm_le_norm_inner_trivialLift`
(TwistedValueHeights.lean), which bounds heights of twisted Hecke values from below.

## 3. (C) Local replacement at N

1. **Tensor factorization does not give multiplicativity [P\*].** A theta jet coefficient is a
   *global* lattice sum Σ_x ∏_v F_v(x). Changing F_N changes which coset is summed. There is no
   local unit factor, so item 2 of the brief ("contributes only a unit") **fails as stated**.
2. **Additive replacement works at level 1 [P\*].** This is the analogue at N of pinned step 4.
   - The vacuum at the places above N is the twisted indicator of the standard lattice. It is the
     exact sum, with coefficients 1, of the indicators of the cosets y₁ + N𝒪¹², y₁ ∈ (𝒪/N)¹².
   - jetSeries is linear and the valuation is ultrametric.
   - So for each (𝔪, y₀, γ) there is y₁ with
     v(coeff_γ twelveTaylor(indicatorDatum 𝔪 y₀ with the N-part replaced by 1_{y₁})) ≤ v(original).
   - So what survives replacement of the N-vacuum by **some** coset indicator is the **existence
     of a coefficient satisfying the required valuation inequality** (≤ S_p up to v(t)), at no
     cost. Equality of valuations with the original coefficient is **not** claimed: the replaced
     coefficient may have strictly smaller valuation. *(Wording made precise in the final review.)*
3. **Does ramification preserve the leading coefficient? Undecided [C].**
   - If y₁ ≡ 0 at every w | π, the replaced datum is still scalar-invariant at every w and is
     removed by R^∨.
   - If y₁ ≢ 0 at some w, its scalar orbit under C_w is free as a set. Write
     a_c = coeff_γ(datum with 1_{c·y₁}).
   - **One ramification place (s = 1), free orbit module (§1 (i)), coefficients taken in the
     monodromy-trivialized basis of §1 (i).** By T1.23 Theorem I, the
     restricted coefficient has valuation equal to **the distance of (a_c)_c to the
     orbit-constant vectors**.
   - **Several places (s ≥ 2), corrected after review: the mixed-difference criterion [P\*].**
     - Let W = {w | π}, and let C′ = ∏_{w∈W} C_w act on the coset index c = (c_w)_w.
       **Basis (made explicit in the final review).** Work in a **monodromy-trivialized,
       compatible joint orbit basis** (e′_c)_{c∈C′}: one basis of the orbit module on which every
       z_w acts by the pure shift, z_w·e′_c = e′_{c·z_w}, simultaneously for all w (the joint
       version of the rescaling in §1 (i)). Put a_c := ℓ(e′_c). Then
       ℓ(R^∨ e′_c) = Σ_{S⊆W} (−1)^{|S|} a_{c·z_S⁻¹} = (∏_{w∈W} Δ_w a)(c),
       where Δ_w a(c) = a(c) − a(c·z_w⁻¹). This is the **full mixed difference** over all s places.
       **Operator convention (made explicit in the final review).** This formula is for
       R^∨ = ∏_{w∈W}(1 − z_w⁻¹), the convention of T1.24 §2 (R^∨ = ∏(1 − ω(z_w,1)⁻¹)), with
       z_w·e′_c = e′_{c·z_w}: indeed (1 − z_w⁻¹)e′_c = e′_c − e′_{c·z_w⁻¹}. If one uses instead
       R^∨₊ := ∏_{w∈W}(1 − z_w), the formula becomes ℓ(R^∨₊ e′_c) = Σ_{S⊆W} (−1)^{|S|} a_{c·z_S}.
       The two operators differ only by a sign and an invertible translation:
       1 − z_w⁻¹ = −z_w⁻¹(1 − z_w), so ∏_w(1 − z_w⁻¹) = (−1)^s z_W⁻¹ ∏_w(1 − z_w), with
       z_W = ∏_w z_w acting invertibly. Their kernels, images, elementary divisors and the
       minimal-valuation conclusions below are therefore the same.
       In the original coset basis e_c (indicators of cosets), z_w·e_c = μ_{w,c} e_{c·z_w} with unit
       multipliers μ_{w,c}, and the same formula holds only after inserting these units; the a_c
       of the coset indicators then differ from ℓ(e′_c) by unit factors.
     - If the orbit module is free over 𝒪[C′] with such a joint basis, then T1.23 Theorem I
       applies to the tensor product ⊗_w(1 − z_w⁻¹). The minimal valuation of ℓ∘R^∨ on the orbit
       is the distance of a to the subspace Σ_{w∈W} Inv_w, where Inv_w is the space of functions
       constant along the C_w-direction.
     - **Criterion:** restricted level-1 sharpness on that orbit holds iff some mixed difference
       (∏_w Δ_w a)(c) attains the minimal valuation. Equivalently, a is not congruent, at that
       valuation, to a sum of functions each of which is constant in one direction.
     - **A single nonvanishing directional difference is not sufficient (counterexample, kept).**
       Take s = 2 and a(c₁, c₂) = f(c₁) with f non-constant. Then Δ_1 a ≠ 0, but Δ_1Δ_2 a = 0, so
       R^∨ kills the whole orbit contribution.
     - If the datum is integral (invariant) at some w, then Δ_w a ≡ 0 and the orbit is removed.
   - The pin contains no data on the a_c.
   - [C] Under CM reciprocity, which is not in the pin, the coset theta coefficients along a
     scalar orbit are Galois conjugates σ_c(a₁). A congruence a_c ≡ a₁ would then be a congruence
     between conjugates. Nothing forces this, and nothing excludes it.
4. **Chain-datum admissibility fails for arbitrary coset indicators [P].**
   - `IsChainDatum` requires the glued tensor to be invariant under the levels `levelX j`, whose
     mirabolic congruence at the places above π acts on the N-local data.
   - **Corrected after review: necessary condition only.** The earlier statement that the
     admissible N-local components *are* the `lastColDatum y` / `charDatum y` family and its glued
     combinations is **withdrawn**: no spanning theorem is proved. What is established [P\*]:
     - **(a)** `IsChainDatum` requires the **glued tensor** to be invariant under the stage levels,
       acting at w through T ↦ k_{j+1} T k_j⁻¹ with k_j, k_{j+1} in the mirabolic congruence
       subgroups (last row ≡ e mod π). This is a joint condition on the tensor, not a condition on
       each factor separately.
     - **(b)** For a plain, unglued tensor this forces each N-local factor to be a function on
       matrices mod N that is invariant under that action.
     - **(c)** `lastColDatum y` and `charDatum y` are examples used by the pin. Whether they span
       all invariant functions is not claimed.
   - A single coset indicator 1_{y₁} fails condition (b) for generic y₁: its coset is moved by
     some mirabolic pair. So it is not admissible as a plain factor. This is not claimed for every
     y₁, nor for glued combinations.
   - Scalars act freely on the nonzero cosets, so the mixed-difference analysis of item 3 applies
     to any admissible family whose orbit modules are jointly free (compatible trivialized basis, §3.3). The coefficients a_c are then those of
     the actual lift data, which are not available.
5. **Realization in an actual theta lift: not established.** The twelve-copy witness lives in a
   different space. The pin realizes it only inside a OneLift test form, not inside the chain.

## 4. (D) Cross-prime compatibility

The candidate obstructions:

| candidate | status |
|---|---|
| gluing / level invariance | **proved necessary condition** (§3.4): the glued tensor must be invariant under the stage levels; for a plain tensor each N-local factor must be invariant under the mirabolic action. No spanning or "mirabolic-averaged" description of all admissible data is claimed *(consolidation: the earlier "admissible N-local data are mirabolic-averaged" overstated the corrected §3.4)*. This is a real difference between levels 1 and 2. No valuation gap is derived from it. |
| global rationality / theta summation | the jet coefficient is a global sum (§3.1); it gives no gap, only non-multiplicativity |
| character compatibility | C_w = 1 (§1): no obstruction |
| CM / Frobenius | [C] orbit coefficients may be Galois conjugates; no congruence is forced |
| ramification constraints | Theorems S and A (T1.24): removal of the invariant sector only |
| shared resources | none identified |

**Conclusion.** No obstruction is proved to force a positive uniform gap. What is missing is a
limitation of the available construction, not an established arithmetic obstruction.

## 5. (E) The prime p = N

**Exact scalars [P].** `norm_detCharAt_diagN_le` rests on `HasWeight.norm_padic_eq_prod`, an
*equality* of character norms. The factors γ (`upCommutationFactor`) and `gluedFactor` are exact
scalars and are already contained in c of `doubleLiftChain_gluedDoubleLiftDatum_eq_smul_chain`.
They are sector-blind and are not recounted.

**Per-lift direct bound N^{fb} [P].** `schrodingerOpAt_directDatum_mem_raises` proves it by
Fourier expansion of the direct datum mod N, normalization by c = absNorm(N)^{n′n}, and
standard-data integrality. It is an **a priori upper bound**. The pin has no witness that it is
attained after the ramification annihilation. Note that S_N = 0 here: `localPrimeSum_eq_zero` (Estimates.lean) gives localPrimeSum N y σ = 0 for x₁ ≤ N and y ≤ a, hence localPrimeSumTotal N = 0 (and gain(N) = 0, `gain_eq_zero`). So the pinned twelve-copy sharpness says nothing about it. **Undecided.**

## 6. (F) Four levels

| level | status |
|---|---|
| 1. local jet coefficient | **pinned** (all p, up to v(t)); additive N-replacement preserves the existence of a coefficient satisfying the valuation inequality (§3.2), not equality of valuations |
| 2. admissible ramified datum | undecided: needs the mixed-difference criterion (§3.3) for admissible data satisfying the necessary invariance (§3.4), with jointly free orbit modules in a compatible trivialized basis (§1, §3.3) |
| 3. actual theta lift | no pinned witness |
| 4. compositeLift and GaugeLe | no pinned witness |

No level is inferred from another. Restricted sharpness does not fail in any proved sense, so no
gap is claimed and there is no budget change.

## 7. Negative results and counterexamples kept

- Multiplicative local replacement fails (theta coefficients are global sums).
- The twelve-copy witness is not a chain datum.
- A **generic** single N-coset indicator fails admissibility **as a plain factor** (§3.4). This is not claimed for every coset, nor for glued combinations. *(Aligned with §3.4 in the final review.)*
- A non-free cyclic orbit quotient can give non-unit elementary divisors for R^∨ (𝒪[ℤ/2]/(1+z),
  R^∨ = 2 at p = 2). This is why freeness on Q is stated as a hypothesis.
- A single directional difference ≠ 0 does not imply restricted sharpness for s ≥ 2
  (a(c₁, c₂) = f(c₁)).
- The orbit-module monodromy μ can be ≠ 1 outside the level quotient, which would give torsion
  𝒪/(1 − μ).
- All T1.12–T1.24 counterexamples are untouched.
