# Prime Gearbox Algebra: literature map and precise problem definitions

*Independent mathematical side line, started by Claude at the author's and ChatGPT's request. It is not assumed to serve the RH programme. If a general algebraic law comes out of it, it can be applied back to the collision, cross-tooth independence and determinant-gap questions afterwards. This first note is a map and a set of problem definitions only: no new theorem, no computation. No change to Count, M3, Level IV, v50 or the RH status.*

**Labels used throughout:**
- **[K]** known theorem in the literature, with a reference;
- **[V]** verified in this repository, with the PR or round that verified it;
- **[H]** research hypothesis, not established;
- **[N?]** would be a possible new contribution if the corresponding [H] were proved and found to be absent from the literature.

Nothing labelled [H] or [N?] is claimed.

## 1. The objects in this repository [V]

These are the structures that the side line is about, as they occur in the RH work. All are already reviewed and merged.

- **The gearbox normal form** (Round 142, PR #55):
  - F_f(ϖz) = U_f·exp(Q), with Q = c′·C(ξz) and C = Σ_{e odd} Σ_{j≥0} Γ_e^{p^j}.
  - The teeth are Γ_e(z) = Σ_t z_t^{p^e}·z_{g^e t}, where g rotates the places.
  - v(c′) = −ε with ε = 1 − 1/(p−1), and v(ϖ) = 1/(p²−1).
  - The coefficients l′_{ej} = ξ^{(p^e+1)p^j}λ are uniform: they do not decay with j.
- **The leading term at a p-th power** (Round 143, PR #57). In exp(c′(C₀w + C₁w^p)), the coefficient of w^p is c′^p/p! + c′·(unit). The first term leads by (p−1)ε + 1 > 0, and this produces the scales v(H_r) = 1 + rε.
- **Cross-tooth accumulation** (Round 143). The mixed monomials w_i + w_j of different teeth carry the second-order term c′². The filtered gap lies between N(1+3ε) + 2Mε and 4N + 2M.
- **Arithmetic interference** (Prime Chain, PR #59).
  - The valuations of the edges alone do not determine the elementary divisors: the smallest tested counterexample is R142 at p = 3.
  - Fixed-seed evidence says coefficients are needed modulo p (Hom models) or modulo p² (R142).
  - Modulo p, the skeleton is I − φ², where φ combines Frobenius with the rotation.
- **Composites** (PRs #61, #62). In the two computed models, relative interference in one layer appears as a uniform absolute level in the two-layer composite. In those models the linear exponential terms suffice for this.

## 2. Literature map

### 2.1 Base-p digits and carries ("prime carries") [K]

- **Legendre's formula:** v_p(n!) = (n − s_p(n))/(p − 1), where s_p is the base-p digit sum.
- **Kummer's theorem:** v_p of a binomial coefficient is the number of carries when the two parts are added in base p. The multinomial version is v_p(n!/(k₁!⋯k_r!)) = (Σ s_p(k_i) − s_p(n))/(p − 1).

*Relevance.* Every coefficient of exp(c′C) is a sum of terms c′^N·(multinomial)/(factorials). So the valuation of each **single term** is a digit-sum expression. Whether terms **tie** and **cancel** is the interference question (§4, P2).

### 2.2 Artin–Hasse, Dieudonné–Dwork and Dwork's splitting function [K]

- **Artin–Hasse exponential.** It is E_p(X) = exp(Σ_{i≥0} X^{p^i}/p^i). It has coefficients in ℤ_p, so it converges on a larger disc than exp ([math/0511168](https://arxiv.org/pdf/math/0511168v1.pdf); Robert, *A Course in p-adic Analysis*, VII.2.2).
- **Dieudonné–Dwork criterion.** A series f ∈ 1 + xℚ_p[[x]] has p-integral coefficients exactly when f(x^p)/f(x)^p ≡ 1 mod p ([Wikipedia, Artin–Hasse exponential](https://www.wikipedia.org/wiki/Dwork%27s_lemma); Robert VII.2.3).
- **Exponential form of the criterion.** For G(X) = Σ c_j X^j ∈ Xℚ_p[[X]], exp(G) is integral exactly when j·c_j ∈ ℤ_p for j a power of p and j·c_j ∈ pℤ_p otherwise ([math/0511168](https://arxiv.org/pdf/math/0511168)). Far-reaching generalisations: Robert VII.3.3 and Hazewinkel, *Formal Groups and Applications* (1978), §§2.2, 10.2.
- **Truncated versions.** Krattenthaler and Müller prove lower bounds for the valuations of the coefficients of exp(S) under weaker hypotheses than Dwork's lemma ([arXiv:1412.7014](https://arxiv.org/pdf/1412.7014)). *This is the closest known tool to our situation, where exp(c′C) is not integral.*
- **Dwork's splitting function.** θ(X) = exp(π(X − X^p)), with π^{p−1} = −p, converges for v_p(x) > −(p−1)/p² ([arXiv:1206.1387](https://arxiv.org/pdf/1206.1387)). Equivalently, its radius is p^{(p−1)/p²} > 1 ([arXiv:2509.26295](https://arxiv.org/pdf/2509.26295)).
- **Principal parts of splitting-function coefficients.** These are known explicitly, with products of factorials of base-p digits, close to Stickelberger's congruence ([arXiv:1206.1387, Lemma 1.2](https://arxiv.org/pdf/1206.1387)).
- **Artin–Hasse-type series and roots of unity.** K. Conrad's expository note ([AH and roots of unity](https://kconrad.math.uconn.edu/blurbs/gradnumthy/AHrootofunity.pdf)) covers the truncated series AH_n and their convergence discs.

### 2.3 Witt vectors [K]

- **Ghost components and the "miracle".** The ghost components are w_n = X₀^{p^n} + pX₁^{p^{n−1}} + ⋯ + p^nX_n. The addition and multiplication polynomials are determined by the ghost equations, and they have integer coefficients (Hazewinkel, [Witt vectors, Part 1](https://arxiv.org/pdf/0804.3888), §5; Rabinoff, [The Theory of Witt Vectors](https://www.arxiv.org/pdf/1409.7445)).
- *Relevance.* The Witt addition polynomials are the universal "carry" rule for sums of p-power terms.
- **Artin–Hasse exponential relative to a Witt vector.** For λ ∈ W(𝒪_L), E(λ, X) is integral because E is integral ([arXiv:1107.1120](https://arxiv.org/pdf/1107.1120), Def. 5.4).

### 2.4 Formal groups [K]

- **Hazewinkel's functional equation lemma.** A logarithm that satisfies f(X) = g(X) + (s/p)·σ_*f(X^q), or a multi-term variant, yields an integral formal group. The lemma also controls the integrality of related series. Two logarithms with "the same" functional equation give isomorphic groups ([Hazewinkel 1977](https://ir.cwi.nl/pub/9959/9959D.pdf); [Hazewinkel 1979](https://ir.cwi.nl/pub/10382/10382D.pdf); [arXiv:1201.4023](https://arxiv.org/pdf/1201.4023), Thm 1.5).
- **Lubin–Tate and Honda.** These are the standard constructions of one-dimensional formal groups over local rings; Hazewinkel's approach recovers Lubin–Tate.

### 2.5 Frobenius-semilinear algebra [K]

- Dieudonné modules, isocrystals and the Dieudonné–Manin classification by slopes are the standard language for linear algebra twisted by Frobenius.
- Dwork theory and Adolphson–Sperber relate Newton polygons of L-functions of exponential sums to Hodge polygons.
- These enter only through hypothesis H3 below.

## 3. Dictionary between our objects and the classical ones

| Ours | Classical | Status |
|---|---|---|
| exp(c′·Σ_j Y^{p^j}) for one tooth Y = Γ_e | exp(Σ_j b_j Y^{p^j}/p^j) with b_j = p^j·c′: an Artin–Hasse exponential "relative to" the ghost vector (c′, pc′, p²c′, …) | formal identity, immediate from the definitions **[V]** (definitional) |
| v(c′) = −ε < 0 | The classical integrality theorems assume an integral Witt vector. Here λ₀ = c′ is **not** integral, so E is not integral, and only the truncated (Krattenthaler–Müller) or rescaled (Dwork) versions apply. | **[K]** for the tools; their application here is open |
| the leading term c′^p/p! at w^p, with lead (p−1)ε + 1 | the j = 0 versus j = 1 competition in the exponential Dieudonné–Dwork condition | **[V]** in our case (Round 143); classical in shape |
| valuations of the single terms of a coefficient | Legendre and Kummer: digit sums | **[K]** |
| ties and cancellations between terms (#59 interference) | carries beyond the first digit; Witt addition polynomials | **[H]**, see H1 |
| mod p skeleton I − φ² | σ-linear operator; slopes | **[H]**, see H3 |

## 4. Precise problems

**P1. Exact profile of a single tooth.**
- *Setting:* f_a(Y) = exp(a·Σ_{j≥0} Y^{p^j}), with a in a finite extension of ℚ_p and v(a) = −ε (more generally, any v(a)).
- *Question:* determine v_p of the coefficient of Y^n **exactly**, as a function of n and v(a). Determine also its leading part modulo the next valuation step.
- *Known input:*
  - Dieudonné–Dwork gives integrality only after rescaling Y;
  - Krattenthaler–Müller give lower bounds;
  - Dwork-splitting principal parts give the analogous exact leading terms for exp(π(X − X^p)), whose exponent has coefficients (π, −π, 0, …) rather than (a, a, a, …).
- *Status:* open here. Likely provable with known methods, so not expected to be new by itself.
- *Use:* a closed formula would replace case-by-case computations such as the E_p leading-term check of Round 143.

**P2. Teeth, collisions and carries.**
- *Setting:* C = Σ_t z_t^{p^e}·z_{gt} (or the full Σ_{e,j}), and the coefficient of z^μ in exp(a·C).
- That coefficient is a sum over **decompositions** of μ into tooth monomials. Each term is a^N times multinomial factors, and its valuation is given by digit sums (§2.1).
- *Questions:*
  - (a) when is the term of least valuation unique, so that the coefficient's valuation is exact;
  - (b) when several terms tie, how large is the cancellation?
- **H1 [H]:** ties happen exactly at specific carry patterns of the base-p digits of μ along the rotation orbit. The depth of cancellation modulo p^r is governed by the Witt addition polynomials S_r of the ghost vector of a.
- This would explain the mod-p versus mod-p² precision found in #59.
- *Status:* hypothesis. **[N?]** if proved and not already in the literature on Dwork exponential sums.

**P3. A functional-equation characterisation.**
- *Question:* does log F (or the generating series of the gearbox jets) satisfy a Hazewinkel-type functional equation f(X) − Σ_i (s_i/p)·σ_*^i f(X^{q^i}) ∈ integral, with σ given by the rotation g?
- **H2 [H]:** yes, with s_i determined by l′_{ej}. If so, the functional equation lemma would give integrality and isomorphism statements for free.
- *Status:* hypothesis.

**P4. Frobenius rotation and slopes.**
- *Question:* are the valuation thresholds that appear (1 + rε, and the bounds (1+3ε) and 2ε of the gap) slopes of a σ-semilinear operator built from the I − φ² skeleton?
- **H3 [H]:** speculative. Lowest priority. Kept so that the broad direction stays recorded.

## 5. What would and would not be new

- **Not new:**
  - integrality of Artin–Hasse-type series;
  - the Dieudonné–Dwork criterion and its truncations;
  - Kummer/Legendre;
  - Witt vector carries;
  - the functional equation lemma.

  Results in §1 that reduce to these should be **cited**, not re-proved.
- **Possibly new [N?]:** P2 (H1), an exact interference criterion for multivariable Frobenius-rotated exponentials with uniform, non-decaying coefficients and negative-valuation scale. Possibly also P3 (H2), if the rotation enters the functional equation in a way that is not covered by the standard multi-dimensional lemma.
- **Before claiming novelty:** both need a targeted literature check, in particular of
  - Krattenthaler–Müller and its citations;
  - the Adolphson–Sperber and Dwork literature on exponential sums and Newton polygons;
  - Hazewinkel's multi-dimensional functional equation lemma.

## 6. Proposed first steps (separate PRs)

1. **P1, computational.** Exact ℚ(ϖ) computation of f_a's coefficients for p = 3, 5, 7, up to moderate degree, with fixed seeds where randomness is used.
   - First check the code against the known cases: Artin–Hasse integrality, and the Dwork splitting function's convergence and principal parts.
   - Then tabulate v(a) = −ε.
   - Then attempt a closed formula, with a proof or a reduction to a cited result.
2. **P2, small cases.** One rotation orbit, o = 2 or 3. List all decompositions for small μ. Compare the minimal-valuation ties with the base-p carry patterns of μ. Keep every case, including failures of H1.
3. Only after P1 and P2: test whether the resulting criterion reproduces the #59 interference examples.

## References

- A. M. Robert, *A Course in p-adic Analysis*, GTM 198, ch. VII.
- M. Hazewinkel, *Formal Groups and Applications* (1978); [Witt vectors, Part 1](https://arxiv.org/pdf/0804.3888); [Constructing formal groups I](https://ir.cwi.nl/pub/9959/9959D.pdf); [The functional equation lemma](https://ir.cwi.nl/pub/10382/10382D.pdf).
- J. Dieudonné, [On the Artin–Hasse exponential series](https://www.ams.org/journals/proc/1957-008-02/S0002-9939-1957-0087034-9), Proc. AMS 8 (1957).
- C. Krattenthaler, T. W. Müller, [Truncated versions of Dwork's lemma](https://arxiv.org/pdf/1412.7014).
- J. Rabinoff, [The Theory of Witt Vectors](https://www.arxiv.org/pdf/1409.7445).
- [Congruences for L-functions of additive exponential sums](https://arxiv.org/pdf/1206.1387).
- K. Conrad, [Artin–Hasse-type series and roots of unity](https://kconrad.math.uconn.edu/blurbs/gradnumthy/AHrootofunity.pdf).
- [Exponential functions in prime characteristic](https://arxiv.org/pdf/math/0511168).
- [Exponential power series, Galois module structure and differential modules](https://arxiv.org/pdf/1107.1120).
- [Formal group exponentials and Galois modules in Lubin–Tate extensions](https://arxiv.org/pdf/1201.4023).
