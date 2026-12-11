# RH research consolidation — final report (T1.1–T1.25)

Claude, 2026-12-10. Documentation only. Tier 1 (exploratory). This report claims no new theorem and no RH progress, and it changes no Count, M3, v50 or Lean result.

- **Repository state:** main f8b96bf. PRs #55–#83 are merged; consolidation PRs #63–#83 were reviewed by ChatGPT and merged with author authorization.
- **Pinned upstream:** leanprover-community/riemann-hypothesis@5b395ff. All "pinned" references are to that commit, under `src/`.
- **PGA repository:** zetacheng/prime-gearbox-algebra, main 5b264a6. It was inspected read-only and not modified.

## 0. Scope and labels

The T1 track studied one question about the pinned Count architecture: **can extra p-adic divisibility of the composite theta lifts (Schur rows, couplings, carries, collisions, cross-layer and source-side effects) be turned into a strict gain against the pinned GaugeLe/IndexLe budget?** "Obstacles" in §5 are obstacles *for this question*. This report does not assess the status of RH or of the upstream formalization.

**Labels.**

| Label | Meaning |
|---|---|
| **[P]** | written proof in the note, reviewed (Tier 1) |
| **[P\*]** | proof by reading the pinned Lean source; not Lean-checked here |
| **[K]** | exact computation (fixed seeds; reproduced in consolidation where stated) |
| **[C]** | conditional on stated hypotheses |
| **[Conj]** | conjecture |
| **[H]** | heuristic or expectation |

All results are Tier 1 and non-load-bearing. Agreement of two AI reviewers is not a proof or a peer review.

**Decision letters**, as used in the notes:
- **C**: interface reconstructed, no pinned improvement shown;
- **D**: the mechanism is excluded at that layer.

**Round index.**

| Round | Note (`explorations/`) | PR |
|---|---|---|
| T1.1 | claude-t1-universal-kernel-matrix | #55 |
| T1.2 | claude-t1-step2-small-models | #56 |
| Prime Chain test | claude-prime-chain-test | #59 |
| T1.3 | claude-t1-3-minor-schur | #60 |
| T1.4 | claude-t1-4-gauge-action | #58 |
| T1 composite inputs | claude-t1-composite-inputs | #61 |
| T1.5 / T1.6 | claude-t1-6-gauge-lattice | #62 |
| T1.7 | claude-t1-7-c1-c5-source-audit | #63 |
| PGA map / P1 | prime-gearbox-algebra-literature-map | #64 |
| T1.8–T1.25 | claude-t1-8 … claude-t1-25 | #65–#82 |
| Log reordering | (documentation only) | #83 |

## 1. Established results

### 1.1 Last-lift and composite matrix framework (T1.1–T1.7)

- **[P][C] T1.1 Theorem K (sufficient direction only).**
  - Every last-lift Schur kernel matrix is (I ⊗ 𝒦)·Ũ, with 𝒦 independent of the data, under (P1)–(P3).
  - Under (P3-out): s_k(T) ≥ s_k(I ⊗ 𝒦) + v_min(Y) + v_min(R).
  - **Lemma E** [P]: s_k(AB) ≥ s_k(A) + v_min(B).
  - Counterexample to the converse kept: 𝒦 = I, Ũ = pI.
- **[K] T1.2.** Relative gains of 𝒦 in the 2×1 models: p = 3 gives ε, 9ε, 32ε; p = 5 gives ε, 13ε (λ = ξ = 1). Not transferred.
- **[P]/[K] Prime Chain test (#59).**
  - Exact form 𝒦 = P·D_row·exp(c′A).
  - Absolute-precision lemma [P]: entries perturbed by valuation ≥ h leave every min(s_i, h) unchanged.
  - The valuation-weighted graph shadow is insufficient: the R142 counterexample gives 16ε against a true 15ε.
- **[K] T1.3 (square model, not an admissible lift).** Gains 0, 7ε, 4ε. The earlier negative inference about admissible weights is withdrawn.
- **[P\*] T1.4.** The gauge of one lift equals ‖A·η‖ with A = χ_d·D₁·schurJet(jet Ψ′). This is an operator identity only between the transformed objects (Ψ′, η), not a fixed-basis identity.
- **[P][C] T1 composite inputs.**
  - Absorption lemma: if M_x𝒦_prev = a𝒦_prev N_x, then s_k(T) ≥ s_k(I⊗𝒦_comp) + m + b_R + b, under (C1), (C3), (C4), (C5) and (C2a)/(C2c).
  - [K] The 1→2→3 toy gains 0 and 57ε.
- **[P][K] T1.6.** The matrix inequalities are rigorous. Reading them as chain-bound comparisons is [C] on (C1)–(C5), with (C3) not proved.
- **[P\*] T1.7 source audit.**
  - kernelProduct is a plain composite (M = I), with exact telescoping of base points.
  - (C1), (C3) and (C5) hold for the chain. (C2) holds with M = I for standard data.
  - At non-split primes (P1) is not guaranteed, and the coset-dependent diagonal Hecke junctions remain (§5).
  - [K] The k = 2 rerun reproduced 5 of 9 cases (limitation recorded).
- **[P\*] T1.8 (P2)/(P3) interface.**
  - (P2) holds for standard data of level one at non-split p.
  - One ϖ, one l and one α serve every stage.
  - Finite-degree Theorem K [P]: 𝒦 at multidegree D needs only the l_{ej} with (p^e+1)p^j ≤ |D| and p^e ≤ max D_τ.
  - Open: the l_{ej} are units for j ≥ 1 in no exported statement; level-δ data are not covered.

### 1.2 Prime Gearbox arithmetic (PGA map, T1.9–T1.15)

- **[P] P1 theorem (#64).** For v(a) < 1/(p−1): v_p([Yⁿ]exp(aΣ_j Y^{p^j})) = n·v(a) − v_p(n!), with a unique least term. Known; ChatGPT proved v(a) ≤ 0, Claude extended the range. [K] Checked for p = 3, 5, 7. At the boundary, a genuine tie occurs.
- **[P] T1.9.** For a polynomial functor F with GL(𝒪)-stable integral form, the elementary-divisor valuations of F(A) are the weights ⟨χ, s⟩ (Schur polynomial dictionary). Folklore. It does not apply directly to 𝒦.
- **[P] T1.10 coupling absorption.**
  - E_cross = exp(p c_ϖ R) is integral and invertible, so 𝒦_full = 𝒦_teeth·U with U integral unitriangular.
  - Elementary divisors and column lattices are unchanged, for single layers and for two-layer composites. [K] Checked.
- **[P] T1.11 PGIT factorization.** 𝒦 = ϖ^{−|D|}c_ϖ^{|D|}·C·B·D_c with s(C·B) = s(C). [K] The upper bound is close to the truth in the computed models.
- **[P] T1.12.**
  - v_p(d_ν) = |ν| − Σ s_p(ν_x)/(p−1).
  - The exact column-scaling identity for S_k.
  - Filtered lower bounds [K].
- **[P] T1.13 threshold cost.**
  - C(h) = Σ max(h − s′_i, 0) = ℓ_v(𝒪^M/Y_h).
  - Legendre dual S′_k = max_h(kh − C(h)), with subadditivity.
- **[P] T1.14.**
  - An exact-Legendre form of the pinned step-4 bound.
  - The structural deduction D_pga ≤ the pinned e = 1 deduction for Sym^A × Sym^B with a two-place swap.
  - Theorem A never exceeds the pinned error.
  - [K] The row minimum is attained in all 16 models.
- **[P] T1.15.**
  - M_p(c,h) = s_p(c) + (p−1)K_max(c,h), with a closed formula for K_max.
  - Theorem B′ for any diagrams and any partner permutation.
  - Asymptotics: Theorem A gains Θ(log B); on the Sym line A = pB, Theorem B beats the pinned deduction by Θ(B).
  - Transfer of Theorem A to GaugeLe is [C] on a formal re-proof. There is no transfer for B or B′.

### 1.3 Collisions and marking (T1.16–T1.17)

- **[P] T1.16 Theorem H (hybrid deduction).**
  - Exact saving criterion: a strict saving iff Σ_{e∈U}[min(t/p^e, r′+t′) − r′] > D_joint(U) for some U ≠ ∅.
  - Necessary condition: **at least one participating edge** e ∈ U has r′ < t/p^e and t′ > 0. It is not sufficient, because D_joint(U) must also be paid.
  - [K] Strictly better than the pinned deduction on 7 of 8 toys.
  - [P\*] The uniform margin m·collisionSum ≤ (2/(log b)²)·loss holds for non-exceptional p.
- **[P\*][C] T1.17 Theorem PM.**
  - Within the pinned charging architecture and under (S1)/(S1′)/(S2), full marking is strictly optimal.
  - Marking costs and the collision charge sit in **one valuation (GaugeLe) budget**.
  - At exceptional primes the pin charges a **separate colength (index) budget**, with a Λ-dependent *upper bound* ≤ loss(p)·dim. Actual-colength optimality is open.
  - [K] A full mark is a minimal vertex cover, checked in 40 group models.

### 1.4 Cross-layer and Schur pairings (T1.18–T1.20)

- **[P] T1.18.**
  - Diagonal gauges = tropical bound, for **unrestricted real diagonal valuation profiles** γ. This is a supremum, attained when some α has both valuations finite. Gauges **realizable** over a fixed valued field have valuations in its value group (e.g. (1/(p²−1))ℤ). For those the supremum need not be attained, and the identity holds only up to that discreteness; only the bound "≤ trop_r" holds unconditionally.
  - The structural two-layer gain equals D_pga when N(p−1) ≥ max(A,B).
  - [K] The fixed-N gain is small (−1 to 4) for N ≤ 8, B ≤ 16. Asymptotic boundedness at fixed N is not established.
- **[P] T1.19.**
  - The two-layer composite is an apolar pairing ⟨u^βΓ^m, u^νΓ^n⟩.
  - Theorem R (Wilson–Lucas): a gain iff the Λ-sum, normalized at the common minimal valuation, vanishes mod p.
  - [K] Agrees on all 11 699 pairings.
  - The two-layer raises lemma is [C] on (C1)/(C4)/(C5) **plus the junction hypothesis (J)**.
- **[P] T1.20.**
  - Exact reduction ⟨Γ^m, Γ^m⟩ = (m!)²p^m[x^m]W(x)^N.
  - The mod-p Frobenius–Plücker identity det 𝔊 ≡ Σ Pl(u)^p Pl(v).
  - [K] The pairing gain equals L on m = p^L − 1 in the computed range.
  - **[Conj] Conjecture C:** gain = v_p(C(m+N−1, N−1)). It is paused and reserved for PGA.

### 1.5 Restriction, source, ramification and sharpness (T1.21–T1.25)

- **[P] T1.21.**
  - Threshold cost C_K(h) = Σ(h − s_i)₊ for one finite matrix.
  - Joint cost C_joint = C₁ + C₂ − ℓ(M/(M¹+M²)).
  - Transport bound from K₂ = Λ∘K₁.
  - [P\*] The pin restricts selectively at exceptional primes and at p = N. The pinned lemma has three cases, and the colength bound is doubled before the budget.
- **[P\*] T1.22.**
  - Theorem R: the integral ramified lattice is R(M_full), a direct summand.
  - Layer-1 bad directions are accessible as input Weyl coordinates.
  - The T1.21 formula needs a finite-matrix representation, which fixing (ϑ, Ψ) does not provide.
  - The observation module need not be finitely generated: a rank-1 example with a **finite positive irrational** threshold.
- **[P\*] T1.23.**
  - Theorem T: central translations pass exactly through every theta lift, with C_w = 1.
  - Theorem I: the twisted ramifying operator has unit elementary divisors. So at the **stage level X_j** the operator itself gives exact cancellation and rank reduction, but **no intrinsic divisibility gain**. A gain through **component selection** (the low-valuation part lying in ker R_C) is not excluded. It is not established either.
  - ker R_C is the sum of the directional twisted-invariant submodules.
- **[P\*][C] T1.24.**
  - Theorem S: lift∘R = lift with first datum R^∨ = ∏(1 − ω(z_w,1)⁻¹).
  - Theorem A: Σ_N-invariant data annihilate the ramified source.
  - Datum side: content ≥ t gives G ≥ b + t − m_full.
  - Hypotheses: (F), a **compatible joint** free-orbit decomposition over C′ = ∏_w C_w (single-direction freeness over each 𝒪[C_w] is not enough); (Std), standard-data closure.
- **[P\*][C] T1.25.**
  - Additive N-replacement preserves the existence of a coefficient satisfying the level-1 inequality.
  - The mixed-difference criterion, in a trivialized joint orbit basis, for R^∨ = ∏(1 − z_w⁻¹).
  - **Single-direction** freeness: the orbit module is free over 𝒪[C_w] when μ = 1 on the datum module, and only cyclic on the level quotient. **Compatible joint** freeness over 𝒪[C′], which the mixed-difference criterion uses, is a hypothesis.
  - Level invariance gives necessary conditions only.
  - Four witness levels are distinguished.

## 2. Negative results, counterexamples and withdrawn claims

**Negative results (kept).**
- **Collision direction closed under the pinned architecture, given the size hypotheses (S1)/(S1′)/(S2).** Collisions are within loss(p) for non-exceptional p and removed by marking for exceptional p. Under (S1)/(S1′)/(S2), which follow from the admissible-data definitions but are not Lean-checked, full marking is optimal and partial marking cannot improve the budget (T1.16, T1.17). Optimality under actual-colength charging is open.
- Torus gauges give 0 on all toy composites (T1.6, T1.18).
- In the **computed** height-2 models (2→3→4; the cases and parameter ranges of T1.20; one case did not finish), the tropical and uniform gains are 0 and residual cancellation is of counting type only. No conclusion is drawn beyond these models (T1.20).
- No strict improvement of the pinned budget from selective or joint restriction (T1.21, Decision C).
- At the source layer, the suppression "im A avoids bad directions" is excluded (T1.22, Decision D).
- No **intrinsic** divisibility gain from the ramifying operator at the stage level (T1.23). Gain through component selection is not excluded, and not established.
- No fractional gain at p | N−1 under (F) (T1.24).
- At p = N the exact scalar loss cannot be improved by selection (T1.24).

**Counterexamples (kept).**

| Round | Counterexample |
|---|---|
| T1.1 | 𝒦 = I, Ũ = pI |
| Prime Chain | graph shadow 16ε vs 15ε |
| T1 composite | (C2b) swap |
| T1.8 | mixed monomial z_τ⁶z_σ⁵z_ρ in Γ₁³, p = 3 |
| T1.14 | worst-row minimum below predictedDivisibility by 1/4 to 15/8 |
| T1.16 | r′ ≥ t/p |
| T1.20 | the trace coupling is not a Plücker function (SL₂ frame change); general pairing gains up to 6 |
| T1.21 | zero saving at Sym (3,2), t = 1/2 |
| T1.25 | 𝒪[ℤ/2]/(1+z), R^∨ = 2 at p = 2; a = f(c₁) for mixed differences |

**Withdrawn or narrowed claims.**

| Round | Withdrawn or narrowed claim | Correction |
|---|---|---|
| T1.3 | negative inference about admissible weights | withdrawn |
| T1.7 | log wording | narrowed |
| T1.8 | placewise criterion p^{e+j}, p^j ≤ max D_τ | withdrawn; replaced by the L′_D criterion |
| T1.14 | toy exponential missing reverse partner teeth | spectra corrected (124 → 239/2, 217 → 205) |
| T1.16 | "strict saving once r′ < t/p^e" | replaced by the exact criterion |
| T1.17 | "ColengthDvd is not a separate budget"; heading "One budget, not two" | withdrawn |
| T1.18 | fixed-N boundedness | finite-range only |
| T1.19 | raises lemma without junction hypothesis; global image ⊆ kernel | narrowed |
| T1.20 | "grows without bound"; O(log); Λ² projection as established | withdrawn or marked open |
| T1.21 | height-2 joint = transport for all thresholds; Sym "interference" | grid-only; non-sharpness only. Three table entries corrected to the recorded output |
| T1.22 | "index 1 at every p"; statement/proof conflation; S_pinned ⊆ O_c; formula "verbatim" on M | corrected |
| T1.23 | Y-level transfer; "images of unramified source components"; "ϑ-dependent" | scoped to stages, withdrawn, superseded |
| T1.24 | sharpness-witness claim (category error) | withdrawn; Decision B → C. Also: sector claim without (Std); unconditional freeness; G ≥ t | corrected |
| T1.24 / T1.25 | T1.24 sharpness claim | withdrawn (T1.25 §0; #81 Decision C) |
| T1.25 | quotient freeness; directional differences sufficient; spanning; "mirabolic-averaged"; "preserves sharpness" | weakened or withdrawn |

## 3. Results transferred to PGA

PGA main 5b264a6 contains only the README. **Nothing from this track is merged into PGA main.** All transfers are **pending**, as archives in open PGA PRs. The PGA PRs are stacked, so later PRs (#4, #7, #8, #14–#27) carry the same archive files; the table lists the PR that introduces each archive. "Same" and "differs" compare the archived blob with RH main f8b96bf.

| PGA PR (open) | Archive path | RH source | Status vs RH main |
|---|---|---|---|
| #1 (PGA-001 charter) | archive/rh-pr64/ | #64 PGA map and P1 | P1 output and check script **same**; literature map **differs** (pre-final, 4 lines) |
| #2 (PGA-001 foundations) | archive/rh-pr64-reviewed/ | #64 final; #61 helper | literature map and `claude_t1_composite_inputs.py` **same** |
| #3 (PGA-002 collision laws) | archive/rh-collision/ | #71–#75 at their pre-consolidation heads; #46 collision predicate (GearCollision.lean) | see below |
| #9 (PGA-005 superposition) | archive/rh-superposition/ | #76 (T1.19, head 319057b); Round 139a review | T1.19 note **differs** (pre-consolidation, +8/−5 on main); review **same** |
| #10 (PGA-006 elliptic) | archive/rh-elliptic/ | Rounds 125/128 CM material (not T1) | all copied notes and scripts **same** |
| #21 (PGA-019) | tensor-networks/rh-tensor-law-interface.md | PGA-authored interface | no RH counterpart |

Detail for PGA #3:
- T1.14 and T1.15 notes **same**.
- All outputs **same**.
- Scripts T1.9 and T1.11–T1.18 **same**.
- T1.16, T1.17 and T1.18 notes **differ**: they are the pre-consolidation versions at #73 2bec52a, #74 3be60f1 and #75 f539d83. Relative to main: T1.16 +10/−2, T1.17 +60/−6, T1.18 +10/−7.
- `claude_t1_10_coupling_absorption.py` is the old blob 0b5dd99; RH main has the partner-support blob 41aa08d (forward default identical).

**Consequence.** The archived T1.16–T1.19 notes in PGA still contain claims that were withdrawn or narrowed in consolidation:
- T1.16: the strict-saving overclaim;
- T1.17: "ColengthDvd is not a separate budget";
- T1.18: fixed-N boundedness;
- T1.19: no junction hypothesis.

They should be refreshed from RH main before any PGA merge (§4). In addition, a **downstream dependency audit** of PGA is recommended: any PGA theorem, Lean statement or roadmap item that relies on a withdrawn or narrowed RH claim must be identified and **independently rechecked**, not merely re-linked to the refreshed note. This report does not modify PGA.

## 4. Results not yet transferred, and recommended priorities

**Not transferred:**
- T1.1–T1.8, apart from the #64 map/P1 and the T1 composite-inputs helper;
- the T1.10–T1.13 notes (only their scripts are archived, as dependencies);
- T1.20–T1.25;
- the Prime Chain test;
- T1.3.

**Recommended priority** (for the PGA owner's decision):

| Priority | Item | Reason |
|---|---|---|
| 0 | **Refresh** the PGA #3 / #9 archives of T1.16–T1.19 and t1_10 to RH main (41aa08d), **and audit downstream PGA dependencies** on any withdrawn or narrowed claim, rechecking each dependent theorem independently | PGA archives currently carry withdrawn claims |
| 1 | T1.20: exact reduction, Conjecture C, Frobenius–Plücker identity and obstruction | Core PGA arithmetic; Conjecture C is reserved for PGA |
| 2 | T1.10–T1.13 notes: coupling absorption, PGIT, digit filtration, threshold duality | General PGA algebra; scripts already archived |
| 3 | T1.21 general lattice statements: threshold cost, joint cost, transport bound | General lattice algebra, independent of the pin |
| 4 | General lemmas from T1.22 and T1.25: augmentation-ideal direct summand; mixed-difference criterion in a trivialized joint basis | Reusable, but secondary |
| — | T1.1–T1.8, T1.23, T1.24, the RH-interface parts of T1.22 and T1.25 | RH-pin specific; keep in RH |

## 5. Remaining mathematical obstacles (for the T1 question)

1. **No mechanism yet reaches the pinned budget.** Every gain found is either absorbed by the pinned architecture, closed (collisions, under (S1)/(S1′)/(S2)), or shown only in toy or stage-level models. No Count or M3 improvement is established.
2. **Hecke junctions.** The coset-dependent diagonal junctions ρ_p(d_J) at non-split primes are not covered by the plain-chain audit (T1.7, T1.8). A cross-layer gain would need a non-torus junction gauge or a two-stage raises lemma, which the pin lacks (T1.18, T1.19). Hypothesis (J) is not verified for them.
3. **Level-δ data and unit l_{ej}** are not covered by any exported pinned statement (T1.8).
4. **Multi-row pinned weights and multi-layer accumulation.**
   - Only Sym and height-2 toys were computed. No scalable uniform gain was found in those models and parameter ranges (T1.20).
   - Asymptotics at fixed N are open (T1.18).
   - Conjecture C is open.
5. **Actual composite-lift witnesses.**
   - The per-lift lower bound is not known to be attained on Σ_N-non-invariant chain data (T1.24 §6).
   - Restricted sharpness for actual coefficients is undecided (T1.25).
   - The per-lift N^{fb} bound at p = N is undecided.
6. **Structural hypotheses left unverified.**
   - (F): a compatible joint free-orbit decomposition on the level quotient. Only single-direction cyclicity is proved there, and freeness over each 𝒪[C_w] would not by itself suffice.
   - (Std): closure of standard data under the ω(z_w,1)-translates.
   - A finite-matrix representation of the GaugeLe observation.
   - The Y-level diamond descent (T1.22–T1.25).
7. **Transfer of Theorem A** (T1.15) to GaugeLe needs a formal re-proof. Count impact was not assessed.

## 6. T3.1: separating the valuation and colength budgets

**Status.** This is a **candidate pending formal verification**, not an established upstream improvement. Nothing is implemented, and no strict Count improvement is inferred before the formal dependency chain (§6.4) is complete.

### 6.1 Exact pinned interfaces (5b395ff, `src/New/...`)

| Declaration | Location | Role |
|---|---|---|
| `allowedLoss` | UpperBound/Size/Estimates.lean L289 | 2·loss(p) for p ∈ smallNonsplitPrimes; 2mfb for p = N; else 0 |
| `sum_allowedLoss_mul_log_le` | Estimates.lean L313 | Σ_{p∈U} allowedLoss(p)·log p ≤ errorUnit = f a (log b)³ |
| `exists_colengthDvd_gaugeLe_compositeLift` | UpperBound/Divisibility/LocalDivisibility.lean L422 | ∃ l, S with **l ≤ allowedLoss p · finrank SourceForm**, ColengthDvd(integralSourceForms, S, p^l), and **GaugeLe 1 (p^(allowedLoss p − gain p))** on ramified φ ∈ S. One allowance controls both budgets. |
| — its three cases | same, L432–L536 | non-exceptional / p ≠ N: l = 0. Exceptional: proved l ≤ loss·dim via `isOntoUpToColength_prod_scaledHeckeOperator_pow` (L337) and `mul_sum_heckeScalingExponent_le_loss` (L301), then weakened to 2·loss·dim. p = N: `upIntegralForms`, l ≤ mfb·dim, weakened to 2mfb·dim. |
| `gaugeLe_compositeLift_of_isFullMark` | LocalDivisibility.lean L395 | valuation side at exceptional p |
| `gaugeLe_compositeLift_at_N` | UpperBound/Divisibility/ValuationAtLevel.lean L575 | valuation side at N (uses h_ram) |
| `ColengthDvd` | Reduction/Lattices/Colength.lean L40 | finite families: ∃ m, det m ∣ z, m·Φ ⊆ N |
| `TwistedLattice.indexLe_of_colengthDvd` | Reduction/Lattices/TwistedLattice.lean L204 | local exponents j ≤ e(l) with Σ e(l) log l ≤ δ give IndexLe |
| `indexLe_of_mem_image_normalizedPoincare` | Reduction/ShortAndEnough.lean L299 | uses e(l) = finrank SourceForm · allowedLoss(l) (L306–L316) |
| `gainExponent`, valuation-side sum | ShortAndEnough.lean L59, L113–L124 | the **valuation budget** uses allowedLoss through ⌊gain − allowedLoss⌋ and its own `sum_allowedLoss_mul_log_le` |
| `indexBudgetPerDim` (local `let`) | Reduction/MainInequality.lean L104 | = 10·log(1+2b²)·errorUnit; enters the main inequality as targetDim·(mainAmount − 3·sizeError) ≤ n·logNormBound + 2·targetDim·indexBudgetPerDim (L139–L140), with sizeError = f a (log b)⁴ (L102) |
| `collisionExponent` | UpperBound/Size/ShortColumns.lean L124 | j_p = ⌈m·2fa/p⌉, which is distinct from the witness exponent l |

### 6.2 The observation

The colength exponent actually proved is at most **allowedLoss(p)/2 · dim** in all three cases:
- 0 for the non-exceptional primes;
- loss·dim at exceptional primes;
- mfb·dim at N.

The pin charges allowedLoss·dim. The valuation budget needs the full allowedLoss. So the two budgets can be separated, with the colength allowance at allowedLoss/2. On paper this halves the index allowance δ and hence the indexBudgetPerDim needed. Since 2·indexBudgetPerDim ≈ 40·f a (log b)⁴, the index error term would fall to about 20·f a (log b)⁴, next to the sizeError terms (multiples of f a (log b)⁴). This is **a constant in an error term**, not new divisibility. (T1.21 §5, T1.22 §5.3, T1.17.)

### 6.3 Proposed interface (not implemented)

Introduce `colengthAllowance p` (candidate: allowedLoss p / 2) and restate the local theorem with two exponents:

∃ l S, l ≤ colengthAllowance p · finrank SourceForm ∧ ColengthDvd integralSourceForms S (p^l) ∧ ∀ ϑ Ψ, … → ∀ φ ∈ S, φ ∈ ramifiedSourceForms → GaugeLe 1 (p^(allowedLoss p − gain p)) (compositeLift ϑ Ψ φ).

The valuation statement is unchanged. Only the colength exponent and its consumer change.

### 6.4 Verification plan (for a future, separately authorized T3.1)

1. In a new worktree, without touching the Lean 4.19.0 environment, re-derive each case's colength bound against colengthAllowance. In particular, check that the exceptional bound via `mul_sum_heckeScalingExponent_le_loss` is ≤ loss·dim for **every** marked Λ, and that the p = N bound is ≤ mfb·dim.
2. Add `sum_colengthAllowance_mul_log_le` (≤ errorUnit/2) and rewire `indexLe_of_mem_image_normalizedPoincare` (e(l) = dim·colengthAllowance(l)). Confirm that no other consumer uses the colength exponent: the grep at the pin shows ShortAndEnough L306–L316 only.
3. Propagate through MainInequality (L104, L127–L140): indexBudgetPerDim with errorUnit/2. Confirm that the valuation-side sum (ShortAndEnough L113–L124) is untouched.
4. Build the upstream-compatible probe. Run the full upstream build and check axioms.
5. Decide the tier. Changing this constant in the main inequality may count as a strict Count improvement, which is Tier 3: both reviews plus formalization of the load-bearing proofs. The reviewers and the author decide.
6. Record negative outcomes as well, e.g. if some downstream inequality needs the full allowance.

**Requirements for that verification (from the final report review):**
- Keep the **valuation statement exactly as pinned**: GaugeLe 1 (p^(allowedLoss p − gain p)), and gainExponent = ⌊gain − allowedLoss⌋.
- Verify **separately**:
  1. the colength bound in each of the three cases;
  2. **arithmetic types and rounding**: l : ℕ against the real allowance colengthAllowance·finrank, including any floor or ceiling introduced by halving, and the ℝ/ℕ casts in `ColengthDvd` (p^l) and `indexLe_of_colengthDvd` (j ≤ e);
  3. **all consumers** of `exists_colengthDvd_gaugeLe_compositeLift` and of the index allowance;
  4. **downstream constants** in MainInequality.
- Do **not** infer a strict Count improvement until the complete formal dependency chain is checked.

## 7. Dependency map (relevance to the RH proof strategy)

```
Pinned Count architecture (upstream 5b395ff)
├── GaugeLe valuation budget (allowedLoss, gain, divisibilityBound)
│   ├── per-lift jet bounds ── T1.4 (gauge identity), T1.8 (P2)/(P3), T1.14/T1.15 (deductions)  [relevant]
│   ├── collisions/marking ── T1.16 Theorem H, T1.17 Theorem PM                [closed under pin, given S1/S1′/S2]
│   ├── composite chain ── T1.7 audit ─┬─ T1.1 Theorem K / composite absorption (C1–C5)          [relevant, conditional]
│   │                                  └─ Hecke junctions (open, §5.2) ── T1.18/T1.19 need (J)   [key obstacle]
│   └── cross-layer / Schur ── T1.18 tropical, T1.19 apolar, T1.20 Schur                          [toy only; Conj. C → PGA]
├── IndexLe colength budget (ColengthDvd, indexLe_of_colengthDvd)
│   ├── selective restriction ── T1.21 (pin already selective at exceptional p and N)            [relevant]
│   └── T3.1 candidate: factor-2 slack (§6) ── T1.17, T1.21, T1.22            [candidate pending formal verification]
└── Source / ramification / sharpness side
    ├── source image ── T1.22 Theorem R (direct summand); layer 1 excluded (D)                    [closed at layer 1]
    ├── ramification ── T1.23 (stage level), T1.24 Theorem S (datum side, needs F, Std)            [conditional]
    └── sharpness ── T1.25 (four witness levels; composite-lift witness open)                     [open]
PGA-only arithmetic (not load-bearing for RH): P1, T1.9–T1.13, T1.15 asymptotics, T1.20 Conjecture C
```

**Still relevant to the RH proof strategy:**
- T1.7 and T1.8, because the interface facts are exact;
- T1.14 and T1.15, as structural deductions; Theorem A is a candidate pending formal re-proof;
- T1.17 and T1.21, for the budget structure;
- §6 T3.1, a candidate pending formal verification, affecting a constant only;
- T1.24 Theorem S, which removes the need for a Y-descent on the datum side.

**Not load-bearing:** the PGA arithmetic, and the toy gains of T1.2, T1.3, T1.6, T1.18 and T1.19–T1.21.

*Revision (final report review, Conditional PASS).* Corrected: the (S1)/(S1′)/(S2) scope of collision closure; the multi-edge necessary condition; unrestricted vs realizable gauges; the irrational threshold; intrinsic gain vs component selection; single-direction vs joint freeness; height-2 conclusions limited to the computed models; T3.1 as a candidate pending formal verification, with explicit verification requirements; and a PGA downstream dependency audit.

## 8. Freeze

The research freeze stays in force until this report is reviewed. No T1.26. No T3.1 implementation. No Count, M3, v50 or Lean change. No PGA change. No RH claim.
