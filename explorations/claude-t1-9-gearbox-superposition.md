# T1.9: Gearbox superposition and compressed Schur divisibility (first part)

*Exploratory study by Claude (Tier 1 proposal), opened at the author's and ChatGPT's request. It follows the [P2/P3 interface](claude-t1-8-p2-p3-interface.md) (#65, open), §5.5 of which found the actual admissible weights infeasible for exact matrices. No change to Count, M3, Level IV, v50 or the RH status. No unproved Count, M3 or RH conclusion is made.*

Script: [`scripts/claude_t1_9_functorial_spectra.py`](../scripts/claude_t1_9_functorial_spectra.py) (exact, fixed seed 20261208, about 2 min; every check asserted). Output: [`claude-t1-9-gearbox-superposition-output.txt`](claude-t1-9-gearbox-superposition-output.txt).

**Labels:**
- **[K]** known (classical tensor/Schur theory);
- **[P]** proved here, elementary, and likely folklore, so not claimed as new;
- **[PGA]** structure coming from the Prime Gearbox side line;
- **[H]** hypothesis.

**Short answer.**
- **Exact superposition laws hold for functorial matrices.** Let F be any polynomial functor with a GL(𝒪)-stable integral form: tensor powers, Λ^k, Sym^k, Schur modules S_λ. If A has elementary-divisor valuations s, then the valuations of F(A) are exactly the weights ⟨χ, s⟩. In other words,

  G_{F(A)}(X) = char_F(X^{s_1}, …, X^{s_r}) **[P]**.

  The pieces are: G_{A⊗B} = G_A·G_B, G_{Λ^kA} = e_k(X^s), G_{Sym^kA} = h_k(X^s) and G_{S_λA} = s_λ(X^s). All are verified exactly on random matrices.
- **Compression works on the Schur side.** The count, sum, minimum and maximum of the spectrum of S_λ(A) have closed forms in λ and s **[P]**. They can be evaluated at actual admissible shapes, for example r = 2 with 501 columns of height 12, without expanding any matrix.
- **However, the existing functor formula does not apply directly to the universal kernel matrix 𝒦.** Its entries are jet pairings with z^ν·exp(c_ϖΞ), where the Frobenius coupling Ξ is nonlinear. So 𝒦 is not presented as F(A) for one matrix A. Whether 𝒦 admits some other functorial description is **open**: it is not claimed to be impossible. What can be proved about the gearbox corrections is in §3:
  - superposition over coordinates is exact for the j = 0 part;
  - the j ≥ 1 cross terms carry exact Kummer valuations ≥ 1.
- **Spectra do not determine composites** (§4). The alignment of lattices at a junction has to be kept.
- **Items 5–6 of ChatGPT's plan are therefore only partly done.** The compression is verified on functorial matrices. For 𝒦, at the toy or actual weights, it needs a treatment of the coupling. §5 records a hypothesis for that, via the finite unitary group. No comparison with `predictedDivisibility` is made.

## 1. Spectra of functorial matrices

**Setting.** 𝒪 is the valuation ring of ℂ_p (residue field infinite), with v(p) = 1.
- V_n is a polynomial representation of GL_n, functorial in n, in the sense of a polynomial functor F. Its integral form is a lattice L_n ⊂ V_n with F(U)L_n = L_n for U ∈ GL_n(𝒪), and F(M)L_n ⊆ L_{n′} for M ∈ M_{n′×n}(𝒪).
- Examples:
  - ⊗^k, with the standard tensor basis;
  - Λ^k, with basis e_I;
  - Sym^k, with the monomial lattice (or the divided-power lattice: both are GL(𝒪)-stable and have weight bases);
  - Schur/Weyl modules, with any GL(𝒪)-stable form. The pinned Weyl modules are of this kind: `weylRep` of an integral element and of its inverse are both integral, as used in #63 F5.

**Compatibility of integral forms under embedding and projection (C-int).** This hypothesis is needed for rectangular A, and it is now stated explicitly after ChatGPT's review.
- For n ≤ N, let ι: 𝒪^n → 𝒪^N be the inclusion of the first n coordinates and π: 𝒪^N → 𝒪^n the projection, so π∘ι = id.
- (C-int) requires F(ι)·L_n = L_N ∩ V_N^{[n]}, where V_N^{[n]} is the sum of the weight spaces whose weights are supported on the first n coordinates. Then F(π)∘F(ι) = id, and F(π) maps L_N onto L_n.
- Under (C-int), F(ι) identifies the χ-part of L_n with the χ-part of L_N, for every χ supported on [n]. A rectangular A ∈ M_{n′×n} can then be treated as the square matrix ι_{n′}·A·π_n of size N = max(n, n′), with F(ι_{n′}A π_n) = F(ι_{n′})F(A)F(π_n). The spectra agree up to zero divisors.
- (C-int) holds for:
  - ⊗^k, Λ^k and Sym^k (monomial or divided-power lattice), where the standard bases restrict to standard bases;
  - the Schur/Weyl modules with standard (bitableau) ℤ-forms, by restriction to the Levi factor.
- For the **pinned** Weyl modules I have **not checked** (C-int) in Lean. The statement would be that `WeylIndex n κ` fillings by elements of n ⊂ n′ span the corresponding sublattice for n′. For the pinned case this is a hypothesis.

**Theorem [P]** (for square A; for rectangular A under (C-int)). Let A ∈ M_{n′×n}(𝒪) have rank r and elementary-divisor valuations s_1, …, s_r. Then the elementary-divisor valuations of F(A) on L are the numbers ⟨χ, s⟩, one for each weight χ of V_n (with multiplicity), that is supported on the first r coordinates. Equivalently,

  G_{F(A)}(X) := Σ_i X^{s_i(F(A))} = char_{V}(X^{s_1}, …, X^{s_r}, 0, …, 0).

*Proof.*
1. Write A = U·D·V with U ∈ GL_{n′}(𝒪), V ∈ GL_n(𝒪) and D diagonal (Smith form). Functoriality gives F(A) = F(U)·F(D)·F(V), and F(U), F(V) are automorphisms of the lattices. So F(A) has the elementary divisors of F(D).
2. The residue field is infinite, so T(𝒪) has enough units to separate characters. Hence a T(𝒪)-stable lattice is the direct sum of its intersections with the weight spaces: the projectors are 𝒪-combinations of elements of T(𝒪), by a Vandermonde argument with units whose differences are units.
3. D acts on the χ-weight part by the scalar Π_i d_i^{χ_i}, of valuation ⟨χ, s⟩. It acts by 0 if χ uses an index i > r. ∎

**Corollaries.**
- Tensor products: G_{A⊗B} = G_A·G_B, and G_{A^{⊗m}} = G_A^m.
- Exterior powers: G_{Λ^kA} = e_k(X^{s_1}, …). The sum of all valuations is C(n−1, k−1)·Σs, which is the classical Sylvester–Franke theorem **[K]**.
- Symmetric powers: G_{Sym^kA} = h_k(X^{s_1}, …).
- Schur modules: G_{S_λA} = s_λ(X^{s_1}, …), the Schur polynomial.

**Compressed invariants of S_λ(A), with A of full rank n [P]:**
- count = dim S_λ, given by the Weyl dimension formula;
- **sum = (|λ|·dim S_λ / n)·Σ_i s_i**. By symmetry of s_λ each variable has the same total degree. For square A this is the classical det S_λ(g) = det(g)^{|λ| dim/n} **[K]**;
- **min = Σ_i λ_i·s_{(i)}**, with s sorted increasingly; this is attained by the tableau whose row i is filled with the index of the i-th smallest s;
- **max = Σ_i λ_i·s_{(n+1−i)}**, with s sorted decreasingly.

**Verification** (in the script; exact, p = 3):
- tensor products, Λ^1–Λ^3, Sym^2–Sym^4 and Sym^a(Λ²A) = S_{(a,a)} (a = 1, 2) on random 3×3 and 2×2 matrices with prescribed spectra;
- a rank-deficient case;
- the compressed invariants on four shapes.

All agree exactly.

## 2. Compression at actual admissible shapes (Schur side only)

The actual weights (#65 §5.5) are given by **column types and multiplicities**: a columns of height 1, then Δ − (t+1) columns at each gap height. In terms of rows, λ_i = Σ_{h ≥ i} c_h, with at most n_j rows. Two consequences:
- The compressed invariants of §1 are polynomials in the multiplicities. They can be evaluated without enumerating tableaux.
- *Demo:* for r = 2 (k = 1, t = 10, Δ = 512) at stage j = 2 (rank 23), the shape is a + 501 in the first row and 501 in the next 11 rows. dim S_λ is about 10^225 for a = 1, and the Weyl formula computes it instantly.

**What this does not give.** These invariants describe S_λ(A) for a matrix A. §3 explains why the actual 𝒦 is not of that form, so this demo is a statement about capacity, **not** a divisibility result for actual lifts.

## 3. Gearbox corrections: why the existing functor formula does not apply directly to 𝒦

Pairing a Schur polynomial P_{i′i}(z) with a pure exponential exp(⟨Y, z⟩), through the Fischer/jet pairing, gives S_κ(Y)_{i′i}. That case would be functorial. But #55's 𝒦 pairs with z^ν·exp(c_ϖ·Ξ), where Ξ = Σ l′_{ej}·Γ_e^{p^j} and Γ_e = Σ_x z_{τ,x}^{p^e}·z_{τ′,x}. This differs from the functorial case in three ways.

1. **Frobenius coupling (nonlinearity).** Γ_e is not linear in z, so exp(c_ϖΞ) is not presented as a superposition of linear exponentials. The formula of §1 therefore does not apply to 𝒦 **as presented**. This does not exclude a different functorial description.
2. **Superposition over coordinates (j = 0) [P][PGA].** Γ_e = Σ_x γ_{e,x}, with γ_{e,x} = z_{τ,x}^{p^e}·z_{τ′,x}, is a sum over coordinates x, and the terms commute. Hence

   exp(c_ϖ·Σ_e l′_{e0}·Γ_e) = Π_x Π_e exp(c_ϖ·l′_{e0}·γ_{e,x}),

   exactly: a tensor-type factorization over the "teeth" x. (The Schur pairing still mixes coordinates.)
3. **Carries at j ≥ 1 [P][PGA].** (Σ_x γ_x)^{p^j} = Σ_x γ_x^{p^j} + R_j, where every coefficient of R_j is a non-pure multinomial C(p^j; k). By Legendre/Kummer it has valuation exactly (Σ_x s_p(k_x) − 1)/(p − 1) ≥ 1, which is the number of carries (checked in the script for j = 1, 2 and three terms). So the j ≥ 1 terms are superpositions over teeth up to cross terms divisible by p, with exactly known valuations. This is the precise form of "carry/collision corrections" to superposition.
4. **Collisions across places.** Different (e, j, x) can produce the same monomial at fixed multidegree, for example cross-tooth monomials (Round 143). Their coefficients add. This is where valuation ties and cancellations of the coefficient type (PGA P2, levels L2/L3) can occur, and they are not controlled by the laws above.

## 4. Junction alignment

The spectrum of a product is **not** determined by the spectra of its factors [P]. Take A = diag(1, p) and B₁ = diag(p, 1), B₂ = diag(1, p). All three have spectrum {0, 1}, but AB₁ = pI has spectrum {1, 1}, while AB₂ = diag(1, p²) has {0, 2}. This is checked in the script.

So any compressed treatment of composites must carry the lattice alignment at the junction, and not only the spectra. Examples of that alignment are the image lattice Λ with its core/hull brackets, and the exact shift v_min(B⁻¹DB) of #62/#63.

## 5. Status of ChatGPT's six items, and a hypothesis

| Item | Status |
|---|---|
| 1. Λ, Sym and integral Schur generating functions | **done for functorial matrices**: exact [P], verified; classical determinant formulas [K] |
| 2. compression by column type and multiplicity | done for the Schur side: closed-form count, sum, min, max at actual shapes; not for 𝒦 |
| 3. coupling, carry, collision corrections | partly: exact j = 0 superposition over teeth, exact Kummer valuations of the j ≥ 1 cross terms; collisions open |
| 4. junction alignment | spectra provably insufficient; alignment data from #62/#63 must be kept |
| 5. verification on #56–#62, then r = 2 | verified on random functorial matrices. The #56–#62 matrices 𝒦 are not functorial (§3), so the laws are not expected to reproduce their spectra, and no "successful" test on them is claimed. The r = 2 run is a capacity demo only |
| 6. comparison with `predictedDivisibility` | **not done**: there is no functorial A for 𝒦, so there is nothing to compare yet in the same normalization |

**[H] Compression through the finite unitary group.** Modulo π_p the pinned source shows that the p^e-th power at τ is complex conjugation at the partner (`norm_pow_sub_conj_partner_le`). So Γ_e ≡ a Hermitian form at each coordinate, and the j = 0 coupling is invariant, mod π_p, under the finite unitary groups of X_j and X_{j+1} acting on the Hom space.
- *Hypothesis:* 𝒦 mod π_p is equivariant for U(n_j) × U(n_{j+1}) over the residue field.
- **Caution (ChatGPT's review).** We are in the defining characteristic: p divides |U(n, q)|. So Maschke's theorem fails, and equivariance would **not** by itself give an isotypic decomposition over 𝒪 or over the residue field.
- **Priority: prime-to-p subgroups.** A finite subgroup H whose order is a p-adic unit, such as the diagonal unitary torus of order (q+1)^n, does act semisimply over 𝒪. Equivariance under H would split 𝒦 into character blocks with exactly computable elementary divisors.
- *Status:* not tested. A first test is the toy layers, restricted to such a torus.

## 6. Next steps (separate PRs)

1. Test [H] on the toy layers, for a prime-to-p torus first: check the equivariance, then the character-block decomposition.
2. Bound the collision terms of §3.4 in the toy models, keeping levels L2/L3 apart, and compare with the #59 interference examples.
3. Only after 1–2: look for a compressed bound for actual weights, and compare it with `predictedDivisibility` in the same normalization.
