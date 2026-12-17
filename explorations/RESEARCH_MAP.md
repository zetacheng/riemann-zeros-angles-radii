# Arithmetic ledger research map

*Updated by Claude (Anthropic, Claude Opus 5.5) on 29 November 2026, at Zeta's request.*

Rounds 77–81 use v28 at 9616df258d253237cb73131963383ccf485fcd47 and main baseline 5e6c92672d992acc0b38364c26923652bf64a4f7. The target remains the original Riemann zeta function, including when auxiliary Dirichlet characters are used for detection.

## Primary source (pinned)

From Round 71 on, the **readable edition** of the Lean proof is the primary source for the mathematics of the verified proof. Where it disagrees with an exposition, the Lean source is preferred, including Rubinstein's guide, Zhang's note and the earlier guides.

| Role | Repository and branch | Commit | Notes |
|---|---|---|---|
| **Primary source** | `leanprover-community/riemann-hypothesis`, `main` (readable edition) | **`5b395ffb49b628e2f373f664a8160f4fbfb7e88c`** (2026-11-29 12:02 UTC) | 806 Lean files, about 30 MB. Based on the readable edition `grh/` of `lsernau/grh-lean` at `72fead102f663d5c7a407964a13dc0cf9d977207`. Reading guide: `GUIDE.md`; file list: `CONTENTS.md`; statements: `src/Statements.lean`, `src/Main.lean`. Comparator checks Mathlib's `RiemannHypothesis` with the axioms `propext`, `Quot.sound`, `Classical.choice`. |
| Earlier pin (Round 70) | same, `main` | `c28e1519f5c6f9aba9e95be5a0aed9ca0b2fb02c` | The Round 70 citations refer to this commit. Between it and the primary pin, 125 files changed in clean-up batches; under `src/New/Reduction` only `Data/FieldsAndPlaces`, `Data/Sizes` and `PrimeSums` changed. |
| **Historical and structural comparison** | same, `original` | `40e56bab026552e089d7afcfeff08d2defb9c005` | The first public release (retrieved 2026-11-20 from `alpo.ge/remark.pdf`): about 175,000 Lean files, about 1 GB. Used to compare mathematical structure, for example pole protection by positive retained coefficients (`poleData`). Not used as the reference for statements. |
| Historical | same, `alpoge` | `0ca81d6329f57a9987329221c974350bdc370e4d` | Community clean-up of the original before the readable edition existed. |

Rules for citing:

1. Cite the pinned commit and the file path. Quote theorem statements and definitions from the source, not from docstrings alone.
2. Check the direction of every inequality and every hypothesis in the actual `theorem` or `lemma`.
3. Keep three kinds of content apart: **(L)** results established in the Lean proof; **(O)** results we established independently (in this repository's Lean or in writing); **(I)** our physical and geometric interpretations.
4. Re-pin only deliberately, and record the diff of the files that are relied on.

## Architecture of the primary source (from `GUIDE.md` and `MainInequality.lean`)

- **Reduction** (`New/Reduction`): from a one-sided bound for a weighted smoothed prime sum to the zeros (`Zeros`, `OneSidedBound`), together with lattices, heights, data and sizes.
- **Theorem A**, short forms (size and index), with `span_short_integralRamified_eq_top` and `indexLe_normalizedPoincare`.
- **Theorem B**, enough forms, with `enough_forms`.
- **Theorem C**, integral forms are long (the covolume lower bound), with `integral_forms_long`.
- **Main inequality** `star_inequality`: one covolume, corrected by an index, is bounded from both sides; the main amount cancels, leaving the prime remainder multiplied by the number of lifts.
- Supporting folders: `Derivatives` (theta derivatives, formal group), `UpperBound` (composite lift: kernels, seesaw, divisibility, size), `Spanning` (second moment), `Determinant`, `OneLift`, `Congruences` (lower bound), `Appendix`.

## Module status

| Module | Status | Required input or remaining work |
|---|---|---|
| 1a. Global smoothed prime-sum detection | (O) Both orientations proved in Lean for $1/2\le\theta<1$ | The stronger endpoint $O(x^\theta)$ contour bound remains a written result. |
| 1b. Localized smoothed prime-sum detection | (O) Both full-window orientations proved in writing | Lean formalization of the Kaczorowski–Pintz argument. Deprioritized: the goal is understanding the proof, not re-formalizing classical inputs. |
| Finite-window Chebyshev input | (O) Tail estimate open | A finite-window bound for $R$ controls the truncated part only. |
| Positive Galois weights and pole preservation | (O) Partial; (L) mechanism identified | Round 70 found the finite obstruction and full-tower preservation. The pinned forward good-twist theorem concerns boxes strictly right of $1/2$. Round 73 certifies a fixed admissible boundary witness for the reverse direction. |
| **2. Main inequality** (`star_inequality`) | **(L) read and translated in Round 71** ([report](round71-star-inequality.md)); Round 72 located the square-root scale in the retained loss and height budgets | Statement, definitions (covolume, index, main amount, total remainder), inputs A, B and C, cancellations, amplification by multiplicity, error table and directions; comparison with the ledger of Part VI of v25; whether the index-corrected covolume is the global capacity sought, and how it replaces the single-integer model $A$ of Round 68. |
| 3. Theorems A, B, C | (L/O) Round 72 tracked the main $m$-dependent bounds and costs | The level-$N$ scalar and lift gauges and the per-lift comparison height enforce a square-root scale for the retained budgets. The source gives a sharper local index witness and direct-lift charge. The remaining glued scalar and generalized data supply are open. See [Round 72](round72-square-root-barrier.md). |
| 4. Signed resolution optimality | (O) Fixed-weight certificate and signed detector | The upper-family index is $1/2$ once the fixed critical-line pole and real-axis sign are combined with the pinned arithmetic bound. One fixed witness suffices. See [Round 73](round73-arithmetic-resolution-optimality.md). |
| 5. Local cost localization | (O) Full source gauge profile, finite-DVR surviving coefficient lattice, and smaller level-clearing allowance on supplied data | A logarithmic saving in Theorem A’s level height budget, with the selection index charged separately. Actual unscaled low-depth minors and a matching necessary cost remain open. See [Round 74](round74-local-elementary-divisors.md). |
| 6. All-twist determinantal ideals | (O) Exact fixed-DVR dual tests and intrinsic carrying-cost formula | A smaller direct Fourier denominator in A, and bounds on the central \(Up\) and ambient projection factors. A proportional low-valuation minor of the same full surviving image remains open. See [Round 75](round75-all-twist-determinantal-ideals.md). |
| 7. Proportional-rank minor witness | (O) Controlled inverse for the actual residual Up | Transfer through the input preimage costs at most \(jhf k\) in \(N\)-units. The surviving direct-chain parent and the short-pool comparison remain open. See [Round 76](round76-proportional-rank-minor-witness.md). |
| 77. Projected recoverability | C. Exact projected kernel and conjugate Gram recovery test. | The required direct-image determinant valuation remains open. [Round 77](round77-arithmetic-recoverability.md) |
| 78. Arithmetic shortness | B. Unabsorbed signed size ledger and tighter row allowance. | The main cleared-scalar budget and necessity of any size losses remain open. [Round 78](round78-theorem-a-arithmetic-shortness.md) |
| 79. Rank supply | B. Written b⁻⁴ deficit bound using both sharp pinned moments. | Translate allowance changes within O(D_T log b); local low-depth rank remains open. [Round 79](round79-theorem-b-rank-survival.md) |
| 80. Global arithmetic balance | B. Exact pair count and improved completion allowance. | The signed fixed-model degree is invariant; the original uniform envelopes and necessary joint cost remain separate. [Round 80](round80-theorem-c-global-balance.md) |
| 81. Joint feasibility and radial confinement | B. Quantitative coupled lower constraint for the fixed certified output; C. Confinement reformulation. | No necessary named local cost or impossibility of generalized data established. [Round 81](round81-coupled-arithmetic-hard-wall.md) |
| **(b) Radial rigidity and angular spectral structure** | Stage 1 analysis (Claude, 29 Nov 2026) | Non-circular λ = ρ(1−ρ) formulation (equivalent to RH); two templates (isometry, capacity); four screening tests (Davenport–Heilbronn, no margin, finite modification, δ-dependence); Stage 2 capacity question. See [Stage 1](b1-radial-rigidity-stage1.md) and [B2.4 transfer skeleton](b2-transfer-skeleton.md) (five ingredients; Chebyshev calibration; requirements R1–R6). [B2.5 candidate objects](b3-candidate-objects.md): exact identities are zero-blind; Jacobi sums are local data, not a global object; minimal structure = CM field with Frobenius on places + height-2 formal group + multiplicity engine with lower side; only the engine looks replaceable. [Round 92](round92-alternative-multiplicity.md): CM tensor, odd symmetric and Rankin–Selberg powers are self-twisted (quotient 1); even Sym^{2a} keeps only (ζ/L(χ))^{±1}, multiplicity 1; full functorial powers scale both height certificates by mN_m/d. Multiplicity must come from a selective (non-functorial) construction. Recorded in v42, Part VIII. [Selection and slopes](b4-selection-and-slopes.md): slope dictionary, star_inequality as a two-sided degree comparison, Stepanov–Bombieri in the same language, round 92 as slope additivity (Chen's bound for selected sublattices), hypothesis that selective gain lives in heights of maps; Round 93 brief P1–P4. [Round 93](round93-arithmetic-selection-slopes.md): P1 partly (exact certificate comparison; single-bundle descent open), P2 holds (Bombieri needs no independent volume), P3 absolute bound only (fails relative to the mean), P4 partly (m from chain gains, c_B applied once); elimination principle. Recorded in v43. Optimisation of the existing proof's constants is paused (Zeta, 29 Nov 2026).; zero-circle reading as paper Part IX (v44), from [b5 outline](b5-zero-circle-reading-outline.md); rounds 94–102 and reviews ([94–100](review-rounds94-100.md), [101](review-round101.md), [102](review-round102.md)) as paper Part X (v45) |
| Global lattice projection and arithmetic capacity | Superseded by modules 2–3 | Read from the primary source rather than reconstructed independently. |

Working principle (Zeta, 29 Nov 2026): first understand the verified proof completely, then ask whether the zero-circle picture and the closed arithmetic system give a more natural, simpler or more general framework. Claude interprets each round and updates the manuscript (v26–v29).

[Round 69 proof and verification boundary](v25-smoothed-prime-sum-window-criterion.md) · [Round 70 weighted detector](round70-galois-weights-pole-preservation.md) · [Proof dependencies](v22-proof-audit.md)

[Readable proof map and extended H0–H12 audit](ALPOGE_READABLE_PROOF_MAP.md) · [Where the divisibility comes from: reading A, B, C](tutorial-abc-divisibility.md)

## Round 82. Divisibility and double covers

Round 82 uses v29 at aff5a42cb1edddb9c74c5c650b9770dc542d4a47. Divisibility measure and the modulus of centered local Euler coefficients agree after taking a square root. Real Fourier inversion of the associated unitary dilation explains the scalar functional-equation center. The prime-coordinate Spin cover, metaplectic rotation cover and centered spectral cover have distinct actions. The exact finite-lattice half-density interprets the actual Round 76 source index. It yields no new bound on the prime remainder or projected carrying cost. The radial excess has an inverse-logarithmic profile, and the missing step is an independently controlled bound for it at actual zeros. The order-four symmetric quartet rules out a symmetry-only route. [Round 82 report](round82-arithmetic-spinors-and-divisibility.md) · [Independent review material](round82-arithmetic-spinors-claude-review.md)

## Round 83. Quaternionic and \(E_8\) compatibility

Against v33 at 8d0d00c7312c74e808e3093790e2a2ca4bd52168, the unramified inert quaternion norm retains exact depth by parity. Every nonzero \(p\)-adic Cayley–Dickson weight allows cancellation, even arbitrarily deep scalar cancellation on primitive pairs. The double is rationally compatible with the positive \(E_8\) quadratic space for positive rational parameters, and an odd-inert unit-parameter gluing preserves both marked local quaternion sublattices. Scalar depth still fails on that lattice. The proposed arithmetic bridge to FrobeniusCongruence, Exponent and Sharpness remains open. [Round 83 report and Claude handoff](round83-quaternionic-e8-arithmetic-compatibility.md)

## Round 84. CM–Fock and filtered jets

V12 §§2–4 were checked directly. Its rational-prime occupation space and square-lattice Mellin transform were separated from the prime-ideal extension. The inert trace encodes the geometric slope, and the actual source Count has an exact weighted diagonal trace with the partner data included. The quaternion comparison is an isomorphism on the specified skew graded residue model under additive-series composition. The upstream coefficient quotient has nilpotents and the required fractional scale lies outside the original quaternion value group. The surviving family and simultaneous Sharpness witness have no transport through this model. [Round 84 report and review handoff](round84-cm-fock-correspondence.md)

## Round 87. Complex octonions, bidegrees and curvature

Complex bilinear composition and positive Hermitian size coexist with a null cone. The normalized defect measures the distance to the phase rotations of real vectors at fixed size. The unscaled coordinate \(E_8\) is closed as a nonunital ring in the specified Cayley–Dickson coordinates; simply rescaling it to minimum length one does not preserve closure. A specified v12 kernel jet reproduces the scalar Fourier channel and its derivative and has input-norm zeros despite strict Hermitian log-concavity. The actual coefficient-valued model retains fractional filtration data separately, with no additive transport of the characteristic-\(p\) quotient into complex coordinates. Round 85–86 source materials were unavailable. [Round 87 report and independent-review handoff](round87-complexified-octonions.md)

## Round 85. Arithmetic curvature and Laguerre positivity

This backfill after Round 87 certifies the v12 increase of the first Laguerre transform and, independently, a negative 30th forward difference of the actual \(G_1\) on the stencil from \(0.98\) to \(1.01\). The first globally failing derivative order is still unknown. The real tail rules out complete monotonicity for every \(G_n\), and v12 curvature yields a positive Laguerre window \(|x|<\sqrt{18}\) for all \(n\). Arbitrarily many finite Laguerre orders, strong log-concavity and positive definiteness can coexist with nonreal Fourier zeros. Rational-prime parity splits the actual Gaussian seed but gives no pinned CM comparison or phase inequality. [Round 85 report and independent-review handoff](round85-arithmetic-curvature-positivity.md)

## Round 86. Polarized quaternionic Hom lattice and trace \(E_8\)

A geometric supersingular square produces a natural positive rank-two quaternionic Hom module. Its trace lattice has determinant \(p^4\) for every principal polarization. For the product polarization, norm-minus-one residue gluing gives trace \(E_8\) overlattices of index \(p^2\), with the two original block intersections preserved. The added mixed vectors fail quaternionic pairing integrality. In odd characteristic the independent block sign rules out an automorphism-invariant choice. The index gives an exact local-to-global trace covolume comparison on this square. Transport to the arithmetic theta sections and coefficient tests remains open. [Round 86 report, Rounds 83–87 assessment and independent-review handoff](round86-double-cm-filtered-e8.md)

## Round 88. Siegel–Weil, Rallis and the arithmetic volume bound

The convergent-range Siegel–Weil mean enters the Rallis formula through clean doubled data and graph unfolding. The general-rank norm retains a good-space Hecke operator. The rank-one lift separately computes incomplete Hecke values. Period gluing, compressed determinants, paired coefficient tests and reciprocal height certificates at the same twists recover the Theorem C volume bound. The marked Round 86 lattice has no identified common dual-pair module with the required section and gauges. [Round 88 dependency audit](round88-siegel-weil-rallis-norm.md) · [Tutorial §4.2](tutorial-abc-divisibility.md#42-from-the-theta-kernel-to-the-volume-inequality)

## Round 89. Theta units and local sharpness width

Six scales in the pinned unit calculation come from a normalized square-zero tuple with one padding slot. Twelve counts the two independent blocks in the local valuation proof. A written variant uses three scales at odd primes and five at two, and gives the same local bound with six total copies. The global indicator realization still uses the pinned twelve rows. The sharp coefficient enters the finite Hecke test pairing in Theorem C. [Round 89 report](round89-theta-unit-sharpness.md)

## Round 90. Six rows and the paired arithmetic height

The written construction realizes the six-copy local witness by width-generic Fourier extraction and keeps the common multiplier uniform over finite places. The rank-one test pairing retains its ambient space by enlarging the final flat block. The two finite pairings then yield an additive height-budget saving while preserving the original Hecke ratios and asymptotic error scale. Lean checks the finite assembly and budget algebra. The written comparison awaits independent review. [Round 90 report](round90-six-row-global-sharpness.md) · [Tutorial §4.4](tutorial-abc-divisibility.md#44-from-six-local-copies-to-a-global-height-certificate)

## Round 91. Exterior compression and the projected integral image

An exterior expansion of the actual gluing frame reduces the all-conjugate compression bound. Retaining the unbundled clearing witnesses for the same selected twists reduces the large projection allowance. Both changes pass through the original reciprocal height alongside the six-row saving. Locally the denominator is the positive difference of two indices into a common lattice. Further credit from the actual compressed image remains unquantified. [Round 91 report](round91-exterior-arithmetic-compression.md) · [Tutorial §4.5](tutorial-abc-divisibility.md#45-exterior-powers-and-the-projected-integral-image)

## Round 92. CM powers and arithmetic multiplicity

The full tensor power and the full Rankin–Selberg parameter are self-twisted by the CM quadratic character. Their Euler-product quotient loses the detecting channel. Even symmetric powers have one surviving middle character. With actual theta jets included, full functorial Gram powers multiply both height certificates by the same determinant exponent. The open alternative is an explicit selective construction with its own integral rank and a new lower comparison. [Round 92 report and review handoff](round92-alternative-multiplicity.md)

## Round 93. Arithmetic slopes and selective multiplicity

The pinned comparison has an exact determinant-line certificate dictionary. Common descent to a single Hermitian bundle is open. Bombieri's square-field bound separates injective pole filtration, auxiliary selection, forced vanishing and principal-divisor comparison. Tensor slope bounds retain the initial Harder–Narasimhan spread, and the source applies its arithmetic normalization once after the repeated local gain. [Round 93 report and P1–P4 assessment](round93-arithmetic-selection-slopes.md)

## Round 94. Arithmetic Dirac operator and marked endpoint

The weighted lower theta row gives a finite graded self-adjoint operator. The truncated Rallis triangle computes each prefix Gram, and the \(m\)-th marked spectral moment recovers the chain whose determinant enters the reciprocal height certificates. The full self-adjoint system has no proved intermediate finite-place lattice comparison. Exact rational chains can have equal unmarked spectrum and different endpoint divisibility. Inter-scale embeddings and a zeta spectral identity remain open. [Round 94 report and independent-review handoff](round94-arithmetic-dirac-operator.md) · [Tutorial §5.3](tutorial-abc-divisibility.md#53-what-the-self-adjoint-lift-chain-retains)

## Round 95. Joint Hecke channels of the finite Dirac operator

At split orbits the spherical Rallis factors commute by the pinned GL theorem. At nonsplit orbits the unit determinant makes every included character trivial on that determinant, leaving one fixed vacuum operator per orbit. This gives actual commuting prefix Grams and canonical joint eigenspaces for fixed admissible data across twists. Adjacent prefix ratios give scalar Jacobi weights as convergent local Hecke products. The collective determinant keeps the original height certificate; an integral eigenbasis and a prime-power spectral identity remain open. [Round 95 report and review handoff](round95-hecke-joint-spectral-decomposition.md) · [Tutorial §5.4](tutorial-abc-divisibility.md#54-why-the-lower-row-splits-into-hecke-channels)

## Round 96. Weighted arithmetic chain and relative metric rigidity

The prefix coordinates give a square-root-free weighted chain with the original finite spectrum. Split-place counting and cancellation of nonsplit factors bound the condition number of the actual relative metrics between twists at the defining complex embedding. Paired integral gauges applied to one auxiliary basis give algebraic scaled endpoint Gram matrices and determinant-normalized relative metrics over a number field for any finite twist set. Intermediate fields and integral duality remain open. Models distinguish this arithmetic comparison from general similarity and show that real finite-section spectra can develop a nonreal spectrum in an unweighted strong operator limit. [Round 96 report and review handoff](round96-adelic-metric-rigidity.md) · [Tutorial §5.5](tutorial-abc-divisibility.md#55-changing-coordinates-and-comparing-the-actual-metrics)

## Round 97. Asymptotic relative metrics and arithmetic discreteness

The actual scales give a uniform \(2^{-x^5/2}\) logarithmic relative-metric bound. Normalized trace errors are quadratic, while the dimension supplied by Green's character-degree bound makes both dimension-weighted error budgets diverge. The scaled endpoint gauges yield an exact paired local lattice defect and a root-free scalar-or-height-cost theorem. Exact scalar rigidity, intermediate descent, and the all-embedding height input remain open. [Round 97 report and review handoff](round97-asymptotic-adelic-metric-rigidity.md) · [Tutorial §5.6](tutorial-abc-divisibility.md#56-the-size-of-the-metric-deformation-and-the-cost-of-nontriviality)

## Round 98. Arithmetic capacity and scalar scale

Four marked endpoint Gram evaluations detect every non-scalar deformation on a bounded-rank subspace in the actual auxiliary basis, with no spectral projector. At good finite places, paired Gram determinant defects bound eigenvalue-ratio denominators through the Smith spread. The exact analytic scalar factors into the pinned common normalization and a logarithmically small split contribution. Theorem C retains its existing numerical certificates when rewritten in terms of this scalar. The actual derivative and rank tests are still needed, and the all-place capacity needed for exact rigidity remains open. [Round 98 report and review handoff](round98-scalar-projective-arithmetic-capacity.md)

## Round 99. Marked theta coefficients and global pairings

The pinned inverse-height proof has a finite labelled presentation at two conjugate gauges, with the same selected twist and common multiplier. Fourier inversion compares the unweighted evaluation ideals up to the rank-one class count, and the flat blocks change the valuation depth by at most the valuation of the common geometric-mean factor. The auxiliary flat-block factors, projection denominators and independent carrying/rank estimates remain essential. The prime-weight transfer uses the labelled inverse coefficient budget and separate forward weights at the a-places. No marked doubling identity or new Mellin bridge was obtained. [Report and review handoff](round99-coefficient-level-siegel-weil-rallis-sharpness.md) · [Coefficient-to-pairing tutorial](tutorial-coefficient-to-global-pairing.md)

## Round 100. Rank-sensitive evaluation and determinantal filtration

The actual auxiliary forms give a full-rank evaluation on the good space. The original carrying determinants bound the denominator of every minor by complementary-minor recovery. The finite rank-one probe matrix has all-order Fourier and weighted row-recovery comparisons, but its marked tests have a different target and factor through one line after projection. No higher-rank Sharpness, saturation estimate or new spectral bridge was obtained. [Round 100 audit and review handoff](round100-rank-sensitive-arithmetic-evaluation.md) · [Rank and filtration tutorial](tutorial-divisibility-rank-and-determinantal-filtration.md)

## Round 101. Rank-one CM values and independent height comparison

The actual \(z=1\) values are critical and have a separate pinned integral \(U(2)\) determinant-period realization. The squared conductor-corrected ratio proves fixed-twist algebraicity for the endpoint scale. The per-dimension analytic reduction has an exponentially small split remainder, while the independent arithmetic comparison still charges a high-rank compression budget of the same pre-envelope finite-place order as the inverse CM budget. No screened special-value theorem supplies the paired inverse bounds for the original selector. [Round 101 and review handoff](round101-rank-one-cm-independent-height.md) · [CM periods tutorial](tutorial-cm-periods-and-independent-height.md)

## Round 102. Paired nonvanishing and independent compression

The pinned main-pair multiplier becomes \(c=A_1H\) in the integral twist measure, with its archimedean budget on \(c/A_1\). The two valuations of the same real normalized ratio agree at conjugate gauges. The actual negative budget forces an algebraic multiplier with a quantified denominator contribution. Simultaneous selection requires projected Fourier depth on the actual admissible spectrum. The screened tower theorems miss the weight-zero critical points or the tame and comparison-place conditions. For the high-rank determinant, the original carrying step suffices after local preservation, leaving that preservation and the all-conjugate estimate to be proved without the frame. Both tracks are C/D. [Round 102 and review handoff](round102-paired-nonvanishing-compression.md) · [Nonvanishing tutorial](tutorial-cm-nonvanishing-and-compression.md)

## Excluded: "the number of inert primes is the rank" (30 Nov 2026)

Proposed by Zeta, analysed by Claude and ChatGPT. **Excluded in its original form.**
- **Scale.** The effective rank d_T is at least about q^{r(r−1)/2} with r ≥ x⁵. The number of inert primes in the prime sum is about x/(2 log x).
- **Structure.** Each inert prime cuts a *full-rank* sublattice of index p^{g_p d_T}, so log(index) = d_T Σ_p g_p log p. The structure is rank × primes, not rank = primes, and the main inequality is per dimension.
- **Diagonal model.** A diagonal operator with entries p^{D_p(n)} is an exact Chebyshev-type identity with no slack (Part VIII §34–35).
- **Where primes do index something.** In Theorem C, the comparison primes index the height family `HeightLe` over `PrimePadicIso`, one selected twist per prime: a family of lattices of the same rank, not directions in one lattice.
- **Scope of "prime-insensitive" (ChatGPT's caveat, accepted).** The high-rank parts do not supply the weighted prime sum. They still use local gauge and carrying data.

The correct form of the intuition is that each inert prime is an independent *local constraint* acting on every direction. See [b6](b6-hurwitz-inert-valuations.md) for a rank-one test of that form.

## Round 103. Hurwitz residuals and supersingular congruences

The independent exact recurrence reproduces b6 and extends it to discriminant \(-7\) and a fixed-period Gaussian tame example. Katz–Chellali gives a uniform one-unit lower bound, while the Gaussian weights \(n=(p^2)^h-1\) give exact residual \(h-2\) at every odd inert prime. The digit-dependent floor residual is therefore unbounded even at fixed \(p\). The period dictionary and the Mellin calculation identify the missing partner-truncation bridge to Theorem C. [Audit and Claude handoff](round103-hurwitz-sharpness-audit.md)

## Round 104. Prime-circle mapping and tame-twist selection

Exact return counts recover the valuation filtration. Narrowing the Fourier rows can lose a raw-depth witness, as it does for actual Gaussian weight 4 at 3. After removing the constant term, a degree bound on distinct reduced CM torsion inputs guarantees an allowed twist at the corrected depth for one value and gauge in the two fixed edge models. Certified examples show both success and failure when the same twist must control both powers and gauges. The actual upstream common multiplier, negative height certificate and partner ramp remain separate. [Audit and Claude handoff](round104-prime-circle-twist-selector.md)

## Round 105. Common origins, simultaneous twists and content

The common origin gives integer LCM returns. Actual CM bad fibres admit multiplicative Frobenius orbits and can lack any nonzero additive period. Elliptic pole counting gives a growing support bound, and split single-orbit transitivity gives a conditional common selector. A formal-group lower bound and a conjugate trace upper bound determine the inert content on seeded classes, with unbounded \(n!\) excess from \(v_p(n)\). General inert simultaneous selection and the global inverse certificate remain open. [Report and Claude handoff](round105-common-origin-simultaneous-selector.md)

## Round 106. Higher CM fields and the partner ramp

The positive part in the pinned theta proof is the residual of the cheaper root-rescaled congruence cover against the factorial baseline. Genuine nonuniform conductor-one characters in two higher CM fields give exact Euler-deletion valuations clipped at a signed Frobenius orbit sum. Octic profiles with identical orbit sums and different candidate ramps, plus a nonpartner mixed difference, separate that independent local mechanism from the source ramp. Absolute normalized values and a zero-sensitive bridge remain unresolved. [Report and Claude handoff](round106-higher-cm-partner-ramp.md) · [Independent review](review-round106.md)

**Status: paused.** The higher-CM absolute special-value route is paused. No workable integral period normalisation and no zero-sensitive bridge are currently available. This is not a proof that every higher-CM mechanism is impossible. Away from equality, the Euler-factor valuations depend only on the orbit sum; the unit part was not tested. Review downgrades: Gate 5 is an Euler-factor lemma, independent of criticality; Gate 10 is generic ultrametric clipping; Gate 11 is a valuation-level obstruction against a transcribed model ramp. Next (Round 107): Frobenius-coupled graded algebra in the original formal-group mechanism.

## Round 107. Frobenius multigrading and Sharpness

The actual monomials define a finite box of graded support, and their full coefficient expansion gives a valuation bound with a lowest-initial-form criterion. The sixfold diagonal cancels its actual negative first layer, while the pinned two-block witness recovers a marked nonzero coefficient. The independent congruence cover can cost more than shared LP packing even with zero rounding gap. The charged forward jet and normalized inverse indicator family have no established common ideal supporting both bounds. [Round 107 report and Claude handoff](round107-frobenius-coupled-graded-algebra.md) · [Independent review](review-round107.md)

**Review downgrades.** The first-layer cancellation on the sixfold diagonal is the lowest instance of the upstream integrality lemma `scaledThetaProd_mem` (`Sharpness/LeastValuation.lean`): with \(\sum\delta_c^2=0\) the whole diagonal product is an integral unit with constant term 1. That integrality is part of the Sharpness construction, not of Theorem A. The reciprocal packing counterexample is a non-admissible proxy, since NearPairs excludes simultaneous reciprocal near pairs among large b-places. The toric grading, factorial valuations, LP sparsity and lowest-term criterion are kept as bookkeeping tools only. Next (Round 108): the two restrictions of the common sixfold theta object (the diagonal is the \(z''=0\) fibre of the two-block family), normal jets, the \(z''\)-filtration and associated graded algebra. A common source of the two restrictions is not yet a comparison map between Theorem A's Schur/minor jets and Theorem C's indicators; that gap is to be checked formally. Common multiplier unchanged; spectral bridge S2.

## Round 108. Diagonal normal jets and the first-step Schur kernel

The full six-copy diagonal unit and the marked two-block coefficient are reconstructed from the pinned source. At the actual first-step admissible diagram, the positive height-\(k\) column count forces every minor jet to annihilate single-column series. A coefficient-preserving padding of the actual labeled inverse witness into that formal subspace retains its coefficient, so recovery through the first-step Schur jets fails for this comparison. The restricted-lattice transport and height certificate remain open. The normal-jet and Rees reformulations warrant further work only if a transport with genuinely independent source columns is available. Spectral bridge stays S2. [Round 108 report and review handoff](round108-diagonal-normal-jets.md) · [Schur kernel theorem and scope](forward-jet-indicator-comparison.md)

[Independent review](review-round108.md): the single-column kernel is forced by rank (source rank 1 against \(k\times k\) minors); the normal-jet and Rees constructions (Gates 4–8) gave no new control.

## Round 109. Actual Schur recovery after mixed formal rank completion

Pure replication requires \(12k\) target dimensions, while the actual first step has \(6k<n_1<7k\). With exponent redistribution and primitive coordinate directions, the actual first-step Schur matrix has an entry that recovers the marked formal coefficient with an explicit factorial. A separate coordinate extension puts a scaled finite indicator into standard data at the large rank. The split auxiliary theta factors do not implement the formal exponent redistribution or supply restricted-source membership. Further work requires a contraction realized by actual chain-compatible data. Spectral bridge stays S2. [Report and independent-review handoff](round109-multiplicative-rank-lifting.md) · [Independent review](review-round109.md)

**Review downgrades.** Gates 6 and 8 are a formal coordinate construction and a coefficient-extraction identity. Retained as structural facts only: the diagonal monomial \(\pm x^\gamma\) of an actual Schur entry, the dimension obstruction \(n_1<12k\), and the column-degree obstruction. The multi-witness proposal of the Round 108 review is refuted by these.

**Status: paused.** The Sharpness-duality and cross-rank transport routes (Rounds 107–109) are paused. Auxiliary theta contractions, cross-rank transport and other formal duality models are not pursued for now. The open gap is unchanged since Round 107: a contraction realized by actual theta data, isolating the marked coefficient, in the restricted lift lattice. Next (Round 110): the common multiplier and the negative height budget \(6B-J+P_*\), with a full decomposition of each arithmetic cost into structurally necessary costs and estimate losses, then an assessment of a more direct global arithmetic certificate. Spectral bridge S2.

## Round 110. Height deficit and common multiplier

The four factors of the main-pair inverse height comparison give a signed budget. Keeping the actual explicit selector's estimates before absorption gives \(-D_{\rm arith}+o(B)\) as its upper envelope with the same dependencies. The exact finite deficit has labelled rational coefficients; the leading active layer detects the reduced denominator under a noncancellation condition. The positive direction amount is unconditional on admissible data; the long-order remainder survives after cancellation and is the analytic zero-test input. A fixed-certificate ideal and relative height lower bound give no optimality claim or independent global comparison. Spectral bridge S2. [Round 110 and Claude handoff](round110-arithmetic-height-deficit.md) · [Independent review](review-round110.md)

**Principal finding (review).** The direction main amount \(mkD_{\rm arith}\) cancels between the two volume estimates; the zero information is carried by the long-order prime remainder `totalRemainder` at \(y=a\), on which the Mellin/Landau one-sided test acts. The height deficit is a dominating scale without zero information, so the common multiplier and budget (Rounds 102–110) are not where the zeros enter. *Corrected in the Round 112 review:* the partner ramp has two roles. At short order (\(y=\kappa\)) it enters the cancelling direction main amount; at long order (\(y=a\)) its terms \(a(1/p^e-1/x)\), \(a(1/p^e-1/x_1)\) form the smoothing kernel \((1/n-1/y)\) of \(R_q\), so the long-order ramp is the carrier of the zero information.

**Classification.** \(6B\to o(B)\) is a magnitude audit showing the positive budget negligible (\(D_{\rm arith}\ge x^{3.97}B\)), not a simplification. Structurally necessary costs and optimality of the common multiplier remain unresolved.

**Status: paused (Gate 16).** Direct global height certificate and common-multiplier optimization. Next (Round 111): AdmissibleData dependency and slack audit, to separate numerical from structural bottlenecks rather than merely relax parameters; and a backward dependency trace from the final one-sided inequality on `totalRemainder`, separating constructions that transmit zero information from those that only arrange the main-amount cancellation and error control. Spectral bridge S2.

## Round 111. Structural bottlenecks and the long-order remainder

Pinned Lean proof-expression extraction is paired with a semantic trace of the long-order gain through the short integral span and the terminal reciprocal comparison. The retained dimension mismatch contributes \(-\delta M_{\rm dir}\) and the completion contributes \(+\delta C\); the latter admits a proved downstream rank relaxation. Fixed polylogarithmic losses preserve the eventual one-sided zero test under the original scale selections. The next bottleneck is the common norm-prime level window used by both forward size and rank generation. Spectral bridge S2. [Report and review handoff](round111-structural-bottlenecks.md) · [Independent review](review-round111.md)

**Review.** Gates 12 and 14 are quantitative slack measurements, not proof progress. With Round 110 there are three large slacks: height (\(D_{\rm arith}\ge x^{3.97}B\)), near-full rank (factor \(b/(12x_1^2)\)), and analytic precision (\(x^{o(1)}\) needed, \((\log b)^5\) supplied). The remaining constraint is existence at a common level \(N\). The automated dependency graph is kept as reproducible infrastructure; further extension is paused, since raw reachability has little semantic resolution.

**Next (Round 112).** The two-sided window for the common prime level \(N\): logarithmic scales of both ends, relative width, analytic tolerance, and norm-prime existence conditions, keeping numerical feasibility separate from joint existence at the same level of short integral vectors, rank generation, carrying index and selector. Stopping rule: if the window has large slack and existence is not the bottleneck, stop window optimization and turn to the existence mechanism for long-order short integral vectors at \(y=a\) in Theorem A. Spectral bridge S2.

## Round 112. Common prime level and long-order short vectors

**Prime-existence slack on the original eventual scales** (formerly labelled Class I; renamed to avoid conflict with the Round 110 cost classes). The unconditional prime-existence length is \(W=x^{\epsilon/6}\), and the prescribed log window has width at least \(W^3\). Both endpoint regions allow norm primes satisfying the same congruences with the preceding choices fixed. The forward construction separates the free-level short integral span from the long-order gain and local pullback colength on its normalized images. Round 113 should target that pullback colength at the fixed level. No independent replacement is established. Spectral bridge S2. [Report and independent-review handoff](round112-common-prime-level-window.md) · [Independent review](review-round112.md)

**Review.** The window's slack is in absolute log-width only: its position \(\log N\approx(1+c_M)mL\) is fixed by the size balance (relative width \(\sim1/(m\sqrt L)\)), so the level choice cannot be relaxed arbitrarily. The lower end absorbs the long expected size; the upper end is error control. Window optimization stopped.

**Next (Round 113).** An independent proof of `exists_colengthDvd_gaugeLe_compositeLift`, avoiding at least `le_divisibilityBound` or the \(m\)-fold marked Hecke construction at exceptional small primes, and keeping the actual colength, gauge and common-submodule quantifiers. Suggested tools: Smith normal form, elementary divisors, determinant ideals, local module filtrations; test for a genuine algebraic correspondence between the elementary-divisor colength ramp and the formal-group partner ramp. If no independent replacement is found, record it and stop formal restatement. Spectral bridge S2.

## Round 113. Long-order local colength

The actual source module has free Weyl evaluation coordinates over a nondiscrete valuation ring. The labelled jet gain and the Smith pullback cost have no proved map-level correspondence. An exact unmarked collision sum gives a common scalar module that replaces \(m\)-fold marked Hecke on a nonempty exceptional-prime subclass with the original gauge, colength and carrying. The matrix-jet input remains. Round 114 should isolate the order-one exceptional collision layers, where removing any fixed initial segment can leave the scalar criterion out of budget, and seek an actual simultaneous integral restriction. Spectral bridge S2. [Report and independent-review handoff](round113-long-order-local-colength.md) · [Independent review](review-round113.md)

**Review.** The common scalar submodule \(p^tL\) is a scalar exponent optimization and partial replacement, not a structural replacement; its nonvacuity on actual admissible data is retained. It covers only a thin band \(p^{o-1}\approx m/(\log b)^2\) per \(D\) and still uses `le_divisibilityBound`. A finite matrix over the non-discrete valuation ring still has a Smith normal form; the real obstruction is common integral control of an infinite family of test rows and the non-Noetherian ring. ~~Order-one exceptional primes are exactly the self-partner primes.~~ *Withdrawn in the Round 114 review:* order one fixes the class modulo \(q_0\) only; on full places odd partner steps alternate conjugate fibres.

**Stopped:** general SNF study, scalar certificate optimization, alternative filtrations.

**Next (Round 114): Self-Partner Frobenius Loops and the Marked Hecke Mechanism** (original title; renamed below). How the marked Hecke operator controls self-loop collision cost at order-one primes, distinguishing (1) direct elimination of collision layers, (2) reallocation of derivative orders, (3) compensating extra divisibility, (4) selective restriction of source coordinates, without presupposing layer-by-layer elimination; from a single operator to the \(m\)-fold composition. Stopping rule: if the effect is describable only through the original matrix-jet estimate, record it and close the direction. Spectral bridge S2.

## Round 114. Quotient Collisions, Frobenius Parity Covering and the Marked Hecke Mechanism

Order-one collisions are loops modulo \(q_0\) only. The full partner order is divisible by even \(m\), so odd steps alternate between distinct conjugate finite fibres. One full mark covers every odd collision; prefix transfer uses one copy of the same marked Hecke product per lift. The actual edge action and colength explain the selective restriction. The independent-letter mixed monomials obstruct the proposed coordinatewise common generator. The charged matrix-jet estimate remains essential to the recovered proof. The self-partner and marked Hecke simplification route is closed. Spectral bridge S2. [Report and review handoff](round114-self-partner-marked-hecke.md)


[Independent review](review-round114.md). **Classification:** structural mechanism understood; full-layer collision covering established (odd steps exchange conjugate fibres, so a full mark is a vertex cover of the bipartite odd-collision graph); selective integral restriction and colength mechanism understood; independent coefficient-level matrix-jet proof not established. The marked Hecke simplification route is closed; this is not a merely negative result.

**Next (Round 115): integration.** v48 chapter *The Arithmetic Anatomy of the Verified Proof*: formal-group coupling and the partner ramp; the long-order ramp as smoothing kernel of \(R_q\); parity covering and the depth-weighted Hecke operator at exceptional primes; slack in height, rank, analytic precision and level window; for each step, what is independently understood and what rests on the original theorems.

**Prime Circles reformulation (author-originated insight).** Zeta Cheng proposed interpreting the quotient congruence of Frobenius partners through his Prime Circles framework, with a fixed relative vector connecting designated positions across modular circles. ChatGPT developed it into orbit coordinates, a cyclic shift \(U\), a parity operator \(P\) and their anticommutation. To be checked in Round 115: spectral decomposition of \(U\); \(P^2=I\); \(PU=-UP\) and \(PU^e=-U^eP\) for odd \(e\); the relation of \(P_\pm\) to the full mark; bipartite odd coupling. Orbit-level parity projection is distinct from the actual marked Hecke operator. Classification: author-originated geometric insight and exact algebraic reformulation; no independent RH proof or spectral bridge advancement is claimed. v47 unchanged; spectral bridge S2.
## Round 115. Arithmetic anatomy and Prime Circles

v48 integrates the signed long-order remainder, full-orbit parity covering, the marked edge action, carrying and reciprocal volume. The Prime Circles concept belongs to Zeta Cheng (entry 412). Orbit coordinates distinguish a quotient collision from a full return and give \(PU=-UP\). The weighted polynomial representation retains both independent endpoints and their \(p^e:1\) exponents. It supplies no marked-Hecke intertwiner or independent spectral identification. v48 is a review candidate. Spectral bridge S2. [Report](round115-arithmetic-anatomy-integration.md) · [Version history](../paper/VERSION_HISTORY.md) · [Unresolved register](unresolved-research-register.md)

**Round 115 review and v48 approval.** [Review of Round 115](review-round115.md) · [Review of v48](review-v48.md). No mathematical error. The arithmetic chain, Prime Circles quotient projection, shift–parity anticommutation, Fourier pairing, orientation rule and weighted coupling were checked; the orbit operators are an exact algebraic reformulation, distinct from the marked Hecke operator. v48 approved as the formal version after adding the v47 change note, Part XI paragraphs in the conclusion and limitations, and the Prime Circles item in the author contributions. Spectral bridge S2.

**Next (Round 116): Common-Origin Prime Circles, Multiplicative Sieve and Prime-Pair Correlations.** The author's common-origin and prime-circle vector-product idea, kept out of v48 pending review.

## Independent track. Prime Circle Product Sieve

Zeta Cheng's common-origin vector product (entry 416) gives the classical least-factor test and a finite Fourier tensor model. Full-period CRT gives the support density, exact chord-weight moments, the classical twin singular series for support, and a different shifted product for the chord weights. Phase injectivity, conditional weight concentration and translated-interval variance quantify the finite model. The fixed-cutoff state has the same values on primes and composites in each supported class, and the period exceeds the interval at the square-root cutoff. No new prime-distribution, twin or zero-sensitive estimate was obtained. Round 115, v48 and spectral bridge S2 are unchanged. [Research report](prime-circle-product-sieve.md) · [Independent review handoff](prime-circle-product-research-decision.md)

**Round 116 review (Prime Circle Product Sieve, PR #4).** [Independent review](review-round116.md), entry 421. No mathematical error. Classification: author-originated geometric construction (Zeta Cheng) with an exact reformulation of trial division, the Eratosthenes sieve, wheel factorization and Hardy–Littlewood local densities; no new estimate. Limits: the Selberg sieve parity barrier applies at growing cutoffs; the existing absolute Fourier bounds fail at the square-root cutoff, though not every Fourier-cancellation approach is ruled out; the amplitude weight has no effective uniform lower bound, so weighted estimates do not transfer to unweighted prime counts; small-weight CRT classes do not imply that primes in a prescribed short interval take small weights. Termination deferred to the review of Round 117 (amplitude–phase separation, phase-square CRT linearization, phase jumps, midpoint factor parity, prime-power circles); accepted if Round 117 only reconstructs CRT, Ramanujan sums, the Liouville function and classical sieve identities without a new quantitative estimate. v48 unchanged; S2.

## Round 117. Prime Circle phase and relative-phase intervals

Squaring the supported phase gives a primitive CRT character. Removing the deterministic rotation from a phase difference leaves the truncated distinct-factor sign of the intervening integers. Exact CRT products give full-period pair correlations and the fixed-even-gap exponents. Sparse inclusion-exclusion yields a uniform prescribed-interval relative-phase estimate at every fixed polylogarithmic cutoff. Transfer to actual prime pairs at a power cutoff remains unresolved. Spectral bridge S2. [Report](round117-prime-circle-phase-geometry.md) · [Independent review handoff](round117-research-decision.md)

**Round 117 review (PR #5).** [Independent review](review-round117.md), entry 424. No mathematical error; Lean rebuilt in CI with standard axioms only. The signed-wheel discrepancy bound is an instance of Brun's pure sieve and is not a new prime-distribution theorem; its method reaches the Brun range \(N\le H^{c/(h\log\log H)}\), and neither reaches power-scale or square-root cutoffs. The relative phase is truncated distinct-factor parity \((-1)^{\omega_N}\), subject to the Selberg parity barrier. The termination criterion of the Round 116 review is met in substance.

**Status: paused (accepted by the author, 1 December 2026).** The Prime Circles phase and sieve branch (Rounds 116–117) is recorded as an author-originated geometric formulation with an exact reformulation of classical sieve conditions. Reopen only with a concrete mechanism beyond the Brun range or one that bypasses the parity barrier. v48 unchanged; spectral bridge S2.

**Scope of the pause.** Paused: the common-origin vector product, the phase sieve and their use for prime distribution (Rounds 116–117). All mathematical results, Lean theorems, computations and author contributions are retained. Not paused: the Prime Circles orbit formulation, Frobenius orbit geometry and the marked Hecke work of Rounds 114–115. **Conditions for reopening:** a mechanism beyond the Brun sieve range, a way around the Selberg parity barrier, or a signed-to-unsigned transfer at a growing cutoff (see the unresolved research register).

**Next stage.** CM elliptic curves, height-two formal groups, Frobenius anticommutation and the construction of actual integral operators. v48 unchanged; spectral bridge S2.

## Round 118. Frobenius chiral and quaternion geometry

The author proposed the \(SO(3)\) connection to Frobenius anticommutation and phase reversal. Complex antipodal blocks give a quaternion spin realization. Their rational orbit algebra is split with an explicit index-\(2^{2r}\) integral order. Inert supersingular endomorphisms are division at \(p\), and the arithmetic uniformizer cannot intertwine the original finite-order shift. The actual tower forces a factor over \(\mathbb Q(\zeta_m)\) where the division algebra splits. A scalar-extension model compares the transitions at the cost of a nonunimodular lattice change. Odd relabeling reverses the actual marked depth with the mark fixed. No new Hecke or spectral bridge. [Report](round118-frobenius-chiral-quaternion-geometry.md) · [Review handoff](round118-research-decision.md)

**Round 118 review (PR #6).** [Independent review](review-round118.md), entry 429. No mathematical error; Lean rebuilt in CI with standard axioms only. New observation: the exceptional tower forces a factor \(\mathbb Q(\zeta_m)\) splitting \(B_{p,\infty}\) (by lifting the exponent, \(m\mid n/2\)); the embedding needs a choice and has no specified relation to the pinned jets. Direct intertwiners are obstructed for elementary reasons (finite order versus a non-unit uniformizer; a valuation-\(1/2\) lattice change; depth reversal under relabeling). The pre-registered intertwiner criterion is triggered.

**Status: paused (recommended).** Quaternion/\(SO(3)\) comparison line. Reopen only with a concrete operator on the pinned source chart compatible with the weighted edge diagram. v48 unchanged; spectral bridge S2.

## Round 119. CM deformations and Frobenius valuation

The geometric quaternion uniformizer cannot lift on the fixed maximal-order CM group. A framed quasi-isogeny can conjugate the CM marking, while an actual degree-\(p\) quotient changes the CM order to conductor one. The derivative valuations of the quotient and its dual and their ordinary jet determinants are explicit. No corresponding weighted theta transport or colength estimate was found. Suspend the deformation branch at this boundary. [Report](round119-frobenius-deformation-investigation.md) · [Review handoff](round119-research-decision.md)

**Round 119 review (PR #7).** [Independent review](review-round119.md), entry 433. No mathematical error; Lean rebuilt in CI with standard axioms only. \(\Pi\) cannot act on the fixed characteristic-zero CM group; the only characteristic-zero arrow is a degree-\(p\) quotient with linear-coefficient valuations \(1/(p+1)\), \(p/(p+1)\) (not \(1/2\)) and a conductor-one target outside the pinned full-CM theta theorem. Direct lift, associated-graded and weighted jet/Hecke branches closed; deformation branch suspended. Recommendation: no further round on the Frobenius-quaternion line without a theta transport through non-maximal CM orders. v48 unchanged; spectral bridge S2.

**Round 119 supplementary review** (entry 434, [review §3a](review-round119.md)). The ratio \(v(g_H'(0)):v(f_H'(0))=p:1\) holds only at height two and level one (level two gives \(2p-1\)); it shares the Frobenius reduction with the coupling but is not its exponent ratio. The conductor-one endpoint is outside the pinned `IsogenyIntegrality` hypotheses rather than a known obstruction; a generalization is plausible but would give integrality only.

## Round 120. Nonmaximal-CM theta transport

The normalized conductor-one quotient and dual have zero scalar correction in the pinned one-curve theta frames. The finite-flat norm and rigidified degree-and-sum comparison give the integral transport; ordinary jets retain a derivative determinant cost. T3 in the local classification. The weighted Schur subquotient remains unidentified and marked Hecke transport was not attempted. v48 and S2 are unchanged. [Report](round120-nonmaximal-cm-theta-investigation.md) · [Review](round120-research-decision.md)

**Round 120 review (PR #8).** [Independent review](review-round120.md), entry 438. No mathematical error; Lean rebuilt in CI with standard axioms only. T3 confirmed: zero scalar correction for the normalized one-curve theta lattices at the conductor-one endpoint, for all degrees and all \(p+1\) lines. The derivative cost \(v(q'(0))M(M+1)/2\) is the non-strictness of the vanishing-order filtration under \(q\), so it cannot be avoided by delaying truncation; saturation of the global pullback survives restriction but not quotients. Next test before any Schur or edge construction: insert the actual charged-Schur derivative orders and multiplicities and compare \(\sum_k k/(p+1)\) with \(\mathrm{allowedLoss}(p)=2fa(\log b)^2/p\). T4 and T5 not established. v48 unchanged; spectral bridge S2.

## Round 121 — Charged Schur transport costs

[Round 121](round121-charged-schur-cost-investigation.md) traces the charged Schur test family, relative source colength and marked edge chart separately. Ordinary theta jets have a positive derivative determinant, and a direct coordinatewise transport fails universal compatibility with linear directional changes. A simultaneous integral filtered carrier comparison is missing, so there is no actual gauge or colength budget conclusion. Decision D; v48, T3 and S2 retained. The [permanent independent-results register](independent-mathematical-results-register.md) and [retrospective publication audit](publication-audit-round119-120.md) preserve reusable results and record literature scope and verified attribution.

**Round 121 review (PR #9).** [Independent review](review-round121.md), entry 442. No mathematical error; Lean rebuilt in CI with standard axioms only. Decision D confirmed. The long-order row \(y=a\) that carries the zero information is where ordinary transport exceeds the budget by order \(B^{48}\) (affordable only for \(M/a\le4B^2(p+1)/(mp)\)). Recommendation: close the nonmaximal-CM transport line as a route to the charged construction; keep R120-I and R121-F/L as standalone results. Reopen only with a chart-changing map lowering the transported vanishing order at \(h=1\). v48 unchanged; T3; spectral bridge S2.

**Round 121 supplementary review** (entry 443). Polarized-construction route: in analytic coordinates an isogeny is scalar and commutes with linear directional changes, removing the coordinatewise obstruction; but \(\operatorname{gr}_k(f^*)=\operatorname{Sym}^k(df)\) multiplies degree-\(k\) data by \(a^k\) for every candidate, so the cost at the long order \(a\) remains. **Status: isogeny-transport branch (Rounds 119–121) suspended (recommended).** Open question kept: whether the pinned directional coefficients lie in \(\mathbb Z_p+p\mathcal O_{K_p}\). Next: a standalone note of the independent results.

## Round 122 — Local scaling and approximation

[Round 122](round122-local-flattening-investigation.md) begins after the independently reviewed Round 121 merge. The actual degree-\(p\) arrows have sharp unit-linear scaling thresholds and exact integral strict logarithm radii at their endpoints. The additive-relation proxy admits a precise reduced map (L2), while pure scaling preserves every restored coefficient and supplies no charged precision gain (decision C, supporting E). Actual polarized endpoint tests and gauge comparison remain structurally open. T3, S2 and v48 remain in place.

The Round 122 amendment verifies a narrower sufficient homogeneous pairing interface, a necessary cost per matched primitive symbol, and a field-membership obstruction on universal local null-frame inputs. Charged multiplicities and comparison with actual relative colength remain open. The broader isogeny-transport branch is suspended. The [standalone mathematical note](../notes/Integral_Theta_Transport_and_Jet_Filtrations.pdf) preserves the one-curve results independently.

**Round 122 review (PR #10).** [Independent review](review-round122.md), entry 449. No mathematical error; Lean rebuilt in CI with 660 standard-axiom reports. Decision C for pure rescaling; L2 on the additive-relation model only; sharp logarithm radii \(\rho\), \(p\rho\) confirmed; the standalone note reviewed as a paper, with reference corrections listed. Isogeny-transport branch remains suspended. **Next (Round 123), proposed:** split the long-order charge at the `Count` interface into the Legendre factor of \(\langle P,G\rangle\) and the Frobenius-coupled coefficients of \(G_{\rm dir}\), and decide whether the height-one block's predicted exponent is attained; first check whether the inverse sharpness theorems already settle it. v48 unchanged; T3; S2.

## Round 123 — Prime gears and charged Count

[The Prime Gear System](round123-prime-gear-system.md) is the author's serial extension of the original parallel prime circles. Exact odd/even and partner counts separate the gear arithmetic from the continuous partner ramp. [Round 123](round123-research-decision.md) establishes a stronger local factorial loss at the pinned Count interface, using the exact directional index type and the digit sums on determinant monomials. The nested carry calculation retains the original formal-group and null-frame hypotheses. Sharpness of the same long-order automorphic pairing remains open. T3, S2 and v48 are unchanged.

**Round 123 review (PR #11).** [Independent review](review-round123.md), entry 454. No mathematical error; Lean rebuilt in CI with 663 standard-axiom reports. The sharper local Count error is the exact chart cardinality \(fN\binom N2\) in place of \(fN^3\), a refinement of a lower-order term; the carry calculation is classical and uses the pinned congruences; Prime Gear is mixed radix (author's insight, entry 450). Sharpness of the long-order block at the Count interface remains open. Recommendation: pause the round cycle and integrate Rounds 116–123 into the paper unless a small faithful model of the charged pairing is stated first. v48 unchanged; T3; S2.

**Round 123 supplementary review** (entry 455). The improved Count error holds for all nonsplit primes via the pinned integrality `hG`; Decision A is a written local proof (P2), with no expected change to any admissible range. For Round 124 only charged long-order sharpness in a specified faithful model is recommended, with stopping rules; otherwise pause and integrate Rounds 116–123.

## Round 124 — Gear vectors and alternating Theta pairings

[Prime Gear congruence vectors](round124-prime-gear-vector-algebra.md) record residue-sensitive arithmetic, distinct from the original prime-indexed circles. A [genuine local Theta model](faithful-charged-pairing-model.md) gives charged pairings with and without cancellation while retaining the pinned local hypotheses. The required residue structure of the automorphic image remains unknown. [Decision and review handoff](round124-research-decision.md)

**Round 124 review (PR #12).** [Independent review](review-round124.md), entry 460. No mathematical error; Lean rebuilt in CI with 665 standard-axiom reports. Decision B for the genuine local Theta model (both outcomes, \(S=a!\varpi^Bp^m(1-b)\)) and Decision C for the automorphic pairing. M2 shows that the local Count hypotheses leave the leading residue free; no M3 residue relation was found. **Status: cancellation branch suspended.** Reopen only with a residue relation derived from the standard datum that survives the charged substitution. v49 integration of Rounds 116–124 outlined in the review; not started pending authorization. v48, the standalone note, T3 and S2 unchanged.

**v49 integration (review candidate).** Authorized by the author (entry 461) and written by Claude (entry 462): new Part XII, *Prime Circles, Isogeny Transport and the Local Count Interface*, covering Rounds 116–124 in three sections with a status table. v48 archived in `paper/history/v48/`; the standalone note, T3 and S2 unchanged. Revised after ChatGPT's two reviews (entries 463–465), approved, and merged on the author's authorization (entry 466). v49 is the formal version.

## Round 125 — Exponential self-symmetry and Prime Gear–Theta structures

[Round report](round125-exponential-automorphic-reconstruction.md) · [Decision and review handoff](round125-research-decision.md). Reviewed v49 merge `af5f4c2` is the baseline. Gear modulation, rational lattice displacement and finite Weil actions are classical constructions with an exact gear reformulation. A period-coordinate basis yields a complex Heisenberg action on the actual pinned degree-\(N\) CM theta sections. The standard prime-power Fourier lattice has rank-one residue reduction and largest normalized elementary divisor \(k\). The integral lift to finite-adelic standard data and subsequent charged residue relations remain unresolved. The reviewed M2/M3 distinction and Count refinement are retained. v49, the standalone note, T3 and S2 are unchanged.

**Round 125 review.** [Claude's independent review](review-round125.md) passed it with no mathematical error and endorses Decisions B/D/C and the suspension of the standard-gear-Fourier route. It adds the level dichotomy (valuation-neutral at prime-to-\(p\) level, non-integral at \(p\)-power level).

## Round 126 — Residual Fourier transport

[Report](round126-residual-fourier-transport.md) · [Decisions and handoff](round126-research-decision.md). Based on the corrected main `aea8300` following reviewed merge `ac00a8d`. \(I+\lambda M\) is an integral isometry on standard coordinates when the original input is available, and the graph admits a split integral shear. Neither can be recovered at equal precision from the standard Fourier output alone on the full lattice. The exact row-specific recovery formula separates an active coordinate's Smith valuation from its functional coefficient. Alternative stable Weil lattices exist abstractly. No integral adelic comparison or M3 restriction supplies an arithmetic gain. T3 and S2 are retained.

**Round 126 review.** [Claude's independent review](review-round126.md) passed it with no mathematical error and endorses Decisions C/D and the suspension. It also qualifies the Round 125 level dichotomy to the standard lattice.

## Round 127 — Intrinsic Frobenius and minimal arithmetic residuals

[Round report](round127-intrinsic-frobenius-transport.md) · [Decisions and review checklist](round127-research-decision.md). The pinned inert parameter has a degree-\(p^2\) characteristic-zero residual coefficient of valuation \(p^2-1\) under its prescribed scaling. Exact full and functional-specific ambiguity lengths characterize the necessary additional precision. The actual charged determinant weights permit coordinatewise precision pruning once coefficients are accessible. No independent observation of the M3 image or improved charged inequality follows. The external Fourier and intrinsic transport routes are suspended at their stated interfaces. T3 and S2 are retained.

**Round 127 review.** [Claude's independent review](review-round127.md) passed it with no mathematical error. It recommends stopping transport and encoding attempts at the M3 interface. The next steps it proposes are v50 integration, an actual M3 falsification computation, or a Hecke-congruence question at the source.

## Round 128 — Higher-order CM residual coefficients

[Report](round128-higher-order-cm-residuals.md) · [Review decisions](round128-research-decision.md). Double relative Frobenius modulo \(p\) and the pinned CM chart support force \(b_2\in pR\), giving \(E\in p^2R[[z]]\). Exact CM-\(-7\) calculations and coordinate-change formulas separate this parameter estimate from stronger proposed theta transfer. The genuine one-curve exponent has a logarithmic remainder of depth one in four sampled inert charts. No stronger charged or global bound follows. T3 and S2 are retained.

**Round 128 review.** [Claude's independent review](review-round128.md) passed it with no mathematical error and independently reproduced every CM(−7) table. It endorses the p² floor (B) and the one-curve counterexample (D). It recommends a direct computation of the logarithmic correction V next.

## Round 129 — Intrinsic arithmetic decomposition

[Round report](round129-intrinsic-arithmetic-decomposition.md) · [Decisions and review](round129-research-decision.md). Extract the exact inert formal-group and logarithmic channels directly from the pinned theta-log congruence. The CM-\(-7\) rows separate the channels and explain the extra \(p=17\) steps by residue cancellation. At the source resolution the first log layer is \(p\eta\Gamma_1^p\bmod p^2\); actual charged directions give the extra precision and a finite-degree reconstructed comparison. The polynomial test selects one multidegree. Higher layers and the admitted image do not give a stronger Count or global bound. T3 and S2 remain in force.

**Round 129 review.** [Claude's independent review](review-round129.md) passed it with no mathematical error and independently reproduced the two-channel decomposition and the p=17 table. It recommends v50 integration of Rounds 125–129 before any further round.

**v50 integration (review candidate).** Authorized by the author (entry 497) and written by Claude (entry 498). Adds Part XIII, *Transport, Residuals and the Automorphic Interface*, covering Rounds 125–129. v49 is archived in `paper/history/v49/`. The standalone note, validation outputs, T3 and S2 are unchanged. Revised after ChatGPT's two reviews (entries 499–501), approved, and merged on the author's authorization (entry 502). v50 is the formal version and the baseline for Round 130.

## Round 130 — Standard datum and Hecke congruences

[Report](round130-standard-datum-hecke-congruences.md) · [Review handoff](round130-research-decision.md). The v50 baseline is the authorized merge 97dbb26. The pinned Weil action gives an integral supported split Hecke action on the auxiliary spherical standard span away from the valuation prime. Existing congruences on other pinned carriers do not supply the fixed charged quotient map or an M3 constraint. Matched logarithmic degrees inherit charged depth two via existing Frobenius; the second moment is not determined by the quadratic resolution. No stronger Count or global budget. T3 and S2 are retained.

## Round 131 · Prime Gearbox Algebra

Scalar gears provide CRT synchronization and branched affine correspondences, with a precise obstruction to reverse depth descent. Matrix lattice states identify the actual pinned split spherical right cosets, with Gaussian two-step multiplicities. This does not supply the admitted-chain or charged-fibre comparison. T3 and S2 remain in force. [Round 131](round131-prime-gearbox-algebra.md) · [Decision](round131-research-decision.md)

## Round 132 · Covariant Prime Gearbox

The pinned lift and rational Schur matrix provide distinct covariant observations. Integral height-block changes give an exact internal Count determinant comparison. Split central paths identify spherical datum vectors, but no action with a return has been defined on their actual charged charts. [Overview](round132-covariant-prime-gearbox.md) · [Decisions](round132-research-decision.md)

## Round 133 · Reverse Hecke factorization

The admitted Count chart at fixed arithmetic input has internal height-block symmetries with a weighted determinant kernel. The direct identification of a raw split shear with this block group fails the Hom row test. The actual admitted scalar comparison remains undetermined; T3 and S2 are retained. [Overview](round133-reverse-hecke-factorization.md) · [Decisions](round133-research-decision.md)

## Round 134 · Prime–Channel operator algebra

On a finite product-ring carrier, CRT and local involution projectors coexist and cross-prime blocks vanish. A specified ordering alphabet gives an exact response-ideal synthesis criterion. Historical even place-orbit parity retains its own domain. The direct Hecke-to-admitted-chart branch remains suspended. [Overview](round134-prime-gearbox-operator-algebra.md) · [Decisions](round134-research-decision.md)

## Round 135 · Intrinsic Gearbox generation

The regular characteristic-p model identifies depth kernels with augmentation powers. The intrinsic affine span fills the flag algebra at depth one and has higher-depth diagonal restrictions. Intrinsic commutator reachability has an exact dyadic exception. No admitted theta map is established, and T3/S2 remain in force. [Overview](round135-intrinsic-gearbox-generators.md)

## Round 136 · Actual Theta–CM comparison

Level III for the inert normalized exponent residue: actual resolved moments, labelled coefficient-linear substitution and sharp uniform depth-one lift. No sufficient integral observation for the determinant is known; Round 137 is gated and T3/S2 remain in force. [Overview](round136-actual-theta-cm-intertwiner.md) · [Readiness](round137-transport-readiness.md)

## Round 136B · Integral factor and charged determinant compatibility

A fixed normalization gives a unique integral absorbed factor with a finite source coefficient recipe. The actual charged reverse row gives a sufficient witness-independent coefficient observation at specified precision. A same-reference uncharged variable-power comparison can fail integrality. Charged transport and stability of the actual admitted domain remain open. Level III and T3/S2 are retained. [Overview](round136b-integral-theta-cm-extension.md) · [Level IV assessment](round136b-level-iv-assessment.md)

## Round 136C · Frobenius-twisted chart synchronization

Exact scaled covariance modulo \(p\) preserves the charged null equations. The actual place-field resolutions admit unramified degree-preserving transport. The full coefficient Frobenius has no lift even modulo \(p^2\), and the variable-power dual row can vanish at the destination by the occupied block multiplicities. Integral factor transport on a level-one domain remains open. Level III, the Count bound and T3/S2 are retained. [Overview](round136c-frobenius-chart-synchronization.md) · [Assessment](round136c-level-iv-assessment.md)

## Round 136D · Degree-preserving Galois transport

On the compatible inert domain the pinned finite-part conjugation preserves the level-one module. The inert period ratio is a unit, enabling exact normalized jet, residue and factorial determinant transport on the synchronized admitted chart. A genuine nonzero positive-degree test is proved existentially. Level IV on this domain is submitted for independent review, with Level III, T3/S2 and the existing Count inequality retained. [Overview](round136d-galois-theta-transport.md) · [Assessment](round136d-level-iv-assessment.md)

## Round 137 · Galois descent and fixed-chart constraints

The authorized Round 136D baseline certifies Level IV on the compatible inert domain. The actual Count chain rule compares independently specified charts sharing a raw minor, but shrinking a chart can hide all retained residues of an admitted datum whose fixed target test is nonzero. Any nonidentity compatible inertia difference obstructs full scalar-stable descent above an attained valuation. The actual conjugation pairs compose, and choices differ by normalized central Weil operators. Full scalar residue saturation at an attained valuation leaves coupled M3 relations open. No Count gain, change of T3/S2, or manuscript modification. [Report](round137-galois-descent-report.md) · [Decision](round137-research-decision.md)

### Round 138 — Coupled Prime Gearbox observations

[Research report](round138-coupled-gearbox-report.md) and [decision](round138-research-decision.md). In the reviewed compatible inert setting, tensor products of actual integral standard translates give arbitrarily large same-degree and same-place-profile independent height-one families as the Hom rank varies. Their joint observations fill a simultaneous residue box at an attained depth. Closing the test family under the cyclotomic labels gives exact fixed-family Frobenius return with a common unit and semilinear permutation. Projective coordinates still detect inertia. The optimal normalized image of a chosen joint family, any new M3 restriction and any strict Count gain remain unresolved. Level III, compatible-domain Level IV, matched \(D^2\), T3 and S2 retain their stated scope.

**Round 138 review.** [Claude's independent review](review-round138.md) passed it with one scope request: place the attained depth v_p(λ) relative to the Count lower bound. It also recommends an independent review of Round 136D before v51.

**Round 136D second review.** [Claude's post-merge review](review-round136d.md) confirms the Level IV theorem on the compatible inert domain. It notes that the theorem is a valuation-preserving symmetry and supplies no Count gain on its own.

### Round 139A — Source-level signed tensor dependency

[Source correspondence](round139a-tensor-law-formalization.md) and [formalization PR](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/44). The two-row upstream implementation uses the actual Weil box product, the pinned level-one signed-generator span and the factorial-weighted raw observation. It addresses the dependency of [Round 139](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/36). The PR records compilation and review status.

### Round 139 — Optimal joint image and cost of independence

[Report](round139-joint-arithmetic-report.md) and [review handoff](round139-research-decision.md). For the fixed all-marked height-one family, the pinned raw Count threshold and the charged witness differ by a precisely accounted scale and charge factor. Existing monomial jet integrality already excludes saturation of the literal uniform Count box. The written two-row source reduction identifies the symmetric scalar product ideal and antisymmetric rank-one minor ideal. The actual optimal minor cut after the known factors is unresolved. No new M3 relation or Count improvement is submitted. The two initial Tier 2 Conditional PASS reviews are historical. PR #44 supplies the accepted tensor law, and Round 139 was authorized and merged in PR #36. [Integration and chart audit](round139-final-acceptance-record.md)

### Round 140 — Collision gear and residue covariance

[Source covariance](round140-gear-residue-covariance.md) · [Orbit obstruction](round140-orbit-obstruction.md) · [Pinned parameter tests](round140-actual-coefficient-tests.md). The full relative decomposition subgroup determines which collision labels admit a compatible fixed-place lift. On compatible inputs the actual rank-one derivative and minor ideals transport isometrically, with exact period corrections. Synchronized minima give rank preservation. Reduced orbit closure and covariance leave the same-input minor cut unresolved. The rational Weil rotation splits pairs of separated characters, giving actual two-row saturation of the scalar product box for parity-separated choices even at an inert collision prime. [Rational Weil separation](round140-rational-weil-separation.md) · [Decision](round140-research-decision.md)

### Round 141 — Residual rational characters and the signed orbit

[Full local character classification](round141-residual-character-classification.md) · [Exact character-gap ideal](round141-character-gap.md) · [Integral signed-orbit density](round141-integral-operator-algebra.md). A finite residue-character partition and infinite rank of the actual coefficient family give independent nonzero pairs with equal residual rotation characters. The density statement concerns inputs. The first-partner output pair has a strictly higher minor cut because the exact Fourier weights lie in the constant projection ideal. [Actual strictness](round141-first-partner-strictness.md) PR #50 was accepted and merged after its dependency PR #49. [Decisions](round141-research-decision.md) · [Final review response](round141-final-review-response.md)

### Round 142 — Independent higher-partner divisibility

On the actual odd inert rank-one level-one domain with full partner order greater than two, the constant and first three Frobenius powers of one edge, together with the third-partner coefficient, have exact normalized residue rank one and fraction-field rank five. Successive shared-remainder elimination gives a five-row minor gap of at least 4 + 7ε, with ε = 1 − 1/(p−1), and rational Weil rotations give a witness with gap 14. Decision A is local to this one selected tooth and its partner observations. Cross-tooth independence, optimal determinant attainment and an effective absolute colength saving remain open. [Structure and extraction](round142-higher-partner-structure.md) · [Independent thresholds](round142-independent-divisibility-rank.md) · [Decision and review](round142-multirow-determinant.md) · [Colength interface](round142-colength-interface.md)

### Round 143 — Cross-tooth independence at low baselines

Decision A for the actual odd inert rank-one level-one module. Distinct teeth allow \(N\) first-partner constraints with the same raw projection baseline \(u\), with full fraction-field rank certified by simultaneous rational Weil witnesses. Every unordered pair of distinct selected teeth also supplies lower-baseline mixed observations, with \(M\) additional rows at baseline \(u\). First-Frobenius rows have baseline \(u+1\). Filtered rank bounds and absolute finite-matrix cost curves quantify the local projection-box comparison. The transfer to actual Schur rows or a global source lattice remains open. [Structure](round143-cross-tooth-structure.md) · [Proof](round143-cross-tooth-independence.md) · [Cost](round143-effective-cost.md) · [Interface](round143-colength-interface.md)

## T2 — Actual observation equivariance

[T2.1](t2-1-observation-equivariance.md) records exact but structurally trivial transported-frame covariance for the pinned composite and terminal branching (Decision B). The gauge action is the identity. Central rational rotations act by one scalar per fixed Weyl profile. A compatible noncentral action on the original fixed integral observation image remains open (Decision C). The [PGA transfer audit](t2-1-pga-transfer-audit.md) records six typed interfaces and the downstream scope of corrected RH archives. Independent review gates T2.2 and the original layered-rank T3.

[T2.2](t2-2-noncentral-action.md) proves exact reindexing of the actual admissible chain tensors by determinant-one auxiliary compact actions, with a non-scalar witness on the integral ramified source. It proves that the marked compact acts trivially on source forms and the bordered compact at N fixes the composite output. Decision B covers the uniform family, while Decision C retains the prescribed fixed-image action and detection problem.

**T2.3 — Uniform Source Character Decomposition (Tier 2 review pending).** The actual auxiliary action preserves the uniform ramified threshold and the three pinned integral candidate modules. Prime-to-gauge-prime projectors exist for every gauge prime, including at two. Finite determinant witnesses compose across blocks, and their numerical cuts add with a separate endpoint test. When the central period is a unit, the optimal full-source witness problem reduces to the ramified threshold module. Character-dependent bounds and fixed observation detection remain open. [Report](t2-3-uniform-source-characters.md) · [Verification](t2-3-verification.md)
