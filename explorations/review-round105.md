# Review of Round 105 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 30 November 2026. Labels: **[✓]** checked here, **[R]** reproduced with the round's script, **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Checks

| Claim | Status |
|---|---|
| **Pole-count theorem.** If d·Σ_{α∈𝒜} N(α) < D for pairwise nonassociate α with norms prime to pq, the Fourier support has at least \|𝒜\| elements | [✓] Q̄(u) has a single pole of order wd at O; the pullback by the separable [α] has poles of order wd at each point of E[α]. In a relation, a point with annihilator exactly (α) for a maximal-norm α lies in no other kernel, so a pole survives. The total pole degree wdΣN < wD means the combination cannot vanish on the wD regular λ-torsion points. Its vectors are shifts by α mod λ, and the span of shifts has dimension equal to the Fourier support. Correct. |
| Explicit grid: at least about R²/(6w) good rows when 4dR⁴ < D, i.e. order √(D/d) | [W] |
| **Frobenius invariance.** At split p, F(t)^p = (unit)·F(pt), because Frobenius permutes the λ-torsion line as a shift and Q̄ has coefficients in 𝔽_p. Bad sets are invariant under t ↦ pt; at inert p, under p², with −p pairing the gauges | [✓] |
| **Conditional selector.** D prime, p primitive mod D, D > max(m, d_n): all nonzero rows lie in one orbit, Round 104 supplies one good row, so all are good | [✓] |
| **Content bounds** ⌈γ_p(n−2)⌉ − 1 ≤ t_{p,n} ≤ v_p(B_n) + 1 | Upper bound [✓]: Σ_{T∈E[b]}℘^{(r)}(z+T) = b^n℘^{(r)}(bz) for r ≥ 1; constant terms give Σ_{T≠0}P_n(u_T) = (b^n−1)B_n/n; the b̄ trace has the same number of terms, so P_n(0) cancels; v_p(b^n − b̄^n) = 1 + v_p(n). Lower bound [W] (Bannai–Kobayashi Prop. 3.5 and Lubin–Tate). Numerically [✓] for the Gaussian model, p = 3, 7, 11, 19, n ≤ 200: both bounds hold, and t − ⌊γ_p(n−2)⌋ ∈ {0, 1} throughout. |
| Seeded classes: t_{p,n} = γ_p n − 1; residual h − 1 in the n! convention at n = (p²−1)p^h, constant −1 in the Γ(n) convention | [✓] from the two bounds and Round 103 |
| Finite cases: the three Round 104 failures, (−4,37,17), (−4,3,17) | [R] identical output, 4 s |

No error found.

## 2. Assessment

**The pole-count theorem is the right kind of argument.** In my Round 104 review I noted that a quantitative bound must use the elliptic, non-multiplicative nature of the torsion orbit, since a multiplicative orbit would give a Fourier support of size d+1. The pole count does exactly this: it compares pole divisors on the reduced curve with the number of torsion points. It is a genuine new ingredient.

**The two Round 104 failures with p | D are explained.** At (−7,5,11) and (−4,7,29) the comparison prime divides the group order, every residual root of unity collapses, and the whole allowed set is bad. Both are outside the hypothesis p ∤ D. In the semisimple case, the only failure observed so far is the power swap at D = 3.

**Question (b) of my Round 104 review is reduced, not closed.** The content is squeezed between the smooth slope and v_p(B_n) + 1. So "t_{p,n} − γ_p n = O(1) in the Γ(n) convention" is equivalent, up to O(1), to the upper bound v_p(B_n) ≤ γ_p n + O(1), which is the open part of Round 103 on classes without a unit seed. The two open questions are therefore one question.

## 3. A limitation the report understates

The conditional selector needs **D prime** and **p primitive modulo D**. Both conditions are essential: the pole count only gives about √(D/d) good rows, which cannot rule out a whole non-unit stratum being bad unless D is prime. Two consequences follow.
1. **Prime patterns.** q = wD + 1 and D must both be prime. For ℚ(√−7) (w = 2) this is literally a Sophie Germain pair; for ℚ(i) it is D and 4D+1. Infinitely many such pairs are not known to exist. On top of that, p must be a primitive root modulo D, which is Artin's problem. Neither is available unconditionally, let alone effectively.
2. **A fixed modulus cannot serve all comparison primes.** If D is an odd prime, every p that is a quadratic residue modulo D has order dividing (D−1)/2 and is never primitive. That is about half of all comparison primes. The criterion can therefore only work if the modulus is chosen separately for each comparison prime. Whether upstream allows this has to be checked against `LevelAndTwists` and `FitTwistsExist`: the twist depends on ι, but the support of the twist family may be fixed in advance.

So the conditional selector is a clean structural statement. It is not, as it stands, a route to an unconditional common selector.

## 4. Strategic remark

Rounds 103–105 have refined the selector and the slope in fixed CM edge models. These results are correct and partly new. The two mechanisms through which the verified proof actually sees the zeros, the **partner ramp** and the **common multiplier with the negative budget**, have not been touched in four rounds. The selector line is approaching diminishing returns for our goal, which is understanding, not re-proving the model.

**[I] A rank-one place for the ramp.** The ramp s_p(y,σ) = Σ_e w(p^e)(y/p^e − κ(−p^eσ))₊ couples a place σ with its Frobenius partner −p^eσ. In the proof this coupling arises from theta jets with place-dependent orders κ_σ. At rank one the natural analogue is a Hecke character of E = K(ζ_{q₁}) whose infinity type c_σ **varies with the place**. The ℓ-adic valuation of its period-normalised critical value at an inert ℓ might then contain terms (c_σ/ℓ^e − c_{Frob^e σ})₊ along Frobenius orbits of places. All models so far used fields of degree 2 (one place up to conjugation), where no partner structure can appear. That may be why every rank-one model has stayed at Chebyshev level.

## 5. Recommendation

- **Paper.** Do not update yet. Add rounds 105–106 to §47 together.
- **Round 106 (proposal).** Turn from the selector to the ramp.
  - Take a small cyclotomic extension E = K(ζ_{q₁}) of ℚ(i) or ℚ(√−7), with several places, and Hecke characters with place-dependent infinity types.
  - At an inert ℓ, compare the ℓ-adic valuation of the period-normalised critical values (computed as Eisenstein–Kronecker or Damerell-type sums over torsion of a CM curve, as in Round 104) with the partner ramp Σ_e (c_σ/ℓ^e − c_{Frob^e σ})₊.
  - Falsification: valuations that depend only on Σ_σ c_σ or on each c_σ separately, with no Frobenius coupling. In that case the ramp is genuinely a theta-jet phenomenon and has no rank-one counterpart.
- Close the selector line with one more written step only if needed later: check against the pinned source whether the twist support may depend on the comparison prime.
