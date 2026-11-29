# Where the divisibility comes from: a reading of Theorems A, B and C

*Written by Claude (Anthropic, Claude Opus 5.5), 29 November 2026, at Zeta's request, after the review of rounds 77–82. This is a reading guide, not a new result. The source is the readable edition `leanprover-community/riemann-hypothesis` at `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`; file paths below are relative to its `src/`. Labels: **(L)** stated in the Lean source; **(O)** checked or computed here; **(I)** our interpretation.*

The three questions (from ChatGPT's note of 29 November) are:

1. **A.** How is the divisibility generated, and why does the distribution of the primes decide how large a factor can be removed?
2. **B.** Why do short vectors carrying so much divisibility still point in enough independent directions?
3. **C.** Why does the global arithmetic limit how short independent integral vectors can be?

## 0. The answer in five sentences

1. Derivatives of the theta function of a CM elliptic curve are divisible, at every prime p that does not split in K = ℚ(√−d), by p to a power fixed by Legendre's count of p in a factorial. At such a prime the curve is supersingular, and its formal group removes exactly the even powers of p, so what remains is weighted by 1 − χ_K(pᵉ). **(L, mechanism; I, phrasing)**
2. Summed over primes, these exponents form a prime sum. The weights placed on the infinite places of the field turn it into exactly the detection weight of the proof: n ≡ 1 (mod q₀), times (1 − (n/d)), times the ramp (x/n − 1). **(L)**
3. Dividing by the guaranteed divisibility leaves a vector that is still integral and shorter by the prime sum. Its length is "size minus expected divisibility minus the excess of primes". Size and expected divisibility are two evaluations of Chebyshev's identity log a! = Σ Λ(n)⌊a/n⌋, so only the excess survives. **(L for the bound; I for the Chebyshev reading)**
4. Dividing a whole map by one scalar does not change its rank. So divisibility costs nothing in Theorem B, which is a separate equidistribution statement about translates of Poincaré series. **(L)**
5. Theorem C computes, independently through Hecke L-values and the product formula, that the lattice of integral target forms is as coarse as the main amount says. If there were more primes than expected, Theorem A's vectors would be shorter than that lattice allows. **(L)**

## 1. The single picture: Hadamard against the covolume

**Toy example.** Let L = 12ℤ × 12ℤ, so every vector of L is divisible by 12. Two independent vectors y₁, y₂ in L satisfy

  ‖y₁‖·‖y₂‖ ≥ |det(y₁, y₂)| ≥ covol(L) = 144

(Hadamard's inequality, then integrality). So they cannot both be shorter than 12.

Now suppose someone shows, with arguments of a different kind, that L contains two independent vectors of length 11. Then something in the argument is false.

The proof of RH has exactly this shape (`Reduction/MainInequality.lean`):

| Toy | Proof |
|---|---|
| ambient space ℚ² | target forms, dimension d_T |
| L (integral vectors) | target forms that are integral at every prime (index δ measures how far a family is from this) |
| covol(L) = 144 | **Theorem C**: covolume plus index ≥ d_T(𝒜 − 3S) |
| two short vectors | **Theorems A and B**: n ≥ (1 − 4/b²)d_T independent integral vectors with ‖Θ₁y‖² ≤ exp(𝒜 − m·rem + S) |
| contradiction | if rem > 0 is too large, A and B produce vectors too short for C |

Everything else explains why the two sides contain the same number 𝒜, and why A's side carries the extra −m·rem.

## 2. Theorem A: how divisibility is generated

### 2.1 Factorials already count primes

Legendre's formula, v_p(j!) = Σ_{e≥1} ⌊j/pᵉ⌋, summed with weight log p over all primes, gives **Chebyshev's identity**

  log j! = Σ_{n≤j} Λ(n)·⌊j/n⌋.

**(O)** For j = 50, both sides equal 148.4777…

If a power series F(z) = Σ c_j zʲ has integral coefficients, its j-th derivative at 0 is j!·c_j, so it is divisible by j!. *Derivatives of integral series therefore carry divisibility by every prime, in amounts that add up to a prime sum.* This is the seed of the whole mechanism.

The source uses "jets" (`jet`, `schurJet`): P(∂)F(0) for a polynomial P. For a monomial X^α this is α! times a coefficient (Guide, glossary).

### 2.2 The CM theta function at a supersingular prime keeps only the odd powers

Take the theta function θ of a lattice in ℂ stable under the integers of K = ℚ(√−d), with d ≡ 7 (mod 8). This is a CM elliptic curve.

Its Taylor coefficients are **not** p-integral as they stand. `Derivatives/FormalGroup/Exponent.lean` proves the following at a prime p that does not split in K. **(L)** For some ϖ of valuation ρ_p,

  θ(ϖz) = (integral series) × exp(c_ϖ Ξ₁), with c_ϖ = ϖ^{p+1}/p,

and Ξ₁ is integral and, modulo π_p, involves only couplings (z^{pᵉ}·z)^{pʲ} with e odd (all e if p = d). The steps are averaging over roots of unity, the Frobenius congruence, and solving degree by degree.

So the coefficient of degree j has valuation ≥ −jρ_p after rescaling, and the derivative gains v_p(j!) − jρ_p. For p inert, q_p = p² and ρ_p = 1/(p² − 1), so

  γ_p = 1/(p − 1) − 1/(p² − 1) = p/(p² − 1) = 1/p + 1/p³ + 1/p⁵ + ⋯ **(O, arithmetic)**

Compare Legendre's density 1/p + 1/p² + 1/p³ + ⋯: **the supersingular formal group removes exactly the even powers.** Since χ_K(pᵉ) = (−1)ᵉ for inert p, the surviving weight is (1 − χ_K(pᵉ))/2:

- 1 for odd e and 0 for even e when p is inert;
- 1/2 for every e when p = d is ramified, where π_p = √−d, ρ_p = 1/(2(d − 1)) and γ_p = ½Σ d^{−e};
- 0 for split p, where the curve is ordinary and there is no gain.

This is why the prime sums of the proof are weighted by Λ_K(n) = Λ(n)(1 − χ_K(n)). *The character χ_K records which primes are supersingular for the CM curve.* **(L for the weights; I for the formal-group reading, which matches `Sharpness/BoundAttained.lean`: "slope p/(p² − 1), attained in infinitely many degrees")**

**(O)** For p = 3 and j = 100: v₃(100!) = 48, the ϖ-scaling costs 100/8 = 12.5, and 48 − 12.5 = 35.5. The odd-power floors give ⌊100/3⌋ + ⌊100/27⌋ = 36, and the smooth value 100·3/8 is 37.5.

### 2.3 Partners, weights, and the origin of the detection weight

The proof uses not one curve but the field E = K(ζ), with ζ of order q₁ and f infinite places. It differentiates at every infinite place τ to an order (weight) κ(τ).

The exponential factor couples the place τ with a **partner** −pᵉτ, through Γ_e = Σ z_{τ,c}^{pᵉ} z_{−pᵉτ,c}. The partner shares part of the gain: the source makes these couplings divisible by a change of directions (`Derivatives/Divisibility/NullFrames.lean`), and the cost is the "deduction". **(L)** The net exponent at p is the source's local prime sum (`Derivatives/Divisibility/Count.lean`, `UpperBound/Size/ShortColumns`):

  s_fin(y, τ) = Σ_{n ≤ a} Λ(n)(1 − χ_K(n))·( y/n − κ(−nτ) )₊.

**(I)** Our reading of the sign in −n: p inert means Frobenius acts on K as complex conjugation for odd e.

Now the weights (`Reduction/Data/AdmissibleData.lean`, `PrimeSums.lean`) **(L)**:

- a-places (≡ 1 mod q₀) carry one long row of order a = xb;
- b-places (a sparse set ≡ −1 mod q₀) have weight b = a/x;
- all other places have weight a/x₁.

Take the long row y = a at an a-place τ:

- If n ≡ 1 (mod q₀), the partner −nτ is ≡ −1, and for #Φ_b of the a-places it is a b-place. The term is then (a/n − b)₊ = b·(x/n − 1)₊: **the ramp of the detection sum, cut off at n = x.**
- Otherwise the partner has weight a/x₁ (or a, giving zero), and the term is a·(1/n − 1/x₁)₊, a ramp at the much larger x₁.
- χ_K(n) is the Legendre symbol (n/d).

Summing over a-places, `totalRemainder_eq` gives

  rem = a·[ #Φ_b·(R_{q₀}(x) − R_{q₀}(x₁)) + #Φ_a·R₁(x₁) ]. **(L)**

So the weighted smoothed sum Σ 1_{n≡1 (q₀)}(1 − (n/d))Λ(n)(x/n − 1), the detection weight of Section 24 of the paper, is **literally the number of degrees of a derivative of order a that the partner places leave divisible.** The residue class, the quadratic character and the ramp are not chosen for analytic convenience. Each comes from the arithmetic of the field and the choice of weights. **(I, but every piece is in the source)**

### 2.4 Dividing it out, and why only the excess survives

`Reduction/ShortAndEnough.lean` **(L)** sets g_l = ⌊gain_l − allowedLoss_l⌋ and c_B = Π l^{−g_l}, over the non-split primes l < x₁ and the level N. It multiplies the map by c_B ("trades divisibility for archimedean size").

The image stays integral, and its squared length drops by 2Σ g_l log l. Archimedean size is bounded from the jets: a derivative of order j costs s_∞(j) = log j! + j·log(M/Ω) (`jetSize`). Here Ω = exp(γ − Re L′/L(1, χ_K))·2π/rd_E comes from a Chowla–Selberg formula (`Lib/CM/ChowlaSelberg`).

A source vector is differentiated in two kinds of direction:

- **About k idle directions per lift** (glossary: "idle direction"), each charged s_∞(κ) − s_fin(κ). Over m lifts this is the main amount 𝒜 = m·k·Σ_τ(s_∞(κ_τ) − s_fin(κ_τ, τ)) ≥ x⁴fa.
- **The long row of order a at the a-places**, charged its size minus its actual divisibility s_fin(a, τ).

The proof subtracts the expected value s_main = a(log a − log κ̄ + c₁), where c₁ is the constant of the mean of −L′/L. What is left is the deviation, giving A(a): ‖Θ₁y‖² ≤ exp(𝒜 − m·rem + S).

**(I)** The long row's size is computed from log a! and from log Ω, which contains L′/L(1, χ_K). Its expected divisibility is the main term of Σ Λ(n)(1 − χ_K(n))(a/n − κ)₊. Both are evaluations of the χ_K-twisted Chebyshev identity of 2.1, one archimedean and one p-adic, so the main terms match and only the excess of primes over expectation remains. *More primes than expected means more divisibility, hence shorter vectors.* That is the sign of −m·rem.

We have checked the definitions and the statement of A(a). We have not traced the line-by-line cancellation of the long row's main term inside `UpperBound/Size`.

### 2.5 Multiplicity

The composite lift is a chain of m theta lifts X₀ → X₁ → ⋯ → X_m. Each lift adds rank t + 1 and differentiates in its own directions. Divisibility therefore accumulates m times, and the remainder appears multiplied by m. This is the Stepanov-type multiplicity, linear in m, of step 4 of Section 19 of the paper.

The m lifts exist because theta correspondences between unitary groups of growing rank compose. **(L for the chain; I for the Stepanov comparison)**

### 2.6 Not traced here

- Exceptional inert primes, where the partner of an a-place is again an a-place: `UpperBound/Divisibility/HeckeEdges.lean`, `MarkOperator.lean` (a Hecke operator recovers the loss).
- The level N and its allowed loss 2mfb, which is the square-root cost of round 72.
- The seesaw identity that rewrites the Poincaré image as the composite lift (`UpperBound/Seesaw`).

## 3. Theorem B: why divisibility does not cost independence

**The key point (L).** The divisibility is a property of the *map*, uniform over all source forms, not of chosen vectors. The normalization c_B is one nonzero rational scalar for the whole Poincaré map, and multiplying a linear map by a nonzero scalar does not change its rank. `SpanningTheorem.lean` says so explicitly ("the preimage dimension is unchanged by … nonzero normalization factors").

Shortness is equally uniform. A(a) is a statement about the span: the source is spanned by integral forms that are short under *every* translate (`span_short_integralRamified_eq_top`). The short vectors come from translates of an integral vacuum along a tight frame (`Derivatives/Vacuum/ShortVectors.lean`).

So there is no tension between "very divisible" and "independent". **Theorem B only has to show that a few translates of one map fill the target.** That is a representation-theoretic statement and has nothing to do with primes.

**How the translates fill (L)** (`Spanning/SecondMoment/FewTranslates.lean`). A finite group acts unitarily on the target, pr₀ projects to the good part, and B is the scaled Poincaré map. The proof uses two facts:

1. **Near-isometry from below:** pr₀B does not shrink vectors much on average.
2. **Small second moment:** Σ_g ‖B*ρ(g)B‖²_HS is nearly as small as Cauchy–Schwarz allows, so the translates of the image overlap as little as possible (Welch's bound).

Then, for any subspace W already reached, some translate has a small preimage of W, so it adds new directions. A greedy choice (Wolsey) reaches dimension (1 − 4/b²)d_T with #t·dim(source) ≤ 5d_T·log(1 + 2b²) translates.

**Toy.** In ℂ⁴ take B = e₁, the span of one vector, and let the group cyclically permute coordinates. Each translate's image is orthogonal to the others, so the overlap is zero and four translates fill ℂ⁴. The Poincaré series behave like this approximately, and the second moment measures how approximately.

**Why near-full rank matters (L, `Determinant/Twist/LongForms.lean`).** In Theorem C each missing direction must be completed by an auxiliary form of squared length up to exp(2x₁²b²). Its cost 2x₁²b² + b is much larger than the main amount per direction. Only because the missing fraction is ≤ 4/b² is the total completion cost ≤ b per dimension, which is negligible.

## 4. Theorem C: why integral vectors cannot all be short

**The statement (L).** For a family spanning almost all of the target, covolume + 2·index ≥ d_T(𝒜 − 3S) (`integral_forms_long`). In the toy, this says covol(L) is large. The integral lattice is never written down; the proof bounds its covolume indirectly.

**How (L)** (`Reduction/Lattices/TwistedLattice.lean`, `covolume_add_index_nonneg`):

1. Complete the family to a basis with auxiliary forms.
2. For each prime place ι = (ℓ, ℂ ≅ ℚ̄_ℓ), choose a **twist** ξ_ι, an anticyclotomic character of conductor prime to ℓ. The twisted lift Θ_{ξ_ι} has the same integral structure at ℓ, but a different Gram determinant Z(ξ_ι).
3. The ratio Z(1)/Z(ξ_ι) has bounded height, and the product formula, applied to the whole family of ratios, gives covolume + 2δ + (completion) + height(Z(1)/Z(ξ)) ≥ 0.
4. The long chain ratio factors into single-lift ratios (`Determinant/Chain/NormOfChain`). For each lift, Z_j(1)/Z_j(ξ^j) has height at most d·k·(log b·budget − directionAmount) (`OneLift/LiftVolumeHeight.lean`, `heightLe_liftDeterminant_ratio`).

The main amount enters with a minus sign, so step 3 becomes covolume + 2δ ≥ d_T·𝒜 − errors.

**Where 𝒜 comes from in C (L).** The single-lift ratio equals a ratio of comparison determinants times the d-th power of a ratio of Hecke L-values. These are critical values of CM Hecke characters, realised as squared norms of rank-one theta lifts from U(1) (`OneLift/HeckeValues/*`). `heightLe_inv_ratio` bounds the inverse ratio for a main pair by 6·budget − directionAmount. The main pairs have weights near the lift weights κ_j, and their jets have the same sizes s_∞ and the same divisibility s_fin as in Theorem A.

**(I)** This is why the main amount cancels exactly. **A and C measure the same theta jets twice:** A as vectors, through size and divisibility, and C as L-values, through the Rallis inner product formula and the product formula. We have read the statements; the construction of the test forms in `TwistedValueHeights.lean`, which produces the bound, is the step we have not yet traced. *It is the most important next reading task, because it is where the lower bound gets its arithmetic.*

**Why twists (I).** A single lattice gives only covolume + 2δ ≥ 0, the trivial bound of the toy with covol = 1. To see that the lattice is coarse, one needs a second integral structure to compare with at each prime. The twists supply one per prime, and the product formula glues the comparisons. This also explains the per-lift cost exp(3fmb log² b) of round 72: it is the price of making the comparison operator integral.

## 5. Are the automorphic forms a tool, or intrinsic?

**(I) — a hypothesis to test, not a result.** Reading the three theorems, any proof of this shape needs three things.

1. **A source of guaranteed divisibility whose total is a prime sum** with the right weights. Here this is the CM theta derivatives at supersingular primes: Legendre filtered by χ_K, with partner weights producing the residue class and the ramp.
2. **Multiplicity:** a chain of maps between spaces of growing rank along which the divisibility accumulates linearly, here m theta lifts. Without it the remainder is not amplified, and the bound is no better than Chebyshev's.
3. **An independent second evaluation of the same main amount,** giving a lower bound. Here this is L-values as norms of the same theta lifts, glued by the product formula.

The theta correspondence supplies all three *from the same functions*. That is why the main terms match to all orders and only the prime excess survives.

A smaller structure would have to reproduce this coincidence. For example, an auxiliary-polynomial argument (Stepanov) supplies 1 and 2 but has no counterpart of 3 over ℚ; this was the missing operation of Section 12 of the paper. So our provisional answer is that the automorphic structure is used for requirement 3, the matching lower bound, and probably cannot be replaced by a purely elementary device there.

## 6. Where the zero-circle picture sits

**(I)** Every quantity in A, B and C is an absolute value: archimedean sizes, ℓ-adic valuations, heights and determinants. Phases never enter the ledger. In the picture of the paper, the proof reads the **radius** of the zeros (Section 2: α = b^ρ, with |α| = b^{Re ρ}) and is blind to the **angle** γ log b.

This is consistent with round 82's finding. Spinor and metaplectic signs are phases, and nothing in the three theorems couples to them. If the spinor intuition has a place, it would have to be at requirement 3, inside the Rallis/Siegel–Weil identities, where the Weil representation of the theta correspondence lives on the metaplectic cover. For unitary dual pairs that cover splits over the unitary groups after a choice of splitting characters (Kudla), so there the sign becomes a choice of character rather than a forced phase; that is a concrete, checkable location, and it may well show that the spinor sign carries no information here.

## 7. Suggested next reading (no new research round needed)

1. `OneLift/HeckeValues/TwistedValueHeights.lean`: how the test forms produce −directionAmount in C (section 4).
2. `UpperBound/Size/ShortColumns` and `ArchimedeanSize`: the cancellation of the long row against s_main (section 2.4).
3. `Derivatives/Divisibility/Count.lean`: the deduction formula, which makes the partner subtraction (y/n − κ(−nτ))₊ exact.
4. `Lib/SiegelWeil`: where the metaplectic cover enters requirement 3 (section 6).
