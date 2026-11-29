# (b) Stage 1 — Radial rigidity and angular spectral structure

*Written by Claude (Anthropic, Claude Opus 5.5), 29 November 2026, at Zeta's request, opening direction (b) after the reading of the verified proof (Part VII of v41). This is analysis and literature comparison, with no new Lean round. Labels: **[P]** proved or classical; **[D]** a reasonable deduction from [P]; **[H]** a research hypothesis.*

Zeta's hypothesis: *the angle of a zero is the genuine spectral degree of freedom, and the radius is an invariant fixed by an underlying structure.* The task is to find what fixes the radius, without assuming RH.

Notation: ρ = ½ + δ + iγ. In the picture of the paper, α = b^ρ has radius b^{½+δ} and angle γ log b.

## 1. Can the hypothesis be stated non-circularly?

**Yes, as a statement about a coupling of δ and γ, but every such statement found is equivalent to RH. The content lies in the mechanism that would prove it.**

- **[P] The spectral parameter couples radius and angle.**
  ρ(1−ρ) = ¼ − (δ + iγ)² = ¼ + γ² − δ² − 2iδγ.
  - So Im ρ(1−ρ) = −2δγ, and λ = ρ(1−ρ) is real exactly when δ = 0 or γ = 0.
  - ζ has no zeros on the real segment (0, 1), since ζ(σ) < 0 there.
  - Hence **RH ⇔ ρ(1−ρ) is real for every nontrivial zero.**
- **[D] The precise form of Zeta's hypothesis is therefore this.**
  - *The true spectral parameter is λ = ρ(1−ρ), or equivalently γ when δ = 0.*
  - *A radial deviation is possible only by leaving the real λ-axis, or by putting the zero on the real axis, that is at height γ = 0.*
  - Radius and height are then not independent: a zero can leave the circle only if its height is 0, or if λ has an imaginary part 2δγ. *(Corrected after ChatGPT's review: height 0 maps to angle 0 on the circle, but angle γ log b ≡ 0 mod 2π does not imply γ = 0; the condition is on the height, not the angle.)*
  - This is a reformulation, not a mechanism. What remains to be found is a reason why λ is real.
- **[P] The models where this works say what the reason is.**
  - **Compact hyperbolic surfaces (Selberg zeta).** Zeros satisfy s(1−s) = λ_j, where λ_j are eigenvalues of the Laplacian. Self-adjointness makes λ_j real, so every zero is on the line **or real**. The real zeros off the line come exactly from the small eigenvalues λ_j < ¼. *Radial deviation happens only at height 0, on the real axis.* This is Zeta's hypothesis realised exactly, by an operator.
  - **Curves over finite fields (Weil).** The normalised Frobenius on H¹ is an isometry for a positive form: Rosati positivity, or Castelnuovo–Hodge. Its eigenvalues have modulus q^{½}. *The radius is the norm of an isometry; the angles are its spectrum.*
  - **Locally, in Alpöge's proof (§27–30 of the paper).** At an inert prime the Frobenius π satisfies ππ̄ = p, a norm equation, so |α| = √p is forced and only the angle (here frozen at ±π/2) varies. At split primes α ∈ K with αᾱ = p, and the angle is the Hecke angle.
- **[D] Every known non-circular realisation is of two templates.**
  - **T1, isometry or positivity:** the radius is the norm of an operator, fixed by a positive form. Examples: Weil, Selberg, Hilbert–Pólya, Connes.
  - **T2, capacity:** the radius is bounded by the growth of a positive-weight prime sum, through Landau's theorem. This is Alpöge's route (Sections 24–25 of the paper); Section 30 explains why it reads only absolute values.
  - Both are non-circular as *frameworks*. Each needs a hard input: the positive form (T1), or the one-sided growth bound (T2).

## 2. Screening tests that any candidate mechanism must pass

These are rigorous, and they are the most useful outcome of Stage 1.

1. **[P] The Davenport–Heilbronn test.**
   - Let χ be a character mod 5 with χ(2) = i, and κ = (√(10−2√5) − 2)/(√5 − 1). The function f(s) = ½(1−iκ)L(s,χ) + ½(1+iκ)L(s,χ̄) satisfies the functional equation of ζ's type.
   - It is a Dirichlet series with the same zero-counting asymptotics, and it has zeros off the line.
   - **[O] Checked here numerically (mpmath, 25 digits): a zero at 0.80852 + 85.69935i, paired with 0.19148 + 85.69935i**, exactly the inward and outward pair that the functional equation predicts. f has no Euler product.
   - **Consequence: any mechanism that f also satisfies cannot prove RH.** This excludes functional-equation symmetry, reflection and inversion; Dirichlet-series structure; zero counting; and potential-theoretic or equilibrium arguments built only from these.
   - **The rigidity must use some property that the Davenport–Heilbronn function lacks.** Nonnegative coefficients are not enough either: Epstein zeta functions of positive binary quadratic forms of class number at least 2 have nonnegative coefficients and a functional equation, and Davenport and Heilbronn (1936) showed they have infinitely many zeros with real part greater than 1. Neither counterexample has an Euler product, which is therefore the known candidate; that it is the only possible arithmetic source is *not* proved. *(Wording corrected after ChatGPT's review.)*
2. **[P] The no-margin test (de Bruijn–Newman; Rodgers–Tao).**
   - The heat-deformed Ξ_t has only real zeros for t ≥ Λ, and Λ ≥ 0. So RH, Λ = 0, holds with no margin.
   - A criterion that would apply equally to the backward-deformed Ξ_{−ε} cannot prove RH. This excludes rigidity that is robust *under the heat flow*; it says nothing about stability under other deformations, for instance arithmetic ones. *(Scope corrected after ChatGPT's review.)*
   - This is why the positivity route of Section 8 of the paper "locates the zeros, but with no margin".
3. **[P] The finite-modification test.**
   - Moving finitely many zeros multiplies ξ by a rational function of order zero. Growth, counting and capacity in the potential-theoretic sense do not change.
   - Only the Euler product notices.
   - So logarithmic capacity, equilibrium measures and Vandermonde energies of the zero set alone, as properties shared by all entire functions with the same growth, counting and symmetry, **cannot** exclude individual off-line zeros. Finite-scale estimates derived from arithmetic, for instance from the explicit formula, are not covered by this test, because they use the Euler product. *(Clarified after ChatGPT's review.)* They give density and proportion results, such as zero-density estimates and positive proportions on the line (Levinson, Conrey), never exclusion. Bombieri–Hejhal show, under GRH and a weak pair-correlation hypothesis, that linear combinations of L-functions still have almost all zeros on the line, while such combinations can have zeros off it.
4. **[P] The dependence test (round 82).**
   - A functional that depends on a zero only through δ, such as E_Y(δ), restates the radius and carries no capacity.
   - A capacity must be computed from an object that does not know δ: in Alpöge's proof, the size s_∞ of theta jets, which does not see the primes.

## 3. Mechanisms in the literature and their status

| Mechanism | What fixes the radius | Status for ζ | Tests passed |
|---|---|---|---|
| Functional equation, inversion symmetry | nothing; only pairs δ ↔ −δ | **excluded** as a sole mechanism | fails 1 |
| Log-concavity, finite Laguerre or Pólya conditions | real-rootedness of the transform | **excluded** at any finite order (rounds 85, 87) | fails 2 |
| Potential theory, capacity of the zero set, Vandermonde energy | equilibrium | **excluded** for exclusion; useful for density | fails 1, 3 |
| Lee–Yang circle theorem; stability preservers (Borcherds–Brändén) | ferromagnetic positivity forces zeros onto a circle | open; RH would need ξ as a limit of such partition functions, and Newman's programme meets the no-margin obstruction | must pass 1–2 |
| Self-adjoint operator (Hilbert–Pólya; Selberg model) | λ = ρ(1−ρ) real | open for ζ; exact in the Selberg model | T1 |
| Weil positivity, trace formula (Weil, Connes) | positivity of a quadratic form | open; equivalent to RH; Zeta judged it a crowded route | T1, uses the Euler product |
| One-sided capacity of positive-weight prime sums (Landau, Alpöge) | growth bound O(x^{½+ε}) | **proved** (Alpöge, verified) | T2, uses the Euler product |

## 4. What was already in our papers

- **[P] Section 2.2 (the Frobenius picture) and Part IV ("one circle per prime").** The local version of the hypothesis is literally true. Each prime's Frobenius eigenvalues lie on a circle of radius √p fixed by a norm equation, with the angle free. The missing link at the time was **how** local radial rigidity propagates to the zeros. In Alpöge's proof it propagates through divisibility: the inert primes, where the angle is frozen, supply the gain.
- **[P] Section 4 (angle versus radius).** The angles equidistribute and lose the arithmetic, and the radius survives. This matches Section 30: the proof reads only absolute values.
- **[P] Section 10 (Stepanov) and Section 19 (the human path).** Linear multiplicity is exactly the second requirement of Section 30.
- **[P] Section 21 (the ledger) and the round 91 index formula.** The cost is a *comparison of two lattices* (v = γ − α), not divisibility alone. This is the T2 form of the product formula: two certificates whose product is 1.
- **[P] The withdrawn Q-framework.** Its real–imaginary exchange has the shape of the inert Frobenius (Section 30). Seen through the λ-formulation of §1, it was an attempt at T1 with one global operator, which is the circular step.

## 5. Which candidates to exclude, and which to study

**Exclude** (rigorous reasons in §2):
- symmetry alone;
- finite positivity or concavity;
- energies or capacities of the zero set alone;
- any functional of δ alone;
- the quaternion, octonion and E8 transports (rounds 83–87).

**Worth study [H]:**

1. **[H, most concrete] Local-to-global radial rigidity.** Local rigidity, a norm equation at each prime, is proved and arithmetic. The question is whether there is a mechanism, other than Alpöge's divisibility, that turns *"every local Frobenius has fixed radius"* into a *capacity* for the global prime sum.
   - Any such mechanism must use a property absent from the counterexamples of test 1, the Euler product being the known one, and it cannot be robust under the heat flow (test 2).
   - This is where the zero-circle picture can contribute something specific: the proof uses only primes whose local angle is frozen. Are angle-frozen primes intrinsically what makes a capacity possible?
2. **[H] The λ-formulation as a target for T1-type structures that use the Euler product.**
   - The Selberg model shows the exact shape: radial deviation is allowed only at height 0.
   - For ζ this would need an operator, which is the Hilbert–Pólya problem. Zeta has set this route aside, and we recommend keeping it as a *model* for what "radius is structural" means, not as the route.
3. **[H] Stage 2 capacity.** The only proved capacity, Alpöge's, has the form "a size that does not see the primes, compared with sharp divisibility". Stage 2 should ask whether a simpler object than CM theta jets supplies all three ingredients of Section 30 and passes test 1. A candidate fails at once if it would also apply to the Davenport–Heilbronn function.

**Recommendation for Stage 2.** Formulate the capacity question as follows. *Find a quantity built from the Euler product, of size independent of the zeros, whose one-sided growth bound follows from local radial rigidity (the norm equations at the primes) and fails for the Davenport–Heilbronn function.* Test each candidate against §2 before any formal work.

## 6. Review of ChatGPT's revised Stage 2 (29 November 2026)

**Accepted corrections.**
- The height–angle distinction.
- The scope of the no-margin test (heat flow only).
- The finite-scale clarification of test 3.
- The Euler product as the known, not proved unique, distinguishing property. Epstein zeta functions show that positivity of coefficients is not such a property.

**Kept.** The exclusion in rounds 83–87 concerns the direct transports studied there. That is how §5 states it.

**On the normalised characters n^{−δ−iγ}.**
- **[P]** The observation that δ acts on all primes at once, as one scaling p^{−δ}, is correct. It is exactly what Landau's theorem exploits: a single δ moves a single pole of the weighted prime sum. So it is already the mechanism of detection (Section 24 of the paper), on the analytic side.
- **[P]** "The character n^{−ρ+½} is unitary" is literally |n^{−δ}| = 1, that is δ = 0. It is a renaming, weaker as structure than the λ-formulation of §1. The Euler product does not converge at ρ, so this character is not the value of any Euler factor.
- **[P]** The natural home of B2.1–B2.3 is Tate's thesis and Connes' adelic programme.
  - The critical line is the unitary axis of the Mellin–Plancherel transform on the idele class group.
  - The Euler product and functional equation together give Weil's explicit formula.
  - "Only unitary characters occur among the zeros" is then equivalent to Weil positivity.
  - So B2.1–B2.3 lead back to the T1 template, which Zeta judged crowded. We should go there knowing this, not rediscover it.
- **[P]** Whether the Euler product and functional equation suffice is open, not refuted. GRH for the Selberg class is the conjecture that they do, together with a Ramanujan-type bound. No counterexample with an Euler product is known.

**B2.4 is where this project is best placed. [D] A first answer from Part VII.**
- In Alpöge's proof, local radial rigidity (ππ̄ = p at inert primes) is transferred to the global statement through a **single global algebraic object**: Gram determinants of theta lifts.
- Its finite valuations are controlled prime by prime: Theorem A by local Frobenius divisibility, Theorem C by sharpness.
- Its archimedean size is controlled independently: the jet size and the Hecke L-values.
- The product formula Π_v |x|_v = 1 ties all places together, which is the two reciprocal height certificates of Section 29.
- ζ itself offers no algebraic number whose valuations encode the zeros. **The missing condition supplied by the divisibility is a global algebraic object on which local rigidity becomes a set of valuation bounds, so that the product formula can compare them with an archimedean size.**
- B2.5 then asks for the simplest object of this kind that passes test 1. That is the same question as the Stage 2 recommendation of §5, now with its role identified.

## Sources

- Borcherds and Brändén, *The Lee–Yang and Pólya–Schur programs* I, arXiv:0809.3087 ([ar5iv](https://ar5iv.arxiv.org/html/0809.3087)); II, arXiv:0809.0401.
- Davenport–Heilbronn-type functions: [arXiv:1602.06328](https://arxiv.org/pdf/1602.06328). The zero above was recomputed here.
- Rodgers–Tao, *The de Bruijn–Newman constant is non-negative* (Forum Math. Pi, 2020), as cited in the paper.
- Weil (1948), Selberg (1956), Bombieri–Hejhal (1995), Levinson (1974), Conrey (1989): classical; cited as in the paper where already present.
