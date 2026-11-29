# Proof audit and dependency graph

Round 66 adopts v23 at commit `6b5e1f2` as the formal baseline. The historical section audit below uses version 22, dated 26 November 2026, introduced in commit `0191102`. Round 41 audited the manuscript on `9f0e4e9`, and round 42 verified the §25 implication in Lean. The section numbers below refer to this text. The target is Mathlib's `RiemannHypothesis` for the actual zeta function. The work in the repository supplies the $q=1$ endpoint and finite Perron identities. The paper's reports of external proofs and its numerical tables supply context for this audit. [Current manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) Round 68 uses only v24 at `f638457` for current manuscript claims.

## Dependency graph

Solid arrows below are implications with the indicated evidence. Dotted arrows mark mathematical obligations. The Mellin route isolates residues analytically and avoids a termwise lower bound on the entire zero sum.

```mermaid
flowchart TD
  A["Actual prime powers and von Mangoldt weights"]
  P["Finite Perron shift and signed residues · Lean"]
  X["Normalized Chebyshev fluctuation X"]
  W["Finite residue sum with boundary and truncation terms"]
  E["Polylogarithmic cumulative energy bound for X · open"]
  LF["Polylogarithmic bound below the improved frequency cutoff · open"]
  MV["Polylogarithmic weighted variance at a fixed relative interval length · open"]
  DE["Finite damped square energy at every positive rate"]
  M["Mellin continuation to Re s > 1/2"]
  B["One-sided prime-error bounds for every θ > 1/2"]
  H["Mathlib RH"]
  S["Prime phase, Cayley, martingale and shift models"]
  V["Auxiliary radial energy and reflection · Lean"]
  R["Independent positive spectral realization with every zero mode · open"]
  D["Positive-real completed response · classical equivalence"]
  GS["Relative-residual unitary sphere · round 48 analysis"]
  GE["Exact conserved discounted energy and complement"]
  GA["Affine invariant metric on the finite core · Lean for real kernels"]
  GO["Polynomially bounded undamped observation of the actual state · open"]
  TP["Prime-phase, profinite-affine, and local-profile compact states"]
  TU["Finite upper-semicontinuous energy readout with bounded or polynomial gain · open"]
  DI["Compact residue and phase lift with quotient and carry maps"]
  RI["Rigid logarithmic convolution profile · Lean local inversion"]
  CK["Causal kernel and fine martingale transfer · round 51"]
  CO["Polylogarithmic coarse smoothed energy bound · open"]
  HO["Mangoldt convolution powers and signed reciprocal hierarchy"]
  HR["Repeated filter energy partition with all exits · Lean scalar identity"]
  AC["Density-window projection with summable fine loss · round 53"]
  CC["Polylogarithmic cumulative density-cell means · open"]
  HC["Nested cell means with summably bounded finer levels · round 54"]
  AN["Invertible arithmetic tree and graph residuals · round 55"]
  AB["Factorial spectrum and complete parity-orbit capacity · round 56"]
  AD["Delayed charge accounting and centered-source jump cancellation · round 57"]
  AG["Sharp absolute grouping envelope and signed spectral gap assessment · round 58"]
  CD["Arithmetic energy balance and detection-preserving dissipation · round 59"]
  TY["Centered Type II low-frequency square · round 60 open estimate"]
  FQ["Subexponential fresh Chebyshev block energies · open"]
  GZ["Zero cumulative logarithmic energy growth · Lean criterion"]
  QE["Fixed Chebyshev energy exponent · round 61"]
  ZF["Corresponding right-hand zero-free half-plane"]
  E8["E8 Gaussian control and integral shell moments"]
  HM["Integer height budget · Lean"]
  DT["E8 Mellin detector · analytic identity"]
  SL["Zero-detecting nonzero minor with uniform height surplus · open"]
  VD["Vandermonde layers and scaling balance · Lean"]
  GR["Shell Gram rank and fixed-degree residual height · round 62"]
  CP["Cusp complement with full rank and local Smith filtration · round 62"]
  SM["Exact coefficient transfer to smoothed von Mangoldt data · round 62"]
  WC["Normalized circle and faithful pair of primes · Lean"]
  TR["Continuous smoothed trace with exact rightmost rate · round 63"]
  MQ["E8 Mellin ideal quotient with zero jets and dilation · round 63"]
  FT["Local E8 Fourier tower and group-ring Frobenius · round 63"]
  DM["Primitive minor in the full integral dilation orbit · round 63"]
  NB["Independent subexponential bound for the same zero modes or exact trace · open"]
  ER["Euler-regularized theta preserves the zero divisor · round 64"]
  LC["Unitary critical L2 quotient is zero · round 64 obstruction"]
  JB["Analytic-band Hilbert quotient retains every finite jet prescription"]
  EV["Nonzero exact and approximate spectral readout inequalities · Lean"]
  CB["Strict dyadic prime factors and circle constant term · round 65"]
  FC["Higher Frobenius constant-term congruence · round 65"]
  HK["Shifted Hankel family recovers primes with log 4 cost · obstruction"]
  LL["Height-two normalized inverse log and conditional B4 weight · round 65"]
  GH["Uniform dyadic height certificate with increasing shared multiplicity · open"]
  LG["Signed Landau test for smoothed or unsmoothed Mangoldt error"]
  PL["Rational product formula and closed impulse · Lean"]
  RE["Reflected log radii and reciprocal determinant-one example · Lean"]
  BH["Twisted lemniscate satisfies B4 in all degrees · written, round 66"]
  MH["Mixed Hankel exact valuations and full restoration cost · obstruction"]
  DY["Right-hand pole forces excess dyadic prime mass along a sequence"]
  CAP["Certified nonzero object with same-prime gains exceeding full capacity · open"]
  HF["Backward heat for completed xi · classical"]
  HCOL["Isolated real collision preserves multiplicity and splits tangentially"]
  NV["Exact conjugate-neighbour sign and expanding inner quartic pair · Lean"]
  HKF["Finite unweighted radial square decreases, weighted sign can fail"]
  HS["Ordinary heat cannot fix the complete xi divisor · written"]
  IF["Intrinsic arithmetic fixed point with independently strict radial law · open"]
  CS68["Exact target Smith profile of mixed Hankel family · written"]
  CQ68["Selective integer quotient retains target multiplicity · round 68"]
  CN68["Height-two exact Gauss profile and B4 jet transfer · round 68"]
  CG68["Fixed CM coverage limit and compatible finite lattice gluing · written"]
  CH68["Full-rank prime-sensitive image with independently controlled height · open"]
  HX["Compact and adelic Haar Fourier isometries · round 64"]
  VT["Exact prime trace in a weighted translation space · round 64"]
  A --> P
  A --> X
  P --> W
  X -->|"finite contour representation with remainder"| W
  W -.->|"uniform control including cross terms"| E
  X -.->|"arithmetic estimate of the actual aggregate"| E
  LF <-->|"taper and unconditional frequency tail · analysis"| E
  MV <-->|"weighted translation at fixed scale · round 44 analysis"| E
  E -->|"§25 exponential damping · Lean"| DE
  DE -->|"absolute logarithmic integrability · Lean"| M
  H -->|"Chebyshev error bound with arbitrary positive epsilon · Lean"| DE
  M <-->|"Lean"| H
  B <-->|"Lean"| H
  E -.->|"separate pointwise bridge if used directly"| B
  A --> S
  S --> V
  S -.-> R
  R -->|"conditional on complete faithful modes"| H
  D <-->|"§30 and classical criterion"| H
  A -->|"unconditional prime number theorem and translation"| GS
  GS -->|"fixed contractive masks"| GE
  S -->|"translation and all integer dilations"| GA
  GS -.->|"control the gain when undoing the discount"| GO
  GA -.->|"estimate on the arithmetic orbit despite ambient large gain"| GO
  GO -->|"invariant or slowly growing metric bounds the observed blocks"| E
  A -->|"prime phases, residues and relative residual"| TP
  TP -.->|"signed undamped observation near limit points"| TU
  TU -->|"compact upper bound and block summation"| E
  TP -->|"rational prime-log frequencies and compatible Euclidean quotients"| DI
  A -->|"exact signed divisor equations"| RI
  DI -.->|"uniform control after growing cutoffs"| TU
  RI -.->|"actual signed high-prime and large-divisor tails"| TU
  RI -->|"signed logarithmic convolution"| CK
  CK -.->|"signed cross-prime and large-divisor estimate still needed"| CO
  CO -->|"unconditional decaying reconstruction loss at growing resolution"| E
  RI -->|"higher Dirichlet powers and derivatives of the exact inverse"| HO
  CK -->|"convolution kernel repeated at controlled rates"| HR
  HO -.->|"independent additive correlation estimate"| CO
  CK -->|"weighted density cells and short-interval upper sieve"| AC
  AC -.->|"coarse means retain the signed divisor Gram form"| CC
  CC -->|"summable unconditional fine energy"| E
  AC -->|"deterministic nesting and short-interval second moment"| HC
  HC -.->|"signed retained means include the common mode"| CC
  HC -->|"keep the mean and all signed transitions"| AN
  AN -.->|"normalized graph preserves the common mode"| CC
  AN -->|"exact causal inverse and signed source"| AB
  AB -.->|"incomplete boundary and signed inter-orbit estimate"| CC
  AB -->|"same divisor orbits and exact delays"| AD
  AD -.->|"pending charge and remaining coprime routes"| CC
  AD -->|"uniform orbit tails and full centered-source energy"| AG
  AG -.->|"linear and low-middle estimates still allow exponent one"| CC
  AG -->|"retain pole detection under irreversible observation"| CD
  CD -.->|"true signed memory exchange requires independent absorption"| E
  CD -->|"centered divisor split with controlled Type I and high bands"| TY
  TY -.->|"subpower signed bound still required"| FQ
  FQ -->|"actual damped recurrence and interval sums · Lean"| GZ
  GZ <-->|"positive damping at every rate · Lean"| DE
  TY -.->|"fixed power saving would establish a quasi-RH bound"| QE
  QE -->|"Mellin pole test · analytic exponent bridge; weighted square in Lean"| ZF
  ZF -->|"truncated Perron with arbitrarily small loss · analysis"| QE
  E8 -->|"weighted and unweighted level-one series"| DT
  E8 -->|"integer moments and local valuations"| HM
  E8 -->|"shell evaluations and spherical design"| GR
  VD -->|"exact low-order cross-shell determinant"| HM
  GR -->|"saturation and residual cost for fixed columns"| HM
  E8 -->|"explicit order-eight cusp component"| CP
  CP -->|"rank five with controlled local invariant factors"| HM
  DT -->|"integral convolution and exact recovery of weights"| SM
  SM -.->|"right-hand zero must force jets in the same nonzero image"| SL
  HM -.->|"independent local gain greater than total size after normalization"| SL
  SL -.->|"a verified nonzero obstruction would exclude the input zeros"| ZF
  A -->|"explicit formula with fixed tests and bounded offsets"| TR
  DT -->|"closed Mellin ideal and holomorphic division"| MQ
  MQ -->|"generator and time eigenvalues with zero multiplicity"| WC
  E8 -->|"additive finite quotients and character duals"| FT
  E8 -->|"integral theta dilations have unit determinant on selected coefficients"| DM
  FT -.->|"need normed arithmetic-to-spectral intertwining"| NB
  MQ -.->|"product topology has no global power estimate"| NB
  TR -.->|"independent arithmetic upper bound still required"| NB
  NB -->|"conditional individual-mode or cancellation-safe trace bound"| H
  DT -->|"boundary cancellation by E(E+4)"| ER
  ER -->|"Mellin multiplier is nonzero almost everywhere"| LC
  ER -->|"interior evaluations retain the zero modes"| JB
  JB -->|"normalized dilation with every finite jet retained"| MQ
  JB -.->|"need a bound below the exponential ambient width"| NB
  FT -->|"consistent Haar completions and restricted product"| HX
  HX -.->|"no comparison with the same complex zero mode"| NB
  TR -->|"prime formula defines a fixed Sobolev vector"| VT
  VT -.->|"tested vector grows at the original rightmost rate"| NB
  EV -->|"sufficient once the total cost has sublinear log"| NB
  A -->|"central binomial primes and exact circle integral"| CB
  CB -->|"constant-term reindexing and coefficient lift"| FC
  CB -->|"moment determinant with restored dyadic prime factors"| HK
  FC -.->|"separate prime congruences lack a shared height bound"| GH
  LL -.->|"require a common nonzero arithmetic lift retaining the local gain"| GH
  GH -->|"conditional strict-interval bound and prime-power accounting"| LG
  LG -->|"nonzero Mellin residues force the conditional cutoff"| ZF
  WC -->|"logarithmic derivative and reflection"| RE
  PL -.->|"signed balance supplies no individual radial bound"| RE
  CB -->|"both endpoint weights with integral coefficients"| MH
  LL -->|"Le12 and Le14, addition kernel and tame projection"| BH
  LG -->|"one-sided test and dyadic summation in the contrapositive"| DY
  CB -->|"prime mass occurs on the same binomial integer"| DY
  DY -.->|"current height has linear unused capacity"| CAP
  BH -.->|"require simultaneous local lifts and compatible global rank"| CAP
  MH -.->|"even minimal integer restoration exceeds the target coefficient"| CAP
  CAP -->|"conditional one-sided capacity certificate"| LG
  WC -->|"heat-coordinate conversion of collision and angles"| HCOL
  HF -->|"Weierstrass factor and heat equation"| HCOL
  HF -->|"root velocity and symmetric summation"| NV
  NV -->|"pair antisymmetry and separate weight transport"| HKF
  HF -->|"even Hadamard products and Fourier injectivity"| HS
  HS -.->|"an intrinsic evolution needs a different fixed-point mechanism"| IF
  PL -.->|"signed place balance does not determine the radial law"| IF
  IF -->|"conditional strict radial law at a faithful fixed point"| ZF
  MH -->|"entry divisibility and determinant force local Smith exponents"| CS68
  CS68 -->|"edge restoration and factorial gcd preserve target exponents"| CQ68
  CQ68 -.->|"complete budget tracks the original dyadic prime error"| CH68
  BH -->|"iterate multiplication and pull back integral mixed jets"| CN68
  CN68 -.->|"global comparison must respect local coordinates and coverage"| CG68
  CG68 -.->|"index alone does not bound surviving image rank and size"| CH68
  CH68 -->|"conditional certificate meets the required budget"| CAP
```

Here $X(u)=e^{-u/2}(\psi(e^u)-e^u)$. The missing estimate is on **this** fluctuation or a proved equivalent arithmetic transform. Round 42 checks the change of variables $x=e^u$ and proves that a cumulative bound $\int_{\log 2}^{L}|X(u)|^2\,du=O(L^k)$ for any fixed nonnegative integer $k$ gives finite damped square energy at every rate $\delta>0$. The proof bounds each unit interval by the cumulative mass through its right endpoint and sums after exponential damping. The inequality $|X|\le 1+X^2$ gives absolute integrability of the logarithmic Mellin integrand. For each point in $\Re s>1/2$, one chooses a positive damping rate smaller than its distance to the critical line, then applies the existing Mellin analyticity theorem. A direct energy-to-pointwise implication needs additional information about the arithmetic fluctuation.

The Lean theorem `riemannHypothesis_iff_chebyshevWave_damped_energy` also gives the reverse direction for damped energy. The existing Chebyshev bound under RH, with exponent $1/2+\delta/4$, makes the damped square bounded on the tail by a constant times $e^{-\delta u/2}$. This converse concerns integrability at each fixed rate. A polynomial cumulative bound would require additional control as the rate tends to zero. In particular, for $L\ge\log 2$, the damping factor $e^{-u/L}$ is at least $e^{-1}$ on $[\log 2,L]$. Thus $\int_{\log 2}^{L}|X(u)|^2\,du\le e\int_{\log 2}^{\infty}|X(u)|^2e^{-u/L}\,du$. A bound of order $\delta^{-k}$ for the damped integral as $\delta\downarrow0$ would supply the polynomial cumulative bound.

The alternative spectral route needs an independent construction from the integers and archimedean data, a positive invariant norm, and a faithful correspondence with every nontrivial zero, including its multiplicity. The arithmetic route can bypass a spectral realization entirely. Neither route needs the precise von Koch logarithmic power for the $q=1$ target.

## Classification

**Lean** means the stated part follows from named declarations in [RiemannResearch.lean](../lean/RiemannResearch.lean). **Known** denotes a classical result or a standard mathematical deduction with its usual hypotheses. **Model** denotes a paper construction or calculation whose stated form is not yet formalized here. **Gap** denotes an unproved claim, missing estimate, or empirical inference. **Circular** marks using an RH-equivalent or RH-assuming statement as an independent premise for RH. **Data** marks finite experiments or externally reported results. A row may contain distinct claims with distinct statuses.

| v22 location | Mathematical claims and status | Role or limitation |
| --- | --- | --- |
| §1 | **Known** finite-field Frobenius interpretation. **Model** applying the circle picture to the integers. | The analogy motivates the question of a number-field realization. |
| §2.1 | **Known** Riemann–Siegel phase and Riemann–von Mangoldt count, with the argument and ordinates at jumps interpreted in the usual convention. **Known** off-line examples with functional-equation symmetry. | A phase law and functional equation allow off-line zeros. |
| §2.2 | **Known** modulus and argument of $b^\rho$, reflection across the circle, and the finite-field period and reciprocal coordinate. **Data** wrapped-angle bins. | The modulus criterion is an encoding of the target. Reflection by itself pairs opposite offsets. |
| §2.3 | **Known** Li's criterion and the unit-circle image. **Model correction** the side-to-region direction for the stated coordinate is reversed, as derived below. | Positivity of all Li coefficients is already an equivalent criterion. |
| §3 | **Known** Weil explicit formula and Gaussian transform, hence Gaussian contributions at prime powers with the stated weights. **Model/Data** reverse trace, tail estimate from density, peak detection and agreement with the finite sample. | A bound from replacing counts by mean density is a numerical estimate unless the replacement error is bounded. The trace equality requires the full test class and zero sum. |
| §4 | **Model** jitter, random null, synthetic reflected pairs, and $\cosh(\delta t)$ envelopes at fixed heights. **Known** classical amplitude and oscillation results. **Gap** turning a single-mode envelope into a bound for the total. | Synthetic reflected pairs allow off-line modes. A finite observation window cannot exclude arbitrarily small offsets. |
| §5 | **Known** unfolding, pair correlation in its proved range, and Landau's fixed-$x$ sum. **Data/Gap** finite GUE comparisons and unproved general spacing assertions. | A real-ordinate cosine average uses the critical-line restriction. Prime powers include composite prime powers, so the final comparison should say bases that are not prime powers. |
| §6 | **Known** pole terms, archimedean contribution, trivial zeros, Mellin convolution and Weil's full positivity equivalence. **Data** background table. **Circular** treating full Weil positivity as already supplied by symmetry or finite checks. | The reflected-pair term is a cross product. The sign of the full form requires all modes and admissible tests. |
| §7 | **Known** Hlawka equidistribution and cited refinements for wrapped heights. **Data/Gap** finite bins and Poisson-like local gaps. | Equidistribution controls a marginal law and does not imply a spacing law or identify radii. |
| §8 | **Known/Model** Fourier transforms, explicit-formula matrix and conditional Gram positivity. **Data** near-null eigenvectors and ordinate recovery. **Gap** full-space coercivity or absence of a gap in a specified norm. | Finite numerical positivity and agreement with a zero sample leave the uniform theorem open. The conclusion's gap language must retain §8's qualification. |
| §9 | **Known** classical annulus criterion and Frobenius trace formula. **Lean** the critical exponent case with every positive epsilon, from RH and back via the one-sided criterion. **Known/Model** generating-function argument for a finite spectrum and reflected roots of (T^2-7T+7). **Data** finite turning. | Positive integral counts with divisibility can coexist with off-circle roots. The uniform amplitude bound, including cancellation, is the input that forces the radius. |
| §10 | **Known** finite-field Stepanov argument, degree bound and Frobenius identities. **Model/Data** the explicit linear systems and tested auxiliary polynomials. **Gap** nonvanishing for parameter-count-only examples and an integer analogue. | A nonzero vector of coefficients need not give a nonzero auxiliary polynomial. |
| §11 | **Data** reported quasi-Riemann estimates and comparison-system optimality. **Model** algebraic reproduction of the stated recursion and fixed point. | The external analytic arguments and announcements are not premises of the local proof. |
| §12 | **Known** cited spectral realizations in their own spaces. **Model** requirements for a new operator. **Gap** a natural positive realization, spectral mapping with proper domain/completeness, and any GUE conclusion. | Exponentiating actual eigenvectors is valid when the operator is defined on them. An unrestricted assertion about the full spectrum of an infinite-dimensional semigroup needs separate hypotheses. Exact trace identity is not a proof of GUE. |
| §13 | **Known** rational independence of prime logarithms and finite-dimensional phase density. **Data/Gap** approximate return times and high-dimensional extrapolation. | Approximate periods do not yield exact identities or derivative vanishing. |
| §14 | **Known** one-prime geometric/logarithmic series and Euler-product absolute convergence for $\sigma>1$. **Data/Gap** finite critical-line behaviour and any inference of continuation or control from that truncation. | The pole accounts for a main term, and does not provide a general cancellation estimate. |
| §15 | **Known** character orthogonality as a sum over residue classes and the positive-weight amplifier inequality. **Data** concentration around the diagonal. **Gap** uniform off-diagonal cancellation. | The criterion for exact equality is zero **net** cross term. Collision-free labels are sufficient. The `LP<q` rule needs the actual prime-power cutoff and product multiplicities, as explained below. |
| §16 | **Known** Landau–Page and the cited low zero for $q=163$. **Data/Gap** extremes and discrimination of slow waves from off-line growth. | Small finite-window error or a rare outlier does not identify a zero's real part. |
| §17 | **Known** zero counts, de Bruijn–Newman threshold, Rodgers–Tao, and Lee–Yang under ferromagnetic hypotheses. **Data** sign-change computations and finite-cluster flow. **Gap** full-flow extrapolation, general small-gap heuristic and an arithmetic Lee–Yang contraction. | Palindromic symmetry survives off-circle Ising examples. The heat-flow theorem alone does not force real zeros at $t=0$. |
| §18 | **Data/Gap** observed amplification and projected infinite-dimensional conclusions. | A uniform estimate for off-diagonal terms remains missing. No implication from those experiments to the quasi-Riemann exponent or to RH is used. |
| §19 | **Data** paper's reports about external verification and its interpretation of the unsigned guide. | No external theorem export or checker run was independently audited here. The reported theta-lift, slope and Iwasawa inputs are excluded from the dependency graph. |
| §20 | **Lean** $q=1$ one-sided criterion in both directions, including pole signs, Landau step and reflection. **Known** character orthogonality and the classical family argument; the $q>1$ formalization and sharp von Koch bound are outside the current target. **Model/Data** chain-cost optimization, finite comparisons and toy arithmetic engines. **Gap** a bound from the actual integers. | The criterion consumes the bound. Toy linear multiplicity is not a bound on the original statistic. |
| §21 | **Known** Legendre, Stirling, binomial valuations, factorial Chebyshev identity and Möbius inversion. **Model/Gap** optimizing the proposed $x/M+M\log x$ budget. | The proposed budget is an input. Möbius signs survive the factorial rewriting. |
| §22 | **Known/Model** Möbius phase and parity projections, even Fejér filter, phase Euler product and endpoint identities. **Known** square-free count and classical Mertens criterion. **Circular** the critical-exponent error for the positive endpoint combination is equivalent to Mertens cancellation. | The leading square-free term is nonnegative but subtracting it leaves the original difficulty. |
| §23 proposition | **Known/Model** finite ratio, meromorphic ratio $\zeta(2s)/\zeta(s)^2$, Hilbert–Schmidt threshold, nonvanishing regularized factors and the odd-power series extending to $\Re s>1/3$. **Gap/Circular** independent control of the removed $P(s)$. | The quadratic determinant leaves out exactly the first-order term tied to zeta zero singularities. Finite `det(U*U)>0` is automatic for invertible $U$. |
| §24 | **Known/Model** finite orthogonality and Besicovitch convergence of prime sums and fixed derivatives. **Gap** local limit or transform information. | Taking the long-time average at fixed cutoff does not commute with the uniform finite-window limit needed for the actual fluctuation. |
| §25 proposition and preceding identities | **Model** damped oscillator identity for a prescribed mode. **Known** unitary translations with continuous spectrum and no (L²) eigenfunctions. **Lean** strict nonconservation for a reflected off-line pair, exact finite Perron residue normalization, the cumulative energy implication to RH, and equivalence of damped square integrability at every positive rate with RH. **Gap** the unconditional cumulative bound for actual $X$. | Translation and positive energies of prescribed modes supply no bound on the full arithmetic fluctuation. A separate arithmetic estimate must establish the energy criterion. |
| §26 proposition | **Known/Model** multinomial moment formula, $m!$ bound, fourth moment, and fixed-$m$ Besicovitch convergence. | Unique factorization selects exact resonances for any RH status. It gives no uniform finite-window estimate. |
| §27 | **Known/Model** sinc kernel, (N^{-m}) separation bound and reference-density subtraction. **Gap** cutoff-uniform near-resonance and signed residual-energy control. | Reference subtraction does not preserve positivity as an order property. Independent estimates of the actual residual are needed. |
| §28 proposition | **Known/Model** hyperbolic invariant and indefinite metric; the positive invariant metric exists exactly at zero offset. **Lean** direct strict growth of the positive sum under a nonzero offset. **Circular** imposing the positive metric on the actual zero modes without independent construction. | A positive metric for the diagonal model determines the offset by an elementary diagonal entry. |
| §29 | **Known** Bochner/RKHS implications under continuity and positive definiteness. **Model** prime-log correlation kernel. **Gap** common realization or pole correspondence with all zeta zeros. | Its Bochner support is the prime logarithms. Membership of a positive measure on a real frequency space alone has no implication for a different spectrum. |
| §30 proposition | **Known** odd completed logarithmic derivative, paired Hadamard expansion with multiplicity, positive-real criterion and RH-conditional Gram representation. **Lean** analogous local logarithmic derivative pole calculation for zeta and arithmetic `−ζ′/ζ` identity in the convergent half-plane. **Circular** importing global positive real part or the RH-conditional Gram representation into the converse. | A true off-line zero yields a real-part sign failure near its pole. A proof must derive passivity for the completed function without assuming a real-ordinate representation. |
| §31 | **Known** free abelian valuations, compact product characters, dense finite projections and Haar orthogonality. | All hold without conditions on zeros. |
| §32 | **Known/Model** contractive prime factors, Cayley positivity and reciprocal-prime summability threshold. | The threshold comes from $p^{-2\sigma}$ and the prime series. No spectral restriction follows. |
| §33 | **Known/Model** finite positive sums, divergence of the infinite background and normal convergence after removing linear terms. **Gap** passivity-preserving composition and identification of the completed response. | Even at one prime the subtraction can make the real part negative. |
| §34 | **Known/Model** pointwise unitary dilation, two-port formula, independent product, Poisson-kernel martingale, second moments and their cutoff threshold. **Gap** coherent composition or quantitative passage from product Haar to the actual one-parameter orbit. | Pointwise unitarity does not give holomorphic dependence or an arithmetic spectral identity. |
| §35 | **Known/Model** repetition weights and `Λ(n)²` norm identity, subtraction of higher repetitions and double-pole expansion. **Lean** von Mangoldt series identity for the first moment. **Gap** positivity after subtraction and identification with the actual $X$. | The divergence at $2\sigma=1$ comes from the pole. Comparing an auxiliary weighted Dirichlet mean with time energy requires a new theorem. |
| §36 | **Known/Model** oscillator partition function and regulator, pair modulus identity and PNT curvature. **Lean** v22 inclusive radial sum, reflection, nonnegativity through the existing pilot, and divergence exactly for nonzero offset. | The auxiliary energy contains a free real variable and prime data. It assigns a divergent energy to an arbitrary nonzero offset regardless of whether zeta has that offset. |
| §37 | **Known/Model** spectral projection limit to the zero eigenspace for a self-adjoint operator. **Gap** realization and embedding of actual zeros. **Lean/Circular** finiteness at every nontrivial zero is exactly RH. | The projection may be zero, and its existence does not establish that every zero lies in its image. |
| §38 | **Known/Model** prime-shift and adjoint relations, domains, Robertson bound, vacuum variances and their cutoff threshold, radial variance identity. | The basis starts at $n=1$. These identities test arithmetic operators, even in a counterfactual world with off-line zeta zeros. |
| §39 | **Known/Model** simple diagonal spectrum, occupation uniqueness and the commutant obstruction. | Exact conservation of the single logarithmic observable freezes occupation transfer in this representation. |
| §40 | **Known/Model** diagonal constraint space, paired shifts, invariant evolution, normalized Dirichlet vector, variance/covariance, divergence and weak limit. **Lean** only scalar variance cancellation in the pilot. | The equality of occupations is imposed by the choice of state. The divergence threshold is a Dirichlet norm threshold. |
| §41 | **Known/Model** finite interaction commuting with the difference observable. **Gap** canonical couplings, identification with zeros, conservation of the sum, and any chaos or GUE theorem. | The interaction preserves a deliberately chosen constraint. It does not impose it on the actual zeta spectrum. |
| §§42–43 | **Data** summary, reproducibility and finite-window qualifications. **Gap** universal positivity or spectral-gap statements when read beyond their qualified numerical scope. | The manuscript's external reports and analogies are not new proved inputs. |

## Counterexamples and corrections

1. **Li coordinate in §2.3.** For $\rho\ne 0$,
   $$
   |1-1/\rho|^2-1=\frac{1-2\Re\rho}{|\rho|^2}.
   $$
   The left half of the strip maps **outside**, the right half **inside**. Use those directions for the stated coordinate, or use its reciprocal where defined. The unit-circle identity is unchanged. The orientation noted again in round 63 remains queued for the next formal manuscript revision. v22 was kept unchanged in round 64. v23 at `6b5e1f2` corrected these directions.
2. **Reflection versus conservation, §§25, 28 and 36.** For any $a\ne0$ and $u\ne0$, $e^{2au}+e^{-2au}>2$. The difference of squares of the sum and difference is still $4$, so the indefinite invariant is compatible with genuine growth of the positive sum. The Lean declaration `reflected_pair_energy_gt_initial` checks the strict inequality for arbitrary real $a,u$. This is a model counterexample to an implication from symmetry, with no assertion that the chosen pair consists of zeta zeros.
3. **Cumulative energy versus pointwise size, §25.** A test function taking value $e^j$ on $[j,j+e^{-4j}]$ for positive integers $j$, and zero elsewhere, has finite integrated square, yet has exponentially high spikes. Tent-shaped versions are continuous and have the same obstruction. Thus a direct bound on the pointwise error from cumulative energy needs an arithmetic or regularity argument. The Mellin proof avoids that inference.
4. **Cross terms, §§15, 26 and 27.** Put coefficients $1,i$ on two distinct labels in one residue class. For these coefficients the class contribution has squared modulus $2$, which equals the sum of the two squared moduli even though there is a collision. Replace $i$ by $1$ and the class contribution is $4$; replace it by $-1$ and it is $0$. The exact equality criterion in §15 is zero total real cross term. For the amplifier, labels include `ℓ p^k`; an upper bound by `LP` requires $k=1$ or a cutoff on $p^k$. Equal integer products such as `2·3 = 3·2` must be grouped even below modulus $q$. In the prime Fourier model distinct frequencies may be arbitrarily close as the product cutoff grows. A fixed-window bound needs quantitative control of the sinc terms, independently of exact infinite-time orthogonality.
5. **Subtracted passivity, §§32–33.** With a real negative $r=-1/2$, the Cayley factor is $1/3$ and its centered value is $-2/3$. With $r=i/2$, the real part of $2r^2/(1-r)$ is $-2/5$. Both choices are achievable by the phase of one prime with modulus $1/2$. The subtraction cannot be taken as a positive-real operation.
6. **Spectral inclusion and imposed constraints, §§29–30 and 37–41.** A stationary Gram kernel with one prime frequency exists without any information about zero locations. For $Q\lvert m,n\rangle=\log(m/n)\lvert m,n\rangle$, restricting the state to the diagonal forces variance zero for every admissible parameter, even if the actual zeta zeros had nonzero radial offsets. Equality of the constraint coordinate with those offsets would be a new theorem about a common realization. The Lean equivalence `riemannHypothesis_iff_finite_primeRadialEnergy_at_zeros` makes the circular use of finite energy at all zeros explicit.

## What the finite Perron identity supplies

The [round-40 shift](../lean/RiemannResearch.lean) is unconditional for a finite rectangle whose boundary avoids the zeros. In vertical units, moving left gives the main term and the signed sum `−mρ x^ρ/ρ`, with the left edge and two horizontal edges retained. At $x=e^u$, multiplying an individual residue by $e^{-u/2}$ gives the exact modulus
$$
\frac{m_\rho}{|\rho|}\exp\big((\Re\rho-1/2)u\big).
$$
This is `norm_normalizedPerronZeroResidue` in Lean. The positive multiplicity and a positive radial offset give divergence of this single modulus, as checked by `norm_normalizedPerronZeroResidue_tendsto_atTop`. At fixed height the sum is finite. An estimate for the squared modulus of that sum as the height grows requires its cross terms and the boundary/truncation terms. The nonnegativity of the auxiliary radial sum is a separate statement about prime-indexed weights.

The next mathematical obligation for the arithmetic route is an **unconditional** energy estimate for the actual fluctuation. In a finite Perron approach, it must control the cross terms together with boundary and truncation errors uniformly in the required range. Any estimate of the damped energy at every positive rate needs an independent arithmetic derivation because that finiteness is itself equivalent to RH. An independent functional or positive-real proof can replace this route if it establishes the necessary arithmetic identity without borrowing the zero locations.


Round 43 expanded the actual Chebyshev energy into a finite arithmetic double sum, its mixed term with the continuous main term, and the interval length. The centered version reduces the real-variable estimate to weighted additive correlations. A tapered Fourier decomposition bounds the high-frequency tail and identifies the compensated low-frequency integral still requiring control. The zero-constraint projection in §40 retains only the integer diagonal, while the energy uses overlaps of distinct cumulative indicators. [Round 43 arithmetic analysis](v22-chebyshev-energy.md)

Round 44 used the unconditional multiplicative Selberg integral to improve the high-frequency cutoff, and identified a fixed-scale short-interval variance bound that is equivalent to the full energy criterion. The continuous background has an exact mixed kernel, which fails the phase invariance of the scalar pairing associated with §40. The signed low-frequency estimate remains open. [Round 44 low-frequency analysis](v22-chebyshev-low-frequency.md)

Round 45 obtained exact additive gap decimation for the affine shifts and realized the triangular kernel as a positive operator. The actual prime-power support gives residue restrictions, including an odd-gap bound. A perturbed prime-power sequence obeys those restrictions and the unconditional short-interval bounds used in round 44, while its compensated low-frequency energy exceeds every polylogarithmic bound. This isolates the need to use the exact logarithmic amplitudes in mixed correlations. [Round 45 affine analysis](v22-affine-chebyshev.md)

Round 46 expanded adjacent dyadic energy differences into boundary values, main-term pairings and signed correlations. Exact decimation separates the power-of-two contribution. The diagonal has polynomial cumulative size, and a centered factorial convolution controls its small-divisor part. An exact backward transfer and a geometrically weighted telescoping sum follow from the unconditional prime number theorem. The remaining signed large-divisor and mixed-scale terms have no polynomial cumulative bound here. [Round 46 dyadic analysis](v22-dyadic-chebyshev-transfer.md)

Round 47 formalized absolute backward reconstruction for every scale greater than one, using an explicit unconditional prime number theorem envelope as a premise in Lean. The joint dilation difference at scales 2 and 3 cancels the main and constant terms in the factorial kernel. Reduced rational frequency separation gives bounded block energy for the initial divisors up to the new cutoff. The remaining grouped signed Mertens increments still prevent a stronger bound for the whole energy. [Round 47 multiscale analysis](v22-multiscale-chebyshev.md)

Round 48 tested Zeta’s spherical closure proposal. The actual relative residual gives a common unitary space and an independent nonnegative complement for discounted energy. The affine kernel is rigid on balanced vectors, where even prime-supported tests force increasing cumulative-observation gain. A critical-line zero prevents a compact observation of the weakly null translated states from controlling the undamped energy. Polynomial observation bounds on the actual arithmetic orbit remain open. [Round 48 geometry](v22-arithmetic-metric-closure.md)

Round 49 recorded Zeta’s clarification of spherical closure as compact topology. The affine phase-and-residue closure admits all fixed affine maps, while joint multiplication is incompatible with its infinite-order additive characters. The actual relative-residual hull is a circle in local square norm, but its undamped two-sided block readout fails continuity. Perturbed blocks diverge on the same compact scale labels, and high-prime twists defeat uniform approximation of finite phase observations. A finite upper-semicontinuous undamped observation on the actual right-tail orbit remains an arithmetic requirement. [Round 49 compactness analysis](v22-compact-arithmetic-state.md)

Round 50 constructed a compact refinement with exact quotient and carry maps. The fixed logarithmic convolution is locally rigid, while its phase-covariant version retains the twists. The normalized individual weights admit a profinite upper-semicontinuous readout, but finite-prime truncation fails uniformly even for the exact profile. The Möbius defect response has sharp block gain of order square root of the cutoff. A finite upper-semicontinuous majorant for the polynomially normalized actual block energies still requires the arithmetic estimate. [Round 50 intrinsic compactness](v22-intrinsic-arithmetic-compactness.md)

Round 51 recorded Zeta’s collective convolution-kernel proposal. Exact logarithmic convolution gives a signed divisor Gram sum for the tapered signal. Exponential causal averaging has a complementary Fourier identity and preserves off-line poles. At the round 44 resolution both the discarded filter energy and the fine martingale energy decay unconditionally, leaving the smoothed coarse energy open. [Round 51 kernels and martingale analysis](v22-arithmetic-convolution-kernels.md)

Round 52 recorded Zeta’s higher-order collective convolution proposal. Ordinary convolution powers and the generalized Mangoldt partition expansion are distinguished from additive connected correlations. A signed reciprocal hierarchy removes the pole at one while retaining the leading poles at zeros, with a uniform-order subexponential summatory estimate. The repeated kernel has exact complementary energy bookkeeping, and its growing-rate loss is controlled. Analytic resummation and damping can change detectability, and the actual low-frequency Gram estimate remains open. [Round 52 higher-order analysis](v22-higher-arithmetic-convolution.md)

Round 53 records Zeta’s adaptive logarithmic kernel and finite-range collective-interaction proposal. The density-coordinate cells use the exact energy Jacobian. Upper sieving bounds the fine reconstruction loss by a summable amount at fixed density width, and the Mellin correction is holomorphic across the detecting half-plane. Higher span moments and exact mixed congruences locate the signed divisor terms, including shifted Möbius weights. The perturbation shares the local construction and nearly the same normalized local responses but retains large coarse energy. Obtaining a polylogarithmic bound for the actual coarse cell means remains open. [Round 53 adaptive kernels](v22-logarithmic-adaptive-convolution.md)

Round 54 merged weighted density cells and retained every sibling detail and overlapping-window residual. The unconditional short-interval second moment extends summably controlled details to cells wider than the square-root scale by a subexponential factor. Exact Möbius covariance keeps a signed pairing on the dilated cells. The earlier perturbation places a fixed positive fraction of its growing energy in the invariant block mean. The continuously sliding mean retains possible off-line poles. The retained cumulative estimate is still open. [Round 54 hierarchical energy](v22-hierarchical-cell-energy.md)

Round 55 records Zeta’s arithmetic tree-network proposal. The deterministic vertical nodes are weighted Haar transformations and the horizontal residual lift is an isometry. The actual prime-power near-pair graph is typically highly disconnected at sub-logarithmic lag. For regular coarse cells a growing number of local message steps has summable total residual energy. Exact signed Möbius routing and its causal inverse have sharp noncontractive gains on arbitrary sources. The invariant common mode and the actual signed arithmetic estimate remain unresolved. [Round 55 arithmetic network](v22-arithmetic-renormalization-network.md)

Round 56 records Zeta’s acid–base buffering analogy. The factorial source carries a known main pole and a logarithmic centered tail. The exact signed transfer removes the main pole and retains each nontrivial zero pole. Complete divisor orbits have an explicit independent parity capacity, while incomplete singleton orbits obstruct an absolute grouping bound at the required scale. The exact causal delay equation has a sign-indefinite cross term on general inputs. A signed estimate across orbits at the common low frequencies remains open. [Round 56 arithmetic buffering](v22-arithmetic-buffering.md)

Round 57 records Zeta’s request to deepen the original buffering mechanism. Complete leading ratios optimize by primorial selection under a completion budget. A delay ledger distinguishes entering routes, revaluation, and matched charge. A selected finite-prime delay product cancels actual centered-source jumps at integers sharing two selected primes up to finite initial corrections. The resulting translation and high-frequency bounds do not control the remaining signed coprime routes or the original common-mode energy. [Round 57 delayed buffering](v22-buffering-dynamics.md)

Round 58 records Zeta’s request to quantify buffering sufficiency. For all complete-scale prime budgets the grouped absolute envelope has a matching leading optimum, including incomplete orbits. Centered jumps decrease while late-block sawtooth energy and the actual intermediate spectral gain can increase. A joint estimate includes the remaining coprime transfer and controls the high output, with the linear and low/middle estimates still allowing exponential rate one. The exact damped criterion is equivalent to rate zero, leaving an exponent gap in the upper bound and no lower bound on the true wave. [Round 58 gap assessment](v22-quantitative-buffering-gap.md)

Round 59 records Zeta’s irreversible-observation and critical-damping proposal. The auxiliary prime Gram heat and critical position dissipate energy and preserve noncritical poles at fixed time, including the half-line boundary term. Fast or infinite cooling can hide growing modes. The actual normalization gives an exact first-order balance and a damped recurrence, with polynomial diagonal injection and an uncontrolled signed forcing norm. No independent absorption estimate is available, so the original growth-rate bound remains unchanged. [Round 59 critical damping assessment](v22-arithmetic-critical-damping.md)

Round 60 accepts Claude’s critique, as reported by Zeta, that the exponent gap is unchanged and the fresh-energy target is essentially equivalent at the RH threshold. The actual exchange is centered before the divisor split. A balanced Vaughan Type II integral survives after unconditional Type I and high-frequency controls. Lean verifies subexponential fresh injection to zero cumulative growth, and the latter is equivalent to Mathlib RH. There is no independent absorption estimate or improved energy exponent. [Round 60 assessment](v22-arithmetic-energy-absorption.md) · [Candidate manuscript section on obstructions](v22-chebyshev-energy-obstructions.md)


Round 61 closes the direct Chebyshev route at a fixed-power target. A zero-free half-plane gives the corresponding energy exponent with arbitrarily small loss by shifted Perron. The converse follows from weighted square-integrability and Mellin poles, with the fixed-weight implication checked in Lean. This identifies the low-frequency objective as quasi-RH in strength. The new E8 route gives exact shell moments and an analytic zero detector, but there is no link from a hypothetical right-hand zero to a nonzero minor with a strict height surplus. The external certificates and the conditional scale hypotheses in Rubinstein's working guide are recorded in the assessment and are separate from this graph's Lean proofs. [Round 61 assessment](v22-e8-arithmetic-height-engine.md) · [Chebyshev exponent comparison](v22-chebyshev-energy-obstructions.md#a-fixed-power-saving-is-a-zero-free-half-plane)


Round 62 proves that the fixed low-order cross-shell moments have exactly the ordinary Vandermonde determinant and their separate row and column weights. The fixed-degree shell Gram family has residual height $3ah\log p+O(1)$ on $p^a$. The explicit cusp-augmented five-shell matrix has global rank five and rank two modulo $11$, with residual height $19a\log11+O(1)$. Lean verifies local Vandermonde layers and scaling balance, prescribed column determinant valuations, the low-order factorization and the evaluation Gram rank criterion. Exact coefficient transfer reaches the true smoothed von Mangoldt signal, while the unrestricted integral change of basis preserves determinantal divisors. A right-hand zero has a nonzero Mellin residue there, and the implication to local jet vanishing in the same nonzero lattice remains open. [Round 62 assessment](v22-e8-arithmetic-multiplicity.md)


Round 63 returns to Zeta's normalized zero circle and Turning the Circle. Two distinct prime bases retain the entire complex zero parameter, and the Gaussian explicit formula detects the exact rightmost rate with continuous or bounded-offset sampling. The $E_8$ holomorphic Mellin ideal quotient has zero jets as its spectral factors, with normalized inverse dilation giving the circle time action. Its ideal equals the zeta ideal and its product topology gives no global norm estimate. The finite $E_8$ tower realizes powers of its own characters and the full integral dilation orbit has a primitive minor, so ordinary dilation supplies no local multiplicity for the missing arithmetic comparison. Lean verifies the circle dynamics, the joint injection, and the conditional radial and RH transfer. [Round 63 assessment](v22-circle-arithmetic-dynamics.md)


Round 64 regularizes the theta function by Euler differentiation, preserving its zeta zero divisor in the critical strip. The resulting critical $L^2$ unitary translation orbit is dense, so its closed cyclic quotient has no nonzero zero readout. The analytic-band Hilbert quotient intertwines the flow and retains all finite jet data but is controlled only by the exponential ambient width. The independent prime-formula trace has an exact weighted Sobolev realization at the original vector growth exponent. The local isometries survive Haar completion without giving a bounded comparison on the same spectral modes. Lean verifies the exact and approximate readout costs, contraction residual and the integrating-factor bound. [Round 64 assessment](v22-e8-spectral-norm-transfer.md)


Round 65 connects the Chebyshev auxiliary integer with Haar constant terms and proves the prime-wise congruence lift. The unshifted Hankel determinant has height $(h-1)\log2$ and only the prime $2$, while a shifted matrix restoring the interval prime factors has leading height $nh\log4$ at the required multiplicity. Rubinstein v2's height-two inverse-logarithm integrality is rederived, and the Gauss-weight improvement is derived from the stated B4 premise. The new work supplies no common auxiliary integer at the ideal dyadic budget. If a uniform budget were proved, the strict prime interval and the prime powers would give a one-sided Chebyshev estimate with the correct Landau test and a conditional annulus bound. The formal v22 Li orientation remains queued for the next manuscript revision. [Round 65 assessment](v22-chebyshev-circle-height-engine.md)


Round 66 adopts v23 and distinguishes the logarithmic scale velocity of the zero circle from the log absolute-value increments of an actual arithmetic chain. Lean verifies the rational product formula, its chain identities, the numerator comparison with denominator cost, and that determinant one permits reciprocal expansion. In the concrete twisted lemniscatic example both B4 kernel differences are integral in all degrees by the invariant differential, addition identity, functional equation and tame root-of-unity projection. The mixed Hankel determinant's local deficit and exact minimal integer restoration rule out its proposed leading budget. A right-hand pole implies one-sided excess dyadic prime mass on a sequence, measured by an actual component of the binomial ledger. This gives neither a new bound for that ledger nor a common nonzero auxiliary object with enough local multiplicity at lower height. The candidate v24 chapter documents the sign, window and scope corrections separately from the formal manuscript. [Round 66 assessment](v23-radial-momentum-impulse-ledger.md)


Round 67 tests Zeta's proposed inner–outer radial annihilation against the de Bruijn–Newman deformation. A real collision preserves multiplicity and can convert radial offset to angular separation. The exact conjugate-neighbour sign and quartic example show that inner pairs can initially move away from the line, although a topmost pair moves inward and the finite unweighted radial square decreases. The full heat divisor cannot be fixed at nonzero time by even Hadamard factorization and Fourier injectivity. The coefficient heat weights also fail the Euler-product test. Lean checks the finite kernel and conditional equilibrium steps. The independent arithmetic evolution fixing the complete original divisor with a strictly inward law remains open. [Round 67 assessment](v23-radial-annihilation-fixed-point.md)


Round 68 adopts v24 and suspends the dynamical branch. Exact local Smith exponents identify which dyadic multiplicities survive smaller Hankel minors. The positive restored factorial-content quotient has every target exponent, with full height equal to the dyadic prime mass times the multiplicity up to edge costs. A leading coefficient of one follows from the existing prime number theorem; a new desired remainder for this quotient would require the corresponding prime-sum bound. The CM iteration gives an exact weighted Gauss lower polygon, a linear integral specialization law and a quantified B4 jet transfer. A fixed twist works on a positive-density prime class, and finite CRT gluing gives an exact index with no general bound on short nonzero projected rank. The missing comparison is a prime-sensitive nonzero image with a separate archimedean capacity estimate. [Round 68 assessment](v24-arithmetic-capacity-cm-multiplicity.md)

## Round 69. Smoothed prime-sum detection on the v25 baseline

The formal manuscript baseline is v25 at `9642a41`. The weighted finite Mangoldt ramp and the logarithmic primitive are two expressions for the same $G$. The new proof dependencies are as follows.

| Input | Output | Scope |
|---|---|---|
| Finite threshold sum for $\psi$ and integration of each step | Arithmetic ramp equals the logarithmic primitive | All real $x\ge1$, including integers |
| Absolute Laplace–Fubini and the existing Chebyshev Mellin formula | Full Mellin identity for $G$ | $\Re s>1$ |
| Euler–Mascheroni derivative at one and the fractional-part identity for regularized zeta | Removable singularity at one and positive-real regularity | Includes the real boundary if the zero supremum is one |
| Zeta's local logarithmic derivative | Nonzero simple principal part at a zero of arbitrary positive multiplicity | The residue is $-m_\rho/[\rho(\rho-1)]$ |
| A nonnegative adjusted tail, real-axis regularity and the Landau abscissa lemma | Either global one-sided bound excludes zeros to its right | Finite prefix and eventual sign thresholds are accounted for |
| A zero-free half-plane, existing Perron estimates and the smoothed tail identity | Both global bounds at exponents above the cutoff | Lean equivalence for each $1/2\le\theta<1$ |
| Classical zero counts, contour shift, and the two powers of decay in the ramp kernel | A zero bound $\Re\rho\le\theta$ gives $G(x)=O(x^\theta)$ | Written proof |
| Meromorphic Kaczorowski–Pintz with real-boundary regularity | Both strict violations in every sufficiently late full window when $\Theta>\sigma$ | Written proof, using both shifts of $G$ separately |
| Strict violations and a uniform window constant | Arbitrarily late full windows imply the zero bound | The quantifier step is independent of the oscillation theorem |
| Control of $R$ on a finite interval | Control of the truncated part of $G$ | A separate signed tail estimate is required |

The general implication graph and the older $q=1$ and energy paths coexist. The new ledger interface takes either orientation for $G$ itself. [Round 69 report](v25-smoothed-prime-sum-window-criterion.md) · [Research map](RESEARCH_MAP.md)

## Round 70. Weighted pole preservation

Round 70 uses the v25 manuscript as its formal baseline. The Round 69 window quantifier lemma still requires a localized oscillation premise.

| Input | Output | Status |
|---|---|---|
| Nonnegative bounded arithmetic weight and normalized ramp | Weighted Mellin formula and centering at one | Written and Lean transform results, with exact hypotheses in the report |
| Finite Dirichlet character expansions and local analytic orders | Residue vector $-A\mathbf m$ and equal-order cancellation | Lean |
| Character dimensions at the identity | Common blind direction for weights supported away from the identity | Lean evaluation theorem and written exact kernel when all other classes are available |
| Character orthogonality and Hurwitz first moment | A nonvanishing auxiliary character at a fixed point of a full prime-power tower | Written. Full nonidentity support then suffices |
| Good quadratic twist, proved by the external source's zero-density argument | The principal pole survives and real residues have the sign for upper detection in that family | Checked in the maintained original-proof source, with no final RH theorem imported |
| Signed global or fixed-window detection and a capacity bound for the same weight | Right-zero exclusion and zero-circle bound | Written detectors. Lean transfer takes removability and preservation as inputs. The capacity bound remains a separate premise |
| Guide (M), H12 and same-point absolute bounds for the three twists | Uniform bounds for the fixed original $G$ on complete windows | Source-level reconstruction; weighted capacities are not new results of this project |

[Round 70 report and H0–H12 cross-reference](round70-galois-weights-pole-preservation.md) · [Research map](RESEARCH_MAP.md)


## Round 72. Multiplicity and capacity

| Input | Output | Status |
|---|---|---|
| Level gauge and chosen level size | The specified loss majorant uses $2mfb\log N$, which must fit the A and index budgets | Pinned source checked. The necessary comparison for fitting the majorant is proved in this repository's Lean. |
| Per-lift compression determinant and local clearing bounds | The retained C estimate contains quadratic accumulated costs before final division by $m$ | Pinned source checked. Actual loss sharpness and wider data are open. |
| Same nonzero independent family, rank ratio, independent size/index/completion budgets | Generalized signed main-term cancellation | Lean here, independent of the square-root band. |
| M9's four scalar costs and the separate word-count inequality | Sharp leading square-root exponent for that objective and feasibility relation | Written, with exact rational experiment and Lean feasibility and AM–GM components. |
| Original smoothed detector and a critical-line zero | Failure of a global fixed-power improvement of either sign | Written with Hardy's zero existence. Lean proves the implication given the zero. |
| Favorable real sign and one surviving critical-line pole of a fixed weighted transform | Failure of a corresponding global weighted improvement | Conditional. The pinned right-side good-twist selection does not supply the endpoint input. |
| Independent real-part cutoff and reflection | Reciprocal annulus for the zero circle | Written and Lean radius transport from a two-sided displacement bound. |

[Round 72 report](round72-square-root-barrier.md) · [Pinned proof graph and H0–H12 follow-up](round71-star-inequality.md#round-72-follow-up)
