# T1, step 2 (first results): small-weight models of the universal matrix 𝒦

*Exploratory computation by Claude (Tier 1 proposal), following [T1 step 1](claude-t1-universal-kernel-matrix.md) (PR #55). It uses exact arithmetic and toy weights only. It does not change Count, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

## Model

- **Space.** A Hom space with n = 1 and n′ = 2. The variables are x_b = z_{τ,b} and y_b = z_{gτ,b}, for b = 1, 2. There are two places τ and gτ with o > 2, so only forward e = 1 couplings join them.
- **Weight.** Single-row weights: Sym^{kp} at τ and Sym^k at gτ, so the profile is k·(p, 1). The rows of 𝒦 are the monomials μ of that profile.
- **Matrix.** 𝒦[μ, ν] = μ!·ϖ^{−|μ|}·[z^{μ−ν}]exp(c′C). Here:
  - C = Σ_j H^{p^j}, with H = x₁^p y₁ + x₂^p y₂;
  - the characteristic-zero powers are kept, and H^p is included once the profile reaches (p², p);
  - c′ = ϖ^{p+1}/p, with the units λ, ξ set to 1.
- **Arithmetic.** Exact, in ℚ(ϖ) with ϖ^{p²−1} = −p. This extension is totally ramified, so valuations are exact.
- **Elementary divisors.** Computed by least-valuation pivoting.
- **Reported quantity.** gain = Σ_i (s_i − m_i), where the m_i are the sorted row minima. This is the relative determinant gain of 𝒦 over the product of its row minima; Σ s_i ≥ Σ m_i always holds.

Script: [`scripts/claude_t1_small_kmatrix.py`](../scripts/claude_t1_small_kmatrix.py), deterministic, under 1 s, with asserts.

## Results

| p | k | rows × cols | rank | gain |
|---|---|---|---|---|
| 3 | 1 | 8 × 9 | 8 | **ε** (= 1/2) |
| 3 | 2 | 21 × 30 | 21 | 9ε |
| 3 | 3 | 40 × 70 | 40 | 32ε (includes the H^p term) |
| 5 | 1 | 12 × 13 | 12 | **ε** (= 3/4) |
| 5 | 2 | 33 × 46 | 33 | 13ε |

- **k = 1** reproduces Round 141: one coordinate-shift congruence, with gain exactly ε.
- **Larger k.** The gain grows much faster than the number of coupling factors. Products of couplings placed at different matrix coordinates give many shared leading terms. This is the Hom-space form of the multi-row accumulation of Round 142.
- **Row scalings do not change the gain.** This covers the toy gauge weight, which scales the b = 2 variables by p, and the divided-power normalization of the Sym basis. The reason is that 𝒦 has full row rank here: a diagonal row scaling shifts Σ s_i and Σ m_i by the same amount. Only **column** scalings D₂, which correspond to the gauge acting on the remainder side, and non-diagonal changes could alter it. Those are not modelled, because the gauge conjugation of T1 step 1 is itself still conditional.

## What transfers, and what does not

- By Theorem K and Lemma E, only **absolute** lower bounds transfer to the actual composite observation: s_i(T) ≥ s_i(I ⊗ 𝒦) + v_min(Y).
- The relative gain of 𝒦 over **its own** row minima is not a relative gain of T over T's row minima. T's rows can have larger minima than 𝒦's rows plus the baseline, because the remainders may add divisibility (the counterexample 𝒦 = I, Ũ = pI).
- The models use single-row weights on a 2×1 Hom space. The actual weights have columns of heights 1, k and k + j(t+1), with gap 2r⁸. Their Schur polynomials are products of minors, not monomials. So the growth pattern seen here is evidence about the mechanism only.

## Next

1. Repeat with weights that have a column of height 2, i.e. 2×2 minors, on a 2×2 Hom space. This tests whether minor-type Schur rows keep the coordinate-shift congruences, and whether the residual Frobenius-Hermitian invariance gives an integral filtration.
2. Derive the gauge action on jets, to settle D₁𝒦D₂, and then test column scalings.
3. Express the target condition of T3 in the same coordinates.
