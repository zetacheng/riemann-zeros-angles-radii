# T1, step 1: the last-lift observation factors through a universal Schur–exponential matrix

*Exploratory study by Claude (Tier 1 proposal), target T1 of the [compositeLift bridge](claude-compositelift-jet-bridge.md). It consists of written arguments from pinned statements at 5b395ff. It does not change Count, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

| Result | Status |
|---|---|
| U1. Uniform normal form for standard data on any standard space, including Hom(X_j, X_{j+1}) | Assembled from pinned statements (§1) |
| Lemma E. s_k(AB) ≥ s_k(A) + v_min(B) over a valuation ring | Proved here, from Lemma S of the bridge note |
| Theorem K. Each Schur jet observation of a lift factors as (I ⊗ 𝒦)·Ũ with a **data-independent** matrix 𝒦; under (P3-out) the composite observation T satisfies s_k(T) ≥ s_k(I ⊗ 𝒦) + v_min(Y) + v_min(R). 𝒦 gives **lower bounds only**, not the actual ranks | Proved here, under hypotheses (P1)–(P3) of §3, which are not verified from the source |
| Reduction. After removing a common scalar and unit column scalings, 𝒦 depends only on the weight, the Schur polynomials, factorials and one element c′ of valuation −ε | Proved here, using homogeneity of schur κ |
| Toy case. A Hom-space Schur analogue of the Round 139 swapped pair gives a left-kernel vector of 𝒦 **modulo a specified cut** | Worked by hand; normalization caveat |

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

Conventions: matrices may be rectangular. s_k(M) = +∞ for k > rank M, and v_min(0) = +∞. The value group of ℂ_p is ℚ, so for every finite matrix with v_min(M) < ∞ there is a scalar b ∈ ℂ_p with v(b) = v_min(M).

**Lemma E.** For finite matrices A (r×s) and B (s×t), s_k(AB) ≥ s_k(A) + v_min(B) for every k.

*Proof.*
1. If A = 0 or B = 0 both sides are +∞. Otherwise choose scalars a, b ∈ ℂ_p with v(a) = v_min(A) and v(b) = v_min(B). Put A′ = a⁻¹A and B′ = b⁻¹B, both integral, and note s_k(AB) = v(a) + v(b) + s_k(A′B′) and s_k(A) = v(a) + s_k(A′).
2. Write A′ = P⁻¹·D·Q⁻¹ with P, Q unimodular over O and D the r×s diagonal matrix of entries d_i with v(d_i) = s_i(A′); here d_i = 0 for i > rank A′. Then s_k(A′B′) = s_k(D·V) with V = Q⁻¹B′ integral. Every row i ≥ k of D·V has entries of valuation ≥ s_k(A′); rows with d_i = 0 vanish.
3. D·V is integral, so Lemma S of the [bridge note](claude-compositelift-jet-bridge.md#3-lemma-r-a-uniform-row-congruence-survives) applies: all but k−1 rows lie in I_{s_k(A′)}, hence #{i : s_i(DV) < s_k(A′)} ≤ k − 1. If s_k(A′) = ∞, the same argument with arbitrarily large t gives s_k(DV) = ∞. ∎

## 3. Theorem K

Fix the last lift X_{m−1} → X_m, of weight κ with Schur polynomials P_{i′i} = (schur κ z)_{i′i}. Its kernel matrix has:
- rows indexed by (output class g, output Weyl index i′);
- columns indexed by (input class h, input Weyl index i);
- entries the Schur jet entries of the translates ω(g, h)·Ψ_x (pinned `thetaKernel`, `schurJet`).

**Hypotheses.**
- **(P1) Admissibility.** Every translate ω(g, h)·Ψ_x entering the kernel at the chosen class points is a standard datum at level one. The pinned `omega_mem_standardData` covers translations integral above p. Class points that are not integral above p, the gauge base points ω(1, x·d·y), and the twist level have to be checked or absorbed separately.
- **(P2) Scale.** The kernel's jet scale c agrees with the scale of §1 up to the period unit ξ. The pinned `thetaKernel` uses `jetSeries` at its own scale c; the identification is assumed here.
- **(P3) Class weights.** The kernel matrix is taken with the actual class weights and normalizations of `kernelProduct`. Four kinds of factor are kept separate:
  - **(P3-in) input-side** class weights and denominators on the source classes h. They act on the right, so they enter Y.
  - **(P3-mid) intermediate** chain weights of the lifts X₀ → ⋯ → X_{m−1}. They are part of M_x, so they enter Y.
  - **(P3-out) output-side** class weights Ω_x on the output rows (g, i′) of the last lift. They act on the **left** of E_x and are **not** absorbed into Y. The factorization below needs Ω_x·(I_g ⊗ 𝒦) = (I_g ⊗ 𝒦)·Ω′_x for some Ω′_x. This holds in two cases:
    - Ω_x = ω_x(g) ⊗ I is a scalar on each output class, the same for all Weyl indices i′; then Ω′_x = Ω_x on the (g, (i, ν)) rows;
    - Ω_x = Ω is independent of x; then Ω is a common left factor, absorbed into R.

    Weights that depend on both x and the output Weyl index i′, for example a factor of `diagonalWeight` type varying with x, do not satisfy this, and Theorem K then needs a different argument. **(P3-out) is a hypothesis.** It is not verified against the pinned `kernelProduct`.
  - **(P3-R) restriction and normalization** factors: the point restriction, the integral branching matrix, and the scalar ∏_τ τ(π̄)^{−n_τ} of `restrictToY`. These are collected in R, which need not be integral.

Under (P1)–(P3), expand the Schur jet entry through the pairing and the normal form:

  schurJet(F_f)_{i′i} = Σ_μ (P_{i′i})_μ · μ! · F_{f,μ},  F_{f,μ} = ϖ^{−|μ|} Σ_{ν ≤ μ} W_{f,ν}·[z^{μ−ν}]exp(c′C(ξz)).

Hence

  **schurJet(F_f)_{i′i} = Σ_ν 𝒦_{i′,(i,ν)} · W_{f,ν},**  𝒦_{i′,(i,ν)} = Σ_μ (P_{i′i})_μ · μ! · ϖ^{−|μ|} · [z^{μ−ν}]exp(c′C(ξz)).

The index ν runs over the finitely many multi-indices below the supports of the P_{i′i}. **𝒦 does not depend on f, g, h or x.** It depends only on κ, the polynomials schur κ, ϖ, ξ and c′.

**Reduction.** Every entry of schur κ is homogeneous of the same multidegree D = (|κ_τ|)_τ, for all (i′, i). Hence:
- every monomial μ in the definition has the same total degree |D|, so ϖ^{−|μ|} = ϖ^{−|D|} is one common scalar;
- [z^{μ−ν}]exp(c′C(ξz)) = ξ^{|D|−|ν|}·[z^{μ−ν}]exp(c′C(z)), so ξ contributes a unit scaling of the column ν only.

After removing the common scalar ϖ^{−|D|} and these unit column scalings, the entries of 𝒦 are polynomials in c′ with rational coefficients. This uses the fixed multidegree across all (i′, i). Without it, the ϖ- and ξ-powers would not factor out uniformly.

**Theorem K.**
1. *One lift.* For each datum x, the last-lift kernel matrix is E_x = (I_g ⊗ 𝒦)·Ũ_x. Here Ũ_x has rows (g, (i, ν)), columns (h, i₀), and entries δ_{i i₀}·W_{ω(g,h)Ψ_x, ν}. It is integral, and under H_A it has v_min ≥ u.
2. *Composite.* The composite observation map T = R·Σ_x c_x·E_x·M_x of the bridge note, with c_x = Ψ′(x), satisfies

  **T = R·(I_g ⊗ 𝒦)·Y,**  Y = Σ_x Ψ′(x)·Ũ_x·M_x   (under (P3-out); input and intermediate weights inside M_x),

  so by Lemma E and its transpose,

  **s_k(T) ≥ s_k(I_g ⊗ 𝒦) + v_min(Y) + v_min(R)** for all k.

  When R is integral, v_min(R) ≥ 0 and the term can be dropped. The point restriction and branching are integral; the normalization scalar of `restrictToY` is a p-unit for p ≠ N.

  The elementary divisors of I_g ⊗ 𝒦 are those of 𝒦, each repeated #g times.

  Here v_min(Y) ≥ min_x { v(c_x) + v_min(Ũ_x) + v_min(M_x) }.
  - Without H_A only v_min(Ũ_x) ≥ 0 is established. **Y itself need not be integral.**
  - The earlier part M_x of the chain can have **negative** valuations, from the lift losses r_j of `gaugeLe_chain`, from the input and intermediate class weights, and from denominators. For example, if M_x = p⁻¹·I and Ũ_x is integral with v_min(Ũ_x) = 0, then v_min(Y) can be −1.
  - These costs must be counted when comparing with `allowedLoss`.

*Proof.* (1) is the displayed expansion. In (2), 𝒦 is the same for every x and (P3-out) moves the output weights to the right of I_g ⊗ 𝒦, so 𝒦 factors out of the sum on the left. Then apply:
- Lemma E to (I ⊗ 𝒦)·Y;
- the transposed Lemma E, s_k(R·A) ≥ s_k(A) + v_min(R), obtained by applying Lemma E to Aᵀ·Rᵀ. ∎

**Consequences.**
- **Sufficient direction only.** A covector q with q𝒦 ≡ 0 mod I_t gives q𝒦Ũ_x ≡ 0 mod I_{t + v_min(Ũ_x)} for every x, i.e. a uniform row congruence. In layered-rank terms: #{k : s_k(T) < v_min(Y) + v_min(R) + t} ≤ #g · #{k : s_k(𝒦) < t}.
- The converse is **false** in general. The remainder matrices can supply extra divisibility themselves. Example: 𝒦 = I and Ũ_x = pI for all x give q𝒦Ũ_x ≡ 0 mod p for every q, while 𝒦 has no left kernel. So 𝒦 yields guaranteed lower bounds on the actual elementary divisors, not the actual ranks.
- A **guaranteed lower bound** on the extra-divisibility directions of the actual composite lift therefore reduces to the elementary divisors of **one explicit, data-independent matrix 𝒦**, after the reduction above.
- Valuations of 𝒦's minors have computable lower bounds, namely the minimum over the monomials c′^k·(rational) of (v(rational) − kε), as in the Round 142 review check. They are exact when that minimum is unique.

## 4. Toy case: a swapped pair as a left-kernel vector modulo a cut

Take Hom(X, X′) with n = 1 and n′ = 2, two places τ and gτ with o > 2, and the weight with Sym^p at τ and Sym¹ at gτ. The output Weyl indices are monomials z_τ^α·z_{gτ,b′} with |α| = p. The exponential reaches the full profile only through the two coupling monomials β_b = z_{τ,b}^p·z_{gτ,b}, for b = 1, 2. So only the two rows i′ = β₁, β₂ of 𝒦 have an entry in the column ν = 0. Up to the normalization n_{β_b} of the Sym basis vector, the entry is n_{β_b}·p!·ϖ^{−(p+1)}·c′. In row β_b, the only other entry is at column ν = β_b, equal to n_{β_b}·p!·ϖ^{−(p+1)}.
- For a pure power z_{τ,b}^p the multinomial factor is 1. Whether the pinned `nablaBasis` normalization n_{β_b} is a p-unit is **to be checked**.
- If n_{β₁}/n_{β₂} is a unit, the covector n_{β₂}·e_{β₁} − n_{β₁}·e_{β₂} kills the ν = 0 column exactly. Its remaining entries have valuation ε higher than the ν = 0 entries. So it is a left-kernel vector of 𝒦 **modulo the cut** at v(ν = 0 entry) + ε, not an exact left-kernel vector.

This Hom-space Schur pair is the analogue of the Round 139 swapped pair (β, 0) against (0, β). It is not the same object: Round 139 used the accepted tensor-law observation on rank-two charts with a spectator. Here the rows are Schur entries of one Hom-space jet, and the tensor law is not used. Its gain is a genuine one only when the ν = 0 column carries the minimal valuation u, which Round 141 proved in rank one through f₀; in this rank it is hypothesis H_A.

## 5. Hypotheses, limits and next steps

- **H_A** (rank transport of Round 141): the coefficients of W_f lie in A·O for standard data on Hom(X_j, X_{j+1}), and a single generator attains u. Round 141 proved this for rank one; its argument uses rank-general pinned lemmas, but the transport is not checked here. Without H_A, Theorem K still holds, but only v_min(Ũ_x) ≥ 0 (integrality of W_f) is available. v_min(Y) is then bounded only by the chain formula of §3 and can be negative.
- **Gauge base points (conditional).** The pinned gauge bound uses translates ω(1, x·d·y)Ψ with d diagonal at the places above p, and the weights `diagonalWeight`. **Expected but not derived here:** their jets are the jets of Ψ with variables rescaled, so 𝒦 ↦ D₁·𝒦·D₂ with diagonal D_i that need not be units. If so, the elementary divisors must be recomputed for that conjugate, and this is where the target lattice of T3 enters. The derivation, including whether ω(1, d) preserves the normal form, is open.
- **Which U_ν carries the minimum.** At the actual profiles (heights 1, k and k + j(t+1), with gap Δ = 2r⁸), the constant column ν = 0 meets the full profile only if the profile is a nonnegative integral combination of coupling profiles. That is a linear Diophantine condition along each g-orbit, which generically fails. Then the leading columns are remainder coefficients W_ν with ν ≠ 0. Lower bounds on s_k(T) for colength do **not** need their attainment; Theorem K gives lower bounds directly. Attainment is needed only to show that a bound is not already implied by the baseline.
- **Next (T1, step 2):** compute or bound the layered ranks of 𝒦, and of D₁𝒦D₂, for the actual weights. Direct computation is impossible at the actual sizes, so the plan is small-weight models, with and without the gauge weights. Modulo p, C is invariant under the finite unitary group of the Frobenius-Hermitian form Σ_{b,c} x_{bc}^{(p)}·y_{bc}. Three cautions:
  - this is a **conjecture-level** tool;
  - the group order is divisible by p, so in the defining characteristic its representations need not be semisimple, and invariance alone gives no integral isotypic splitting;
  - the tests are whether the invariance transfers to the Schur observation matrix at all, and whether it gives an integral invariant **filtration** rather than a direct-sum decomposition.
- (P1)–(P3), including (P3-out), are **not** verified from the pinned source here.
- The constructions concern the last lift only. The last-layer placement remains sufficient, not shown to be necessary. m = 2ϱ + 2, and a single lift is a diagnostic model.
