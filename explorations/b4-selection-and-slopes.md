# (b) Selection, slopes and the shape of multiplicity — preliminary analysis and a brief for Round 93

*Written by Claude (Anthropic, Claude Opus 5.5), 29 November 2026, at the request of Zeta and ChatGPT. This follows v42, Part VIII. Labels: **[P]** proved or classical; **[D]** a reasonable deduction, to be checked; **[H]** a hypothesis. Nothing here is a new theorem.*

The question is whether Stepanov's choice of an auxiliary polynomial and Alpöge's choice of short integral vectors are instances of one principle, and whether "arithmetic multiplicity" can be measured as a selective gain of slope rather than a gain of dimension.

## 1. The dictionary

**[P] Hermitian (adelic) lattices and their slopes.**
- A Hermitian lattice Ē over the integers of a number field F consists of a projective module E with Hermitian norms at the infinite places. Gaudron's adelic version allows norms at the finite places as well.
- Its Arakelov degree is deg Ē = −log covol(Ē), normalised by [F:ℚ]. Its slope is μ̂(Ē) = deg Ē / rk E, and μ̂_max is the largest slope of a nonzero sublattice.
- The Harder–Narasimhan filtration is the canonical flag of saturated sublattices along which the slopes decrease.

**[P] Four tools.**
1. **Minkowski and Siegel.** Short vectors exist with log length ≲ −μ̂ up to O(log rank). Siegel's lemma in the form of Bombieri–Vaaler states that the kernel of a linear map has slope bounded below by the degrees of source and target.
2. **The slope inequality (Bost).** Let φ: Ē → F̄ be injective on a subspace, with a filtration E = E₀ ⊃ E₁ ⊃ ⋯ such that φ maps E_j into pieces F̄_j. Then
   deg Ē ≤ Σ_j rk(E_j/E_{j+1}) · ( μ̂_max(F̄_j) + h(φ_j) ),
   where h(φ_j) = Σ_v log‖φ_j‖_v is the height of φ_j, summed over all places.
   **A map that is divisible at ℓ has negative ℓ-adic height.** Bost reformulated auxiliary-polynomial proofs in transcendence in this way.
3. **Slopes and tensor products.** The ordinary slope is additive: μ̂(Ē ⊗ F̄) = μ̂(Ē) + μ̂(F̄). For the maximal slope, Chen proved μ̂_max(Ē₁ ⊗ ⋯ ⊗ Ē_n) ≤ Σ_i ( μ̂_max(Ē_i) + log rk E_i ). Additivity of μ̂_max is a conjecture of Bost, equivalent to the semistability of tensor products of semistable lattices.
4. **The product formula.** For a nonzero algebraic number, Σ_v log|x|_v = 0. Applied to the determinant line, it gives deg = deg of ∧^top. A rank-n selection becomes a rank-one statement.

## 2. Alpöge's main inequality as a two-sided degree comparison [D]

Let T̄ be the lattice of target forms, with integral structure at the finite places and the Hermitian norms normSqAt at every automorphism σ of ℂ. This is an adelic Hermitian lattice over a number field large enough for the forms.

| Proof step | Slope statement |
|---|---|
| Theorems A and B | the selected vectors span a sublattice W of rank n ≥ (1 − 4/b²)d_T with deg W̄ ≥ −½ n(𝒜 − m·rem + S) − (index terms), by Hadamard on the short vectors |
| Theorem B, in particular | W is nearly saturated of nearly full rank, so an upper bound for such sublattices applies |
| Theorem C | every nearly full sublattice has deg ≤ −½ d_T(𝒜 − 3S) + (completion terms): the integral lattice has large covolume |
| `star_inequality` | combining the two: m·rem ≤ (errors) |

- **Where divisibility enters.** The normalisation by c_B = Π l^{−g_l} raises deg W̄ by Σ g_l log l per vector. Equivalently, the lift has ℓ-adic height −g_ℓ log ℓ.
- **Where size enters.** The archimedean norms are bounded by the jet sizes.
- **The index δ** is the finite-place part of the degree.

**[D] Status.** This translation is expected to be exact up to normalisations. The points to check are the families over all σ ∈ Aut(ℂ), the twists, and the completion cost.

## 3. Stepanov–Bombieri in the same language [D]

For a curve C over F_q, Bombieri's form of Stepanov's method can be read in the same terms.
- **Global object:** one function f on C.
- **Product formula:** deg div f = 0, so the zeros counted with multiplicity equal the poles.
- **Size:** the pole order, chosen independently of the rational points.
- **Divisibility:** vanishing of order at least m at every rational point, forced by building f from x^q through Frobenius.
- **Selection:** a dimension count in Riemann–Roch spaces. This is Siegel's lemma over a finite field, where coefficients have no height.
- **Lower side:** the **nonvanishing** of f, from the linear independence of the Frobenius-twisted monomials. This is the zero lemma.
- **Balance:** m·N ≤ (pole order), optimised at m ≈ √q.

**[D] The correspondence with Alpöge.**

| | Stepanov over F_q | Alpöge over ℚ |
|---|---|---|
| object | one function f (rank 1) | Gram determinant of the selected forms (rank n, made rank 1 by ∧^top) |
| selection | Riemann–Roch dimension count | short integral vectors (Theorem A) spanning almost all (Theorem B) |
| forced divisibility | order m at rational points, via Frobenius | order from the formal group at inert primes, via partners, repeated over m lifts |
| size | pole order | jet sizes, period |
| lower side | f ≠ 0 (zero lemma), then deg div f = 0 is exact | Z(ξ) ≠ 0 for regular twists, **plus** a nontrivial lower bound for the covolume (Theorem C) |

The table shows one structural difference.
- Over a function field, the product formula for a nonzero f is exact, so nonvanishing suffices.
- Over ℚ, a nonzero algebraic number only has height ≥ 0. Nonvanishing gives covolume + index ≥ 0, which is the trivial bound.
- **Theorem C is "the zero lemma plus an independent degree"**: the twists supply, at every prime, a second integral structure, and the L-values supply the degree.
- **[H]** This is why the number-field case needs an analogue of the Rallis formula and the function-field case does not.

## 4. Round 92 in slope language [P/D]

- **[P]** The passive-power obstruction is the additivity of slopes. For a full tensor power, μ̂(Ē^{⊗m}) = m·μ̂(Ē). For full symmetric and exterior powers the slope is m·μ̂(Ē) up to the multinomial normalisation terms.
- **[P]** Even *selectively*, inside a tensor power, no sublattice beats m·μ̂_max(Ē) by more than m·log rk E (Chen).
- **[D, corrected after Round 93]** Therefore no selection inside a functorial power can exceed m·μ̂_max(Ē) by more than O(m log rank). *The first version said "a multiplicity gain larger than O(m log rank)" without saying relative to what. Relative to the mean slope m·μ̂(Ē) the gain can be as large as m(μ̂_max − μ̂). Round 93 gives the counterexample ℤ² with norms p^{−A}, p^{A}: mean 0, while e₁^{⊗m} has slope mA log p. Equal mean and maximal slopes also do not fix the best near-full-rank degree. The bound is absolute, not relative to the mean.*
- This strengthens round 92's conclusion from full powers to all sublattices of tensor powers.

## 5. The principle this suggests [H]

**Selective gain lives in the height of a map, not in the slope of a bundle.**
- In the slope inequality the only place where divisibility can enter is the finite part of h(φ_j): a map divisible by ℓ^{g} on the j-th piece contributes −g·log ℓ per dimension.
- Multiplicity is a filtration E = E₀ ⊃ E₁ ⊃ ⋯ ⊃ E_m along which the forced divisibility grows linearly in j, while the archimedean height grows more slowly.
  - In Stepanov's method, j is the order of vanishing.
  - In Alpöge's proof, j indexes the m lifts, and the long-row divisibility repeats at each.
- Functorial powers have no such map. Their slopes are additive, which is round 92 and §4.

**The hypothesis to test.** Arithmetic multiplicity is a filtration of a selected lattice by maps whose finite heights decrease linearly along the filtration, compared, through the product formula on the determinant, with an independently known degree. The gain per step is the forced valuation; the cost per step is the archimedean height; and the lower side is the independent degree.

## 6. Brief for Round 93 (falsifiable propositions)

Each proposition is stated so that it can fail. Lean work should be limited to the finite-dimensional lemmas; the global translations are written arguments checked against the pinned source.

- **P1 — Slope translation of `star_inequality`.** Define T̄ as an adelic Hermitian lattice from the pinned definitions (the integral structure, normSqAt at every σ, and the index). Prove three things:
  - (a) Theorems A and B give deg W̄ ≥ −½n(𝒜 − m·rem + S) − (index);
  - (b) Theorem C gives deg ≤ −½d_T(𝒜 − 3S) + (completion) for every nearly full saturated sublattice;
  - (c) (a) and (b) reproduce `star_inequality` with the same constants.

  *Falsified if* some term (the Aut(ℂ)-indexed norms, the twisted family, or the completion) is not an Arakelov degree of one lattice. In that case, record exactly which.
- **P2 — Stepanov–Bombieri as a two-sided degree comparison.** For a curve over F_q, write the argument with the five ingredients of Part VIII and the table of §3. Decide whether the lower side is *only* nonvanishing.

  *Falsified if* the function-field proof also needs an independent degree evaluation beyond f ≠ 0. That would weaken the explanation of §3 for why the number-field case needs Theorem C.
- **P3 — No functorial selective gain.** Prove that, for the lattices of the pinned construction, any sublattice of a tensor, symmetric or exterior power has slope at most m·μ̂_max + O(m log rank). Then the multiplicity term of the proof cannot come from any such sublattice.

  *Falsified if* a sublattice of a functorial power of the actual target lattice is found with slope gain of the order of the proof's m·rem term.
- **P4 — Where the gain sits.** In the bookkeeping of P1, show that the whole multiplicity gain m·rem is accounted for by the finite heights of the composite lift along the chain filtration, namely the c_B exponents repeated over the m lifts, and none by slope excess of the source.

  *Falsified if* part of the gain is a slope excess of a selected sublattice that is not explained by heights of maps.

**Expected value.** If P1–P4 hold, the selection mechanism of the proof and Stepanov's method are one principle in Arakelov language, "the filtered slope inequality with linearly decreasing finite heights". The specific number-field difficulty is then isolated as the independent degree that Theorem C supplies. That would turn the search for a simpler framework into a precise question: *find another source of an independent degree for a lattice carrying forced divisibility*.

## Sources

- H. Chen, *Maximal slope of tensor product of Hermitian vector bundles*, [arXiv:0706.0690](https://arxiv.org/pdf/0706.0690) (Theorem 1.1, quoted above).
- É. Gaudron, *Pentes des fibrés vectoriels adéliques sur un corps global*, [arXiv:math/0605408](https://arxiv.org/pdf/math/0605408).
- J.-B. Bost, *Périodes et isogénies des variétés abéliennes sur les corps de nombres*, Séminaire Bourbaki 795 (1995); Bost's ICM 2006 address ([PDF](https://webusers.imj-prg.fr/%7Emarco.maculan/java/2016/files/ICM06Bost.pdf)); Bost–Chen, *Concerning the semistability of tensor products in Arakelov geometry*, [arXiv:1203.0216](https://arxiv.org/pdf/1203.0216).
- E. Bombieri and J. Vaaler, *On Siegel's lemma*, Invent. Math. 73 (1983); E. Bombieri, *Counting points on curves over finite fields* (Séminaire Bourbaki 430, 1974), cited in the paper.
