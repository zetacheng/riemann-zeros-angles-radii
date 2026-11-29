# (b) Step B2.4 — The transfer skeleton: from Chebyshev to Alpöge

*Written by Claude (Anthropic, Claude Opus 5.5), 29 November 2026, at Zeta's request. This is the first step of Stage 2 of direction (b): an abstract template for how local arithmetic rigidity becomes a global bound on prime sums, calibrated on two examples. Labels: **[P]** proved or classical; **[O]** checked here; **[D]** a reasonable deduction; **[H]** a hypothesis. Section numbers refer to v41 of the paper.*

## 0. The question

B2.4 asks what Alpöge's divisibility supplies in the passage from local to global. The answer below is a list of five ingredients. Each one is located in the proof, its effect on the exponent is identified, and it is checked against Chebyshev's 1852 argument, which has some of the ingredients but not all.

## 1. The template

A proof of this shape has the following data.

- **(G) A global algebraic object.** A nonzero algebraic number, or a Gram determinant of a family of algebraic vectors, so that the product formula Σ_v log|G|_v = 0 applies.
- **(S) An archimedean size,** computed by analysis and independently of the primes.
- **(V) Finite valuations,** bounded prime by prime by local arithmetic. Their total is a prime sum with some weight w.
- **(M) A multiplicity m:** the number of times the divisibility of interest is repeated in G.
- **(L) A lower side:** an independent evaluation of the main part of S − V, so that it cancels.

The comparison is "S at least V, by integrality", made sharp by (L). Write

  V = (expected prime sum) + (excess), and S − (expected) = E_S.

Here E_S is a known quantity, the leftover of the size over the expected divisibility.

**[D] The output.** In the abstract,

  m·(excess) ≤ E_S + (costs of the construction),

so a normalised remainder R satisfies R ≲ (E_S + costs)/(m·scale). Whether this says anything about zeros depends on the weight w.

## 2. Ingredient 1: the global object and the product formula (Chebyshev already has it)

**[P] Chebyshev's integer.** Let N_n = (30n)!·n!/((15n)!(10n)!(6n)!).

- Its size is given by Stirling: log N_n = c·n + O(log n), with c = 30 log 30 − 15 log 15 − 10 log 10 − 6 log 6.
  **[O]** For n = 10⁶: log N_n/n = 27.63875, against c = 27.63876.
- Its valuations are given by Legendre: v_p(N_n) = Σ_e f(n/p^e), with f(y) = ⌊30y⌋ + ⌊y⌋ − ⌊15y⌋ − ⌊10y⌋ − ⌊6y⌋.
  **[O]** f takes only the values 0 and 1.
- The product formula for a rational integer is an **equality**:

  log N_n = Σ_k Λ(k) f(n/k).

- **[O]** f equals 1 on [1/30, 1/5) and lies in {0, 1} elsewhere. Hence ψ(30n) − ψ(5n) ≤ log N_n ≤ ψ(30n), which sandwiches ψ and gives ψ(x) ≍ x.

**[P] Why it stops there: the weight is blind to zeros.**
- Each floor term is a convolution with 1: Σ_k Λ(k)⌊y/k⌋ = Σ_{j≤y} log j. In Mellin terms the weight contributes a factor ζ(s), and the Dirichlet series becomes −ζ′(s)·Σ_i c_i a_i^s/s.
- The poles of ζ′/ζ at the zeros are cancelled by that factor ζ(s). The identity is exact and contains no information about the zeros.
- This is round 68 of this project in its sharpest form: for a single integer, the size **is** the prime sum.

**Ingredient 1 alone gives Chebyshev bounds, with no zero sensitivity.**

## 3. Ingredient 2: a size independent of the primes, and a zero-sensitive weight

**[P] In Alpöge's proof the two sides are computed by different means.**
- The size s_∞(j) = log j! + j log(M/Ω) comes from Cauchy-type estimates on theta jets and the CM period (Section 27).
- The divisibility is a *lower bound* from the formal group:

  s_fin(y, τ) = Σ Λ(n)(1 − χ_K(n))(y/n − κ(−nτ))₊.

- There is no identity between them, only an inequality. This is what leaves room for an excess.

**[D] The weight changes from floor to ramp.**
- The partner orders κ(−nτ) cut each term off at n = y/κ. For the long rows with partners at the b-places, the weight is the ramp b·(x/n − 1)₊ on n ≡ 1 (mod q₀) with the factor 1 − (n/d) (Section 27).
- The Mellin transform of the ramp is x^s/(s(s − 1)). Combined with the twisted −L′/L there is **no extra factor ζ(s)**, so the poles at the zeros survive.
- The good twist (Section 24) then makes their residues detectable.
- So the CM structure does two jobs at once: it supplies divisibility at all (height 2 at inert primes), and, through the partners, it turns the zero-blind floor of Legendre's formula into a zero-sensitive ramp.

**[D] With m = 1 the inequality is still empty.**
- The size of a long row exceeds its expected divisibility by E_S ≈ a·log(κ̄·M·rd_E/2π) per row: the Stirling terms and c₁ cancel, and this remainder is left (Section 27).
- So the excess is bounded only by O(a), and R_{q₀} ≲ O(1), which is trivial.

**Ingredient 2 gives zero sensitivity but no gain.**

## 4. Ingredient 3: multiplicity, which buys the exponent

**[P]** With a chain of m lifts the long-row divisibility is repeated m times, so the left side becomes m·rem (Section 25). The leftover m·E_S is paid by one additional prime, the level N, chosen with log N ≈ m log b (Section 27).

**[D]** What remains is m·rem ≤ (32a log b)·#Φ_a + (other errors) ≲ fa log⁵ b, so R ≲ log⁶ b/m. **Multiplicity divides the error by m.** This is exactly the role of the vanishing order in Stepanov's method (Section 10): over F_q an auxiliary polynomial vanishing to order m at all rational points gives #C(F_q) ≤ q + O(q/m + m·g), and balancing gives √q.

**Ingredient 3 is the source of every power saving.**

## 5. Ingredient 4: the independent lower side, which multiplicity makes necessary

**[P]** Multiplicity creates about k further directions in each of the m lifts. Each carries its own size and divisibility, which add up to the main amount 𝒜 = mk·Σ(s_∞ − s_fin) ≥ x⁴fa, enormous compared with m·rem (Section 25).

**[D]** Integrality alone gives only covolume + index ≥ 0, hence m·rem ≤ 𝒜 + errors, which is vacuous. Theorem C evaluates 𝒜 from the other side, with size bounded below and divisibility bounded above (the sharpness theorem), through Hecke L-values and the product formula (Section 29). Only then does 𝒜 cancel.

In Chebyshev's argument this ingredient is not needed. There is no multiplicity, hence no main amount to cancel, and the product formula is an equality. **The lower side is the price of multiplicity.**

## 6. Ingredient 5: the costs that cap the multiplicity

**[P]** Two costs grow like m²: the allowed loss at the level N (about fm²b log b) and the compressed comparison operator (about 3fm²b log² b) (Section 31). Balancing L^c/m against (m/x)·L^{c′} gives m ≈ √x and the exponent ½. Round 73 shows that ½ is optimal for this statistic, and round 81 that the total budget is sharp up to log⁶ b.

## 7. The ladder

| Level | Ingredients | Example | Information on zeros | Exponent for the remainder |
|---|---|---|---|---|
| 0 | 1 | Chebyshev's integer | none (weight contains ζ) | constant-factor bounds, ψ ≍ x |
| 1 | 1 + 2 | one CM theta jet, m = 1 | zero-sensitive weight | trivial |
| 2 | 1 + 2 + 3 | multiplicity without the lower side | — | vacuous (𝒜 does not cancel) |
| 3 | 1 + 2 + 3 + 4 | Alpöge | full | x^{−1/m}-type gain |
| 3′ | with 5 | Alpöge, optimised | full | x^{−½+ε}, optimal for the statistic |
| (function field) | 1 + 3 with Frobenius | Stepanov–Bombieri | full | √q |

**[D] The answer to B2.4.** Alpöge's divisibility supplies ingredients 2 and 4 together:
- a lower bound for valuations whose weight is zero-sensitive (2);
- a matching upper bound (sharpness) so that the main amount created by multiplicity can be evaluated from the other side (4).

Both come from the same object, CM theta jets at supersingular primes. Multiplicity (3) is supplied by the theta correspondence, and the product formula (1) by the algebraicity of the forms.

## 8. Requirements for a simpler object (input to B2.5)

A candidate global object must provide:

1. **(R1)** algebraicity, so that the product formula holds;
2. **(R2)** an archimedean size computable without the primes;
3. **(R3)** valuation bounds whose total is a prime sum with a weight lacking the factor ζ(s), that is with a ramp-like cutoff, so that the zeros remain visible;
4. **(R4)** a multiplicity parameter m, with divisibility linear in m and costs at most quadratic;
5. **(R5)** a two-sided evaluation of the main amount created by (R4): size bounded below and divisibility bounded above;
6. **(R6)** dependence on the Euler product, so that the Davenport–Heilbronn and Epstein functions fail.

**[H] First look at Jacobi sums**, for Step 2.
- (R1) and (R6) hold, and in a strong form: a Jacobi sum is an algebraic integer of absolute value exactly √p at every complex embedding, which is local radial rigidity.
- (R2) holds trivially: the size is exactly √p.
- Their valuations are given exactly by Stickelberger's theorem.
- **Risk.** Because the size is known *exactly*, a single Jacobi sum may behave like Chebyshev's integer, with the product formula an identity and no inequality to exploit, unless products or determinants of many Jacobi sums supply (R3)–(R5). Step 2 should test exactly this.

## 9. What this step does and does not establish

- **Established** ([P], with the checks above): the Chebyshev calibration, its zero-blindness, and the location in the source of each ingredient.
- **Reasonable deductions** ([D]): the ladder and the identification of what each ingredient buys. These are readings of the proof's bookkeeping, not theorems about all possible proofs. In particular, a construction might combine the ingredients differently.
- **Not established:** any new mechanism. The Jacobi-sum question is a hypothesis to test.
