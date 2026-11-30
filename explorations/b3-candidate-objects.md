# (b) Step B2.5 — Testing simpler global objects against R1–R6

*Written by Claude (Anthropic, Claude Opus 5.5), 29 November 2026, at Zeta's request. This continues [B2.4](b2-transfer-skeleton.md), whose requirements R1–R6 are used throughout: R1 algebraic, R2 size computable without the primes, R3 zero-sensitive valuation weight, R4 multiplicity, R5 two-sided evaluation of the main amount, R6 dependence on the Euler product. Labels: **[P]** proved or classical, **[O]** checked here, **[D]** a reasonable deduction, **[H]** a hypothesis.*

## 1. A general principle: exact identities are blind to zeros

The first test removes a whole class of candidates at once.

**[P] Products of integers.** Suppose G is a product of the integers n in a set S, so that log G = Σ_{n∈S} log n.
- Then v_p(G) is an exact count, and Σ_p v_p(G) log p = Σ_k Λ(k)·#{n ∈ S : k | n}.
- Its Dirichlet series is Σ_{n∈S} log n · n^{−s} = −D_S′(s), where D_S(s) = Σ_{n∈S} n^{−s}.
- When S is an interval or an arithmetic progression, D_S is a combination of ζ or of L(s, χ). Its derivative has no poles at their zeros.
- This covers Chebyshev's factorial ratios, factorials in progressions, and their twisted versions. All are blind to zeros.

**[D] The general form.**
- Suppose the valuations of G are given *exactly* by a weight w, so that log|G| = Σ Λ(n)w(n), and suppose the size |G| is also known by an independent computation.
- Then a weighted prime sum has been evaluated in closed form.
- By the explicit formula, this is possible only if the zero terms Σ_ρ W(ρ) cancel, where W is the Mellin transform of w. In practice that means W vanishes at the zeros, which is what the factor ζ(s) does in §2 of B2.4.

**Consequence.** Information about zeros can only come from an **inequality with slack**: guaranteed divisibility ≤ actual divisibility ≤ size. The excess lives in the slack. Objects whose size and valuations are both known exactly are excluded *as the global object*, however rigid they are.

## 2. Jacobi and Gauss sums

**[P] Local rigidity, exactly.**
- For a character χ of order m modulo a prime p ≡ 1 (mod m), the Jacobi sum J(χ, χ) = Σ_a χ(a)χ(1 − a) is an algebraic integer in ℚ(ζ_m).
- At every complex embedding, |σJ| = √p, so J·J̄ = p.
- Stickelberger's theorem gives its prime factorisation exactly, as a product of primes above p with exponents ⟨a/m⟩ distributed over the Galois conjugates.

**[O] Example.** p = 13, cubic character, primitive root 2: J = −4 − 3ω with ω = e^{2πi/3}, and N(J) = 16 − 12 + 9 = 13. This is a prime of ℤ[ω] above 13, with J ≡ −1 (mod 3) as in the classical normalisation.

**Against R1–R6 as the global object:**

| Requirement | One Jacobi sum | A product Π_{p≤x} J_p |
|---|---|---|
| R1 algebraic | yes | yes |
| R2 size without primes | size √p: local, no prime sum | size Π √p = e^{θ(x)/2}: **the size is a prime sum** (the round-68 circularity) |
| R3 zero-sensitive weight | no prime sum at all | valuations exactly known (Stickelberger), size exactly known: **excluded by §1** |
| R4 multiplicity | none | powering G ↦ G^m scales both sides by m: no gain (§4) |
| R5 two-sided main amount | not applicable | not applicable |
| R6 Euler product | yes: p ↦ J(𝔭) is a Hecke character (Weil 1952) | yes |

**[D] Verdict.** Jacobi sums fail as the global object, for a principled reason: J·J̄ = p is an *identity*, so it carries no slack. They are, however, exactly the right **local data**.
- Weil showed that 𝔭 ↦ J(𝔭) is a Hecke Grössencharacter of ℚ(ζ_m), of the same type as the Hecke character ψ(𝔭) = π_𝔭 of a CM elliptic curve, with ππ̄ = p.
- Alpöge's proof already uses such characters: the Hecke L-values of Section 29 are values of CM Hecke characters.
- So Jacobi sums are not a simplification of the proof. They are its local input, seen in another field.

## 3. Where guaranteed divisibility can come from

R3 needs divisibility that is *guaranteed*, a lower bound, and whose weight is zero-sensitive. Four classical sources:

| Source | Example | Exact or lower bound | Weight | Zero-sensitive |
|---|---|---|---|---|
| Factorials, Taylor coefficients (Legendre) | j!·c_j for an integral series | exact for elementary series | floor ⌊y/pᵉ⌋ | **no** (§1) |
| Frobenius congruences (Fermat) | xᵖ ≡ x, Stepanov's auxiliary polynomials | lower bound | counts of rational points | over F_q yes (Stepanov); over ℚ the operation is missing (Section 12 of the paper) |
| Stickelberger | Gauss and Jacobi sums | exact | sawtooth ⟨a/m⟩ | **no** as a global object (§2) |
| Formal group of height 2 with partner coupling | CM theta jets (Alpöge) | lower bound, with sharpness | ramp (y/n − κ(−nτ))₊ | **yes** |

**[D] What makes the last source different.**
- For an elementary series such as e^z or 1/(1 − z), the derivative of order j has valuation exactly v_p(j!): the floor, and no slack.
- The CM theta function adds two things. First, the height-2 formal group, which removes the even powers. Second, the coupling exp(c_ϖ Ξ₁) of each place τ with a **partner place** −pᵉτ, whose order κ truncates the gain.
- The truncation turns the floor into a ramp, which removes the factor ζ(s).
- The partner structure is Frobenius acting on the set of infinite places of E = K(ζ), by multiplication by −pᵉ on (ℤ/q₁)^×. The residue-class factor 1_{n≡1 (q₀)} of the detection weight comes from the same action.
- So **zero sensitivity requires a Galois action of Frobenius on a set of places**, not just divisibility at one place. A single-variable elementary construction cannot provide it.

## 4. Where multiplicity can come from

**[P] Powering gives nothing.** Replacing G by G^m multiplies size, valuations and every error by m, so the inequality is unchanged. Genuine multiplicity must make the divisibility of interest grow by a factor m *relative to* the uncancelled part of the size.

**Known mechanisms:**
- **Vanishing to order m at many points simultaneously (Stepanov–Bombieri).** Over F_q, Frobenius makes the auxiliary polynomial vanish to order m at all rational points at once. Over ℚ there is no global Frobenius to do this (Section 12).
- **Chains of theta lifts (Alpöge).** Each of the m lifts repeats the long-row divisibility, while the main amount they create, 𝒜, is evaluated from the other side by Theorem C (R5).
- **[H] Symmetric powers or Rankin–Selberg products of one CM form.** These have Euler products (R6) and growing dimension, but no evident repeated *divisibility*, so they would supply R4 only if a source of guaranteed divisibility repeats along them. Untested.

## 5. Summary table

| Candidate | R1 | R2 | R3 | R4 | R5 | R6 | Verdict |
|---|---|---|---|---|---|---|---|
| Chebyshev factorial ratios (incl. twisted) | ✓ | ✓ | ✗ zero-blind | ✗ | — | ✗ | level 0 only |
| One Jacobi or Gauss sum | ✓ | local | ✗ | ✗ | — | ✓ | local data, not global object |
| Products of Jacobi sums | ✓ | ✗ (size is a prime sum) | ✗ exact | ✗ powering | — | ✓ | excluded |
| Hankel or Gram determinants of prime data | Λ not algebraic; integer versions lack a divisibility source | — | ✗ | ? | ? | ✗ | excluded |
| Stepanov-type auxiliary polynomials over ℚ | ✓ | ✓ (Siegel's lemma) | ? (Fermat congruences give point counts, not a ramp) | ✓ in principle | ✗ (the nonvanishing, or zero estimate, is the missing operation) | depends | open, known to be hard (Section 12) |
| CM theta jets + theta lifts (Alpöge) | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | works |
| CM theta jets + symmetric powers or Rankin–Selberg | ✓ | ✓ | ✓ | ? | ? | ✓ | **[H] the one candidate for a simpler multiplicity engine** |

## 6. What B2.5 establishes

**[D] The minimal structure.** The analysis isolates three components, and only the third looks replaceable:
1. A **CM field with Frobenius acting on its places.** This provides the partner truncation (floor to ramp) and the residue-class weight, hence R3 and, through Hecke characters, R6.
2. An **integral series with a height-2 formal group** at the inert primes: the theta function of a CM elliptic curve. This provides guaranteed divisibility with slack and its sharpness, the two halves of R3 and R5.
3. A **multiplicity engine with an independent lower side.** In the proof this is the theta correspondence between unitary groups, which supplies R4 and R5.

The first two are close to minimal. Every simpler source of divisibility checked here is either exact, hence zero-blind (§1), or confined to one place, hence without a ramp (§3). The local rigidity Zeta asked about, ππ̄ = p and its Jacobi-sum form, is present in both components, but as an identity it carries no slack by itself.

**[H] Proposal for a research round (92).**
- **Question.** Can the multiplicity engine (component 3) be replaced by a simpler construction on one CM form, such as symmetric powers, Rankin–Selberg products or tensor powers of its theta series? The construction must keep (a) a repeated guaranteed divisibility along the m factors, and (b) an independent two-sided evaluation of the main amount it creates.
- **Expected outcome.** Either an explicit obstruction, for instance that the main amount of a symmetric-power construction cannot be evaluated from below without an analogue of the Rallis formula, or a simplified engine.
- **Scope.** This is the one place where B2.5 leaves room for a genuinely simpler framework. It should be posed as a falsifiable question, with the R1–R6 tests applied before any formal work.

## 7. Status

- **Proved or classical:** the statements on products of integers, Jacobi sums, powering, Stickelberger and Weil's Hecke characters.
- **Reasonable deductions:** the general zero-blindness of exact identities (§1, via the explicit formula), the need for a Frobenius action on places (§3), and the three-component minimal structure.
- **Hypothesis:** that a symmetric-power or Rankin–Selberg engine could replace the theta correspondence.
- **New mechanism for RH:** none.
