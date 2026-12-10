# T1.12 — PGIT prime-digit filtration (Claude, exploratory)

Builds on T1.11 (PR #68, not merged): 𝒦 = pref·(C·B)·D_c with pref = ϖ^{−|D|}c_ϖ^{|D|}, the integral matrix C·B (B the rectangular slice of the unimodular B̂), and D_c = diag(d_ν), d_ν = ν!·c_ϖ^{−|ν|}.
Script: `scripts/claude_t1_12_prime_digit_filtration.py` (exact arithmetic in ℚ(ϖ), no randomness; scipy is used only for the tropical matching). Output: `explorations/claude-t1-12-prime-digit-filtration-output.txt`.
Labels: **[P]** proved here; **[K]** checked by exact computation on the stated models; **[H]** hypothesis / interpretation.

Constraints kept: the diagonal valuation distribution is **not** assumed to determine the spectrum of C·B·D_c. All alignment information is kept through determinantal ideals. No Count, M3 or RH conclusion is drawn. Count, v50 and the Lean results are unchanged.

## 1. Prime-digit grading [P], [K]

**Proposition.** v_p(d_ν) = |ν| − Σ_x s_p(ν_x)/(p−1), where s_p is the base-p digit sum.

*Proof.* v(c_ϖ) = −(p−2)/(p−1), so v(c_ϖ^{−|ν|}) = |ν|(p−2)/(p−1). Legendre gives v_p(n!) = (n − s_p(n))/(p−1). Summing over the coordinates gives |ν|(p−2)/(p−1) + (|ν| − Σs_p(ν_x))/(p−1) = |ν| − Σs_p(ν_x)/(p−1). ∎

**Generating function.** For one coordinate, (p−1)·v(d_n) = (p−1)n − s_p(n), so

H_p(T,X) := Σ_n T^n X^{(p−1)n − s_p(n)} = Π_{j≥0} Σ_{a=0}^{p−1} T^{a p^j} X^{a((p−1)p^j − 1)}.

*Proof.* Write n = Σ a_j p^j uniquely with 0 ≤ a_j < p. Then (p−1)n − s_p(n) = Σ_j a_j((p−1)p^j − 1) is additive over digits, so the series factors digit by digit. ∎
For several coordinates the generating function is H_p^{#coordinates}, restricted to the column support.

[K] The product identity and the formula for v(d_n) are checked coefficient by coefficient for p = 3, 5, 7 and n < p⁴. The formula is also asserted on every actual column of every toy model.

**Consequence.** v(d_ν) is **not** a function of |ν|. Two columns of the same degree differ by Σ(s_p differences)/(p−1). In the toy models the observed levels are, for example, (p = 3, k = 3): {0, 2, 3, 5, 6, 8, 9, 10, 11}. The levels 10 and 11 share a degree band but differ in digits.

## 2. Valuation distribution of D_c on the actual column support [K]

Multiplicities of v(d_ν) over the columns of 𝒦:

| model (p, k, shape) | columns | distribution {v(d): multiplicity} |
|---|---|---|
| 3, 1, 2×1 | 9 | {0:1, 2:4, 3:4} |
| 3, 2, 2×1 | 30 | {0:1, 2:4, 3:4, 5:12, 6:9} |
| 3, 1, 3×2 | 338 | {0:2, 2:300, 3:36} |
| 3, 3, 2×1 | 70 | {0:1, 2:4, 3:4, 5:12, 6:9, 8:12, 9:16, 10:8, 11:4} |
| 3, 4, 2×1 | 135 | … {12:21, 13:24, 14:16} (full list in the output) |
| 5, 1, 2×1 | 13 | {0:1, 9/2:8, 11/2:4} |

The distribution alone does **not** fix the spectrum; §3 shows how far the purely diagonal bounds are from the truth.

## 3. Rigorous lower bounds from determinantal ideals

Write S_k(X) = s_1 + … + s_k for the k smallest elementary divisors of X. Over a DVR, S_k(X) is the minimum valuation of the k×k minors of X (the k-th determinantal ideal).

**[P] Exact column-scaling identity.**
S_k(𝒦) = k·v(pref) + min_{|J|=k, rank (CB)_J = k} [S_k((CB)_J) + Σ_{j∈J} v(d_j)].
*Proof.* A k×k minor of 𝒦 on rows I and columns J equals pref^k·det(CB)_{I,J}·Π_{j∈J} d_j. Minimize over I first, which gives S_k((CB)_J) when (CB)_J has rank k (and +∞ otherwise), then over J. ∎
[K] Verified for every k by enumerating all J on (3, 1, 2×1).

This identity keeps **all** the alignment information. The bounds below are relaxations of it.

- **B1 (Lemma E).** k·v(pref) + S_k(CB) + k·min v(d).
- **B2 (sorted diagonal).** k·v(pref) + S_k(CB) + (sum of the k smallest v(d)). [P] S_k((CB)_J) ≥ S_k(CB), since the minors of a column submatrix are minors of CB.
- **B3 (rank-constrained greedy).** As B2, but J must satisfy #(J ∩ {v(d) ≤ h}) ≤ R_h := rank of the columns of CB with v(d) ≤ h, for every h. [P] These are necessary for rank (CB)_J = k. For nested constraints of this type the greedy fill by level is optimal.
- **B4 (p-adic filtration).** [P] Assume CB is integral; this is asserted in the script. Fix a threshold h. The columns with v(d) ≥ h contribute entries of valuation ≥ h to 𝒦/pref. So 𝒦/pref ≡ (CB)_{<h}·D_{<h} modulo entries of valuation ≥ h. Spectra truncated at h are invariant under such perturbations. Hence
  #{i : s_i(𝒦) − v(pref) < h} ≤ N_h := #{i : s_i((CB)_{<h}) + min_{<h} v(d) < h},
  and s_i(𝒦) ≥ v(pref) + sup{h : N_h < i}. The sup is computed exactly, interval by interval between consecutive levels.

  *Correction kept on record.* The first implementation used inf{h : N_h ≥ i}. That is not a valid bound: it gave 1/2 > 0 = S_1 on (3, 1, 2×1), and the assertion caught it. The sup form above is the proved one.

**[K] Comparison** (from the output; all four bounds are asserted ≤ the truth):

| model | k | actual S_k | B1 | B2 | B3 | B4 |
|---|---|---|---|---|---|---|
| 3,1,2×1 | 8 (full) | 7/2 | −16 | 1 | 1 | −1/2 |
| 3,2,2×1 | 21 (full) | 33/2 | −93 | −13 | −6 | −9 |
| 3,1,3×2 | 30 (full) | −15 | −75 | −19 | −17 | **−15** (= S_k for every printed k) |
| 3,3,2×1 | 40 (full) | 124 | −224 | −10 | 29 | −11 |
| 3,3,2×1 | 20 | 109/2 | −126 | −51 | −48 | −36 |
| 3,4,2×1 | 65 (full) | 217 | −572 | −128 | −28 | −10 |
| 5,1,2×1 | 12 (full) | 33/4 | −49 | 7/2 | 7/2 | 1/4 |

Observations [K]:
- Both filtered bounds improve on Lemma E by large amounts. At (3, 4, 2×1), full rank, B1 = −572; the best bound there is **B4 = −10** (B3 = −28). *Correction (ChatGPT review): the earlier text named B3 = −28 as the best bound for this case.*
- **Neither bound dominates.** At full rank B3 is better on (3,1,2×1), (3,2,2×1), (3,3,2×1) and (5,1,2×1); B4 is better on (3,4,2×1) and (3,1,3×2). For small k, B4 is better in every model. Their maximum is a valid bound.
- B4 is **exact** for every k on (3, 1, 3×2). That is the model where only two columns have v(d) = 0 and the rest sit at levels ≥ 2.
- The gap that remains is still large at higher k: at (3, 3, 2×1), full rank, 124 − 29 = 95.

**[P]+[K] Decomposition of the B3 gap** (replaces the earlier claim, withdrawn, that the whole gap is cancellation). Let J* be the first k pivot columns of min-valuation full pivoting on 𝒦. The pivot valuations are s_1,…,s_k, so J* attains the exact identity (asserted). Since B3 = k·v(pref) + S_k(CB) + greedy(k),
gap(B3) = δ_d + δ_a, with
- δ_d = Σ_{J*} v(d) − greedy(k) ≥ 0: **diagonal choice** (J* uses more expensive columns than the greedy);
- δ_a = S_k((CB)_{J*}) − S_k(CB) ≥ 0, split as δ_a = μ + α:
  - μ = S_k((CB)_{J*}) − T(J*) ≥ 0: **minor cancellation**, where T is the tropical k-minor (min-weight matching of the valuations);
  - α = T(J*) − S_k(CB): **filtered alignment** (the restriction to J* already raises the matching value; α has no fixed sign in general).
- **Incompatibility of optima.** δ_d > 0 and δ_a > 0 together mean that the optimal J* is neither CB-optimal nor diagonal-optimal. The cost at CB's own pivot columns J_CB is also reported; it is always ≥ the truth.

| model | k | gap(B3) | δ_d | μ (cancellation) | α (filtered alignment) | cost at J_CB vs actual |
|---|---|---|---|---|---|---|
| 3,1,2×1 | 8 | 5/2 | 0 | 0 | 5/2 | 4 vs 7/2 |
| 3,2,2×1 | 21 | 45/2 | 0 | 0 | 45/2 | 21 vs 33/2 |
| 3,1,3×2 | 30 | 2 | 2 | 0 | 0 | −6 vs −15 |
| 3,3,2×1 | 20 | 205/2 | 3 | 0 | 199/2 | 70 vs 109/2 |
| 3,3,2×1 | 40 | 95 | 11 | 0 | 84 | 140 vs 124 |
| 3,4,2×1 | 65 | 245 | 46 | 0 | 199 | 260 vs 217 |
| 5,1,2×1 | 12 | 19/4 | 0 | 0 | 19/4 | 9 vs 33/4 |

[K] **Minor cancellation is zero at J* in every case computed.** The gap is filtered alignment plus diagonal choice. On (3,1,3×2) it is purely diagonal. Caveats: J* is one optimal set (the argmin need not be unique), so the split is relative to this choice; and μ = 0 is measured only at J*.

[H] Reading: the dominant loss is the filtered alignment of C·B with the digit filtration of D_c, visible already at the level of valuations (tropical matching). That is exactly the information ChatGPT asked to keep. A useful next object is the **filtered spectrum** of CB: the elementary divisors of CB restricted to {v(d) ≤ h} for every h, not just their ranks. B3 uses only the ranks.

## 4. Structural formula — status [H]

No closed formula independent of the full matrix dimension was found. What is available:
- the generating function H_p, which counts columns by level for any support;
- the bounds B3/B4, which need only the filtered ranks R_h and the filtered spectra of CB.

The open problem is a structural expression for R_h and the filtered spectra in terms of the Schur data (shapes, weights, digits) — for example via the torus-weight blocks of T1.11 combined with digit levels. This is not attempted here.

## 5. Link to the pinned predictedDivisibility — attempted, not made [H]

predictedDivisibility (Count.lean, around L420) is a sum over positive partner exponents e and places τ of
(a_τ/p^e − a_{τ′} − a′_{τ′})₊ + (l_τ/p^e − l_{τ′})₊ − a′_τ/p^e, with a correction at p = d, times piPrimeValuation.

The script evaluates a toy analogue: two places paired by e, a_τ = kp and a_{τ′} = k height-one columns, no low columns. **Every term vanishes**, since kp/p^e − k ≤ 0 for e ≥ 1. So the comparison with v_min(𝒦) (−1/2, 0, 1 on three models) carries **no information**. The pairing and the weight dictionary of the toy models are my assumptions, not the pinned IsLiftWeight data.

What is needed before a real comparison:
1. a dictionary from the toy (k, shape) to the pinned κ τ h, so that heightOneColumns, lowColumnCount and lowBoxCount are defined;
2. the normalization between ε-units in 𝒦 and piPrimeValuation;
3. a model in which some (a_τ/p^e − ·)₊ is positive, which the toy models are too small to produce.

This is left open. No statement about predictedDivisibility or Count is made.

## 6. Answers to the six items

| item | status |
|---|---|
| 1. generating function | **[P]+[K]** proved by digit additivity; checked p = 3, 5, 7, n < p⁴ |
| 2. D_c distribution on actual supports | **[K]** table §2; v(d) depends on digits, not on |ν| |
| 3. filtered rank of CB by threshold | **[K]** R_h computed and used in B3; filtered spectra used in B4 |
| 4. rigorous lower bounds | **[P]** exact identity (verified [K]) + B2, B3, B4; one invalid first version recorded; B3 gap decomposed into diagonal / cancellation / filtered alignment |
| 5. toy spectra / structural formula | bounds asserted against all six toy models; B4 exact on one model; no structural formula **[H]** |
| 6. predictedDivisibility | attempted; toy analogue degenerate (all zero); dictionary and normalization open **[H]** |

## 7. Partner support: forward-only and two-place-swap models (added after T1.14, author-approved)

The toy exponential inherited from T1.10 has only the **forward** teeth. For a two-place swap the **reverse** teeth z_{gτ}^p z_τ also occur; they fit in degree when k ≥ p. All tables above are the forward-only data, kept unchanged; the forward-only model is a normal-form instance for a partner map τ → gτ → τ″. The two-place-swap re-run is in `claude-t1-12-prime-digit-filtration-output-both.txt`, produced by `T1_PARTNER=both python3 scripts/claude_t1_12_prime_digit_filtration.py`; the default is unchanged.

[K] Re-verified in the two-place-swap model:
- the digit formula on every column;
- B1–B4 ≤ the truth at every printed k (asserted);
- the gap decomposition identity gap(B3) = δ_d + μ + α at J*.

The main conclusions hold in both models:
- **Minor cancellation μ = 0 in every case**; the B3 gap is filtered alignment plus diagonal choice.
- **Neither bound dominates.** At full rank, B3 is better at (3,3,2×1) (1 vs −39), and B4 is better at (3,4,2×1) (−80 vs −105).
- B4 is exact on (3,1,3×2). This model is unaffected, since k < p.

Values that change (k = 3, 4 only), with forward-only values in parentheses:

| model, k | actual S_k | B3 | B4 | gap(B3) = δ_d + α (μ = 0) |
|---|---|---|---|---|
| 3,3,2×1, 40 | 239/2 (124) | 1 (29) | −39 (−11) | 237/2 = 10 + 217/2 (95 = 11 + 84) |
| 3,4,2×1, 65 | 205 (217) | −105 (−28) | −80 (−10) | 310 = 45 + 265 (245 = 46 + 199) |

The column v(d) distributions also change, because the reverse teeth add columns; see the output.
