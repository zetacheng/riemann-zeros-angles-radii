# Common-origin prime circles

## Returns on a common clock

For a finite collection of positive periods \(q\), use one copy of \(\mathbb R/q\mathbb Z\) for each period, identifying the zero classes to form a wedge with basepoint \(O\). The map \(\gamma_q\) is the inclusion of the \(q\)-circle. Its lift to the common real clock takes value \(O\) exactly on \(q\mathbb Z\). Any actual circles through \(O\) can implement the same based loops by an injective parametrization modulo the specified period. Angular speed and the identification of origins together with the common clock define the test. An intersection away from \(O\) of planar drawings has no role in the test.

At integer times simultaneous returns occur exactly on \(T\mathbb Z\), \(T=\operatorname{lcm}_j q_j\). The first positive integer return is \(T\). For powers of pairwise distinct primes \(T=\prod_j q_j\); repeated powers of the same prime contribute only their maximum. This is an exact arithmetic reformulation.

## Translated returns and covers

Write \(R_{q,r}=r+q\mathbb Z\). A finite system \(n\equiv r_j\bmod q_j\) has a solution exactly when \(r_i\equiv r_j\bmod \gcd(q_i,q_j)\) for each \(i,j\). Necessity follows by subtracting two congruences. To see sufficiency, for each prime dividing the periods use the constraint with maximal exponent. The pairwise condition ensures it implies each weaker constraint at this prime. CRT on the maximal powers then yields one class modulo \(T\). The intersection therefore has density \(1/T\) when compatible, and zero otherwise. This applies also to every nonempty subfamily. Inclusion–exclusion with these intersection densities gives the density of the union and its complement, or equivalently counts them on a complete period. A common nonreturn exists exactly when the complement has positive density. The classes \(0,1\bmod 2\) cover every integer despite each being proper. The same phenomenon is possible in a twist space.

## Local places

Over \(\mathcal O_v\), the basepoint is \(0\) in \(\mathcal O_v/\mathfrak p_v^k\). The complete additive dual separates every class from zero. For several finite places of a number field, the reductions of a single global integral element factor through \(\mathcal O_K/\bigcap_v\mathfrak p_v^{k_v}\); distinct-place components then split by CRT. At the same place the strongest depth controls simultaneous zero returns. Shifted targets at that place must agree at the smaller depth. If the global input is fractional, first choose a denominator and transport depths using the corresponding local valuations. The CRT assertion concerns reductions of the same global input, and imposes no relation on values from different embeddings, conductors, or twists without a map identifying their domains. [Round 104 additive character criterion](prime-circle-arithmetic-mapping.md)

## Twist-space return

For the finite ray class model the source is the character parameter \(t\bmod D\), and each return test is reduction of a Fourier sum in the appropriate coefficient field. A zero of such a function can have no translation symmetry. Treat the bad fibres as finite sets and pull each back by its own power map. The ambient period \(D\) gives a finite search space. Frobenius yields a separate multiplicative action on the exponents, which can support counting even when the translated-circle criterion does not apply. [CM parameter and counting theorems](cm-bad-character-counting.md)
