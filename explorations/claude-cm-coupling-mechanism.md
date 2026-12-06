# The tooth–partner coupling from CM elliptic curves, formal groups and Frobenius

*Independent exploratory study by Claude (Tier 1). This note does not change the Count bound, v50, the accepted Lean results, or M3 status, and it claims no RH progress.*

Status of the statements in this note:

| Statement | Status |
|---|---|
| Hermitian-shadow reading of the coupling (§2) | **Research hypothesis** |
| Odd e ⇔ Hermitian character on μ_{p²−1} (§2) | Elementary, proved here |
| Y^{p+1} identity in characteristic p (§3) | Exact identity, proved here |
| Frame step Σ m_j (u_j†z)^{p^e+1} ≡ Γ_e (§4) | Proved upstream and formalized |
| e₂* = 1 for the d = 7 curve (§1) | Proved here, with a 60-digit numerical cross-check |
| Dieudonné explanation of the 1/p (§2) | **Hypothesis**, classical background, not proved here |
| One-curve experiments (§5) | **Finite-truncation** evidence only |

## Question

The original proof's normal form ([pinned `exists_hasNormalForm`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L441-L486)) has the shape

  F(ϖz) = W · exp((ϖ^{p+1}/p) Σ_{e odd, j} l_{ej} Γ_e^{p^j}),  Γ_e = Σ_τ z_τ^{p^e} z_{(−p^e)τ},

where W is integral and v(ϖ) = 1/(p²−1). Round 141's strictness came from the leading term l_{1,0}Γ₁/p. The question here: starting from the CM elliptic curve, its formal group and Frobenius, where could this coupling come from? Three features need explaining:
1. why the partner of τ is (−p^e)τ;
2. why only odd e occur;
3. why the coefficient is a unit divided by p.

## 1. The complex picture and the CM constant e₂*

For L = Ω·O_K, put e₂* = G₂(L) − π/A(L). Then:
- ζ*(z) = ζ(z) − e₂* z − (π/A) z̄ is L-periodic, by Legendre's relation;
- the Bannai–Kobayashi theta θ(z) = σ(z)·exp(−e₂* z²/2) satisfies: |θ(z)|·exp(−π|z|²/(2A)) is L-periodic up to sign.

So the analytic object adapted to CM is a holomorphic function times the Hermitian factor exp(−π z z̄/(2A)).

**Values of e₂*.**
- For Z[i] and Z[ζ₃], e₂* = 0. The reason: e₂*(uL) = u⁻²e₂*(L) and uL = L for u = i or ζ₃, so e₂* = −e₂* or e₂* = ζ₃⁻²e₂*, forcing 0.
- For y² = x³ − 35x − 98 (CM by O_K, K = ℚ(√−7)), in the ℘-normalization g₂ = 140, g₃ = 392, **e₂* = 1**.

*Proof of e₂* = 1.*
1. Let α = (1+√−7)/2, so N(α) = 2 and αL ⊂ L.
2. Put h(z) = ζ*(αz) − ᾱζ*(z). The z̄ terms cancel, so h is meromorphic. It is also periodic for L (because α⁻¹L ⊇ L), so h is an elliptic function.
3. h is odd. Its only poles are simple: at 0 with residue 1/α − ᾱ, and at the kernel point T of α with residue 1/α. These sum to 0 because αᾱ = 2.
4. Hence h = A·℘′(z)/(℘(z) − e_T), where e_T = x(T). The pole at 0 gives −2A = 1/α − ᾱ, so A = ᾱ/4.
5. Compare z-coefficients. On the left, the Weierstrass ζ has no linear term, so the coefficient is −e₂*(α − ᾱ). On the right, ℘′/(℘ − e_T) = −2/z − 2e_T z + O(z³), so the coefficient is −2A·e_T. Therefore **e₂* = ᾱe_T / (2(α − ᾱ))**.
6. T is one of the three 2-torsion points. Since L = L̄ (the curve is defined over ℝ), e₂* is real. Evaluating the formula at the three roots of x³ − 35x − 98:
   - x = 7 gives −7/4 − √−7/4;
   - x = (−7 − √−7)/2 gives 3/4 + √−7/4;
   - x = (−7 + √−7)/2 gives exactly 1.
   Only the last value is real, so e₂* = 1. ∎

A q-series evaluation of G₂*(τ) at τ = (1+√−7)/2, rescaled to g₂ = 140, g₃ = 392, gives 1 to 60 digits.

## 2. Hypothesis: the p-adic shadow of the Hermitian factor

Let p be inert in K. The curve has supersingular reduction, and its formal group has height 2.
- Its endomorphisms contain O_K ⊗ Z_p = Z_{p²}, which contains μ_{p²−1}.
- In the logarithmic coordinate, [ζ]z = ζz.
- On the residue field F_{p²}, the p-power Frobenius acts on the reduction of O_K as complex conjugation: the residue of ā is the residue of a^p, and for Teichmüller lifts ζ ∈ μ_{p²−1}, ζ̄ = ζ^p.

**Proved here (elementary).** The Hermitian character ζ ↦ ζζ̄ equals ζ ↦ ζ^{p+1}. A degree n = (p^e + 1)p^r has ζ^n = ζ^{p^e+1}, and this equals ζ^{p+1} for all ζ ∈ μ_{p²−1} **iff e is odd**. The reason is that p² ≡ 1 mod p²−1, so p^e ≡ p for odd e and p^e ≡ 1 for even e, and 1 + 1 = 2 ≢ p + 1.

**Hypothesis H.** The coupling exponent is the p-adic shadow of exp(−π z z̄/(2A)), with z̄ ⇝ z^p. That is:
- the degree-≡(p+1) mod (p²−1) part of −log θ carries all the non-integrality at radius 1/(p²−1);
- removing that part leaves an integral series.

The experiments in §5 support H on finitely many coefficients. H is **not proved** here.

**Hypothesis D** (classical background, not proved here). The 1/p comes from Frobenius on the Dieudonné module swapping the two CM eigenlines. Frobenius is semilinear for the Frobenius automorphism of Z_{p²} = W(F_{p²}), and this automorphism restricts to complex conjugation on K. So the CM splitting is not Frobenius-stable. In the ordinary case the CM splitting is the unit-root splitting, and no exponential is needed.

## 3. The generating identity Y^{p+1}

In characteristic p, let Y(z) = Σ_{k≥0} z^{p^{2k}}. Then Y − Y^{p²} = z, and

  **Y^{p+1} = Σ_{e≥1, e odd} Σ_{r≥0} z^{(p^e+1)p^r},** each term with coefficient exactly 1.

*Proof.*
1. In characteristic p, Y^p = Σ_j z^{p^{2j+1}}, so Y^{p+1} = Σ_{j,k≥0} z^{p^{2j+1}+p^{2k}}.
2. Map (j, k) ↦ (e, r) as follows:
   - if 2j+1 > 2k, take r = 2k and e = 2j+1−2k;
   - otherwise, take r = 2j+1 and e = 2k−2j−1.
   In both cases e is odd and positive, and the exponent is (p^e+1)p^r.
3. The inverse map is: for r even, (j, k) = ((r+e−1)/2, r/2); for r odd, (j, k) = ((r−1)/2, (r+e)/2). So the map is a bijection onto {e odd ≥ 1} × {r ≥ 0}.
4. The exponents (p^e+1)p^r are pairwise distinct, since in base p they have exactly two digits 1, at positions r and r+e. So no terms combine. ∎

This matches the upstream description Ξ₁ ≡ λY^{p+1} ([pinned Exponent.lean, docstring](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L22-L35)). It explains why one λ serves every odd partner modulo p. The pinned proof in fact takes l_{er} = λ for all (e, r) (§4), which is consistent because the normal form is only determined modulo π_p. Two caveats:
- This is a statement modulo p. It does not say that the actual characteristic-zero coefficients agree.
- It does not say whether the divisibility conditions contributed by different (e, r) are independent.

## 4. Many variables: the frame turns Hermitian powers into partner pairings

In the product of thetas, each factor sees w = u†z = Σ_τ conj(τ(u)) z_τ. Modulo p, w^{p^e} ≡ Σ_τ conj(τ(u))^{p^e} z_τ^{p^e}.

Here x ↦ x^{p^e} is the Frobenius of the residue field, not an automorphism of E. Its characteristic-zero counterpart is the decomposition-group element σ_{p^e} ∈ Gal(E/ℚ) of the chosen prime above p, which is the cyclotomic p^e-gear and restricts to conj^e on K. For p-integral u, the congruence conj(τ(u))^{p^e} ≡ (σ_{−p^e}τ)(u) holds modulo the maximal ideal of O_{ℂ_p}; it is the content of the pinned `dvd_pow_sub_sum_partner` and `norm_conj_pow_sub_partner_le`. The element σ_{−p^e} = conj∘σ_{p^e} fixes K exactly when e is odd, which is the same parity condition as in §2. The tight-frame identity Σ_j m_j τ(u_j)·conj(ρ(u_j)) = δ_{τρ} then gives Σ_j m_j (u_j†z)^{p^e+1} ≡ Γ_e.

This step is the formalized upstream lemma `piPrimeInt_dvd_sum_linearSeries_sub_coupling` ([ThetaProducts.lean L251](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L251)). It is restated here only for interpretation.

**From one variable to the multivariable normal form.** The passage from the one-curve congruence to the coupling sum is made upstream, not here. It uses three results:
- `CMLattice.exists_exponent_tsum` ([Exponent.lean L656](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L656)) gives θ(ϖz) = W·exp(c_ϖΞ) on one curve, with Ξ ≡ Σ λ_{ej}(z^{p^e}z)^{p^j} mod π_p. In the inert case it takes **λ_{ej} = λ for every (e, j)** ([L685–689](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L685-L689)).
- `dvd_sum_subst_sub_couplingSum` ([ThetaProducts.lean L308](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L308)) substitutes the linear forms L_j = u_j†z into Ξ. Combined with the frame congruence above, it shows that Σ m_j Ξ(L_j) ≡ Σ λ_{ej}Γ_e^{p^j} mod π_p.
- `exists_hasNormalForm` ([L449–486](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L449-L486)) assembles these. The π_p-divisible difference is absorbed into W by `HasNormalForm.of_dvd_sub`.

So the coefficients l_{ej} of the pinned normal form are literally one constant λ, and the normal form is determined only modulo π_p. The §5 experiments test the one-curve input in a different (origin, untranslated) normalization. They do not test this transfer.

**Gearbox reading.** The partner of tooth τ is the mirror image of its p^e-rotation, and only odd steps couple.

The one-curve experiments below do **not** show that every translated theta shares the same exponential. That uniformity is a property of the pinned `exists_hasNormalForm` (ϖ and l are fixed before the resolution). It is not inferred from θ at the origin.

## 5. Experiments (finite truncation)

[`scripts/claude_cm_coupling_mechanism.py`](../scripts/claude_cm_coupling_mechanism.py) uses exact rationals, no randomness, and finishes in under one second.

For three CM orders it builds g = −log(θ(z)/z) from the Weierstrass recursion, and g♭, the part of g in degrees ≡ p+1 mod (p²−1). Every statement below is checked only **for degrees n ≤ N**. These are finite-truncation checks, not full power-series integrality.

Throughout, "integral at radius r" means v(coefficient of zⁿ) + n·r ≥ 0.

- **A1.** W = exp(−(g − g♭)) is integral at radius 1/(p²−1) up to degree N.
- **A2.** p·g_{p+1} is a unit.
- **A3.** The flat coefficients that survive modulo p sit exactly at the degrees (p^e+1)p^r of §3.
- **A4.** The same λ appears at p+1 and p(p+1), linked by t_q, the z^{p²} coefficient of the parameter T = −x/Y. Here v(t_q) = −1.
- **A5 (coefficientwise).** Choose ϖ^{p²−1} = 1/t_q, which is a valid radius. For every flat degree n ≤ N, put Ξ_n = −p·g_n·ϖ^{n−p−1}, which is then rational. Each Ξ_n is congruent mod p to λ·[coefficient of zⁿ in Y^{p+1}], with λ = −p·g_{p+1}.

The A5 computation also reports how the naive parameter T = −x/Y compares with Y = Σ z^{p^{2k}}:
- In the μ_{p²−1}-equivariant degrees (n ≡ 1 mod p²−1), T(ϖz)/ϖ ≡ Y mod p.
- Its other degrees have positive valuation but not always valuation ≥ 1 (for example 1/2 at p = 3). So −x/Y is not the equivariant parameter of the pinned source, and the A5 comparison uses only Ξ.

| d | p | N | A1 | A2 | surviving degrees | A4 | A5 min v(Ξ − λY^{p+1}) |
|---|---|---|---|---|---|---|---|
| 1 | 3 | 40 | 0 | unit | 4, 12, 28, 36 | ✓ | 1 |
| 1 | 7 | 58 | 0 | unit | 8, 56 | ✓ | 1 |
| 1 | 11 | 134 | 0 | unit | 12, 132 | ✓ | 2 |
| 3 | 5 | 152 | 0 | unit | 6, 30, 126, 150 | ✓ | 1 |
| 3 | 11 | 134 | 0 | unit | 12, 132 | ✓ | 1 |
| 7 | 3 | 40 | 0 | unit | 4, 12, 28, 36 | ✓ | 1 |
| 7 | 5 | 32 | 0 | unit | 6, 30 | ✓ | 1 |
| 7 | 13 | 184 | 0 | unit | 14, 182 | ✓ | 1 |

Within each range, the A1 minimum is exactly 0. The e = 3 and r = 2 terms carry the same λ as e = 1, and no even-e degree survives.

Controls:
- **C1.** Without removing g♭, θ/z is not integral at radius 1/(p²−1).
- **C2.** For d = 7, only e₂* = 1 passes A1; e₂* = 0 and e₂* = 2 fail.
- **C3.** At split primes, θ/z is integral at radius 1/(p−1) up to degree 3p, with no exponential.

## 6. Bearing on Round 141, and open problems

Round 141's pair β = p e_τ + e_{τ′} is the leading Hermitian monomial z_τ^p z_{(−p)τ}. Under Hypothesis H, its three inputs have one common source:
- the unit coefficient (A2 is the one-curve analogue);
- a **residually trivial** character under rational rotations: the Hermitian character of β agrees with that of the constant coefficient modulo the maximal ideal. It does not agree in characteristic zero. Round 141 computed the character-difference ideal for this pair to be pR, which is nonzero, so some rational rotation separates the pair with gap valuation exactly 1 and gives pJ₁ ⊆ 𝔡. What the cancellation explains is only why no rotation separates the pair with a **unit** gap, which is the obstruction to the Round 140 method;
- uniformity across translates, which is the pinned fact quoted in §4, not a consequence of these experiments.

Open problems. Proposed next study, the Hermitian–Frobenius bridge:

  CM theta → height-2 formal group → Y^{p+1} → pinned coupling normal form.

It has three parts:
1. Prove H and D for the CM-normalized theta.
2. Identify Y with the equivariant parameter `C.formalParam`.
3. Establish the exact correspondence with the pinned 2-torsion-translated theta.

Also open:
- whether the characteristic-zero coefficients l_{ej} agree beyond mod p;
- the **independent rank** of the coupling conditions. All odd partners arise from the single product Y·Y^p and, in the pinned normal form, carry one λ. Do the higher partners Γ_e^{p^j} impose divisibility conditions independent of Γ₁, so that determinant gains can accumulate, or are they manifestations of one constraint that must not be counted twice? This decides whether Round 142's multi-row accumulation can feed a Count gain.

Nothing here bears on the analytic parts of the proof, the exceptional-prime count, or the fixed Round 139 pair.
