# T1.18 — Cross-layer arithmetic superposition and joint divisibility (Claude, exploratory)

Builds on #61–#62 (merged) and #63–#70 (open). Pinned upstream: 5b395ff.
Script: `scripts/claude_t1_18_cross_layer.py` (exact, deterministic). Output: `explorations/claude-t1-18-cross-layer-output.txt`.
Labels: **[P]** proved here; **[K]** checked by exact computation; **[H]** hypothesis or reading; **[C]** conditional.

**Only minimum valuations (row minima, operator-norm type) are studied here.** No determinant-spectrum statement is made, and none is inferred from these results, or conversely (item 7). No Count, M3 or RH conclusion is drawn.

## 0. Where the cross-layer line stands (#61–#70)

| PR | object | main result | limits |
|---|---|---|---|
| #61 (merged) | composite 𝒦_comp = 𝒦_last(I_ν ⊗ 𝒦_prev); class-sum reduction | absorption lemma under (C1)–(C5), cases (C2a/b/c) | (C3) gauge cancellation is a hypothesis |
| #62 (merged, T1.6) | gauges and the image lattice on the rank chain 1→2→3 | entrywise: 87/168 rows beat every diagonally gauged chain bound by ≥ 1/2 at k = 2; ED ceiling 69 < actual 84 | toy weights; ED and entrywise statements kept separate |
| #63 (T1.7) | C1–C5 audit; exact absorption shift | junction gauges telescope; m_bracket ≤ m_exact ≤ m_lossless | — |
| #65–#66 (T1.8–T1.9) | P2/P3 interface; functorial spectra | spectra do not determine composites | — |
| #67 (T1.10) | coupling absorption | K_full = K_teeth·U (both partner models) | — |
| #68 (T1.11) | PGIT 𝒦 = pref·C·B·D_c | s(CB) = s(C); D_c carries the digit grading | ED statements |
| #69–#70 (T1.12–T1.13) | prime-digit filtration; dual lattice, threshold cost | content bound; minor cancellation 0 in B3 | ED statements; the 2×1 digit cancellation fails in the swap model |

All of #67–#70 concern a **single** layer and determinant spectra. This round returns to the **composite** and to **minimum valuations**.

## 1. Three bounds for a composite row, and one identity [P]

Let r be a composite row and α an intermediate Weyl index. Define:
- L_r(α) = v_min of the α-block of row r of 𝒦_last;
- R(α) = v_min of row α of 𝒦_prev.

By the non-Archimedean inequality, every entry of row r of the composite has v ≥ min_α (L_r(α) + R(α)) =: **trop_r**.

- **plain_r** := min_α L_r + min_α R. This is the **plain-chain mechanism**: per-layer bounds that are uniform over rows, composed additively. Even with the best possible per-layer bounds (the actual minima), a plain-chain proof gets no more than this.
- **torus_r** := max over weight-linear gauges γ(α) = s·α_{τ,0} + t·α_{gτ,0} of min_α(L_r − γ) + min_α(R + γ). These are the junction gauges available through torus characters.

**Identity (diagonal gauges = tropical).** Let γ range over real-valued diagonal scalings of the intermediate basis, and put F_r(γ) := min_α(L_r(α) − γ_α) + min_α(R(α) + γ_α). Block or row valuations may be +∞ (a zero block or row), with the conventions ∞ ± γ = ∞ and min ∅ = ∞. Let A_r := {α : L_r(α) < ∞ and R(α) < ∞}.
- If A_r ≠ ∅, then sup_γ F_r(γ) = trop_r, and the supremum is **attained** (a maximum).
- If A_r = ∅, then trop_r = +∞ and the composite row vanishes identically. Here sup_γ F_r(γ) = +∞. It is attained only when L_r ≡ ∞ or R ≡ ∞. If both have finite entries (on disjoint sets of α), each F_r(γ) is finite and the supremum is **not** attained.

*Proof.* "≤" (A_r ≠ ∅): evaluate both minima at a minimizer α₀ ∈ A_r of L_r + R. "≥": fix c ∈ ℝ. Take γ_α = L_r(α) − c when L_r(α) < ∞, and γ_α = trop_r − c − R(α) when L_r(α) = ∞ > R(α); γ_α is arbitrary when both are infinite. Then min_α(L_r − γ) ≥ c and min_α(R + γ) ≥ trop_r − c, with equality at α₀. When A_r = ∅, the same choice with any target T in place of trop_r gives F_r(γ) ≥ T, for every real T. ∎

So plain_r ≤ torus_r ≤ trop_r ≤ (actual row minimum). The step from trop to the actual value can only come from **cancellation across the intermediate index**. This is the (C3)/lattice effect of #62, which no diagonal gauge sees.

## 2. Structural, dimension-free profiles [P]

In the convention of `sym_schur`, the jet factor μ! turns every multinomial into input-side factorials: v(P) + v(μ!) = Σ_c v(α_c!). Theorem B′ (T1.15) then gives, for the toy layers (forward teeth only, which is exact here since k < p):
- **last layer:** L_r(α) ≥ v(α!) − ρ·k(p+1) − D_pga(last), for every r;
- **prev layer:** R(α) ≥ v(A!) + v(B!) − ρ·k(p+1) − D(α), with A = kp and B = k. Here D(α) is the **per-row** deduction, bounded by the teeth that fit inside row α: Q(α) = Σ_x min(⌊α_{τ,x}/p⌋, α_{gτ,x}), and D(α) ≤ v(d_{Q(α)}).

**Incompatibility [P].** The two profiles prefer opposite intermediate directions:
- f(α) = v(α!) is smallest on carry-maximal α. Its minimum is Σ(A − M_p(A,N))/(p−1) by the T1.15 carry formula.
- g(α) = −D(α) is smallest on concentrated α, where teeth fit.
- If every part of α is < p, no tooth fits, so D(α) = 0.

Per coordinate, v(a!) + v(b!) − h(a,b) ≥ 0, where h = max(q_f + q_r) is the most teeth that fit. This holds because h ≤ ⌊a/p⌋ + ⌊b/p⌋ ≤ v(a!) + v(b!). Hence:

**Proposition (structural cross-layer gain).** Let trop′ := min_α Σ_x [v(a_x!) + v(b_x!) − h(a_x,b_x)]. This is a valid, weaker form of the structural tropical bound. Then trop′ ≥ 0. If N(p−1) ≥ max(A, B), where N is the number of intermediate coordinates per place, then trop′ = 0 while the structural plain bound is −D_pga(A,B). So the structural gain is **exactly D_pga(A,B)**: the whole coupling deduction disappears from the composite bound. ∎

## 3. Computations [K]

**Toy composites** (rank chain 1→2→3; sums over composite rows):

| p, k | rows | actual | tropical (= best diagonal gauge) | best common torus gauge | plain |
|---|---|---|---|---|---|
| 3, 1 | 30 | 0 | 0 | −15 | −15 |
| 5, 1 | 63 | 30 | 30 | −63/4 | −63/4 |
| 3, 2 | 168 | 84 | 81/2 | −87/2 | −87/2 |

- **Torus gauges give nothing.** The best common torus gauge is (s, t) = (0, 0), equal to plain, in all three models.
- **The diagonal (tropical) gain is the main effect:** 15 at (3,1) (1/2 per row), 183/4 at (5,1), and 84 of the 127.5 total at (3,2). The (3,2) figure 81/2 reproduces #62's "entrywise ceiling over all diagonal scalings" (87 rows at 0, 81 rows at 1/2).
- **Cancellation across the intermediate index** adds the rest at (3,2): actual 84 − tropical 81/2 = 43.5. At k = 1 there is none (actual = tropical).
- **Structural profiles per row:** plain −1 vs tropical −1/2 at p = 3 (gain 1/2, which matches the actual per-row gain at k = 1), and −1 vs −1/4 at p = 5. The structural bounds are asserted ≤ the actual profiles.

**Structural gain G′ = trop′ − plain on A = pB** (digit DP over compositions into N parts; a lower bound, since the tropical side is weakened):

| p | N | B = 4 | 8 | 12 | 16 | v(d_B) at B = 16 |
|---|---|---|---|---|---|---|
| 3 | 2 | 0 | −1 | 0 | −1 | 14 |
| 3 | 4 | 1 | 0 | 1 | 0 | 14 |
| 3 | 8 | 3 | 3 | 4 | 3 | 14 |
| 3 | 16 | 3 | 6 | 9 | 8 | 14 |
| 3 | 32 | — | 6 | 11 | 14 | 14 |

(Negative values only mean that the weakened tropical bound is not informative there.)

- **Regime N(p−1) ≥ A:** G′ = D_pga = v(d_B), which is **Θ(B)**, as proved in §2.
- **Fixed N, growing B (finite-range observation only):** for N = 2, 4, 8 and B ≤ 16 the computed G′ stays between −1 and 4. **Asymptotic boundedness at fixed N is not established.** A plausible reading [H] is that the incompatibility is limited by how many coordinates the carries and the teeth can be spread over; this is not proved.

## 4. Comparison with the pinned chain (items 5, 6)

- **Plain chain.** The pinned chain composes per-lift `raises` bounds (`mem_raises_predictedDivisibility` → `divisibilityBound` → `liftLoss`), summed in the GaugeLe exponent. Each per-lift bound is uniform over the fillings. So a pinned plain chain is at most "plain" above. Every gain in §3 is a gain over the plain-chain **mechanism** with the best possible per-layer inputs. It is **not** a gain against the pinned numbers themselves, which are far below plain at these sizes because of the error terms.
- **Level gauges.** The junction gauges available through torus characters (diagonalWeight) gave **zero** improvement in all three toys. The gain needs a non-torus diagonal scaling, and the optimal one is row-dependent in general. The structural profile here does not depend on r, so one common gauge would do. That matches #62's finding that the hull scaling is not a torus character.
- **Hecke junctions.** Not modelled here. The exceptional-prime Hecke transfer (T1.17) acts per stage and does not interact with the intermediate Weyl basis in this toy. **[H]**
- **Transfer [C].** Using the gain would need (i) row-dependent per-lift bounds, which PGA supplies (Theorem A/B′ per row), and (ii) either a non-torus junction gauge or a two-stage composite `raises` lemma whose bound is trop. Neither exists at the pin. If such a lemma were proved, Σ_j liftLoss would drop by Σ (trop − plain).
- **Absorbed or not [H].** At pinned weights the intermediate rank n_{j+1} ≈ 5r(j+1) is tiny compared with the per-place degrees (column multiplicities of order r⁸, with r ≈ x⁵). In the Sym analogy that is the **fixed-N regime**, where the computed structural gain stayed small in the finite range of §3 (boundedness not established). So no Θ(boxes) cross-layer gain is expected from this mechanism at pinned weights; this expectation rests on a finite-range observation and an unproved analogy. The analogy to multi-row Schur shapes is unproved.

## 5. Unified "superposition" reading [H]

The same-layer joint-resource bound (T1.14–T1.16) and the cross-layer tropical bound share one form: a min over configurations of a sum of local costs, with resources shared (degree inside a layer, the intermediate direction α across layers). Plain or independent accounting takes the sum of separate minima. Joint accounting takes the minimum of the sum. The gap is the incompatibility of the minimizers.
- Inside a layer the shared resource is the degree profile.
- Across layers it is the intermediate index. There the PGA digits (carries) and the teeth (coupling) pull in opposite directions.

This is a common shape, not a theorem: the two settings have different feasibility structures, and no single law covering both is proved.

## 6. Status

| item | status |
|---|---|
| 1. reorganization | §0 |
| 2. incompatibility | **[P]** carries vs teeth on the intermediate index; diagonal gauges = tropical identity (supremum, attained when A_r ≠ ∅; infinite valuations handled in §1) |
| 3. dimension-free two-layer bound | **[P]** structural tropical bound; gain = D_pga when N(p−1) ≥ max(A,B); **[K]** small (−1 to 4) for fixed N ≤ 8, B ≤ 16 only; asymptotic boundedness at fixed N **not established**; multi-layer **not done** |
| 4. unified law | common min-of-sums shape **[H]**; no theorem |
| 5. against the pinned chain | gains are over the plain-chain mechanism; torus gauges give 0; the non-torus part is not available at the pin |
| 6. transfer | **[C]** needs a composite raises lemma; pinned weights resemble the fixed-N regime, where only a finite-range observation is available **[H]** |
| 7. spectrum vs v_min | only v_min here; nothing inferred about spectra |
