# b6 — A rank-one test: Hurwitz numbers at inert primes, and a brief for Round 103

*Claude (Anthropic, Claude Opus 5.5), 30 November 2026. This is a numerical exploration in a classical model, not a result about the verified proof. Labels: **[✓]** computed here, **[P]** classical, **[I]** interpretation, **[?]** to be checked in the literature.*

## 1. The object

**[P]** The Hurwitz numbers H_n of ℤ[i] (n ≡ 0 mod 4) are defined by

  ℘(z) = z^{−2} + Σ_n (2^n H_n / n) · z^{n−2}/(n−2)!,  with g₂ = 4, g₃ = 0.

They satisfy Σ'_{λ∈ℤ[i]} λ^{−n} = (2ϖ)^n H_n / n!, where ϖ = 2∫₀¹ dt/√(1−t⁴). **[✓]** At n = 4 the two sides agree numerically: 3.151210 against a truncated lattice sum of 3.151209.

So H_n is a **period-normalised critical value of a Hecke L-function of ℚ(i), gamma factor n! included**. It is the rank-one object that the gamma-factor reading of Part X §46 is about.
- Its archimedean size is log|H_n| ≈ log n! − n log(2ϖ) + log 4, the shape of jetSize(u) = log u! + u log(M/Ω).
- K = ℚ(i) has inert primes p ≡ 3 (mod 4). There the curve y² = x³ − x is supersingular and its formal group has height 2.

## 2. Computation [✓]

Script: [`scripts/b6_hurwitz_inert_valuations.py`](../scripts/b6_hurwitz_inert_valuations.py). It uses exact rationals for n ≤ 600 and checks H₄ = 1/10, H₈ = 3/10, H₁₂ = 567/130.

Compare v_p(H_n) with the **odd-layer count** O_p(n) = Σ_{e odd} ⌊n/p^e⌋. This is Legendre's count minus the height-2 even layers, the count behind the weight (1 − χ_K(p^e))/2 of Part VII.

| p (inert) | distribution of v_p(H_n) − O_p(n), n = 4, 8, …, 600 |
|---|---|
| 3 | −1: 46, 0: 78, 1: 20, 2: 5, 3: 1 |
| 7 | −1: 14, 0: 85, 1: 48, 2: 3 |
| 11 | −1: 6, 0: 120, 1: 22, 2: 2 |
| 19 | −1: 2, 0: 139, 1: 8, 2: 1 |
| 23 | −1: 2, 0: 144, 1: 4 |
| 31 | −1: 1, 0: 143, 1: 5, 2: 1 |
| 43 | −1: 1, 0: 147, 1: 2 |

- **At inert primes**, v_p(H_n) = O_p(n) + O(1), with deviations in [−1, 3] over the whole range. For p ≥ 11 the deficit −1 occurs only at n = p+1 and at multiples of p² − 1, a von Staudt–Clausen-type pattern for supersingular primes. For p = 3, 7 a few other n also show it.
- **At split primes** (5, 13, 17) the difference is about −O_p(n): there is no gain. This matches the weight 1 − χ_K(p^e) = 0 at split primes.

## 3. What this shows and what it does not

**[I] Supports.** In this model, the period-normalised critical value with its gamma factor has, at every inert prime, ℓ-adic valuation **equal** to the odd-layer count up to a bounded error, not merely at least that count. Its archimedean size is the gamma factor. This is the shape the reading of Part X §46 needs: a size of jet type and a divisibility that is forced, and sharp up to O(1), coming from the height-2 formal group, with zero gain at split primes. So the rank-one "size versus divisibility" comparison exists as a concrete object, outside the theta machinery.

**Does not show:**
1. **The actual family.** The proof uses weight-zero unitary characters of E = K(ζ_{q₁}) at fixed integer points with many tame twists and a common multiplier. These are values at the edge of the critical strip for ℚ(i) with no twists.
2. **Zero sensitivity.** The product formula for the rational number H_n gives
   Σ_{p inert} O_p(n) log p ≲ log n! − n log 2ϖ + (log of denominator) + O(n),
   a Chebyshev-level inequality. Its weight is a floor, which is blind to the zeros of ζ (Part VIII §34). The verified proof becomes zero-sensitive only through the **partner truncation** (floor → ramp), and nothing in H_n supplies it. **Hurwitz numbers are the m = 1, partner-free, Chebyshev-level version of the rank-one certificate.**
3. **Novelty.** The inequality v_p(H_n) ≥ O_p(n) − O(1) at supersingular p probably follows from Honda's theory of the height-2 formal group, and the denominators are classical (Hurwitz; Katz's Clausen–von Staudt and Kummer congruences for Bernoulli–Hurwitz numbers, 1975). **[?]** Whether the upper bound, the sharpness up to O(1), is in the literature should be checked. This sharpness is exactly the direction Theorem C needs.

## 4. Brief for Round 103

**Question.** Is the sharp valuation v_ℓ(L^alg) = (odd-layer count) + O(1) a general property of period-normalised critical CM values at inert ℓ? Can it be made uniform enough to serve as the rank-one certificate of Theorem C?

1. **Literature.** Find the exact status of upper bounds (sharpness) for v_p of Bernoulli–Hurwitz and Eisenstein–Kronecker numbers at supersingular p: Katz 1975, Coates–Wiles, Bannai–Kobayashi (Eisenstein–Kronecker numbers), and supersingular CM p-adic L-functions. Separate lower bounds (integrality from the formal group) from upper bounds (non-divisibility).
2. **Models.** Repeat §2 for:
   - K = ℚ(√−7), with the curve of Figure 15, and d ≡ 7 (mod 8) as in the proof's admissible fields;
   - values off the edge (interior critical points);
   - tame twists by finite-order characters, holding the period fixed.

   Record whether the O(1) error stays bounded under twisting and as the infinity type grows. Falsification: unbounded deviation under twists or growing weight.
3. **Partner truncation.** Determine whether any natural rank-one quantity (a combination of twisted values, or a value at a partner-shifted point) has valuation following the **ramp** (y/n − κ)₊ instead of the floor. Without this, the rank-one object stays at Chebyshev level, and the zero sensitivity of the verified proof is still carried by the theta jets.
4. **Bridge to the proof.** Compare the normalisation of H_n (period 2ϖ, factor n!) with jetSize (period Ω containing e^{γ − Re L′/L(1,χ_K)}). Check whether the Chowla–Selberg relation identifies them up to an explicit factor.

**Expected value.** If items 1–2 hold, the prime-sensitive half of Theorem C's lower side has a classical rank-one model, and its sharpness is a statement about CM special values rather than about theta jets. Item 3 then decides whether zero sensitivity can also be moved to rank one, or whether it genuinely requires the partner structure of the theta construction.
