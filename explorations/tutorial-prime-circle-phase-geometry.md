# What the relative angle tells you

In Zeta Cheng's common-origin construction a point on the \(p\)-circle marks \(n\bmod p\). The chord from the start vanishes at multiples of \(p\). At other positions the normalized chord has angle \(\pi/2+\pi r/p\), where \(r\) is the residue. Removing the chord length puts all surviving phase values on the unit circle. A zero still means at least one tested prime divides the integer.

Consider the 2- and 3-circles. The period is 6, the tested-wheel survivors are 1 and 5, and their phase labels on the twelve-step grid are respectively 5 and 7. Squaring the phase reduces the label modulo 6. It multiplies the original residue by \(B=6/2+6/3=5\bmod6\), up to the constant sign from the two factors. Multiplying back by \(5^{-1}\bmod6\) recovers the residue. This is CRT encoded as an angle.

Moving by \(h\) gives an expected rotation of \(\pi h/p\) on each circle plus a sign change for every time you pass a multiple of \(p\). Across the whole wheel count each tested prime once at each multiple. With both endpoints surviving a step of length 2, the only possible contributions come from primes dividing the midpoint. For the wheel through 5, starts 17 and 29 both survive this step. Midpoints 18 and 30 have respectively two and three tested prime factors, so their signs cancel exactly even though the pair count is positive.

Over an entire period CRT makes the local residues independent. The signed average subtracts wrapping residues from nonwrapping ones. For a long prescribed interval and a polylogarithmic cutoff one can still prove a main term by expanding only the sparse exclusions and sign flips, then bounding the truncation tail. At the much larger cutoff used for actual primality, the same proof does not count the many possible simultaneous exceptions accurately enough.

A circle for \(p^j\) detects the \(j\)-th unit of multiplicity in the prime factorization. Counting those circles on the interior gives the Liouville sign. This differs from the conjugate-fibre parity in the earlier Frobenius orbit model, which acts on orbit labels. Phase cancellation here measures the balance of arithmetic signs; the number of survivors requires its own estimate.

[Exact algebra](prime-circle-phase-square-crt.md) · [Interval proof](prime-circle-short-interval-estimates.md) · [Prime-power scope](prime-power-circles-liouville-parity.md)
