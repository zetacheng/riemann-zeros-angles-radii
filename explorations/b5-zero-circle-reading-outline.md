# Outline — The verified proof seen on the zero circle

*Drafted by Claude (Anthropic, Claude Opus 5.5), 30 November 2026, at Zeta's request: step 2 of the plan "read the proof → interpret it in the zero-circle picture → look for a route without the heavy machinery". This is an outline for a future part of the paper (Part IX). Every section separates **facts of the proof [P]** from **interpretation [I]**. The picture explains; it does not replace any step.*

## 1. The picture, recalled
- **[P]** Each zero gives the point α = b^ρ, with radius b^{Re ρ} and angle γ log b (Part I). RH says that every radius is b^{1/2}.
- **[P]** λ = ρ(1−ρ) has imaginary part −2δγ, so a zero can leave the circle only at height 0 or by making λ non-real (Section 33).
- **[I]** The angle is the spectral degree of freedom; the radius is what must be fixed.

## 2. What the proof measures: only the radius
- **[P]** The proof bounds a positive-weight prime sum from one side. A zero with Re ρ > 1/2 would be a pole to the right, and Landau's theorem excludes it (Section 24). The quantity tested is Re ρ alone.
- **[P]** Every quantity in Theorems A–C is an absolute value: archimedean sizes, p-adic valuations, heights, determinants (Section 30).
- **[I]** The proof listens to the radius and is deaf to the angle. This is why the equidistribution of the angles (Part I) can coexist with the proof without being used by it.

## 3. One circle per prime
- **[P]** At a good prime, the Frobenius eigenvalues of the CM curve lie on the circle of radius √p, fixed by the norm equation ππ̄ = p (Section 27).
- **[P]** At split primes, π lies in K, its angle is free (the Hecke angles), and the divisibility gain is zero.
- **[P]** At inert primes, π is antilinear, π² = −p, the eigenvalues are ±i√p, and the formal group has height 2. All the divisibility comes from these primes.
- **[I] Central statement of the reading.** *The proof uses only the primes whose local angle is frozen, at a quarter turn. There the angle carries no information, and what acts is the local radius √p, through height 2 and the factor p absorbed by the scaling ϖ.*

## 4. From the local circles to the global radius
- **[P]** Frobenius acts on the infinite places of E = K(ζ) (the partners −p^e τ). This turns Legendre's floor into a ramp and produces the residue class n ≡ 1 (mod q₀) and the factor 1 − (n/d) of the detection weight (Section 27; B2.4).
- **[P]** Along the long rows, the archimedean size and the expected divisibility agree up to a leftover that the level N pays, so only the excess of primes survives (Section 27).
- **[I]** The local radii are compared with their expected total. An excess of primes is an excess of local radial constraint, and it makes the global vectors too short.

## 5. Multiplicity and the square root
- **[P]** The chain of m lifts repeats the long-row divisibility m times and divides the error by m (Sections 25, 34). The costs grow like m², so m ≈ √x (Section 31).
- **[P]** The bound is optimal for this statistic because ρ₁ really lies on the circle (round 73).
- **[I]** The precision of the measurement is limited by the points that actually sit on the circle.
- **[I, to be checked]** Is there a geometric meaning of the m repetitions on the circle, comparable to Stepanov's vanishing order? This is a question, not a claim. Earlier attempts to read multiplicity as turns around the circle were rejected (the discussion of "M turns").

## 6. The two sides of the radius
- **[P]** Theorem A bounds the size of the theta jets from above and their divisibility from below. Theorem C bounds the size from below and the divisibility from above (sharpness), and the main amount cancels (Section 29).
- **[I]** The archimedean "radius" of the jets and their p-adic "radii" are each measured twice, in opposite directions. The capacity that the old ledger lacked is this pair: a size that does not see the primes, and a divisibility that is sharp.

## 7. What the picture explains, and what it does not
- **It explains:**
  - why only the radius matters;
  - why the inert primes carry the divisibility;
  - why the detection weight has its shape;
  - why the bound stops at the square root.
- **It does not explain** where the independent lower side comes from: Theorem C's volume through Hecke L-values and the Rallis formula. The circle picture has no counterpart for it yet.
- **[I]** This is exactly the gap that step 3 must address (Section 37, round 93). It is the natural target for a new object.

## 8. Form and length
- One new part of about 6–8 pages, after Part VIII, cross-referencing Parts I, IV, VII and VIII rather than repeating them.
- One figure: the circles of radius √p, with split primes as free points and inert primes at ±90°.
- No new Lean round is needed. The facts used are already in the pinned proof or in v43.
