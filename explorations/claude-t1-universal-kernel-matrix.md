# T1, step 1: the last-lift observation factors through a universal Schur–exponential matrix

*Exploratory study by Claude (Tier 1 proposal), target T1 of the [compositeLift bridge](claude-compositelift-jet-bridge.md). It consists of written arguments from pinned statements at 5b395ff. It does not change Count, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

| Result | Status |
|---|---|
| U1. Uniform normal form for standard data on any standard space, including Hom(X_j, X_{j+1}) | Assembled from pinned statements (§1) |
| Lemma E. s_k(AB) ≥ s_k(A) + v_min(B) over a valuation ring | Proved here, from Lemma S of the bridge note |
| Theorem K. Each Schur jet observation of a lift factors as (I ⊗ 𝒦)·Ũ with a **data-independent** matrix 𝒦; the composite observation T satisfies s_k(T) ≥ s_k(I ⊗ 𝒦) + v_min | Proved here, under the stated hypotheses (§3) |
| Reduction. 𝒦 depends only on the weight, the Schur polynomials, factorials, ϖ, and one element c′ of valuation −ε | Proved here |
| Toy case. The Round 139 swapped pair is the simplest instance of a left-kernel vector of 𝒦 | Worked by hand |

## 1. A uniform normal form on every standard space

Two pinned statements combine:
- [`exists_jetSeries_map_eq_thetaProd_pow_mul`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/StandardDataProducts.lean#L468-L486) holds for **any** standard space V, of any rank and in particular for V = Hom(X_j, X_{j+1}) with coordinates Φ × n′ × n. For standard data f of level δ, the jet of f is thetaProd(u†z)^N · H, with H integral in the curve parameters. The resolution (u, m) may depend on f.
- In [`exists_hasNormalForm`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L449-L486) the pair (ϖ, l) is chosen **before** the universal quantifier over the rank n, the resolution (J, u, m) and H. The coupling sum couplingSum S partner l = Σ l_{ej}Γ_e^{p^j} depends only on the partner map, not on u.

Hence there are fixed ϖ, with v(ϖ) = 1/(p²−1), and fixed l such that, for every standard space and every standard datum f at level one:

  F_f(ϖz) = W_f(z)·exp(Q(z)),  W_f integral,  Q = (ϖ^{p+1}/p)·Σ_{e odd, j} l_{ej}Γ_e^{p^j}.

On Hom(X_j, X_{j+1}), Γ_e = Σ_{(τ,b,c)} z_{τ,b,c}^{p^e}·z_{g^eτ,b,c}. The coupling pairs a variable with its partner place **at the same matrix coordinate (b, c)**.

After the period rescaling of the jet scale (pinned `jetSeries_mul_eq_rescale`, `norm_iota_periodFactor_eq_one`), the inert choice l_{ej} = λ gives l′_{ej} = ξ^{(p^e+1)p^j}λ. Since Γ_e^{p^j} is homogeneous of degree (p^e+1)p^j, this means

  **Q(z) = c′ · C(ξz),**  C = Σ_{e odd, j≥0} Γ_e^{p^j},  c′ = λϖ^{p+1}/p,  v(c′) = −ε,

with ε = 1 − 1/(p−1). This is an exact identity of the chosen characteristic-zero normal form, not only a congruence.

Under the Round 141 Fourier argument transported to this rank (hypothesis **H_A** below), the coefficients of W_f lie in A·O, where A is the constant projection ideal.

## 2. A product inequality for elementary divisors

For a finite matrix M over ℂ_p, write s₁(M) ≤ s₂(M) ≤ ⋯ for the valuations of its elementary divisors over O = 𝒪_{ℂ_p}, extended by scaling to non-integral matrices. Let v_min(M) be the minimal entry valuation.

**Lemma E.** For finite matrices A, B, s_k(AB) ≥ s_k(A) + v_min(B) for every k.

*Proof.*
1. Scale B by p^{−v_min(B)} so that B is integral, and write A = P⁻¹·D·Q⁻¹ with P, Q unimodular and D = diag(d_i), v(d_i) = s_i(A).
2. Then s_k(AB) = s_k(D·V) with V = Q⁻¹B integral. Every row i ≥ k of D·V has entries of valuation ≥ s_k(A).
3. Lemma S of the [bridge note](claude-compositelift-jet-bridge.md#3-lemma-r-a-uniform-row-congruence-survives) (all but k−1 rows lie in I_{s_k(A)}) gives #{i : s_i(DV) < s_k(A)} ≤ k − 1. ∎

## 3. Theorem K

Fix the last lift X_{m−1} → X_m, of weight κ with Schur polynomials P_{i′i} = (schur κ z)_{i′i}. Its kernel matrix has:
- rows indexed by (output class g, output Weyl index i′);
- columns indexed by (input class h, input Weyl index i);
- entries the Schur jet entries of the translates ω(g, h)·Ψ_x (pinned `thetaKernel`, `schurJet`).

Each translate is a standard datum (pinned `omega_mem_standardData`). Expand the Schur jet entry through the pairing and the normal form:

  schurJet(F_f)_{i′i} = Σ_μ (P_{i′i})_μ · μ! · F_{f,μ},  F_{f,μ} = ϖ^{−|μ|} Σ_{ν ≤ μ} W_{f,ν}·[z^{μ−ν}]exp(c′C(ξz)).

Hence

  **schurJet(F_f)_{i′i} = Σ_ν 𝒦_{i′,(i,ν)} · W_{f,ν},**  𝒦_{i′,(i,ν)} = Σ_μ (P_{i′i})_μ · μ! · ϖ^{−|μ|} · [z^{μ−ν}]exp(c′C(ξz)).

The index ν runs over the finitely many multi-indices below the supports of the P_{i′i}. **𝒦 does not depend on f, g, h or x.** It depends only on κ, the polynomials schur κ, ϖ, ξ and c′.

**Theorem K.**
1. *One lift.* For each datum x, the last-lift kernel matrix is E_x = (I_g ⊗ 𝒦)·Ũ_x. Here Ũ_x has rows (g, (i, ν)), columns (h, i₀), and entries δ_{i i₀}·W_{ω(g,h)Ψ_x, ν}. It is integral, and under H_A it has v_min ≥ u.
2. *Composite.* The composite observation map T = R·Σ_x Ψ′(x)·E_x·M_x of the bridge note satisfies

  **T = R·(I_g ⊗ 𝒦)·Y,**  Y = Σ_x Ψ′(x)·Ũ_x·M_x,

  so by Lemma E,

  **s_k(T) ≥ s_k(I_g ⊗ 𝒦) + v_min(Y)** for all k.

  The elementary divisors of I_g ⊗ 𝒦 are those of 𝒦, each repeated #g times.

*Proof.* (1) is the displayed expansion. In (2), 𝒦 is the same for every x, so it factors out of the sum on the left. Then apply Lemma E to R·(I ⊗ 𝒦) and Y, together with s_k(R·A) ≥ s_k(A) for integral R (Lemma E applied to the transpose). ∎

**Consequences.**
- Every uniform row congruence on the last lift is a left-kernel vector of 𝒦 modulo a valuation cut, and conversely. In layered-rank terms: #{k : s_k(T) < v_min(Y) + t} ≤ #g · #{k : s_k(𝒦) < t}.
- The question "how many independent extra-divisibility directions does the actual composite lift have?" therefore reduces to the elementary divisors of **one explicit, data-independent matrix 𝒦**. Its entries are polynomials in c′ with rational coefficients, once the unit ξ is absorbed. Absorbing ξ is legitimate: each P_{i′i} is homogeneous of fixed degree at each place, so the substitution z ↦ ξz changes each row and column of 𝒦 by a unit.
- Valuations of 𝒦's minors have computable lower bounds, namely the minimum over the monomials c′^k·(rational) of (v(rational) − kε), as in the Round 142 review check. They are exact when that minimum is unique.

## 4. Toy case: the swapped pair as a left-kernel vector

Take Hom(X, X′) with n = 1 and n′ = 2, two places τ and gτ with o > 2, and the weight with Sym^p at τ and Sym¹ at gτ. The output Weyl indices are monomials z_τ^α·z_{gτ,b′} with |α| = p. The exponential reaches the full profile only through the two coupling monomials β_b = z_{τ,b}^p·z_{gτ,b}, for b = 1, 2. So only the two rows i′ = β₁, β₂ of 𝒦 have an entry in the column ν = 0, both equal to p!·ϖ^{−(p+1)}·c′, up to the multinomial normalization of Sym. Every other entry of these rows is at a column ν ≠ 0, with coefficient ϖ^{−(p+1)}·p!·(unit). Hence:

  row(β₁) − row(β₂) has no ν = 0 entry, so it is ε deeper relative to the ν = 0 column.

This is the Round 139 swapped pair (β, 0) against (0, β), seen in Hom-space coordinates and without the tensor law. Its gain is a genuine one exactly when the ν = 0 column carries the minimal valuation u, which Round 141 proved through the attaining generator f₀.

## 5. Hypotheses, limits and next steps

- **H_A** (rank transport of Round 141): the coefficients of W_f lie in A·O for standard data on Hom(X_j, X_{j+1}), and a single generator attains u. Round 141 proved this for rank one; its argument uses rank-general pinned lemmas, but the transport is not checked here. Without H_A, Theorem K still holds with v_min(Y) ≥ 0 (integrality of W_f).
- **Gauge base points.** The pinned gauge bound uses translates ω(1, x·d·y)Ψ with d diagonal at the places above p, and the weights `diagonalWeight`. Their jets are the jets of Ψ with variables rescaled. This multiplies the rows and columns of 𝒦 by monomial weights, i.e. 𝒦 ↦ D₁·𝒦·D₂ with diagonal D_i that need not be units. The elementary divisors must be recomputed for that conjugate. This is the precise point where the target lattice of T3 enters.
- **Which U_ν carries the minimum.** At the actual profiles (heights 1, k and k + j(t+1), with gap Δ = 2r⁸), the constant column ν = 0 meets the full profile only if the profile is a nonnegative integral combination of coupling profiles. That is a linear Diophantine condition along each g-orbit, which generically fails. Then the leading columns are remainder coefficients W_ν with ν ≠ 0. Lower bounds on s_k(T) for colength do **not** need their attainment; Theorem K gives lower bounds directly. Attainment is needed only to show that a bound is not already implied by the baseline.
- **Next (T1, step 2):** compute or bound the layered ranks of 𝒦, and of D₁𝒦D₂, for the actual weights. A possible tool: modulo p, C is invariant under the finite unitary group of the Frobenius-Hermitian form Σ_{b,c} x_{bc}^{(p)}·y_{bc}. That suggests organizing 𝒦 by U_n(F_{p²})-isotypic components, to be checked. Direct computation is impossible at the actual sizes. Small-weight models can test the predicted ranks.
- The constructions concern the last lift only. The last-layer placement remains sufficient, not shown to be necessary. m = 2ϱ + 2, and a single lift is a diagnostic model.
