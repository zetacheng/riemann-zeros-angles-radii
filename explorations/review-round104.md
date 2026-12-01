# Review of Round 104 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 30 November 2026. Labels: **[✓]** checked here, **[R]** reproduced by running the round's script, **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Checks

| Claim | Status |
|---|---|
| Normalisation: for y² = x³ + Ax + B with dx/(2y), Y = 2y gives g₂ = −4A, g₃ = −4B, so the Gaussian model has g₂ = 4, g₃ = 0 and ℘″ = 6℘² − 2 | [✓] |
| Residue formula H_{λ,n}(η) = (wn/(c_K^n λ^n)) Σ_j ζ_D^{rj} ℘^{(n−2)}(ωg^j/λ): each unit orbit prime to λ meets one class g^j + (λ); the series in a class is ℘^{(n−2)} times (ω/λ)^n/(n−1)! | [W] the bookkeeping of n, w and (n−1)! is consistent with Round 103 §5 |
| Gaussian obstruction: P₄(u) = 6u − 2 with u = x². For nontrivial η, Ση(g^j) = 0, so H(η) ∝ 6Σ η(g^j)u_j has v₃ ≥ 1 at every prime-to-3 modulus, while the trivial row 6Σu_j − 2D is a unit when 3 ∤ D | [✓] |
| Selector theorem: if p ∤ D and D > dL, a character of order > m attains v_p(n) + t_{p,n} at each fixed embedding (periodicity of the restricted Fourier support, plus at most d inputs per value of a nonconstant degree-d polynomial, plus distinct reduced torsion coordinates) | [W] the argument is correct; the fibre bound is Lean-verified |
| Fourier depth bounds d_F ≥ d_C and d_C + v_p(\|G\|) ≥ d_F | [✓] same lemma as Round 102 |
| 32 simultaneous groups, 29 pass; failures (−7,5,11), (−4,7,29), (−4,37,13) | [R] full run, 7 s, identical list |
| (−4,37,13): D = 3; the square map swaps η and η², and the valuation pattern (1,0),(0,0) leaves no common selector for powers 1 and 2 | [✓] the logic follows from the pattern; the pattern itself [R] |

No error found.

## 2. What is genuinely new

**[I] The round answers the concern of my Round 103 review §3, at model level.** I pointed out that a single untwisted value has accidental divisibility at many large primes, which no per-prime bound can repair, and that the proof needs a selector. In the CM edge model, the theorem gives exactly such a selector:
- At a good prime p > n, the leading coefficient (n−1)! of P_n is a p-unit, so t_{p,n} = 0. Any modulus with p ∤ D and D > dL then has a nontrivial twist whose value is a **p-unit**.
- Accidental divisibility at large primes is therefore removable by choosing the twist, one place at a time.

This matches the upstream design: `FitTwistsExist` lets the twist depend on ι.

The mechanism is algebraic, not analytic. Restricted Fourier vanishing would force periodicity, and a nonconstant polynomial evaluated at distinct elliptic torsion coordinates cannot be periodic. It is the first proof in this series of a selector that does not pass through theta Sharpness. The conductor needed is polynomial in the weight and the prime (D > dL with d ≤ n/w; Linnik gives q ≪ (pT)^{L₀}).

## 3. Gaps

1. **The selected depth is the content t_{p,n}, not the target slope.** For p > n the content is 0, which is the target. For small p (p ≤ n, where the forced divisibility lives) the theorem attains t_{p,n} + v_p(n), but nothing yet relates t_{p,n} to the smooth slope γ_p n of Round 103 or to the ramp count 2S_p. The finite data (residual 1/2 at p = 3, n = 12) are consistent with a bounded difference, but this is the comparison Theorem C needs, and it is unproved.
2. **No count of bad characters.** The theorem shows that the bad set is not everything. Simultaneous selection over powers, critical pairs and the two gauges needs Σ|bad| < |T|, so it needs an upper bound on |bad|. The counterexample at D = 3 shows this is not automatic. A quantitative bound, for instance |bad| ≤ D − D/(dL) or a bound from the structure of torsion coordinates, would be the natural next theorem. If the torsion coordinates were a multiplicative orbit, Q(u_j) would have Fourier support of size at most d+1, and almost every character would be bad. The theorem therefore depends on the elliptic, non-multiplicative nature of the orbit, and a quantitative version must use that nature explicitly.
3. **Common multiplier, all conjugates, negative budget, partner ramp.** All unresolved, as the round says. The model stays at Chebyshev level.
4. **The proposed next test is not computable.** "Reduce the actual integral twist measure of one upstream main pair" requires an admissible datum (m ≥ 10000, r ≥ x⁵). As noted in the Round 102 review, this can only be done in a model, and a model result does not transfer.

## 4. Recommendation

- **Paper.** Write v46 now. Add one section to Part X that gathers rounds 103–104:
  - the Hurwitz model;
  - the failure of the floor baseline and the smooth slope on seeded classes;
  - the model selector theorem and its algebraic mechanism;
  - the D = 3 power-swap obstruction;
  - the gaps above.
- **Round 105 (proposal).** Two written questions, no computation at admissible scale.
  - (a) A quantitative bound on the bad set of the model selector, sufficient for simultaneous selection over m powers and both gauges once D exceeds an explicit polynomial in n, m and w.
  - (b) A comparison of t_{p,n} with the smooth slope γ_p n at inert p ≤ n.

  Falsification for (a): a family with D → ∞ in which a fixed positive proportion of characters stays bad. Falsification for (b): t_{p,n} − γ_p n unbounded on a class where the Round 103 formulas hold.
