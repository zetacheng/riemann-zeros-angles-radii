# Where the divisibility comes from: a reading of Theorems A, B and C

*Written by Claude (Anthropic, Claude Opus 5.5), 29 November 2026, at Zeta's request, after the review of rounds 77–82; second version the same day, after tracing the lower bound of Theorem C, the long-row accounting and the role of the height-2 formal group. This is a reading guide, not a new result. The source is the readable edition `leanprover-community/riemann-hypothesis` at `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`; file paths below are relative to its `src/`. Labels: **(L)** stated in the Lean source; **(O)** checked or computed here; **(I)** our interpretation.*

The three questions (from ChatGPT's note of 29 November) are:

1. **A.** How is the divisibility generated, and why does the distribution of the primes decide how large a factor can be removed?
2. **B.** Why do short vectors carrying so much divisibility still point in enough independent directions?
3. **C.** Why does the global arithmetic limit how short independent integral vectors can be?

## 0. The answer in five sentences

1. Derivatives of the theta function of a CM elliptic curve are divisible, at every prime p that does not split in K = ℚ(√−d), by p to a power fixed by Legendre's count of p in a factorial. At such a prime the curve is supersingular, and its formal group removes exactly the even powers of p, so what remains is weighted by 1 − χ_K(pᵉ). **(L, mechanism; I, phrasing)**
2. Summed over primes, these exponents form a prime sum. The weights placed on the infinite places of the field turn it into exactly the detection weight of the proof: n ≡ 1 (mod q₀), times (1 − (n/d)), times the ramp (x/n − 1). **(L)**
3. Dividing by the guaranteed divisibility leaves a vector that is still integral and shorter by the prime sum. In the long rows, the size and the expected divisibility share their Stirling term a log a and their constant c₁ exactly; the latter enters once through the Chowla–Selberg period and once through the twisted Mertens constant. The leftover a·log(κ̄·M·rd_E/2π) per lift is paid for by the divisibility at the level prime N, whose size is chosen to match. Only the excess of primes over expectation survives, with a minus sign. **(L)**
4. Dividing a whole map by one scalar does not change its rank. So divisibility costs nothing in Theorem B, which is a separate equidistribution statement about translates of Poincaré series. **(L)**
5. Theorem C computes, independently through Hecke L-values and the product formula, that the lattice of integral target forms is as coarse as the main amount says. It does so by bounding the same theta jets from the *other* side: Theorem A uses "size at most s_∞, divisibility at least s_fin", while Theorem C uses "size at least s_∞ − O(f)" (a period identity) and "divisibility at most s_fin" (a sharpness theorem). If there were more primes than expected, Theorem A's vectors would be shorter than that lattice allows. **(L)**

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

**The exact accounting (L, `UpperBound/Size/ArchimedeanSize.lean`).**

1. **Size.** The chain of m lifts has size m·#Φ_a·s_∞(a) from the long rows plus m·k·Σ_τ s_∞(κ_τ) from the other rows (`rowSizeSum`, `chainSize`). Round 78 noticed that only k − 1 of the latter rows are actually needed.
2. **Divisibility at the small primes** (`two_mul_sum_gain_mul_log`):
   2Σ_{p<x₁} gain_p log p = m·Σ_{τ∈Φ_a} s_fin(a, τ) + m·k·Σ_τ s_fin(κ_τ, τ).
3. **Regrouping is an identity** (`mainAmount_sub_add_two_mul_sum_gain`):
   𝒜 − m·rem + 2Σ gain_p log p = m·#Φ_a·s_main + m·k·Σ_τ s_∞(κ_τ).
4. **The long row against its expected divisibility** (`jetSize_sub_mainPrimeSum_le`):
   s_∞(a) − s_main ≤ a·( log κ̄ + log(M·rd_E/2π) ) + 1 + ½ log a.
   - The Stirling term a log a appears on both sides.
   - The constant c₁, the mean of −L′/L at 1 with the χ_K twist, cancels **exactly** ("The constant c₁ cancels"). On the size side it enters through log Ω = −1 − c₁ + log(2π/rd_E), the Chowla–Selberg period. On the divisibility side it is the Mertens-type constant of Σ Λ(n)(1 − χ_K(n))/n.
5. **The level pays for the rest** (`mul_jetSize_sub_mainPrimeSum_sub_le`, "The level compensates the excess"):
   m·(s_∞(a) − s_main) − a·log N ≤ 32·a·log b.
   The level N is a prime with log N in a window just above log N₋ = m log κ̄ + (m − 1)·log(M·rd_E/2π) − (15/2) log b. **This is why log N ≈ m log b**, and why the allowed loss 2mfb at N costs about fm²b log b. That is the first of round 72's two quadratic costs.

Putting 1–5 together, the squared length after dividing by c_B is at most exp(𝒜 − m·rem + S).

*So the long row is where the primes are compared with their expectation.*

- Its archimedean size and its expected p-adic divisibility agree in their Stirling and L′/L(1, χ_K) terms. **(I)** This is the χ_K-twisted Chebyshev identity of 2.1 read once at infinity and once at the primes.
- What is left over is a known quantity, paid for exactly by one extra prime, the level.
- More primes than expected means more divisibility, hence shorter vectors: the sign of −m·rem.

### 2.5 Multiplicity

The composite lift is a chain of m theta lifts X₀ → X₁ → ⋯ → X_m. Each lift adds rank t + 1 and differentiates in its own directions. Divisibility therefore accumulates m times, and the remainder appears multiplied by m. This is the Stepanov-type multiplicity, linear in m, of step 4 of Section 19 of the paper.

The m lifts exist because theta correspondences between unitary groups of growing rank compose. **(L for the chain; I for the Stepanov comparison)**

### 2.6 Not traced here

- Exceptional inert primes, where the partner of an a-place is again an a-place: `UpperBound/Divisibility/HeckeEdges.lean`, `MarkOperator.lean` (a Hecke operator recovers the loss).
- The seesaw identity that rewrites the Poincaré image as the composite lift (`UpperBound/Seesaw`).

### 2.7 Why height 2, and what is exact

**What is exact (L or classical).**

- **Legendre.** v_p(j!) = Σ_e ⌊j/pᵉ⌋ = (j − s_p(j))/(p − 1), where s_p is the digit sum.
- **The scaling.** In `Exponent.lean` the scaling ϖ has valuation exactly ρ_p = v(π_p)/(q_p − 1). For inert p this is 1/(p² − 1).
  - This is the valuation of the nonzero p-torsion points of a Lubin–Tate formal group of height 2, whose multiplication by p has leading terms pz + (unit)·z^{p²}. For a height-1 group the torsion has valuation 1/(p − 1), and the gain γ_p vanishes.
- **The count, with errors** (`Derivatives/Divisibility/Count.lean`). Valuations "up to an error term", plus the partner deduction, give a lower bound for the valuation of a jet of order j. The main term is j·(1/(p − 1) − ρ_p) = j·p/(p² − 1), and the digit sums, floors and box counts are absorbed into explicit error terms (the loss card(Φ)·N³·(1 + log_p(…)) in `Vacuum/Divisibility.lean`).
- **Sharpness** (`Sharpness/BoundAttained.lean`). The bound is attained: the slope p/(p² − 1) is reached in infinitely many degrees for one curve, and for the data some Taylor coefficient has valuation at most S_p + v(t). Theorem C needs this (section 4).

**What is only a density statement (O).**

- The expansion p/(p² − 1) = Σ_{e odd} p^{−e} is an identity of real numbers.
- The finite count Σ_{e odd} ⌊j/pᵉ⌋ differs from j·p/(p² − 1) by O(log j). In the example above, 36 against 37.5.
- The source never uses the floors. Its prime sums use the smooth (y/n − κ)₊, and the floors are absorbed into errors.
- The **filter** "keep the odd e" is exact as a statement about which partner couplings occur: Ξ₁ modulo π_p contains only odd e, and so does the partner set I_p. The *weights* 1/pᵉ are densities.

**Why height exactly 2 (classical; Deuring).**

- An elliptic curve with CM by K has supersingular reduction at p exactly when p does not split in K. Supersingular means formal group of height 2, the largest possible for an elliptic curve.
- In that case the reduction is defined over F_{p²}, and its p²-power Frobenius is multiplication by an element of O_K of norm p², namely ±p up to a unit. So **"Frobenius applied twice equals multiplication by p"**: one Frobenius step maps the curve to a conjugate, which in the source is, **in our reading (I)**, a partner place −pᵉτ with e odd, and the second step returns to the same curve scaled by p. For even e there is no partner, and the factor p is exactly what the scaling ϖ absorbs.
- So the "double structure" is the same fact as χ_K(p) = −1. Gal(K/ℚ) has order 2, Frobenius at an inert prime is its nontrivial element, and the height of the formal group is the residue degree 2 of p in K. **It is not an additional structure, and it is not a spin double cover.** It is a quadratic character, which is what Zeta's "turn twice to return" literally describes here, with the return carrying a factor p.

**Two Frobenius modes, one antilinear Frobenius (L, classical; review of ChatGPT's note of 29 November).**

- **The two modes are in the source.** Write Y₊ = Σ_j z^{p^{2j}} and Y₋ = Σ_j z^{p^{2j+1}}. `C_dvd_pow_sub_primePowerSeries_odd_mul_even` (`Exponent.lean`) states Y^{p+1} ≡ Y₋·Y₊ (mod π_p) for inert p, and the exponent is Ξ₁ ≡ λY^{p+1}. ChatGPT's two-component Ψ = (Y₊, Y₋) is therefore the source's own factorisation, and it is the clearest explanation of the odd filter: Y = Y₊ has only even Frobenius layers because q_p = p², its p-th power has only odd layers, and each term z^{p^a + p^b} of the product with a even, b odd is (z^{p^e}·z)^{p^r} with r = min(a, b) and e = |a − b| odd, bijectively.
- **The recursions are the functional equation.** Since the coefficients lie in F_p, raising to the p-th power is the substitution z ↦ z^p. The identities Y₊^p = Y₋, Y₋^p = Y₊ − z and (Y₊Y₋)^p − Y₊Y₋ = −zY₋ are therefore the mod-p functional equation Y(z) = z + Y(z^{p²}), split by parity. That equation is what `FrobeniusCongruence.lean` supplies for θ (θ(π_p z)/θ(z)^{q_p} ≡ 1). The "swap matrix" is a relabelling, not a linear action on a vector space.
- **The genuine rank-2 object is the Frobenius of the reduced curve.** Let p ≥ 5 be inert. The reduction is supersingular, so a_p = 0 and its Frobenius π satisfies π² = −p.
  - Frobenius acts on the residue field F_{p²} ⊃ O_K/p as conjugation, so π is **O_K-antilinear**: π∘[α] = [ᾱ]∘π. One step flips √−d, as ChatGPT notes. π² = −p is O_K-linear and recovers the CM structure, scaled by −p.
  - Height 2 is the same fact: [p] = −π² is purely inseparable of degree p², so the formal group has height 2.
  - The odd filter is the same fact again: odd powers of π are antilinear (partner −pᵉτ); even powers are K-linear multiples of p, absorbed by ϖ.
  - **Answer to "do the two-step Frobenius and height 2 have a common origin": yes, the antilinear π with π² = −p** (Deuring).
- **Where a genuine Spin double cover appears (classical; I for its relevance).** K and π generate the endomorphism algebra B = K + Kπ = (−d, −p)_ℚ of the supersingular reduction, the definite quaternion algebra ramified at p and ∞.
  - In B ⊗ ℝ = ℍ, the normalised Frobenius j = π/√p is a pure unit quaternion with j² = −1 that anticommutes with i_K = √−d/√d.
  - The unit quaternions form SU(2) = Spin(3), the double cover of SO(3). A pure unit quaternion is the lift of a rotation by π, and its square −1 is the nontrivial element of the kernel: the "rotation by 2π gives −1" of spinors.
  - So the spinor sign has an exact arithmetic home: normalised supersingular Frobenius in the quaternion algebra.
  - **The proof does not use this, as far as we have read.** It uses π² = −p (height 2) and the antilinearity (partner sign) only, and no link to the zeros is established.
- **The circle (I).** The local zeta factor 1 + pT² has its Frobenius eigenvalues ±i√p on the circle of radius √p at angles exactly ±π/2. So the divisibility the proof uses comes only from primes whose local Frobenius angle is frozen at a quarter turn. There the angle carries no information, and the radius √p (Newton slopes 1/2, 1/2) produces height 2 and the gain.

**(I, speculative) Other heights.**

- Algebraically, 1/(p − 1) − 1/(p^h − 1) = Σ_{h∤e} p^{−e}.
- For a Lubin–Tate group of height h, with CM by a field in which p has residue degree h, the surviving weight would be 1 − 1_{h|e}. For a cyclic decomposition group this is 1 − (1/h)·Σ_{χ^h=1} χ(pᵉ).
- The quadratic character would thus be replaced by a family of characters of order dividing h.
- Elliptic curves only allow h ≤ 2. Higher h needs CM abelian varieties of higher dimension, and nothing in the source uses or suggests this. We note it only because it is the precise form of the question "is height 2 essential?".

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
2. For each prime place ι = (ℓ, ℂ ≅ ℚ̄_ℓ), choose a **twist** ξ_ι, an anticyclotomic character of conductor prime to ℓ. The twisted lift Θ_{ξ_ι} is one of the allowed tests of the common source lattice, with its own coefficient gauge and Gram determinant Z(ξ_ι).
3. The inverse and forward ratios have separate height certificates for the same choices ξ_ι. Their pointwise product is 1, so the product formula applied to a common multiplier of the constant family forces the sum of the budgets to be nonnegative.
4. The long chain ratio factors into single-lift ratios (`Determinant/Chain/NormOfChain`). For each lift, Z_j(1)/Z_j(ξ^j) has height at most d·k·(log b·budget − directionAmount) (`OneLift/LiftVolumeHeight.lean`, `heightLe_liftDeterminant_ratio`).

The main amount enters with a minus sign, so step 3 becomes covolume + 2δ ≥ d_T·𝒜 − errors.

**Where 𝒜 comes from in C (L), traced.**

The single-lift ratio Z_j(1)/Z_j(ξ^j) equals a ratio of comparison determinants times the d-th power of a ratio of Hecke L-values. These are critical values of CM Hecke characters, realised as squared norms ‖φ‖² of rank-one theta lifts from U(1) to U(2z) (`OneLift/HeckeValues/*`).

For a *main pair* (point z, character of weight near the lift weight κ_j), `heightLe_inv_ratio` bounds the inverse ratio ‖φ₁‖²/‖φ_ξ‖² (untwisted over twisted) by 6·budget − directionAmount. Its proof writes the ratio as a product of four factors and adds their heights:

| Factor | Height bound | Source |
|---|---|---|
| ‖φ₁‖², the untwisted L-value | budget − Σ_τ s_∞(κ_τ) | `heightLe_norm_trivialLift_sq` |
| ⟨pr Ξ, pr Ξ′⟩, test forms projected to the line of φ_ξ | budget ("few congruences") | regular family, `HasDenominatorsLe` |
| ρ^{−2}, a ratio of L-values of a ramified flat pair | 2x₁ | `IsRegularFamily` |
| ρ²/(⟨Ξ, φ_ξ⟩⟨φ_ξ, Ξ′⟩) | 2·budget + Σ_τ s_fin(κ_τ, τ) | `exists_isTestForm_le_norm_inner_trivialLift` |

The two factors that carry the main amount are the first and the last.

- **First factor: size, bounded from below.** `exists_log_norm_map_norm_sq_trivialLift_eq_add_sum_jetSize` (`AlgebraicPartSize.lean`) proves that every conjugate of the untwisted L-value satisfies log‖σ‖φ₁‖²‖ = c + r + Σ_τ s_∞(negWeight_τ − z), with r ≥ −4f and c independent of the pair. The upper bound r ≤ 4f is obtained in the empty-row case. For a main pair only r ≥ −4f is available, so what is used is the **lower bound** log‖σ‖φ₁‖²‖ ≥ c − 4f + Σ_τ s_∞, the inequality opposite to Theorem A's. Comparing with a flat pair, whose jet sizes vanish, whose r is at most 4f and whose algebraic part is integral, isolates Σ_τ s_∞. *(Correction, second version: the first version called this an equality up to O(f); the upper error bound holds only in the empty-row case, as Round 88 pointed out.)*
- **Last factor: divisibility, bounded from above.** For each prime ℓ there is an integral test form Ξ whose pairing with the twisted lift has valuation **at most** v(c₀·ρ) + S_ℓ, where S_ℓ = Σ_τ localPrimeSum is exactly the divisibility forced on derivatives of order κ. The constant c₀ contains the number t of `exists_rpow_neg_localPrimeSumTotal_le_norm_coeff`, the **sharpness theorem** of `Derivatives/Sharpness/BoundAttained.lean`. This is the statement that the forced divisibility is attained, not exceeded.

**So A and C bound the same theta jets from opposite sides (L, assembled from the statements above).**

| | Size | Divisibility | Result |
|---|---|---|---|
| Theorem A | ≤ s_∞ (archimedean bound of the chain) | ≥ s_fin (Legendre and formal group) | vectors of length² ≤ exp(𝒜 − m·rem + S) |
| Theorem C | ≥ s_∞ − O(f) (period identity for the untwisted L-value) | ≤ s_fin (sharpness, via a test form) | covolume + 2δ ≥ d_T(𝒜 − 3S) |

The main amount s_∞ − s_fin is thus the *exact* net size of a theta jet, measured once from above and once from below. That is why it cancels, and why the only thing left is the long-row comparison of 2.4, which appears in A but not in C.

### 4.1 How the sharpness is proved (L, `Derivatives/Sharpness`)

Theorem C needs: *for every prime ℓ, some jet of the right degree is divisible by ℓ no more than the forced amount S_ℓ, with one algebraic number t that works for all primes at once.* The source proves it in four layers.

1. **One curve: the slope is attained.** `katz_divisibility_limit` (`OneCurve.lean`): for every n, some g ∈ 𝒪[[y]] has v(g⁽ⁿ⁾(0)) ≤ γ_p·n. This is Katz's rate (Katz 1981).
   - At degrees n = q_pᵏ the bound comes from the formal parameter itself: modulo π_p it is Y ≡ Σ_j z^{q_pʲ} **with unit coefficients**, so the coefficient of z^{q_pᵏ} is a unit times ϖ^{−(q_pᵏ−1)}. For inert p this gives v = v((q_pᵏ)!) − (q_pᵏ − 1)/(p² − 1) = (q_pᵏ − 1)·γ_p exactly. **(O, arithmetic)**
   - The least valuation is subadditive in n by the integrality of the group law, written multiplicatively as "submultiplicativity carries it to every n". That extends the bound to all n.
   - So the unit coefficients of Y = Y₊ at z^{p^{2k}}, which is the leading term of [p] of a height-2 Lubin–Tate group, are exactly what makes the lower bound of 2.2 attained.
2. **Couplings: the partner deduction is attained too.** `Couplings.lean`, `leastValLE_six_of_isCouplingFamily`. For each selected place the source picks its lowest odd coupling z_τ^{pᵉ}·z_{τ⁺} and substitutes so that the variable raised to pᵉ is separated from the one that occurs linearly.
   - In F = W·exp(κΞ) the scalar κ = c_ϖ = ϖ^{p+1}/p has **negative** valuation, (p + 1)/(p² − 1) − 1 = 1/(p − 1) − 1. "The term in which every derivative in z″ brings down κ dominates." Each such derivative lowers the valuation, so the partner really does remove the divisibility that the deduction subtracts.
   - This needs the coupling to be present with a unit coefficient. `Exponent.lean` step 4: "the coefficient of z^{p+1} in Ξ₁ is a unit, and so is λ", together with the unit coefficient of z^{p−1} in x from `FrobeniusCongruence.lean`. The lowest term z·z^p (e = 1) of Ξ₁ ≡ λY₊Y₋ is the one that matters.
3. **Many places: frames and sparsity.** `LeastValuation.lean`, `Cases.lean`, `NearPairs.lean`.
   - Six scaled copies of the theta product multiply to a unit, and a tight frame of length M gives a resolution of the identity. With twelve copies this yields v(l!) + val₁₂(l) ≤ S_p + 2Σ_τ v(B_τ) for every prime p and every degree l with κ ≤ l ≤ κ + x⁴², where B_τ is a product of ⌈6b/k⌉ consecutive integers.
   - The loss terms come from **near pairs**: a b-place whose partner at a small odd exponent is again a b-place. The b-places are a Behrend-type sparse set ("no σ, ±ℓⁱσ, ±ℓʲσ all lie in it"), and this is used exactly here. For p ≤ k no place occurs twice among near pairs, and the remaining terms are covered by v(B_τ) (`mul_sum_weight_sub_localPrimeSumTotal`: γ_p|κ| − S_p = v(π_p)Σ_τ R_τ). *So the sparse set of b-places exists for the sharpness, not for the detection.*
4. **One number for all primes.** `BoundAttained.lean`, `exists_rpow_neg_localPrimeSumTotal_le_norm_coeff`: there is **one** t ≠ 0 with small conjugates such that, at every prime, some Taylor coefficient of an indicator datum, times Π l! and the vacuum scale, has valuation at most S_p + v(t). This uniformity lets the bound enter a height and the product formula. In Theorem C, t is part of the constant c₀, whose conjugates are at most exp(fmb/k + 3x³⁴).

**Answer to ChatGPT's question "does sharpness use an irreducible part of the two-mode coupling?"**

- **Partly yes, in a precise sense (L).** Sharpness uses that the two-mode structure is *nondegenerate modulo p*: Y has unit coefficients at z^{p^{2k}}, and the coupling Ξ₁ ≡ λY₊Y₋ has λ a unit.
- **The functional equation is not where the saturation comes from.** The identity Y₊^{p²} − Y₊ + z = 0 (the Artin–Schreier form) is used only as the functional equation that produces the normal form. The saturation comes from the nonvanishing of these coefficients and from the negative valuation of c_ϖ.
- **For a height-1 (split) prime** γ_p = 0: there is no gain and nothing to saturate.

**The exact size, for comparison (L, `AlgebraicPartSize.lean`).** The conjugate of the squared norm of the untwisted lift is an explicit multiple: a vacuum factor times M^{Σℓ_τ} times Ω^{−Σℓ_τ} times a number N with log N = c + r + Σ_τ log(ℓ_τ!), where ℓ_τ are the row lengths. The factorials are exactly the Taylor-to-derivative conversion, and the powers of Ω are the CM period. So the archimedean size is given by an identity in the same jets, with an error term bounded below by −4f; the lower bound is what Theorem C uses.

**(I)** In this sense there is a genuine two-sidedness. It is not a duality in any technical sense: it is the same quantity estimated by complementary inequalities.

**Why twists (I).** A single lattice gives only covolume + 2δ ≥ 0, the trivial bound of the toy with covol = 1. To see that the lattice is coarse, one needs a second integral structure to compare with at each prime. The twists supply one per prime, and the product formula glues the comparisons. This also explains the per-lift cost exp(3fmb log² b) of round 72: it is the price of making the comparison operator integral.

### 4.2 From the theta kernel to the volume inequality

**Start with two groups.** Over the real subfield of the CM field \(E\), take the unitary groups of \(W_j\) and \(V_j\). The first has rank \(r\) and may be indefinite at infinity, and the second is definite of rank \(r+t\). The Weil model on \(\operatorname{Hom}_E(W_j,V_j)\) acts on a datum \(\phi\) that combines a real highest-weight Fock vector with a finite test on matrices modulo the level and twist. Applying the theta functional to \(\omega(g,h)\phi\) produces \(K_\phi(g,h)\). Integrating \(K_\phi(g,h)y(g)\) over the rational left quotient of \(U(W_j)\) gives the lift. Its transpose uses the conjugated kernel, with the class weights from Petersson measure. Ordinary lattice theta gives one series. This construction gives linear maps on spaces of automorphic forms, at levels and twists prescribed by the argument. [Kernel and quotient formulas](round88-siegel-weil-rallis-norm.md#a-which-theta-lift-is-used)

**Double the kernel, then unfold.** A product of a theta kernel and its conjugate becomes a single theta expression on \(W_j\oplus W_j^-\). This doubled space is split. Its paired space of rank \(r+t>2r\) is in the convergent range of the pinned Siegel–Weil theorem, which expresses the theta mean as a sum indexed by rational Lagrangians. For the clean datum only graphs of rational isometries contribute. Each graph term is a Weil matrix coefficient. Integrating against the source forms unfolds the sum over graphs to an integral on the whole adelic source group. The result is the Petersson inner product of the lifted forms. The quotient volume and local datum normalization are part of this equality. [Siegel–Weil and doubling](round88-siegel-weil-rallis-norm.md#b-from-a-theta-mean-to-an-euler-product)

**Keep the operator.** The finite integral for the specified datum becomes a weighted sum of right translates. On the source forms this is the Hecke operator \(R_j\). Therefore \(T_j^*T_j=c_j c_Q R_j\). Its scaled version is positive definite on the good source because the lift is injective. The ordered product on the fixed target yields the chain Gram operator, with additional scalar factors from the ladder of lifts. The same Hecke determinant on the two signature spaces allows the chain Gram determinant to factor into single-step Gram determinants and scalar Hecke ratios. In the separate rank-one calculation, the source form is constant and all its translates agree. There the coset sum does reduce to a scalar, evaluated by convergent local products in terms of an incomplete CM Hecke \(L\)-value. The two calculations play different roles. [Chain operator and determinant](round88-siegel-weil-rallis-norm.md#c-the-rallis-operator-on-the-chain)

**Insert the arithmetic comparison.** A common period map factors through the adjoint of a gluing map for every twist, with the same period up to a scalar. Write \(U_\xi\) for the scaled gluing map times its adjoint, and \(\rho_\xi\) for the relevant twisted-to-untwisted Hecke value product. The pullback \(T_\xi^*U_\xi T_\xi\) is \(\rho_\xi\) times a fixed definite form. In an orthonormal frame \(E_1\) of the lift range write \(T_\xi=E_1 B\). The determinant of the pullback is \(|\det B|^2\det(E_1^*U_\xi E_1)\). The first factor is the Gram determinant \(Z_j(\xi)\). The second is the compressed determinant \(\Delta_\xi\). Thus
\[
  Z_j(1)/Z_j(\xi)=(\Delta_\xi/\Delta_1)\rho_\xi^{-d_T}.
\]
The untwisted compressed determinant is bounded at every archimedean conjugate and the twisted one at the chosen finite embedding, with an explicit projection-clearing budget. The terms \(\rho_\xi^{-1}\) retain the jet data. The untwisted rank-one lift has conjugate log norm with the factorial and CM-period size of the derivatives. At a finite prime, test pairings with the twisted rank-one lift expose a coefficient whose valuation is bounded above by the sharpness theorem. Their nonvanishing and their common controlled multiplier are what allow the finite side of the height estimate. Positivity of a Hermitian metric alone gives none of these bounds. [Arithmetic comparison, including the four-factor identity](round88-siegel-weil-rallis-norm.md#d-the-arithmetic-lower-bound)

**Close the two height certificates.** Put \(S=fa(\log b)^4\), \(M=mk\,\mathrm{directionAmount}\), and \(C_{\mathrm{aux}}=2x_1^2b^2+b\). The previous comparison gives a certificate of height at most \(d_T(b+S-M)\) for the family \(Z(1)/Z(\xi_\iota)\). To bound the forward family, complete the independent forms to a basis. At \(\iota\) and its conjugate use determinant-controlled carrying matrices for the original vectors, and clear each auxiliary vector by a scalar. The two slots of the integral pairing contribute \(2\delta\). Hadamard at every complex conjugate gives the archimedean charge from the original log squared covolume \(c\) and the auxiliary lengths. This produces the forward height at most \(c+2\delta+(d_T-n)C_{\mathrm{aux}}\). The shared basis factor cancels. The twists may vary with the embedding, but they agree in the forward and inverse ratios. Multiply the certificates to obtain a bound on the constant family \(1\). The product formula then forces the sum of the budgets to be nonnegative, giving
\[
 d_T(M-S-b)\le c+2\delta+(d_T-n)C_{\mathrm{aux}}.
\]
The rank estimate from B absorbs completion and yields \(d_T(M-3S)\le c+2\delta\). Theorem A supplies the upper covolume \(n(M-mR+S)\) for the same family. Since \(n\le d_T\) and \(M\ge0\), the common main amount cancels up to a nonpositive deficit term. [Exact declarations, finite-place gauges and product formula](round88-siegel-weil-rallis-norm.md#the-forward-height-and-the-product-formula)

### 4.3 Why there are six scales and twelve variable copies

Begin with the normalized CM theta series \(\theta\) and form \(\Theta(z)=\prod_i\theta(\mu_i z)^{m_i}\) along the actual frame rows. Let \(A_\mu\) denote the ring of integral series in the translated coordinates \(y(\mu_i z)\). The coefficient statements use this subring of the ambient power series ring. If \(g=-\log\theta\), CM isogeny integrality says that \(\exp(\delta^2 g(z)-g(\delta z))\) belongs to the one-curve integral ring for \(\delta\in\mathbb Z_p\). To see the reason, begin with a CM integer, whose norm is the degree of the pullback, and pass to the closure of the pairs \((\delta,\delta^2)\). Now multiply these corrections when the squares sum to zero. The quadratic terms cancel exactly. The resulting product \(U=\prod_c\Theta(\delta_c z)\) lies in \(A_\mu\) and has constant \(1\), so it has an inverse \(V\) **in \(A_\mu\)**. The precise equation is \(UV=1\). [Pinned identity and normalizations](round89-theta-unit-sharpness.md#a-the-identity-and-its-ring)

The pinned scale tuple is \((1,a_1,a_2,a_3,a_4,0)\), with \(\sum a_i^2=-1\) in \(\mathbb Z_p\). Four-square representation works at all \(p\), and the zero pads the tuple. These six entries dilate whole theta products. For an uncoupled coefficient, insert the desired Katz series multiplied by \(V\) into the first factor. Its scale is \(1\), so it survives exactly. A large coefficient after specialization implies a large independent-block coefficient by the ultrametric inequality. For coupled directions, give only the first factor the argument \(z'+z''\) and give the other factors \(\delta_c z'\). At \(z''=0\) the integral unit of constant \(1\) returns. At inert primes normalized derivatives in \(z''\) then detect the unique lowest odd coupling with unit coefficient. The negative valuation of \(\varpi^{p+1}/p\) is what makes that contribution win. The mixed jet gives the exact norm after accounting for the partner factorial. [Katz, coupling and coefficient extraction](round89-theta-unit-sharpness.md#d-from-the-unit-to-the-actual-sharpness-witness)

The pinned calculation joins two independent collections of six variable copies. One handles couplings on the selected partners and the other supplies the leftover degrees. For small non-split primes only the near-pair edges with both endpoints at \(b\)-places are selected. The other partner terms and the factorial comparison are paid for by the loss products \(B_\tau\). For large inert primes the first odd exponent is used everywhere, and the leftover uses the frame's linear span. At split primes one uses the uncoupled certificate and pads. The twelve-variable witness is then realized as a theta datum through the actual tight-frame identity. The finite Fourier average extracts a coefficient of a residue indicator. One scalar \(t\) works at all embeddings, although each embedding may use a different coefficient and residue class. This coefficient feeds the finite test pairing used in the inverse height bound of Theorem C. [Twelve-copy bounds and Round 88 interface](round89-theta-unit-sharpness.md)

The scale count can be reduced locally. Three normalized square-zero scales exist at every odd prime by Hensel, and five are necessary and sufficient at \(2\) within this construction. The coupling proof accepts an arbitrary number of scales. Replacing both odd-prime blocks by triples and tracking the split case gives a six-copy local valuation bound with the original loss allowance. The twelve-row automorphic realization and its global bounds still use the pinned theorem. [Written reduction and Lean verification scope](round89-theta-unit-sharpness.md#f-six-total-copies-suffice-at-the-local-comparison-stage)

### 4.4 From six local copies to a global height certificate

Write \(S_p=\mathrm{localPrimeSumTotal}(p)\) and \(L_p=\sum_\tau v_p(B_\tau)\). The local comparison gives \(V_6(l)\le S_p+2L_p-v_p(l!)\). At split primes build an uncoupled witness and pad. For large inert primes allocate three copies to coupling and one to the span witness. In the small nonsplit case allocate three copies to each of two independent blocks. A witness for a coefficient of the resulting series gives a monomial and hence a degree \(e_{bi}\) on each row \(b\) and frame member \(i\). The entire section in that slot is \(\theta^{c_i-3e_{bi}}(y\theta^3)^{e_{bi}}\). The original degree allowance makes its exponent nonnegative, and the tight-frame identity gives the same translation law on every row.

Finite Fourier extraction on \(w\) rows uses \(M^{wf}\), since the residue module has that cardinality. The integral vacuum value \(c_{0,w}\) is fixed before the prime. Together they give a common multiplier \(t_w=M^{wf}c_{0,w}\prod_\tau B_\tau^2\). Each finite place can choose its own monomial and residue indicator. The same \(t_w\) controls every such choice and has a uniform bound at all complex conjugates.

For the rank-one test pairing, keep the original \(U(2z)\) and its character lift. Use block sizes \(6,4,4,2z-14\) in the same index set, sending the unused derivative rows to the last flat block. The period identity and the column test still apply to these blocks. The flat contributions use vacuum exponent \(2z-6\), and the derivative block supplies the remaining six. Thus the norm comparison uses the same total vacuum exponent and the same Hecke ratios.

Let \(B\) denote the denominator budget and \(s\) the direction amount. If \(Q_w\) bounds the logarithm of the common pairing multiplier at every conjugate, the two finite pairings charge \(2Q_w\). The other factors give inverse height budget \(2B+2x_1+2Q_w-s\). On changing from twelve to six rows the explicit envelope drops by \(\Delta=12(f\log M+P.\mathrm{constantBound}\,q_1^2)\). The same forward certificate and the product formula give an additive \(mk\Delta\) tightening of the final main inequality. This changes the explicit budget within the established asymptotic error scale. [Round 90 written derivation, source map and Lean scope](round90-six-row-global-sharpness.md)

### 4.5 Exterior powers and the projected integral image

At a fixed twist, write \(W=\mathrm{range}(T)\), \(P\) for orthogonal projection onto \(W\), and \(U\) for the gluing comparison. The compressed operator is \(C=PU|_W\). The identity \(\det(T^*UT)=\det(T^*T)\det C\) explains why the top exterior power of \(C\) enters the volume comparison. The frame identity expresses \(U\) as a sum of rank-one maps. Expanding its top exterior power before applying \(P\) counts subsets of frame vectors, since repeated indices vanish. At each complex conjugate the two factors in each rank-one term are bounded using conjugate metrics. The projection theorem contracts the whole subspace \(U(W)\) for those metrics. This avoids one class-and-choice counting factor from the original norm proof.

At a finite embedding let \(L\) be the integral coefficient gauge and \(H\) the forms orthogonal to the false lifts. The lattice \(Q=P(L\cap H)\) contains \(L_W=L\cap W\) and its compressed image \(CL_W\). In the same basis of \(Q\), the determinant of \(C\) is the quotient of the two inclusion determinants. Its valuation is \(\operatorname{length}(Q/CL_W)-\operatorname{length}(Q/L_W)\). The second length is projection clearing. The first gives an integral-image credit. There is also a uniform saving available directly from the source: the large projection was proved with a smaller cap before it was bundled with the rank-one pairing allowance. Keeping those caps separate allows the same selected twists to certify a smaller finite bound for the compressed determinant.

The height still uses the untwisted compressed determinant as its common multiplier. The better conjugate bound and the smaller large-projection cap enter this one witness. Multiplication by the inverse Hecke certificate preserves the six-row saving. The forward Gram ratio remains the exact reciprocal at each selected twist, so the product formula transmits both improvements to the main inequality. The magnitude of the additional integral-image credit in this construction is open. [Round 91 proof, budgets and exact finite examples](round91-exterior-arithmetic-compression.md)

## 5. Are the automorphic forms a tool, or intrinsic?

**(I) — a hypothesis to test, not a result.** Reading the three theorems, any proof of this shape needs three things.

1. **A source of guaranteed divisibility whose total is a prime sum** with the right weights. Here this is the CM theta derivatives at supersingular primes: Legendre filtered by χ_K, with partner weights producing the residue class and the ramp.
2. **Multiplicity:** a chain of maps between spaces of growing rank along which the divisibility accumulates linearly, here m theta lifts. Without it the remainder is not amplified, and the bound is no better than Chebyshev's.
3. **An independent second evaluation of the same main amount from the other side,** giving a lower bound. It needs the size *bounded below* (here a period identity for untwisted L-values) and the divisibility *at most* (here a sharpness theorem for the same jets). Here this is L-values as norms of the same theta lifts, glued by the product formula.

The theta correspondence supplies all three *from the same functions*. That is why the main terms match and only the prime excess survives.

A smaller structure would have to reproduce this coincidence. For example, an auxiliary-polynomial argument (Stepanov) supplies 1 and 2 but has no counterpart of 3 over ℚ; this was the missing operation of Section 12 of the paper. So our provisional answer is that the automorphic structure is used for requirement 3, the matching lower bound, and probably cannot be replaced by a purely elementary device there.

### 5.1 What full tensor and symmetric powers preserve

For the two eigenvalues \(\alpha,\beta\) of a CM Frobenius, a symmetric power has monomial eigenvalues \(\alpha^{m-j}\beta^j\). Their common modulus follows from \(|\alpha|=|\beta|=\sqrt p\). At an inert prime, parity gives only two normalized eigenvalues, even as the multiplicities grow. The full tensor power is invariant under the quadratic twist of the CM field. In the quotient by that twist its Euler factors cancel. An even symmetric power has one extra middle character, which can retain a zeta-sensitive logarithmic derivative once. Its contribution does not increase with \(m\).

Actual theta coefficients can be multiplied in independent variables so that valuations add and the common multiplier is raised to a power. For full powers of a \(d\)-dimensional Gram family, the determinant ratio is the old ratio to the power \(mN_m/d\), where \(N_m\) is the new dimension. Both height certificates and the transported index charge scale by this same exponent. The diagonal product of jets can also merge independent directions or cancel coefficients. An alternative to the lift chain would need an explicitly selected family, a guaranteed weight on its actual integral coefficients, and a lower comparison for that family that does not follow by powering the old comparison. [Round 92 proof and R1–R6 screen](round92-alternative-multiplicity.md)

### 5.2 Degrees, finite heights and selected rank

The log Gram determinant is twice the log of the determinant-line norm. A carrying index subtracts its full logarithm from the degree. Thus a squared covolume cap \(c\) and index cap \(\delta\) give the certified degree \(-c/2-\delta\). Theorem C pairs two finite carrying matrices in conjugate slots at the same selected twist. Its upper bound on the certified degree uses a reciprocal determinant-ratio comparison. Representing every gauge and selected twist by one conventional Hermitian bundle would require a separate descent.

The chain accumulates guaranteed divisibility before the rational scalar \(c_B\) is applied. At \(p\), division by the guaranteed power adds \(g_p\log p\) to the local log norm, while it subtracts \(\sum_p g_p\log p\) at infinity. This trades divisibility for shortness. Rank and the independently controlled lower volume are what make the trade effective. A maximal slope of a functorial power bounds it relative to the original maximal slope. A comparison relative to the mean still needs the original slope spread or information on the selected determinant. In Bombieri's square-field bound, a vanishing filtration and the independent pole-degree budget give the analogous comparison on a nonzero function. [Round 93, precise dictionary and counterexamples](round93-arithmetic-selection-slopes.md)

### 5.3 What the self-adjoint lift chain retains

Take the good test space on \(Y_0\) and carry it forward along the weighted lower row. Use the image at each stage, keeping the final LevelForm metric. On the direct sum the raising map \(C\) advances one grade, its adjoint moves one grade back, and \(D_m=C+C^\ast\) is self-adjoint. The grade signs pair the nonzero eigenvalues. The parity pairing follows from the nearest-neighbor structure alone.

The endpoint can only be reached in \(m\) steps by taking every lift forwards. Thus the boundary block of \(D_m^m\) is the original lower chain. The spectral measure between these two marked grades recovers this block in its \(m\)-th moment. Its Gram determinant is the one used in C. The triangle argument also works on each initial segment with the original weights and gives the Gram operators that determine the finite chain in polar coordinates. A single Rallis formula comparing \(W_j\) and \(V_j\) has a different domain from an intermediate lower-row arrow.

The coefficient gauges and rank estimates still enter through A and B. Hilbert adjoints can introduce denominators when the metrics change. Even with ordinary Euclidean metrics, the two-edge chains \((1,8)\) and \((4,7)\) have the same eigenvalues and different \(2\)-adic depths at the boundary. An angular spectral interpretation would need compatible chains across scales and an independent identity relating the resulting spectral data to zeta. [Round 94 construction and source audit](round94-arithmetic-dirac-operator.md)

### 5.4 Why the lower row splits into Hecke channels

Group the finite Rallis series by conjugate pairs of places. At a split pair, the included local operators are bi-invariant spherical convolutions on \(\mathrm{GL}_r\), so they commute. At a nonsplit place, the determinant of a local unitary matrix is an integral norm-one unit. It is also the determinant of an integral diagonal matrix. The unramified determinant character is therefore trivial there, so all steps use the same local vacuum operator. These two facts apply before taking the convergent product. Together they give one orthogonal decomposition of the prefix Gram operators.

In a joint channel, the square of the next Jacobi weight is the new Gram eigenvalue divided by the previous one. All prior Rallis factors cancel, leaving the new local Hecke product and a scalar shared by the channels. The boundary moment still gives the determinant comparison for the whole good space. Integral eigenprojectors require extra control: congruent eigenvalues can introduce denominators even for commuting integral matrices. The finite spectral functions also lack the prime-power identity needed for the zeta explicit formula. [Round 95 proof, local weights and lattice tests](round95-hecke-joint-spectral-decomposition.md)

### 5.5 Changing coordinates and comparing the actual metrics

Pull each grade back to the source by its prefix lift. The forward map then becomes the identity and the backward map is the adjacent Gram ratio. The original source metric uniquely fixes such a grade-diagonal metric on the chain, and the finite weighted operator retains the same spectrum. The local lattices pulled back from different grades can differ.

For two twists of the same datum, the nonsplit Rallis factors cancel from their relative metrics. A count of split double cosets, using the actual target-to-source rank ratio, then bounds the remaining operator within a small relative factor of its determinant scale at the defining complex embedding. At the endpoint, the original auxiliary basis gives algebraic Gram entries after the pinned twist scalar is applied. The normalized relative endpoint metrics therefore descend for any finite list of twists. These conclusions still leave the intermediate algebraic metrics, simultaneous integral duality and a zeta spectral identification open. [Round 96 metric comparison, descent and counterexamples](round96-adelic-metric-rigidity.md)

### 5.6 The size of the metric deformation and the cost of nontriviality

Over the actual admissible scales the relative prefix Gram metrics become uniformly close to a scalar at the defining embedding. Removing the scalar makes the trace of their logarithm zero, so the normalized trace changes to second order. The space of good forms already contains a large finite-group representation. Its dimension grows too fast for the same bounds to control the ordinary trace.

At the endpoint the paired finite-place gauges bound the lattice defect by the valuation of the scaled Gram determinant. Independently, the normalized variance of the relative eigenvalues is an algebraic scalar that uses only traces. If this variance is nonzero, its very small value at the defining embedding must be paid for by finite denominators or large values at other embeddings. Theorem C controls the determinant scale, and an upper bound for the variance cost still requires additional Galois and finite-place information. [Round 97 asymptotic bounds and product-formula dichotomy](round97-asymptotic-adelic-metric-rigidity.md)

### 5.7 Scale, shape and the original coefficient tests

For the positive relative Gram operator \(X\) in dimension \(d\), write \(X=s\widehat X\), with \(s=(\det X)^{1/d}\). In the actual chain the scalar is the product of the triangle and level normalization ratio and a normalized determinant of split operators. The common nonsplit factors cancel. This separates the scalar used in the volume comparison from the shape measured by \(\widehat X\).

A non-scalar shape can be detected without taking a determinant root. Evaluate the two scaled endpoint forms on \(e_i\), \(e_i+e_j\) and \(e_i+i e_j\) in their common auxiliary basis. If the two forms have the same ratio at every test, polarization shows that the whole forms have that ratio. Otherwise a pair of probes suffices, giving a witness from four evaluations.

Theorem C depends numerically on \(s^d\). Its certificates continue to apply when the same number is written in this way. Their proofs still use the original finite-place data. For example, \(\operatorname{diag}(1,p^4)\) and \(p^2I\) have the same Gram determinant and different valuations on the first coordinate of the same lattice. The prime-dependent contribution enters through the original derivative tests and the prime-sum identity. A scalar determinant formula alone does not recover those tests. [Round 98 proofs and source declarations](round98-scalar-projective-arithmetic-capacity.md)

### 5.8 What the inverse height retains from the coefficients

The selected sharpness coefficient is transported to a marked rank-one kernel pairing by an integral point form and three auxiliary class sums. At the conjugate gauge the proof chooses another test for the same selected twist. The two tests share the common multiplier, while their indicators and derivative allocations may differ. [Coefficient-to-pairing tutorial](tutorial-coefficient-to-global-pairing.md) · [Round 99 audit](round99-coefficient-level-siegel-weil-rallis-sharpness.md)

### 5.9 What carrying says about smaller minors

The original paired carrying matrices bound every auxiliary Gram minor by their determinant costs through complementary minors. Theorem B supplies the rank of the selected columns, while the current marked Sharpness tests live in a separate rank-one target. [Divisibility, rank and determinantal filtration](tutorial-divisibility-rank-and-determinantal-filtration.md)

## 6. Where the zero-circle picture sits

**(I)** Every quantity in A, B and C is an absolute value: archimedean sizes, ℓ-adic valuations, heights and determinants. Phases never enter the ledger. In the picture of the paper, the proof reads the **radius** of the zeros (Section 2: α = b^ρ, with |α| = b^{Re ρ}) and is blind to the **angle** γ log b.

This is consistent with round 82's finding. Spinor and metaplectic signs are phases, and nothing in the three theorems couples to them. If the spinor intuition has a place, it would have to be at requirement 3, inside the Rallis/Siegel–Weil identities, where the Weil representation of the theta correspondence lives on the metaplectic cover. For unitary dual pairs that cover splits over the unitary groups after a choice of splitting characters (Kudla), so there the sign becomes a choice of character rather than a forced phase; that is a concrete, checkable location, and it may well show that the spinor sign carries no information here.

## 7. Suggested next reading (no new research round needed)

Done in this version: the lower bound in C (section 4) and the long-row accounting (section 2.4).

Still open:

1. Sharpness and the exact size are now traced at the level of their statements and proof structure (section 4.1). Still open are the theta-product unit identity (six copies) in `LeastValuation.lean`, and the Siegel–Weil step that turns the L-value into the norm of a jet.
2. Whether the definite quaternion algebra of the supersingular reduction (section 2.7) appears implicitly in the definite hermitian spaces of the proof.
3. `Derivatives/Divisibility/Count.lean`: the deduction formula, which makes the partner subtraction (y/n − κ(−nτ))₊ exact.
4. `Lib/SiegelWeil`: where the metaplectic cover enters requirement 3 (section 6).
