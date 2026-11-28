# Intrinsic compact arithmetic states and convolution stability

Round 50 continues Zeta's compact, cyclically closed arithmetic-space proposal with actual divisor constraints. The v20 phase rotations and the v22 Chebyshev energy retain their respective roles. The question is whether the joint arithmetic information supplies a uniform observation estimate. [Version 20](https://github.com/zetacheng/riemann-zeros-angles-radii/blob/07c25eb01695c2c967da2d71d46ae5b7746b5a8d/paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Version 22](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 49](v22-compact-arithmetic-state.md)

## Compact states with compatible quotients and carries

Write $\Gamma_0=\sum_p\mathbb Z\log p$, $\Gamma=\sum_p\mathbb Q\log p$, and $\theta_\Gamma(t)(\gamma)=e^{it\gamma}$. Give the frequency group the discrete topology. Its dual has the topology of coordinatewise convergence and is compact, since the character equations are closed in the product of circles. The v20 torus is the dual of $\Gamma_0$. Consider the compact cyclic closure
$$
K_{\rm div}=\overline{\{\iota(n):n\in\mathbb Z\}}
  \subset \widehat{\mathbb Z}\times\widehat\Gamma,\qquad
\iota(n)=(n,\theta_\Gamma(n)).
$$
The closure retains correlations among the residue and phase coordinates by construction. The fixed affine maps
$$
(r,\chi)\longmapsto (ar+k,\chi^a\theta_\Gamma(k)),\qquad a\ge1,\quad k\in\mathbb Z,
$$
are continuous and preserve $K_{\rm div}$. They agree with the corresponding integer maps on the dense orbit. This does not require jointly continuous multiplication of two variable states.

There is additional exact structure. For $d\ge1$, let $r_d\in\{0,\ldots,d-1\}$ be the residue of $r\bmod d$, and define the quotient map
$$
Q_d(r,\chi)=
\left(\frac{r-r_d}{d},\quad
 \gamma\longmapsto\chi(\gamma/d)e^{-ir_d\gamma/d}\right).
$$
Division on $d\widehat{\mathbb Z}$ is continuous, and $\gamma/d\in\Gamma$. Both coordinates are continuous, with $r_d$ locally constant. On the orbit this is exactly $\iota(\lfloor n/d\rfloor)$, using the Euclidean remainder even for negative integers. Thus it preserves the closure. The carry identity $Q_d(z+z')=Q_d(z)+Q_d(z')+\iota(\lfloor(r_d+r'_d)/d\rfloor)$ extends from the integers by continuity. Here addition of phase coordinates means multiplication of characters. This provides a compact arithmetic action with fixed division and compatible carries, including the floor maps needed in finite divisor formulas.

The lift strictly refines round 49's affine phase-and-residue closure. The frequency groups on the integer orbit are
$$
(\Gamma_0+2\pi\mathbb Q)/(2\pi\mathbb Z)
 \ \subset\
(\Gamma+2\pi\mathbb Q)/(2\pi\mathbb Z).
$$
These describe the respective duals by the character description of compact cyclic closures: the coordinates generate the character group of the product, and restriction to the orbit closure imposes the relations that vanish on all integers. The inclusion is strict. If $2\pi\notin\Gamma$, use $(\log p)/2$ for any prime. If $2\pi\in\Gamma$, use a prime $p$ outside the finite support of its rational prime-log expression. In either case rational independence shows $(\log p)/2\notin\Gamma_0+2\pi\mathbb Q$. The forgetful map is a quotient onto the old closure, and the projection to the full v20 torus retains the old phase labels. A proper closed subset of that torus cannot contain its entire dense real orbit. Here the extra arithmetic information comes from lifting frequencies and keeping quotient data, with no restriction imposed on that dense orbit. [Round 49 phase-and-residue model](v22-compact-arithmetic-state.md#prime-phases-residues-and-what-actions-extend)

## What the exact divisor equations determine

On a divisor-closed set $S$ of positive integers, write
$$
e(n)=\sum_{d\mid n}a(d)-\log n .
$$
Then, exactly on $S$, one has $a-\Lambda=\mu*e$. Lean checks the local inversion and its zero-defect uniqueness consequence. For a finite $S$, the map from $e|_S$ to $a|_S$ is triangular in the integer order, and both this map and its inverse are continuous in the finite coordinates. Taking an increasing family of divisor-closed truncations gives a compact inverse limit for defect coordinates in any fixed product of compact intervals. In particular the inverse limit of the exact zero-defect fiber consists of the single actual arithmetic profile. Exact identities exclude the earlier amplitude perturbations at the level of coordinates. The singleton conclusion supplies no estimate for its growing block observations. [Lean local inversion and uniqueness](../lean/RiemannResearch.lean)

There is a cross-operation rigidity fact independent of the energy estimates. If $h:\mathbb N_{>0}\to\mathbb R$ is completely additive under multiplication and $|h(m)-h(n)|\le C$ whenever $n\le m\le2n$, then $h(n)=h(2)\log n/\log2$. For fixed $m\ge2$, compare $m^k$ with $2^{\lfloor k\log_2 m\rfloor}$. The bounded difference and complete additivity give
$$
\left|k h(m)-\lfloor k\log_2 m\rfloor h(2)\right|\le C.
$$
Divide by $k$ and take the limit. Thus Archimedean local oscillation and normalization $h(2)=\log2$ select the actual logarithm. Complete additivity alone permits arbitrary choices of $h(p)$, giving the prime-power weights $a(p^k)=h(p)$ by inversion. For a round 45 perturbation which leaves $2$ unchanged and changes some prime $p$, the same comparison has an error growing linearly in $k$. This distinguishes the perturbation through a condition involving the ordinary size order and the multiplicative powers. That condition is verified directly for the actual logarithm.

The phase-covariant law is weaker than the fixed real law when used to constrain phases. For a completely multiplicative unit phase $\lambda(n)=\chi(\log n)$, one has
$$
(\lambda\Lambda)*\lambda=\lambda\log.
$$
The identity holds at every phase, since $\lambda(d)\lambda(n/d)=\lambda(n)$. Lean verifies this twisted divisor sum. The graph of these coefficient profiles and local equations is compact by continuity of all the finite coordinates. It projects onto the whole phase factor. In contrast, requiring the fixed factors $1$ and $\log$ in the untwisted equation forces the actual $\Lambda$. Consequently the round 49 sign twists are compatible with the covariant identity and retain the old large block energies, while the fixed real equation excludes them. [Round 49 phase twists](v22-compact-arithmetic-state.md#finite-observations-and-the-upper-semicontinuity-requirement)

## A local upper-semicontinuous weight and its limitation

Even the exact normalized function $\Lambda(n)/\log n$, for $n\ge2$, has no continuous extension to $K_{\rm div}$. At a prime $p$, take composite integers $n_k=p(1+k!m_k)$ with $m_k\ge1$. For $k\ge p$ the second factor is greater than one and is coprime to $p$, so $n_k$ is not a prime power. Its residues agree with those of $p$ at every fixed modulus eventually. For each $k$, choose $m_k$ so the phase of $p k!m_k$ is within $1/k$ of the identity on the first $k$ frequencies, by recurrence in the compact group of powers of $\theta_\Gamma(p k!)$. Then $\iota(n_k)\to\iota(p)$ while the normalized weight is $0$ on the sequence and $1$ at $p$.

There is nonetheless a natural finite upper-semicontinuous relative weight on the profinite factor. Assign $1$ to a profinite unit, $0$ if two different primes divide the state, and $1/k$ if exactly one prime divides it with exponent $k\ge1$, with value $0$ when that exponent is infinite. The assignment agrees with $\Lambda(n)/\log n$ at every integer $n\ge2$. At a point divisible by $p^k$, the divisibility condition persists on a clopen neighborhood and the relative weight is at most $1/k$. Two distinct divisors persist together, and at a unit the value is already the global upper bound. The infinite-exponent case follows by testing arbitrarily large $k$. Pulling this function back along the residue coordinate gives an actual local upper-semicontinuous weight on $K_{\rm div}$. Its bound is for each site. Squaring the cumulative compensated sum requires the signed cross terms between growing sets of sites.

## Sharp stability loss from finite convolution defects

Summing the exact inversion by the second divisor gives
$$
P_e(x):=\sum_{n\le x}(a(n)-\Lambda(n))
       =\sum_{d\le x}e(d)M(x/d),\qquad
M(y)=\sum_{m\le y}\mu(m).
$$
For integers $X\ge1$, view $e$ on $[1,2X]$ as a finite vector and $P_e$ on $[X,2X]$ as a vector with norm in $L^2(dx/x^2)$. The associated correlation kernel is positive semidefinite:
$$
K_X(d,d')=\int_X^{2X} M(x/d)M(x/d')\,\frac{dx}{x^2}.
$$
Use $M(y)=0$ for $y<1$. This kernel is the Gram form of the truncated divisor responses. The response operator from an $\ell^\infty$ defect to the $L^2$ output has norm of order $\sqrt X$.

For the upper bound, split $x/d$ into dyadic ranges $[2^k,2^{k+1})$. There are at most $x/2^k$ integers $d$ in each such range. The unconditional Mertens estimate gives $|M(x/d)|\ll 2^k e^{-cV(2^k)}$ on the large ranges, where $V(y)=(\log y)^{3/5}(\log\log y)^{-1/5}$; use the trivial bound on the finitely many small ranges. The resulting series is summable, so $\sum_{d\le x}|M(x/d)|\ll x$. Therefore
$$
\|P_e\|_{L^2([X,2X],dx/x^2)}\ll\sqrt X\,\|e\|_\infty.
$$
For the lower bound choose $e(d)=1$ on $3X/4<d\le X$, zero elsewhere. When $X\le x<3X/2$, all selected ratios $x/d$ lie in $[1,2)$, so $M(x/d)=1$ and $P_e(x)\asymp X$ on that interval. This gives the matching lower bound. In particular an ambient stability estimate guaranteeing polylogarithmic block norms for all defects of a given supremum size would require that size to be $O(X^{-1/2}(\log X)^k)$ for some fixed $k$. Neither compactness of the finite input box nor positivity of the response kernel removes this exact amplification. [Mertens input used earlier](v22-chebyshev-low-frequency.md#what-the-möbius-and-prime-power-identities-cancel)

There are two compatible stress tests. First, on successive, widely separated bands $3X_j/4<d\le X_j$, put $e(d)=\epsilon/(j+1)$, with $e=0$ elsewhere. Choose $X_{j+1}>4X_j$ and each $X_j$ arbitrarily large so earlier bands contribute $o(X_j)$ with magnitude at most $\epsilon X_j/[32(j+1)]$ on $[X_j,3X_j/2]$. This is possible by $M(y)=o(y)$ for the finitely many earlier coordinates. The actual Chebyshev residual is also $o(x)$, so impose the same bound on it on this block. The new band's response then gives energies $\gg \epsilon^2 X_j/(j+1)^2$, which can be made larger than any fixed power of $\log X_j$ along the subsequence. The resulting single defect tends to zero and has arbitrarily small supremum norm. Its residual still obeys the qualitative prime number theorem, by splitting the defect at a fixed finite coordinate and applying $\sum_{d\le x}|M(x/d)|\ll x$ to the small tail. This example concerns arbitrary real weights after inversion.

Second, to preserve nonnegative weights supported on prime powers and constant along each chain, retain the earlier perturbation only at primes above a cutoff $P$. The absolute error at each such prime is $(\log p)w(p)$; the induced defect is $\sum_{p\mid n,\ p>P}v_p(n)(\log p)w(p)$. Thus its absolute value divided by $\log n$ is bounded by $\sup_{p>P}w(p)\to0$. Each fixed $P$ still gives the perturbed large-energy asymptotic. This uses a relative convergence condition while preserving the prime-power structure, and it fails the bounded dyadic oscillation of the divisor sum proved above. Exact zero defects eliminate both examples. Uniform closeness of the local laws in these two senses does not produce a uniformly controlled block observation. [Earlier perturbation](v22-affine-chebyshev.md#counterexample-at-the-scale-of-the-known-estimates)

## The observation condition on the actual orbit

There is a failure of direct finite-prime approximation even inside the exact profile. At fixed prime cutoff $P$, $\psi_{\le P}(x)\le\pi(P)\log x$. Thus the omitted positive mass $\psi(x)-\psi_{\le P}(x)\sim x$ uniformly on $[X,2X]$ as $X$ grows. Its squared block norm is asymptotic to $X$. Keeping the full continuous reference while using only finitely many primes also has squared norm asymptotic to $X$. No fixed polynomial factor in $\log X$ makes this a uniform truncation approximation. A high-prime estimate has to subtract or redistribute the reference mass before asking for uniform convergence. In the round 47 factorial formula, fixed quotient and residue operations make the periodic parts of the signed coefficients local on $K_{\rm div}$. For $x=n+t$ with $n=\lfloor x\rfloor$ and $0\le t<1$, the identity $\lfloor(12n+12t)/d\rfloor=\lfloor12n/d\rfloor+\lfloor((12n\bmod d)+12t)/d\rfloor$ separates the fixed quotient and the finite carry for the fractional coordinate. At fixed $d$ its jumps in $t$ are at finitely many endpoints. The number of relevant quotients still grows, and the Mertens responses require a signed bound. The sharp defect loss above does not settle those responses at the exact amplitudes. [Round 47 large divisor problem](v22-multiscale-chebyshev.md#the-remaining-signed-large-divisors)

For clarity, let $z_j$ be the actual dyadic scale labels in any compact lift, with block energies $E_j$. Existence of a finite upper-semicontinuous majorant for $E_j/(1+j)^k$, for some fixed $k$, is equivalent to polynomial boundedness of the blocks. Compactness gives one direction and a constant majorant gives the other. Exact representation is a stronger demand, since it also needs consistent values at repeated labels and limits. Polynomial boundedness of the blocks is equivalent to the §25 cumulative condition after allowing an additional power from summing the blocks. Round 42 gives RH from that condition, and the existing RH Chebyshev estimate gives the converse. Thus the majorant may serve as a target only if independently established from the signed arithmetic correlations. The local compact division structure, rigidity of the logarithmic profile, and upper-semicontinuity of the individual normalized coefficients do not supply that majorant. The unconditional whole-energy bound remains unchanged. [Round 42 criterion](../lean/RiemannResearch.lean) · [Round 49 upper envelopes](v22-compact-arithmetic-state.md#finite-observations-and-the-upper-semicontinuity-requirement)
