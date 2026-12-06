# The tooth–partner coupling from CM elliptic curves, formal groups and Frobenius

*Independent study by Claude. Exploratory. This note does not change the Count bound, v50, the accepted Lean results, or M3 status, and it claims no RH progress. The numerical checks are evidence, not proofs.*

## Question

The original proof's normal form ([pinned `exists_hasNormalForm`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L441-L486)) has the shape

  F(ϖz) = W · exp((ϖ^{p+1}/p) Σ_{e odd, j} l_{ej} Γ_e^{p^j}),  Γ_e = Σ_τ z_τ^{p^e} z_{(−p^e)τ}.

Here W is integral and v(ϖ) = 1/(p²−1). Round 141's strictness came entirely from the leading term l_{1,0}Γ₁/p.

The question here: where does this coupling come from, if we start only from the CM elliptic curve, its formal group and Frobenius, without using the project's derivations? Three features need explaining:
1. why the exponent pairs the variable at τ with the variable at (−p^e)τ;
2. why only odd e occur;
3. why the coefficient is a unit divided by p.

## 1. The complex picture: a Hermitian factor

Let L = Ω·O_K. The CM-normalized theta of Bannai–Kobayashi is θ(z) = σ(z)·exp(−e₂* z²/2), with e₂* = G₂(L) − π/A(L). Then |θ(z)|·exp(−π|z|²/(2A)) is L-periodic up to sign.

So the analytic object that respects the CM structure is a holomorphic function times the **Hermitian** factor exp(−π z z̄/(2A)). The quadratic form z z̄ couples the holomorphic direction with its complex conjugate.

The value of e₂* fixes which holomorphic quadratic is removed:
- For Z[i] and Z[ζ₃], e₂* = 0 by unit symmetry.
- For y² = x³ − 35x − 98 (CM by Z[(1+√−7)/2]), in the ℘-normalization g₂ = 140, g₃ = 392, a 60-digit q-series evaluation gives e₂* = 1.

## 2. The p-adic picture: z̄ becomes z^p

Let p be inert in K. The curve has supersingular reduction, and its formal group has height 2.
- Its endomorphisms contain O_K ⊗ Z_p = Z_{p²}, which contains the roots of unity μ_{p²−1}.
- In the logarithmic coordinate z they act linearly: [ζ]z = ζz.
- On the residue field F_{p²}, Frobenius is complex conjugation: ζ̄ = ζ^p.

The Hermitian character ζ ↦ ζζ̄ is therefore ζ ↦ ζ^{p+1}. A monomial z^n transforms like z z̄ exactly when n ≡ p+1 (mod p²−1).

For the pure coupling degrees n = (p^e + 1)p^j we have ζ^n = ζ^{p^e+1}, which equals ζ^{p+1} **exactly when e is odd**. So the odd-e restriction is simply "the exponent is Hermitian". The p-adic shadow of exp(c·z z̄) is exp(λ z^{p+1}/p).

The 1/p reflects the same conjugation on crystalline cohomology:
- Frobenius on the Dieudonné module is semilinear for Frobenius on Z_{p²}, which is conjugation. So it swaps the two CM eigenlines of H¹_dR.
- The CM splitting is therefore not Frobenius-stable. In the ordinary (split) case the CM splitting is the unit-root splitting (Katz), and no exponential is needed.

This is the standard picture behind p-adic sigma functions. Here it is offered as an explanation, not proved.

## 3. Many variables: the frame turns Hermitian powers into partner pairings

In the product of thetas, each factor sees a linear form w = u†z = Σ_τ conj(τ(u)) z_τ. Modulo p, Frobenius gives

  w^{p^e} ≡ Σ_τ conj(τ(u))^{p^e} z_τ^{p^e}.

The map x ↦ conj(x)^{p^e} on E is "conjugation followed by the e-th Frobenius". In Gal(E/ℚ) this is σ_{−p^e}. It is K-linear exactly when e is odd, because on K Frobenius is conjugation. In that case conj(τ(u))^{p^e} ≡ (σ_{−p^e}τ)(u).

The resolution of the identity Σ_j m_j τ(u_j)·conj(ρ(u_j)) = δ_{τρ} is a tight frame across all places. Summing over the frame therefore gives

  Σ_j m_j (u_j†z)^{p^e+1} ≡ Σ_τ z_τ^{p^e} z_{(−p^e)τ} = Γ_e.

The upstream lemma `piPrimeInt_dvd_sum_linearSeries_sub_coupling` formalizes exactly this step.

**Gearbox reading.** The partner of tooth τ is the **mirror image of its p^e-rotation**. Coupling exists only for odd steps, the same parity that governs collisions.

## 4. Experiments

[`scripts/claude_cm_coupling_mechanism.py`](../scripts/claude_cm_coupling_mechanism.py) uses exact rationals, no randomness, and finishes in under one second.

For three CM orders it builds g = −log(θ(z)/z) from the Weierstrass recursion. It takes g♭, the part of g in degrees ≡ p+1 (mod p²−1), and tests the following. Throughout, "integral at radius r" means v(coefficient of zⁿ) + n·r ≥ 0 for every n.

- **A1.** W = exp(−(g − g♭)) is integral at radius 1/(p²−1).
- **A2.** p·g_{p+1} is a p-adic unit, and every flat coefficient obeys the bound needed for Ξ = −g♭(ϖz)/c_ϖ to be integral.
- **A3.** The flat coefficients that survive modulo p sit exactly at the degrees p^{2j+1} + p^{2k} of λY^{p+1}, where Y = Σ z^{p^{2j}}.
- **A4.** The coefficients at p+1 and p(p+1) carry the same λ. The link goes through the z^{p²} coefficient t_q of the formal parameter T(z) = −x/Y, where v(t_q) = −1 is the height-2 signature.

| d | p | degrees | A1 | A2 | surviving degrees | A4 |
|---|---|---|---|---|---|---|
| 1 | 3 | ≤ 40 | 0 | unit | 4, 12, 28, 36 | ✓ |
| 1 | 7 | ≤ 58 | 0 | unit | 8, 56 | ✓ |
| 1 | 11 | ≤ 134 | 0 | unit | 12, 132 | ✓ |
| 3 | 5 | ≤ 152 | 0 | unit | 6, 30, 126, 150 | ✓ |
| 3 | 11 | ≤ 134 | 0 | unit | 12, 132 | ✓ |
| 7 | 3 | ≤ 40 | 0 | unit | 4, 12, 28, 36 | ✓ |
| 7 | 5 | ≤ 32 | 0 | unit | 6, 30 | ✓ |
| 7 | 13 | ≤ 184 | 0 | unit | 14, 182 | ✓ |

Notes on the table:
- In every case the A1 minimum is exactly 0, so the radius is sharp.
- The e = 3 terms (p³+1 = 28 and 126, p³+p² = 36 and 150) appear where predicted.
- No degree p²+1 (even e) survives.

Controls:
- **C1.** Without removing the Hermitian exponential, θ/z is not integral at radius 1/(p²−1). For example, the minimum is −5/2 at d = 1, p = 3.
- **C2.** For d = 7, only the CM value e₂* = 1 passes A1. With e₂* = 0 or 2 the minimum drops to −1/2 (p = 3), −7/4 (p = 5) and −71/12 (p = 13). The coupling is tied to the CM-normalized, Hermitian theta and to no other holomorphic normalization.
- **C3.** For split primes, θ/z is already integral at radius 1/(p−1) with no exponential (d = 1: p = 5, 13; d = 3: p = 7, 13; d = 7: p = 11, 23).

## 5. Bearing on Round 141

Round 141's pair β = p e_τ + e_{τ′} is the leading Hermitian monomial z_τ^p z_{(−p)τ}. Three of its inputs follow independently from the mechanism above:
- **Unit coefficient.** A2 gives p·g_{p+1} a unit, which is the one-curve form of "l_{1,0} is a unit".
- **Common across translates.** The exponent is a property of the curve and its formal group, not of the input.
- **Invisible to every rational rotation.** It is Hermitian, so its character cancels. This explains why the Round 140 separation could never split this pair.

The strict inclusion 𝔡 ⊊ J₁ is therefore the p-adic trace of the Hermitian factor exp(−π z z̄/(2A)) of the complex theta function.

## Limits

- The tests use θ(z)/z at the origin, not the 2-torsion-translated theta of the pinned source.
- They cover finitely many degrees and small discriminants (1, 3, 7), not the project's pinned d.
- The Dieudonné explanation of the 1/p is classical background and is not proved here.
- Nothing here bears on the analytic parts of the proof, on the exceptional-prime count, or on the fixed Round 139 pair.
