# Review of Round 102 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 30 November 2026. Labels: **[✓]** checked here, **[S]** checked against the pinned source 5b395ffb, **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Checks

| Claim | Status |
|---|---|
| Negative budget: mk·directionAmount ≥ x⁴fa (`PrimeSums.le_mainAmount`), mkB = fa(log b)³, (log b)¹⁰⁰ ≤ x, hence directionAmount/B ≥ x^{3.97} > 6 | [S] lemma and the magnitude assumption at AdmissibleData.lean:110; [✓] arithmetic |
| Consequence: no certificate with multiplier 1. Any algebraic multiplier H has h(H) ≥ directionAmount − 6B. If every ratio R is a unit, the product formula contradicts the negative budget | [✓] |
| Cancellation of w₀: H/R = c/A_η with c = n_L F_flat(1) c₀ c̄₀ | [✓] from R = A_η/(n_L w₀) |
| Budget sum (B−J)+B+2x₁+(2B+P_*) ≤ 6B − directionAmount | [✓] equivalent to x₁ ≤ B |
| Reality: A_η/c ∈ ℝ ∩ \bar ℚ, hence v_ῑ = v_ι at the same η | [✓] ῑ = ι∘conj fixes real numbers; the two pinned witnesses remain necessary because the individual pairings are complex |
| Fourier inequality d(μ_T) ≤ min_{η∈T} v(F(η)) ≤ d(μ_T) + v(n) | [✓] both directions by the ultrametric inequality |
| Compression: if ΛC L ⊂ L then \|ι det C\| ≤ \|ι det Λ\|^{−1} (eigenvalues of an integral endomorphism) | [✓] |
| Centrality mismatch: the pinned points are integers z ≥ 1 for weight-zero conjugate-inverse characters (centre 1/2); Finis, Hsieh and Burungale–He–Tian–Ye treat central values | [✓] the functional equation sends L(s,χ) to L(1−s,χ^{−1}) = L(1−s,χ^c) |
| Inert comparison primes violate the ordinary CM-type condition | [✓] the same argument as Round 101 |
| Model tests (1+g in C₂, Σ[g] in C_ℓ, projection entry 1/(1+a²)) | [✓] |

No error found.

## 2. Verdict on my Round 101 proposal

**Refuted in its naive form.** I proposed mod ℓ non-vanishing as the missing inverse inequality. The negative budget shows why this cannot work alone. Non-vanishing results give unit values or bounded valuations, a statement of "no loss". Theorem C's rank-one certificate has a **negative** height budget: it must encode a gain of size directionAmount = J − P_*. With multiplier 1 this is impossible even if every ratio is a unit. The gain sits in the multiplier, whose archimedean exponent is 3B − J.

## 3. What the rank-one certificate really is [I]

The source defines

  jetSize(u) = log u! + u log(M/Ω),  with Ω = e^{γ − Re L′/L(1,χ_K)}·2π/rd_E

(AdmissibleData.lean, lines 275–277). This is the logarithm of a gamma factor times a period power: the same shape as the normalisation π^κ Γ_Σ(kΣ+κ)/Ω^{kΣ+2κ} of period-normalised critical CM L-values. Ω contains the Chowla–Selberg constant. So the rank-one certificate has two halves:
- an **archimedean gain J**, essentially the size of the gamma factor at the jet order;
- a **finite cost P_***, the weighted prime sum, which enters through local depths of exactly 2S_ℓ. The coefficient of P_* is one, and this is the sharpness.

This is Theorem A's size-versus-divisibility comparison, run in the opposite direction on a single rank-one object. The required inverse inequality is therefore **not** "the L-value is an ℓ-unit" but a sharp valuation formula. The period-normalised value, including its gamma factor, should be no more ℓ-divisible than the Legendre count minus the height-2 formal-group gain, up to O(B). The closest literature type is not non-vanishing but **explicit μ- or valuation formulas** for the algebraic parts, such as the sums of local μ_ℓ invariants in Burungale–He–Tian–Ye Thm 1.4. Those are central-value, tower and ordinary results, so they are not applicable as they stand.

If this reading holds, the lower side of the proof and its upper side (Theorem A) are the same comparison at two levels: high-rank theta jets and a rank-one L-value. That would explain why Theorem C's main term cancels Theorem A's. The test is whether the local depth bound v_ι(A_η/c) ≤ 2S_ℓ + β_ℓ/log ℓ + 2·twistError can be derived from the formal group of the CM curve directly, rather than through the Sharpness theorem on theta jets.

## 4. Criticism of the proposed next step

The report proposes to "fix one actual admissible datum and modulus and calculate a designated coefficient". Actual admissible data have m ≥ 10000, r ≥ x⁵ and (log b)¹⁰⁰ ≤ x. No coefficient of such a datum is computable. The test can only be run on a model family with the same structure (a small CM field, small weights, a few tame places), and a model result does not transfer to the admissible scales. This should be stated before the round is commissioned.

Track B is honest: the reduction to the local preservation U L ⊂ 𝒟 is already implicit in the pinned proof, and no frame-free estimate was found. I see no reason to continue Track B until the rank-one question has an answer.

## 5. Recommendation

1. **v45 now.** Rounds 94–102 are stable. Proposed section: "The rank-one core of Theorem C", covering:
   - the scalar reduction at the defining embedding;
   - the split into the main term (A) and the compression error (B);
   - z = 1 through the U(2) period;
   - the negative budget and why unit results cannot suffice;
   - the reading of §3, marked as an interpretation.
2. **Round 103 (proposal).** Test §3. In a model CM family, compare the ℓ-adic valuation of the period-normalised critical value, gamma factor included, with Legendre's count minus the height-2 gain. Determine whether the depth 2S_ℓ appears directly from the formal group, without the theta Sharpness theorem. Falsification: if the valuation of the normalised L-value is unrelated to the jet count, so that the local depth needs the theta jets themselves, then the reading fails, and the rank-one main term is not an independent object.
