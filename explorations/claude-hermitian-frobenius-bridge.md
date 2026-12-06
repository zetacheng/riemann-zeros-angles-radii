# Hermitian–Frobenius bridge: translated theta, generating identity, partner rows

*Exploratory study by Claude (Tier 1 proposal). It follows [the CM coupling study](claude-cm-coupling-mechanism.md). It does not change the Count bound, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

| Result | Status |
|---|---|
| B. θ_pinned = σ̂·√(℘ − e) (any `CMLattice`); = (σ̂(z)/z)·(z/T(z))·Ũ(T(z)) with Ũ ∈ 1 + T𝒪[[T]] (odd inert p, pinned hypotheses) | Proved here (classical identities plus pinned facts); exact check to degree N for d = 7 |
| B1. The pinned one-curve normal form transfers to the untranslated σ̂/z with the same ϖ and Ξ (odd inert p) | Proved here, given the pinned `exists_exponent_tsum` |
| B2. The flat coefficients of the two normalized logarithms agree mod p (odd inert p; no uniqueness of the exponent decomposition claimed) | Proved here (Lemma L) |
| G. Σ_{e odd, r} Γ_e^{p^r} = ⟨φ𝐘, 𝐘⟩ with 𝐘 − φ²𝐘 = z, in characteristic p | Proved here; exact checks |
| P. Higher partner rows of one tooth: same relative gap ε, normalized residue rank one, determinant **lower bound** with gap ≥ (k−1)ε | **Written argument** in the Round 141 framework, under the orbit condition; not formalized, no numerical test; nonvanishing and full rank **not** proved |

## 1. The pinned objects

[`Lib/CM/Sigma/Basic.lean`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/CM/Sigma/Basic.lean#L642-L692) defines the following.

**Normalization of `CMLattice`.**
- t is a 2-torsion point with ωt, ω̄t ∉ Λ.
- The lattice is scaled so that ℘″(t) = 2, i.e. g₂ = 12℘(t)² − 4.
- a₁ satisfies a₁² = 12℘(t).
- With x = ℘(z+t) − e (where e = ℘(t)) and y = (℘′(z+t) − a₁x)/2, the curve becomes **y² + a₁xy = x³ + x**, with t at (0, 0).
- Its discriminant is a₁⁴ − 64.

**The pinned σ.** It is the odd theta function with σ(z+l) = ±exp(H(l,z) + H(l,l)/2)·σ(z) and H(l,z) = (π/A)·l̄·z. Since η(l) = e₂*l + (π/A)l̄, this is the Bannai–Kobayashi function σ̂ = σ_W·exp(−e₂*z²/2).

**The pinned θ.** θ(z) = exp(−πz t̄/A)·σ̂(z+t)/σ̂(t), normalized so that θ(0) = 1.

**The pinned T** (`formalParam`). It is the part of y(z) in degrees ≡ 1 mod q−1. Those degrees are odd, so T is the corresponding part of ℘′(z+t)/2, and a₁ never enters.

**Example, d = 7.** Start from y² = x³ − 35x − 98, whose rational 2-torsion point x = 7 is t. Here ker α and ker ᾱ are the two non-real 2-torsion points. Rescaling to ℘″(t) = 2 gives:
- e = √7/4, g₂ = 5/4, g₃ = √7/8, e₂* = √7/28;
- a₁⁴ = 63 and discriminant −1.

Everything below lives in ℚ(√7), and p = 3, 5, 13 are inert in ℚ(√−7). At p = 3 both 3-adic embeddings of √7 are checked.

## 2. Translation by the 2-torsion point

**Scope of this section.** Proposition B is a complex-analytic identity valid for any `CMLattice`. The integrality statements need more: B (the Ũ form), B1, Lemma L and B2 are stated only under the pinned hypotheses, namely:
- d ≡ 7 mod 8 prime;
- p an odd prime that is **inert** in ℚ(√−d), so q = p² and ρ_p = 1/(p²−1);
- the fixed embedding ι_p;
- the pinned lattice normalization.

Odd p is needed for √V and for 0 < p+1 < q−1. The ramified prime p = d and split primes are not covered.

**Proposition B.** θ_pinned(z)² = σ̂(z)²·(℘(z) − e). Equivalently, with F(z) = z²(℘(z) − e),

  −log θ_pinned = −log(σ̂(z)/z) − ½ log F(z).

*Proof.*
1. Put l = 2t ∈ Λ. Since ζ is odd and ζ(u + l) = ζ(u) + η(l), we get ζ(t) = η(l)/2. Legendre's relation η(l) = e₂*l + (π/A)l̄ then gives ζ(t) = e₂*t + (π/A)t̄.
2. Hence θ_pinned(z) = [σ(z+t)e^{−ζ(t)z}/σ(t)]·e^{−e₂*z²/2}.
3. The classical identity σ(z+w)σ(z−w)/(σ(z)²σ(w)²) = ℘(w) − ℘(z), at w = t, combined with σ(z−t) = −e^{−η(l)z}σ(z+t), gives [σ(z+t)e^{−ζ(t)z}/σ(t)]² = σ(z)²(℘(z) − e). ∎

Next, F is a unit series in the pinned parameter.
- The addition formula at a 2-torsion point gives (℘(z) − e)·x(z) = (e − e′)(e − e″) = ℘″(t)/2 = 1. So F = z²/x(z).
- On y² + a₁xy = x³ + x with a₁ integral (pinned `norm_a₁_le_one`), the recursion x = y² + a₁xy − x³ gives x = y²·V(y) with V ∈ 1 + y𝒪[[y]].
- T generates 𝒪[[y]] (pinned `isSeriesGenerator_formalParam`), so T/y is a unit. For odd p, √V is integral.

Hence

  **θ_pinned(z) = (σ̂(z)/z) · (z/T(z)) · Ũ(T(z)),**  Ũ = (T/y)·V^{−1/2} ∈ 1 + T𝒪[[T]].

**Corollary B1 (transfer).** Let ϖ, Ξ, W be as in the pinned `CMLattice.exists_exponent_tsum`, and put Y = T(ϖz)/ϖ. Then

  σ̂(ϖz)/(ϖz) = W′ · exp((ϖ^{p+1}/p)·Ξ),  with W′ = W·(Y/z)·Ũ(ϖY)⁻¹ integral.

So the untranslated CM theta has the same integral normal form, with the same ϖ and the same Ξ ≡ λY^{p+1} mod p. The "removal" half of Hypothesis H in the CM coupling note is therefore a **theorem** for every pinned lattice, given the pinned one-curve theorem. What remains a hypothesis is only the interpretation as a shadow of the complex Hermitian factor.

**Lemma L.** Let Ũ ∈ 1 + T𝒪[[T]] and let Y be as above (integral, with degrees ≡ 1 mod q−1). Then every coefficient of log Ũ(ϖY(z)) in a degree n ≡ p+1 mod (q−1) has valuation ≥ 1/(p−1).

*Proof.*
1. Since T·(log Ũ)′ = TŨ′/Ũ is integral, log Ũ = Σ_m β_m T^m/m with β_m ∈ 𝒪.
2. The coefficient [zⁿ]Y^m vanishes unless m ≡ n mod (q−1), so m = p+1 + k(p²−1) with k ≥ 0. Then v(ϖ^m/m) = 1/(p−1) + k − v_p(m).
3. It remains to show v_p(m) ≤ k.
   - Since m ≡ 1 − k mod p, v_p(m) ≥ 1 forces k ≥ 1.
   - Since m ≡ p+1−k mod p², v_p(m) ≥ 2 forces k ≥ p+1. Moreover p^{v_p(m)} ≤ m < (k+1)p² gives v_p(m) < 2 + log_p(k+1) ≤ k for k ≥ 4. ∎

**Corollary B2.** Compare the normalized logarithms g_pinned = −log θ_pinned and g_origin = −log(σ̂(z)/z), and put Ξ_•,n = −p·g_•,n·ϖ^{n−p−1} on each flat degree n ≡ p+1 mod (q−1). Then Ξ_pinned,n − Ξ_origin,n ≡ 0 mod p for every flat n.

This compares two specific coefficient sequences. It does not assert that the decomposition "integral series × exponential" is unique. Such a decomposition is determined only up to moving π_p-divisible or integral pieces between the factors; compare the pinned `HasNormalForm.of_dvd_sub`.
- The term log(T/z) has only degrees ≡ 0 mod q−1. These are never flat, since 0 < p+1 < q−1.
- The Ũ-term contributes p·[zⁿ]log Ũ(ϖY)/ϖ^{p+1}, which has valuation ≥ 1 by Lemma L.

Complex-analytic reading: |z+t|² − |z|² is real-linear in z, and the pinned thetaShift removes exactly that linear part. The Hermitian quadratic part is translation-invariant, and B2 is its p-adic counterpart.

**Exact check, d = 7** (truncated at degree N; [`scripts/claude_hermitian_frobenius_bridge.py`](../scripts/claude_hermitian_frobenius_bridge.py)):

| p | N | v(T_q) | Y ≡ Σ z^{q^j} | W at radius 1/(q−1) | λ | Ξ ≡ λY^{p+1} | identity B | Ũ | λ_pinned ≡ λ_origin | Ξ_pinned ≡ Ξ_origin |
|---|---|---|---|---|---|---|---|---|---|---|
| 5 | 32 | −1 | (only n = q in range) | ≥ 1/12 | unit | ✓ | exact | integral | ✓ | ✓ |
| 13 | 184 | −1 | (only n = q in range) | ≥ 1/84 | unit | ✓ | exact | integral | ✓ | ✓ |
| 3 (√7 ≡ +) | 40 | −1 | ✓ | ≥ 1/4 | unit | ✓ | exact | integral | ✓ | ✓ |
| 3 (√7 ≡ −) | 40 | −1 | ✓ | ≥ 1/4 | unit | ✓ | exact | integral | ✓ | ✓ |

The Ũ column checks both Ũ and Ũ⁻¹ at radius 1/(q−1). An earlier version of the script computed only Ũ⁻¹ while labelling it Ũ; the integrality conclusion was unaffected.

With the pinned equivariant parameter, the mismatch found for −x/Y in the earlier note disappears.

## 3. The multivariable generating identity

Let π be multiplication by −p on the labels, so the partner of τ is π^eτ for odd e. Put (φz)_σ = z_{π⁻¹σ}^p and ⟨u, w⟩ = Σ_σ u_σw_σ. Then Γ₁ = ⟨φz, z⟩.

**Proposition G.** In characteristic p, let 𝐘 = Σ_{k≥0} φ^{2k}z, so that 𝐘 − φ²𝐘 = z. Then

  **Σ_{e≥1 odd} Σ_{r≥0} Γ_e^{p^r} = ⟨φ𝐘, 𝐘⟩,**  with every coefficient equal to 1.

*Proof.*
1. Γ_e^{p^r} = ⟨φ^{e+r}z, φ^r z⟩: put σ = π^{e+r}τ.
2. Hence ⟨φ𝐘, 𝐘⟩ = Σ_{j,k} ⟨φ^{2j+1}z, φ^{2k}z⟩. The bijection (j, k) ↔ (e, r) of the one-variable identity Y^{p+1} = Σ z^{(p^e+1)p^r} matches the terms.
3. The monomials z_τ^{p^{e+r}}z_{π^eτ}^{p^r} have pairwise distinct degree patterns, including when π^eτ = τ. ∎

Exact checks: (p, m) = (3, 8), (3, 20), (5, 12), (7, 8), (5, 24), (3, 14), plus the fully self-paired cases (3, 4) and (5, 6) where π = id.

The pinned proof takes l_{er} = λ for every (e, r) ([Exponent.lean L685–689](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L685-L689)). So modulo π_p the entire coupling exponent is λ·⟨φ𝐘, 𝐘⟩: **one Frobenius-Hermitian form of one resolvent vector**. This is layer 1 of the independent-rank question.

Applying φ² to both arguments gives the functional equation

  C − C^{p²} = ⟨φ𝐘, z⟩ + ⟨φz, 𝐘⟩ − Γ₁,  where C = ⟨φ𝐘, 𝐘⟩.

## 4. Higher partner rows of one tooth (written argument)

Work in the Round 141 setting ([strictness proof](round141-first-partner-strictness.md)):
- F_f(ϖz) = U_f(z)·exp((ϖ^{p+1}/p)Σ l′_{ej}Γ_e^{p^j}) for every admitted f, with the same (ϖ, l′);
- [z^ν]U_f ∈ A·O for every ν;
- u = inf v(A) is attained by a(f₀);
- l′_{e0} is a unit for odd e.

Fix τ and an odd e such that **π^jτ ≠ τ for 1 ≤ j ≤ e**. Put β_e = p^e·e_τ + e_{π^eτ} and b_e(f) = β_e!·[z^{β_e}]F_f.

*Only the target monomial contributes.*
- A monomial of the exponential that divides z_τ^{p^e}z_{π^eτ} uses only these two variables, with exponent ≤ 1 on π^eτ.
- A coupling monomial z_σ^{p^{e′+r}}z_{π^{e′}σ}^{p^r} needs e′ + r ≤ e and σ = τ. Then π^{e′}τ ∈ {τ, π^eτ}, so e′ = e and r = 0 by the orbit condition.
- Hence [z^{β_e}](U_f·exp) = [z^{β_e}]U_f + a(f)·ϖ^{p+1}l′_{e0}/p, and

  b_e(f) = κ_e·a(f) + e_e(f),  κ_e = (p^e)!·ϖ^{p−p^e}·l′_{e0}/p,  e_e(f) = (p^e)!·ϖ^{−(p^e+1)}[z^{β_e}]U_f.

*Valuations.*
- v(κ_e) = (p^e−1)/(p−1) − (p^e−p)/(p²−1) − 1. This is 0 for e = 1 and p² for e = 3.
- v(e_e(f)) ≥ u + v(κ_e) + ε, with **ε = 1 − 1/(p−1) for every e**.

**Proposition P.** For each such e, the following hold.
1. The pair (0, β_e) has 𝔡_e ⊊ A·B_e, with inf-valuation gap ≥ ε, and both minima are attained by the same f₀.
2. For all admitted f, b_e(f)/b_e(f₀) ≡ a(f)/a(f₀) mod I_ε.
3. Therefore the rows (a, b_{e₁}, …, b_{e_{k−1}}) of one tooth have a **one-dimensional** normalized residue image: higher partners add no new residue-level row.
4. Nevertheless, for distinct such e_i and any inputs f_1, …, f_k, multilinearity gives det[R_i(f_j)] = det[a; e_{e₁}; …; e_{e_{k−1}}], because a matrix with two rows proportional to a vanishes. So

  v(det) ≥ (ku + Σ_i v(κ_{e_i})) + (k−1)ε.

The gap relative to the product of row minima therefore **accumulates linearly** in the number of partner rows.

**What P does not prove.** P gives a valuation *lower bound* for every k×k determinant. It does not show:
- that any such determinant is nonzero;
- that the observation rows have full rank on the admitted module;
- that the k−1 residual directions are independent beyond the residue level.

Two further remarks:
- **Counting constraints.** Residue rank one in a k-dimensional row space means the normalized rows satisfy **k−1** independent linear congruences b_i/b_i(f₀) − a/a(f₀) ≡ 0 mod I_ε. That is k−1 constraints, not one.
- **Row operations over R.** κ_i need not lie in R = K_ι ∩ O, but ι(ℚ̄) ⊂ R is dense in ℂ_p. So one can pick κ′_i ∈ R with v(κ_i − κ′_i) ≥ v(κ_i) + ε. Then b_i − κ′_i·a still has valuation ≥ u + v(κ_i) + ε, and the reduction to [a; e₁; …] can be done by unimodular row operations over the valuation ring R. Conclusions about individual elementary divisors would additionally need full rank and are not claimed here.

So the two alternatives that ChatGPT posed are both partly right, at different levels:
- residually, all odd partners of one tooth are the same constraint (rank one);
- at the level of valuations of determinants, each extra partner row contributes its own ε.

Whether "product of row minima" is the baseline relevant to the original Count, i.e. layer 3, is not addressed.

Caveats:
- Proposition P is not formalized and not numerically tested.
- It needs the orbit condition. Labels with π^jτ = τ, the collision-type labels, receive extra exponential terms.
- It concerns rows of one tooth. Rows of different teeth, which Round 142 may use, are not covered.
- No upper bound on the gaps is claimed for e ≥ 3.

## 5. Open

- **Layer 2 across teeth:** do minors mixing different teeth τ, τ′ gain independently?
- **Layer 3:** does a determinant gain relative to row minima change any lattice index or local colength used by Count?
- Formalize B and Lemma L. B needs the pinned Legendre relation, the σ addition identity and the y-series of the normalized model.
- Prove the complex-to-p-adic interpretation, beyond translation invariance.

Nothing here bears on the analytic parts of the proof, the exceptional-prime count, or the fixed Round 139 pair.
