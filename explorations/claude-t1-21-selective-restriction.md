# T1.21 — Selective arithmetic resource allocation and joint lattice restriction (Claude, exploratory)

Stacked on T1.20 (#77), not merged. Pinned upstream: 5b395ff.
Script: `scripts/claude_t1_21_selective_restriction.py` (exact in ℚ(ϖ), deterministic). Output: `explorations/claude-t1-21-selective-restriction-output.txt`.
Labels: **[P]** proved here; **[K]** checked by exact computation; **[C]** conditional; **[H]** hypothesis; **[Conj]** conjecture.

Units: v(p) = 1. Thresholds a_h with v(a_h) = h, h ∈ (1/(p²−1))ℤ. Colengths are normalized: ℓ_v = ℓ_𝒪/(p²−1).

No Count, M3 or RH conclusion is drawn. Count, v50 and the Lean results are unchanged.

**Decision: C.** Selective and joint restriction save a great deal in the finite models. The general statements are elementary (§2), and in the height-2 models the joint cost equals the transport bound at every threshold of the computed grid (§3; not claimed for all thresholds). No transfer to the pinned budget is established (§5).

## 0. Discipline items from the brief

- T1.20 A2: the sentence that read a finite check as unbounded growth has been corrected on #77 (commit c854afd).
- The Sym higher-order conjecture is paused and kept for the PGA project.

## 1. The common source lattice and the stage operators

This brief requires that restrictions not be assumed on unrelated local lattices. So both stages act on **one** source lattice M = 𝒪^S, where S is the set of source coordinates (in, ν_p) of the **first** lift (the columns of K_prev).
- **Stage 1:** K₁ = K_prev, with rows the intermediate Weyl indices α.
- **Stage 2:** K₂ = the actual composite, pulled back to M: rows (r, ν_l), entries Σ_α K_last[r, (α, ν_l)]·K_prev[α, ·]. The last lift's W-coordinates ν_l are observations, since the jet must be divisible for every integral W.

[P] **Computing the stage-2 lattice.** The row lattice of a product AB is the image of the row lattice of A under right multiplication by B. So an 𝒪-basis of the row lattice of K_last over α is computed first, then multiplied by K₁. Two further steps are exact:
- in the elimination, each step subtracts an 𝒪-multiple of a minimal-valuation pivot, so the pivot rows generate the lattice;
- rows that are unit multiples of one another are dropped.

The Sym results agree with a direct stacked computation.

## 2. General statements [P]

1. **Threshold cost.** For finite free M and K with elementary divisors s_i (kernel directions = +∞), M_h := {x ∈ M : v(Kx) ≥ h} has full rank and C_K(h) = ℓ_v(M/M_h) = Σ_i (h − s_i)₊. Proof: Smith form. This is the source-side twin of #70 Lemma 1.
2. **Three strategies** for raising a stage minimum from s₁ to h:
   - none: cost 0, minimum s₁;
   - **uniform scaling** a_t·M: cost t·|S|;
   - **selective** M_h: cost Σ(h − s_i)₊ ≤ (h − s₁)·rank K ≤ t·|S|.
   Selective restriction always keeps full rank. It saves (|S| − rank)·t on the free (kernel) directions plus Σ_i (s_i − s₁ capped at t) on the others.
3. **Joint cost.** C_joint = ℓ(M/(M¹ ∩ M²)) = C₁ + C₂ − ℓ(M/(M¹ + M²)). Hence max_j C_j ≤ C_joint ≤ C₁ + C₂.
   - The **saving ℓ(M/(M¹+M²)) measures the shared bad directions.** It is 0 iff M¹ + M² = M, i.e. the bad directions of the two stages are complementary.
   - It is maximal, with C_joint = max, iff the restrictions are nested.
   - C_joint is computed exactly as the level-0 threshold cost of the stacked operator [a_{h₁}^{−1}K₁; a_{h₂}^{−1}K₂].
4. **Transport bound.** Since K₂ = Λ∘K₁ with v(Λ) ≥ λ := v_min(K_last), we have M¹_h ⊆ M²_{h+λ}, so C_joint(h₁, h₂) ≤ C₁(max(h₁, h₂ − λ)).

These are standard lattice facts. Item 3 of the brief asked for sufficient and necessary conditions for a strict saving; the formula ℓ(M/(M¹+M²)) gives both.

## 3. Exact verification [K]

Raise each stage minimum by t (h_j = s_min(K_j) + t):

| model | \|S\| | rank | stage 1 min (mult.) | stage 2 min (mult.) | t | uniform t·\|S\| | C₁ + C₂ | joint | transport bound |
|---|---|---|---|---|---|---|---|---|---|
| Sym p=3 k=1 | 9 | 8 | 0 (1) | 0 (5) | 1/2 | 9/2 | 3 | 5/2 | 9/2 |
| | | | | | 1 | 9 | 19/2 | 13/2 | 17/2 |
| Sym p=3 k=2 | 30 | 21 | 0 (1) | 1/2 (8) | 1/2 | 15 | 9/2 | **9/2 (saving 0)** | 15 |
| | | | | | 1 | 30 | 17 | 13 | 51/2 |
| | | | | | 3 | 90 | 99 | 55 | 135/2 |
| Sym p=5 k=1 | 13 | 12 | 0 (1) | 0 (1) | 1 | 13 | 35/4 | 23/4 | 27/4 |
| height-2 a | 342 | 30 | −7/8 (21) | −7/4 (21) | 1/2 | 171 | 21 | 21/2 | 21/2 |
| | | | | | 1 | 342 | 42 | 21 | 21 |
| | | | | | 3 | 1026 | 162 | 81 | 81 |
| height-2 b | 367 | 30 | −1 (21) | −2 (21) | 1/2 | 367/2 | 21 | 21/2 | 21/2 |
| | | | | | 3 | 1101 | 162 | 81 | 81 |

(The full t-grid, t ∈ {1/2, 1, 3/2, 2, 3}, is in the output.)

*Correction (consolidation review).* The transport-bound column previously showed 5/2 for Sym (3,1) at t = 1/2 and "—" for Sym (3,2) at t = 1/2 and t = 3. The recorded output gives 9/2, 15 and 135/2. The table now matches the output. The script and the recorded output file are unchanged; no computation was changed. Separately, an independent verification rerun of the unchanged script during the consolidation review (2026-12-09) reproduced the recorded output identically; that rerun only verified the output and changed nothing.

**Item 1: obstructing directions.**
- Low rows are not independent directions. In height-2 a/b, 72 of the 81 stage-1 rows attain the minimum, but there are only **21 independent minimal directions** (the multiplicity of the smallest elementary divisor), inside rank 30.
- In Sym (3,2), stage 2 has 5 238 minimal rows but **8** independent minimal directions.
- In the height-2 models the rank is 30 (the symmetric part of the tensor model). So **312 of 342** (resp. 337 of 367) source directions are free.

**Selective vs uniform.** The large ratios against uniform scaling (171 vs 21/2 in case a) come mostly from the free directions. A fairer comparison scales only the rank-30 part, costing t·30: 15 vs 21/2 at t = 1/2, and 30 vs 21 at t = 1. Selective is still cheaper, because only 21 of the 30 directions sit at the minimum.

**Joint vs individual.**
- **Height-2 a/b: on the computed grid t ∈ {1/2, 1, 3/2, 2, 3}, the joint cost equals C₁ and equals the transport bound** [K]. Equality for all thresholds is **not** claimed (no proof). Equality on the grid also does **not** establish that the second operator acts on the whole image as a uniform scalar valuation shift by λ; it says only that, at these thresholds, the stage-2 restriction is implied by the stage-1 restriction. In that finite sense the reuse across the two layers is accounted for by the factorization K₂ = Λ∘K₁.
- **Sym models: the joint cost is below the transport bound** at every grid point (e.g. 5/2 < 9/2 and 13/2 < 17/2 at (3,1); 13 < 51/2 at (3,2); 23/4 < 27/4 at (5,1)). This shows that the transport bound is **not sharp** there. It does **not**, by itself, prove an additional arithmetic interference mechanism; the exact saving is ℓ(M/(M¹+M²)) of §2.3, and no structural explanation of it is given.
- **Counterexample kept:** Sym (3,2) at t = 1/2 has **saving 0**. The bad directions of the two stages are complementary (M¹ + M² = M), and nothing can be reused.

## 4. Cost–gain frontier (item 4)

Reading the tables as frontiers (cost needed for a gain t on both stages):
- uniform scaling is linear, t·|S|;
- selective restriction is piecewise linear, with slope = the number of elementary divisors below the target;
- joint restriction lies between max_j C_j and C₁ + C₂.

A structural (dimension-free) estimate would need the multiplicities of the low elementary divisors per Schur weight sector. In the toys these are 1–21 independent directions. No formula for them at pinned weights was found [H].

## 5. Transfer to the pinned proof (item 6)

What the pin does (LocalDivisibility.lean, `exists_colengthDvd_gaugeLe_compositeLift`; ShortAndEnough.lean, `indexLe_of_mem_image_normalizedPoincare`; TwistedLattice.lean, `indexLe_of_colengthDvd`):
*Notation.* w_p denotes the **ColengthDvd witness exponent** (the `l` of the pinned lemma: ColengthDvd(integral forms, S_p, p^{w_p})). j_p denotes the **collision exponent** `collisionExponent p` = ⌈2mfa/p⌉ that appears in the exceptional-prime module. They are different quantities.
- For each prime p there is a submodule S_p of source forms with witness exponent w_p ≤ allowedLoss(p)·dim, on which the composite lift has valuation ≥ gain(p) − allowedLoss(p), for **all** twists ϑ and chain data Ψ.
- **p ≠ N and p not exceptional** (split primes, primes ≥ x₁, and non-exceptional small non-split primes): S_p = all integral source forms, so w_p = 0; the shortfall of up to allowedLoss is taken in valuation.
- **Exceptional p:** S_p = Y^m·M + p^{j_p}·M, with j_p the collision exponent, a lattice restriction through the marked Hecke power. The proved bound on the witness exponent is w_p ≤ loss(p)·dim (through `isOntoUpToColength_prod_scaledHeckeOperator_pow`; the bound depends on the mark Λ, see the corrected T1.17, #74). The lemma then weakens it to 2·loss(p)·dim = allowedLoss(p)·dim, and the index budget charges that weakened value.
- **p = N:** S_p = the source forms in `upIntegralForms`, a second lattice restriction, with witness exponent w_N ≤ m·f·b·dim, weakened in the same way to 2mfb·dim = allowedLoss(N)·dim. Here the gain is 0.
- **So the pinned proof already uses selective lattice restrictions, at exceptional primes and at p = N.**

*Correction (consolidation review).* An earlier version listed only two cases (non-exceptional and exceptional). It omitted the p = N case, and it did not mention that the exceptional-prime and p = N colength bounds are doubled before they reach the index budget. That factor-2 bookkeeping slack is the one recorded in T1.22 §5.3 as an **unverified** candidate for T3.1. Nothing here claims that it can be removed or that it improves Count.
- In the index budget, the per-prime exponent e(l) = dim·allowedLoss(l) bounds the witness exponent (w_l here; the `j` of `indexLe_of_colengthDvd`), and δ = Σ_l e(l)·log l.

Answers to the five warnings:
1. **Local vs global colength.** The source M here is the toy's (in, ν_p) coordinates, not the space of integral source forms. Nothing above is a colength of the pinned source lattice.
2. **Gain vs colength.** In the pin, allowedLoss enters twice: as the valuation slack (through the twisted target lattice) and as the colength cap. A selective restriction trades slack for colength at its own rate. A **sufficient** condition for improving the existing common-budget architecture is some λ_p < allowedLoss(p) with valuation ≥ gain − λ_p on a submodule of witness exponent ≤ λ_p·dim, uniformly in ϑ and Ψ; then δ could use λ_p. This condition is **not necessary** for every possible budget improvement. In particular, the colength (index) budget could in principle be improved **independently** of the valuation budget, by charging a smaller witness exponent while keeping the valuation slack, as in the factor-2 slack of T1.22 §5.3 (an **unverified** T3.1 candidate). Neither route is shown here. The rate depends on the elementary-divisor distribution of the actual composite lift on source forms, which is unknown.
3. **Double counting.** The exceptional-prime restriction is already in the budget, so it cannot be counted again.
4. **Quantifiers.** The pinned S_p is independent of ϑ and Ψ. The toy restrictions depend on the operator. A joint restriction valid for the whole infinite family needs a separate argument [H].
5. **Infinite families.** The finite-matrix results do not transfer without such an argument.

**Final answer to the brief.** Selective restriction has **not** been shown to produce a strict improvement of the pinned Count budget. The pin already restricts selectively where collisions force it (exceptional primes), and at p = N. Elsewhere a strict gain would require knowing the low elementary-divisor structure of the actual composite lift on source forms, uniformly in ϑ and Ψ, which is not available.

## 6. Status

| item | status |
|---|---|
| 1. obstructing directions | **[K]** 21 independent minimal directions (vs 72 low rows) in height-2; 312/342 free directions |
| 2. selective restriction | **[P]** threshold cost, full rank, selective ≤ uniform; **[K]** tables |
| 3. joint restriction | **[P]** C_joint = C₁ + C₂ − ℓ(M/(M¹+M²)); **[K]** height-2: joint = transport bound on the computed grid only; Sym: transport bound not sharp (no interference mechanism claimed); table corrected to the recorded output; counterexample with saving 0 |
| 4. frontier | piecewise linear; no structural formula at pinned weights **[H]** |
| 5. exact verification | Sym (3,1), (3,2), (5,1) and height-2 a, b, all completed |
| 6. pinned transfer | not established; the pin already uses selective restriction at exceptional primes and at p = N (§5, corrected) |
| decision | **C** |
