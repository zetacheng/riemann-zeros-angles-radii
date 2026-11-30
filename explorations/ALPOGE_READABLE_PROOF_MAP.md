# Readable Alpöge proof map

Primary source `leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. The original release and Rubinstein v2 have distinct normalizations and parameters. Source checks below use the pinned statements and bodies. Independent calculations and certificates are identified separately.

| Input | Pinned proof edge | What Round 73 adds |
|---|---|---|
| H0 | `Data.m_mem`, `eventually_exists_data` | Retain the square-root band and actual congruences. The analytic contradiction for a widened construction requires a fixed weight on all sufficiently late scales, with its constants. |
| H1 | `span_short_integralRamified_eq_top` | Identify the exact chosen $N$-scalar before the kernel-gauge estimate; the normalization cost enters the squared norm twice. |
| H2 | `log_N_mem_Icc`, `mul_jetSize_sub_mainPrimeSum_sub_le` | Separate the lower level bound that cancels the long jet from the level character contributions. Both charges involve $N$. |
| H3 | `heightLe_liftDeterminant_ratio`; the historical word threshold is separate | The compression determinant is bounded by its norm per direction. A matching lower bound on the surviving image is open. |
| H4 | `enough_forms` and its translate count | Retain every dimension multiplier before returning to the weighted error. No new rank assertion for larger $m$. |
| H5 | `mul_completion_cost_le` | Keep the completion cost if the stronger dimension inequality is unavailable. |
| H6 | `indexLe_of_mem_image_normalizedPoincare`, `colengthDvd_comap_upOperator_pow` | The local source index and direct Fourier denominators are distinct from the scalar in the chain identity. |
| H7 | `gaugeLe_compositeLift_at_N`, `log_invGainFactor_le`, `totalRemainder_eq` | At $N$ gain vanishes in the source's account. The exact scalar has a pole in the chosen coordinates, which may be offset by divisibility of the actual image. |
| H8 | `covolume_add_index_nonneg` and `star_inequality` | Generalized cancellation keeps $nS+D_TC_*+2D_TI$ with its signs and coefficients. |
| H9 | The width of the admissible slope range in the historical guide | No new correspondence between this guide hypothesis and a separate readable theorem. |
| H10 | `heightLe_liftDeterminant_ratio` and target restriction | Exact commutation scalar does not measure elementary divisors of the projected direct chain. |
| H11 | `enough_forms` and the nonzero comparison determinants | Neither a uniform net local loss nor a surviving vector that forces the loose C bound has been identified. |
| H12 | `eventually_exists_data_scales` and `eventually_primeRemainder_le_mul_rpow` | Source bound is eventual real $x$ for each admissible fixed $q,d$. The historical guide's moving auxiliary primes and late windows are a different construction. |

## Forward and reverse detection

Forward in the pinned proof, `exists_entireL_quadTwist_ne_zero` chooses a prime in the appropriate class for a fixed right-hand box $\Re s\ge\beta>1/2$ and bounded height. The fixed-prime `sum_entireL_orders_eq_twisted_of_primeRemainder_le` uses real nonnegative residues and the source's upper bound to compare total local orders. `LFunction_ne_zero_of_primeRemainder_le` and the level-changing Euler factors give the final half-plane result.

Reverse in Round 73, the same class of weights contains $q=18480,d=9239$. Its preserved pole at the first critical-line zeta zero and real-axis sign supply the witness for signed optimality. Its arithmetic upper endpoint comes from `eventually_primeRemainder_le_mul_rpow`. The implication from a sign-admissible fixed witness to a family optimum is separate from the source's moving choice of a twist for each right-side box. The certificate is written and computational, with the transfer in this repository's Lean carrying its analytic hypothesis.

[Round 71 graph and original H0–H12 table](round71-star-inequality.md#10-dependency-graph) · [Round 72 cost audit](round72-square-root-barrier.md) · [Round 73 report and certificate derivation](round73-arithmetic-resolution-optimality.md)

## Round 74 local lattice audit

The new identities are (O). The pinned declarations remain (L). The links to Rubinstein v2 indicate analogous roles. They do not identify the respective lattices or parameters. [Round 74 proof and interface](round74-local-elementary-divisors.md) · [Rubinstein v2, H6–H11 and M9](https://www.math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=205)

| Input | Checked readable edge | Independent result or current boundary |
|---|---|---|
| H0 | §[data existence](round74-local-elementary-divisors.md#3-exact-scalar-and-a-sharper-allowance-on-supplied-data-o) | Trim the sparse set before level selection. The cardinality, class and sparsity hypotheses persist. Written proof. |
| H1 | `log_invGainFactor_le`, `normSqAt_normalizedPoincare` | \(a_N\log N=O_P(fm^2b)\) on the revised data. The other size terms remain in the budget. Written proof. |
| H2 | `log_N_mem_Icc` and primeness of \(N\) | The original scale and order of the level persist. |
| H3 | `heightLe_liftDeterminant_ratio` | Product of operator norms still upper bounds the compressed determinant. An estimate for the actual determinant would need its compatible lattices and singular values. |
| H4 | `enough_forms` | A common rescaling preserves spans and independence. |
| H5 | `mul_completion_cost_le` and determinant witness | Input colength and level clearing are distinct. The revised family still carries the smaller colength witness. It gives no formula for the initial global slope. |
| H6 | `colengthDvd_integralFormsAt_diagPointN`, `colengthDvd_comap_upOperator_pow` | Exact full-source gauge exponents and finite-DVR selected coefficient lattice are reconstructed in writing. Iterated \(Up\) itself remains uncomputed. |
| H7 | `gaugeLe_compositeLift_at_N`, `targetLattice` | Scalar and direct exponents give a tighter uniform upper charge. The three costs are distinguished. Lean verifies finite diagonal arithmetic and homogeneity of minors. |
| H8 | `covolume_add_index_nonneg`, `star_inequality` | Independence and the level determinant witness persist under the revised bound. No new mean-slope inequality for Theorem C. |
| H9 | Historical slope range | The truncated profile gives a local language for the range; bounds for the actual surviving unscaled profile are open. |
| H10 | `restrictToY`, scaled good projector | The pushed-forward finite integral translate sum preserves the target tests. The split projection lemma is proved in writing. The actual map's split and saturation data are open. |
| H11 | `enough_forms` | The assured complex rank does not bound how many low-depth directions a non-saturated map can remove. The selected input index is bounded separately. |
| H12 | `Parameters.IsLargeScale.exists_isAdmissibleData` | The original scale supply allows the trimming before \(N\) and the weights are chosen. It still uses the source range of \(m\). |

## Round 75 all-twist and selection audit

(L) identifies pinned inputs. (O) identifies independent deductions. The guide roles remain historical comparisons. [Round 75](round75-all-twist-determinantal-ideals.md) · [Round 71 H0–H12](round71-star-inequality.md#11-h0h12-rubinstein-v2-iii11-retained-with-the-readable-edition-counterparts)

| Input | Pinned input and Round 75 interface |
|---|---|
| H0 | (L) The admissible data and source dimensions remain as in Round 74. (O) The same surviving family is used when scaling. |
| H1 | (L) Short forms and the trivial-twist Gram norm. (O, written) The affine direct Fourier datum loses at most \(f n_{j+1}\) at step \(j\), with the source preimage unchanged. This is a subleading height improvement. |
| H2–H4 | (L) Level size, comparison height and translate supply. Latent residual coset and direct-chain cancellation remain open. |
| H5 | (L) The carrying matrices in Theorem A are allowed to depend on the embedding. (O, written) The actual carrying threshold is the supremum over embeddings of the raw-minor charge, with slack for nonattainment. The parent selection index remains separate. |
| H6 | (L) The all-twist \(\Theta_\vartheta\) lattice and injectivity. (O, written) Quotient the actual tests by duality with the row module and compare finite fields by approximate raw row bases. Fixed-base exact finite selection follows from Nakayama. |
| H7 | (L) The glued-chain identity and \(N\)-units away from the level. (O) The truncation formula isolates genuine absorption on the fixed family and is proved in Lean on finite valuation profiles. The central \(Up\) factor has a written Gauss valuation. |
| H8 | (L) The main covolume inequality uses the same family in both terms. (O, written) A local comparison for the Gram height plus exact denominator charge isolates the truncated absorption. A uniform improvement across embeddings is open. |
| H9 | (O, written) Raw-minor infima define an intrinsic coefficient-field limit. Their values on the actual surviving chain are unknown. |
| H10 | (L) The scaled good action commutes with the lift on principal forms. (O, written) On its ambient lattice the saturated image differs from the scaled image by at most \(e_K\nu_N(|\mathcal G|)\) per direction. The actual preceding image still needs a comparison. |
| H11 | (L) Theorem B guarantees complex rank. (O, written) The filtration and denominator correction for selection needs a same-rank lattice index. A finite pool admits a generating basis, but the fixed selected basis has no known bound against the full parent. |
| H12 | (L) The original supply persists. (O) No new scale restriction, effective conductor bound for finite tests, or \(m\)-exponent improvement. |

Lean verifies scalar preimages and intersections of tests, and diagonal cost arithmetic. The actual all-twist row module, Fourier refinement and selection interface are written proofs.

## Round 76 source inverse and surviving comparison

[Round 76 proof and candidate chapter](round76-proportional-rank-minor-witness.md)

| Input | Pinned input and independent update |
|---|---|
| H0 | (L) Trimmed admissible data and the same translates specify the local \(Up\) and full surviving comparison. No new scale choice. |
| H1 | (L) The source's global short-vector property is retained. (O, written) Selection from the actual short pool keeps the existing bounds at every archimedean automorphism. |
| H2–H4 | (L) Level size, Hecke data and translate supply. (O, written) The actual opposite coset has a controlled inverse on the ramified block; the original absolute size and rank estimates are unchanged. |
| H5 | (L) The preimage colength witness from Theorem A. (O, written) The forward image of that preimage contains \(N^{hf k}L^L\), which is a separate comparison from the original carrying budget. |
| H6 | (L) The glued scalar connects the upper chain to the lower target tests. (O, written) The residual \(Up\) has no positive slope of the glued-scalar order in the stated source gauge. The actual projected direct image is unresolved. |
| H7 | (O) \(D_j(T_U)\le D_j(T_L)+jhf k\) holds on the compatible parents. This is an upper valuation estimate and can transfer a lower cost once a parent witness exists. Lean checks the finite valuation transfer and inverse determinant bound. |
| H8 | (L) Theorem C uses the same family in both index and covolume. (O, written) A locally nearly saturated legal selection exists against the actual short pool at one embedding. A simultaneous selection or a bound against the larger local direct parent is open. |
| H9 | (O, written) The source inverse bounds its largest elementary exponent. The low-depth profile of the full surviving direct chain still lacks a witness. |
| H10 | (L) The actual good projection has the ambient bounds from Round 75. The projection on the preceding direct image and the local effect of stacking translates remain open. |
| H11 | (L) Theorem B supplies near-full complex rank. (O, written) A same-rank finite-colength selection with index \(I\) adds at most \(I\) to an upper valuation estimate for the minors. Comparing the fixed selection to the required parent is still open. |
| H12 | (L) The trimmed scale supply persists. (O) The source reverse exponent is negligible on those scales; there is no proved change to the main budget or exponent. |

## Round 77. Projected recoverability

| H0–H12 edges | Status |
|---|---|
| H0, H2–H4, H12 | Same supplied data, levels, translates and scales. |
| H1, H5 | Short family and index persist. The new test needs conjugate-integral rows. |
| H6–H7 | The seesaw and glued rewrite transfer the kernel and give the stated mixed determinant test. |
| H8–H9 | The pinned Rallis identity applies on the lower target. It leaves a local valuation estimate open. |
| H10–H11 | Good action commutes with lifting. The lower lift preserves rank; projected lattice saturation remains open. |

[Round 77](round77-arithmetic-recoverability.md)

## Round 78. Arithmetic shortness

| H0–H12 edges | Status |
|---|---|
| H0, H2–H4, H12 | Same data and level. The level interval funds the long-row restriction and retains the endpoint terms. |
| H1 | Jet growth, exact row count and arithmetic shortness reconstructed. The tighter written allowance keeps the k−1 count. |
| H5–H7 | Separate source index, all-twist gain, allowed loss and exact flooring. The finite signed algebra is in Lean. |
| H8–H9 | The individual size is compared to the same direction amount as C. |
| H10–H11 | The projection has an explicit upper overhead. This bound contains no rank-supply conclusion. |

[Round 78](round78-theorem-a-arithmetic-shortness.md)

## Round 79. Rank supply

| H0–H12 edges | Status |
|---|---|
| H0, H2–H3, H12 | Same data. The field, level and second-moment bounds are not generalized to larger m. |
| H1, H5 | Short images retain their sizes; the new translate count must enter the index budget. |
| H4, H10–H11 | Two-error greedy proof improves the complex rank deficit after ramification. Projection affects the preimage in the proof. |
| H6–H9 | Recovery and local slope estimates are separate. The sharpened rank deficit can enter C's completion cost. |

[Round 79](round79-theorem-b-rank-survival.md)

## Round 80. Global arithmetic balance

| H0–H12 edges | Status |
|---|---|
| H0, H2–H4, H12 | Same regular family and scales; the rank input can use the alternative Round 79 supply. |
| H1, H5 | A's squared norm and per-prime index envelope enter the same completed basis. |
| H6–H7 | The single-lift compression ratio and the actual number of quotient factors give the unabsorbed C budget. |
| H8–H9 | Product formula on the matching forward/inverse ratios. Written signed invariance under coherent basis transport. |
| H10–H11 | Actual projection compression and an explicit completion charge; Lean verifies its deficit transfer. |

[Round 80](round80-theorem-c-global-balance.md)

## Round 81. Joint feasibility and radial confinement

| H0–H12 edges | Status |
|---|---|
| H0, H2–H4 and H12 | A larger m requires a new scale theorem; endpoint estimates remain hypotheses when data change. |
| H1, H5–H7 | Shortness, gain and index are on one family. Raw minor necessity is restricted to the fixed lattice model. |
| H8–H9 | Elimination retains the signed deficit. Analytic limsup enforces a joint bound, with no minimal individual cost. |
| H10–H11 | Completion and selection remain in the same comparison. Lean checks the finite cancellation algebra and the radial annulus interface. |

[Round 81](round81-coupled-arithmetic-hard-wall.md)

## Round 82. Half-density interpretation of the finite comparison

| Input | Pinned edge or established interface | Round 82 addition |
|---|---|---|
| H1 | ShortAndEnough.lean, span_short_integralRamified_eq_top and log_invGainFactor_le | The rational scalar contributes twice its log to each squared norm and \(2r\) times its log to a rank-\(r\) Gram determinant. |
| H5–H7 | IntegralTargetForms.lean, targetLattice; ShortAndEnough.lean, indexLe_normalizedPoincare; Round 76 actual finite source inclusion | In a fixed local model, the ratio of the indicator norms for \(Up^h U\subseteq L^L\) is its index to the power \(-1/2\). The place normalization and lattice gauges are explicit. The same Haar identity holds for a full-lattice comparison of the all-twist target, with its own index. These are exact volume identities and do not change the known index budget. |

The Spin and Fourier constructions introduce no new input to the pinned proof graph. [Source paths, declarations and derivation](round82-arithmetic-spinors-and-divisibility.md#8-the-precise-alpöge-comparison)

## Round 83. Inert quaternion and sharpness comparison

The source's odd Frobenius-iteration filter, unit lowest coefficient, partner coupling and simultaneous sharpness witness were checked at the primary pin. The separate quaternion valuation calculation uses opposite parity of the depths of two scalar terms. Cayley–Dickson doubling loses this property at every inert completion. The local even-unimodular comparison preserves two marked quaternion intersections without giving a replacement for the coefficient tests of A or C, or a new rank statement for B. [Pinned comparison and exact limits](round83-quaternionic-e8-arithmetic-compatibility.md#e-comparison-with-the-pinned-arithmetic-proof)

## Round 84. Exponent weights and the graded CM–Fock interface

| Pinned stage | Checked connection | Limitation |
|---|---|---|
| FrobeniusCongruence and Exponent | Odd/even support in the actual normalized coefficient quotient and a unit witness at degree \(p+1\). | Multiplication of the theta layers uses a two-index sector. Composition gives the single-index skew quaternion model. |
| Count, predictedDivisibility and mul_tsum_deductionAt | Exact weighted occupation trace on the actual inert count data. | The trace repackages the count. The jet inequality still requires admissible charges and factorial control. |
| Sharpness, OneCurve and Couplings | The valuation at the formal-parameter degrees \(p^{2j}\) equals the odd floor sum there. The first odd coupling has the actual negative scale \(1/(p-1)-1\). | The residue model does not preserve the coefficient algebra or the fractional scale. It gives no substitute for BoundAttained or the comparison determinants. |

[Valuation proof, quotient obstruction and source declarations](round84-cm-fock-correspondence.md)

## Round 87. Limits of complexification

Exponent's ordinary product belongs to a two-index sector, while the associative skew rule concerns composition. On the actual quotient modulo \(p\), absolute Frobenius multiplies a surviving valuation by \(p\). This quotient cannot be transported additively into the complex octonions. No new A gain bound, B surviving-rank result, or C comparison with the simultaneous witness follows from the Hermitian geometry. [Source comparisons](round87-complexified-octonions.md#c-arithmetic-bidegrees-and-coefficient-loss)

## Round 85. Curvature does not replace a coefficient comparison

The integer-indexed Riemann seed has a genuine rational-prime parity split and separate Mellin multipliers. Neither sector inherits the original scalar Poisson normalization. There is no transport of odd-coupling units and partner deductions to its signed cosine moments, no survival or saturation comparison, and no Hermitian or height inequality implying the real Laguerre sign. The certified analytical counterexamples and the low-frequency window therefore do not change any A–C proof input. [Round 85 source audit](round85-arithmetic-curvature-positivity.md#c-a-genuine-parity-split-of-the-riemann-seed-and-its-first-missing-comparison)

## Round 86. Polarized Hom lattice and trace comparison

| Interface | What the polarized square supplies |
|---|---|
| H5, H6–H8 | Norm graph gluing changes the trace covolume by exactly \(p^{-2}\). It preserves the original factors by intersection and introduces negative-depth mixed vectors, so it does not implement the original arithmetic lattice normalization or a slope estimate. |
| H10–H11 | The right quaternionic module has rank two and invariant common \(P\)-adic filtration. No map into the projected translate family, no surviving rank bound, and no all-twist saturation comparison were obtained. |
| C | The trace determinant comparison is a scalar product-formula identity for a fixed rational space. The pinned Rallis adjoint composite uses a twist-dependent operator and Hermitian pairings on different spaces. A matching ramified test vector with the actual coefficient gauges is still missing. |

These are comparison boundaries for the existing H0–H12 assignments. [Round 86, actual interfaces and pins](round86-double-cm-filtered-e8.md#g-i-theta-volume-and-the-pinned-proof)

## Round 88. Theta mean, norm operator and reciprocal heights

| Interface | Pinned mechanism |
|---|---|
| H5, H10–H11 | The common completed basis cancels in the twist volume ratio. Conjugate finite embeddings give two carrying determinants; the rank deficit is charged separately through auxiliary vectors. |
| H6–H9 | The good-space Hecke determinants transfer across signatures. The chain determinant is a product of one-step Gram determinants with additional quotient-character ratios. Compression and the four-factor main-pair height retain the jet size and sharp coefficient measurements. |
| Theorem C | Same-twist forward and inverse height certificates multiply to the constant family one. Its nonnegative budget follows from the rational product formula for the norm of the common multiplier. |

[Round 88 declaration-level dependency map](round88-siegel-weil-rallis-norm.md)

## Round 94. Finite graded operator on the weighted lower row

| Interface | Pinned result and Round 94 deduction |
| --- | --- |
| H6–H7 | The glued upper gain is certified on the original gauge-tested source. The lower comparison in `exists_lowerChain_poincare_eq` carries the same endpoint test into the maximal-displacement block. Full adjoint integrality remains open. |
| H8–H9 | `exists_inner_weightedChain_eq` and the truncated TauCeti triangle give prefix Gram operators. The full Rallis product and its scalar yield the endpoint Gram; intermediate common Hecke diagonalization is conditional. |
| H10–H11 | Good projection and surviving translates have the original index and rank witnesses. The finite operator uses the images of the good *lower* test space, whose injectivity comes from `lowerChainAtLevel_injective`. |
| H12 | The scale supply changes the CM field and test spaces with multiplicity. No isometric transition compatible with the arithmetic gauges is supplied. |

The marked spectral moment recovers the same determinant family and works with the same reciprocal height certificates. Spectrum without the grade marks can lose even the endpoint valuation. [Round 94 pinned declarations, deductions and counterexamples](round94-arithmetic-dirac-operator.md)

## Round 95. Joint Hecke decomposition on the lower row

The split local commutation theorem and the common nonsplit vacuum operator give actual commutation of the prefix Grams. The marked Jacobi weights retain the collective chain determinant (H8–H9). A compatible splitting of the finite-place gauges, including the cost of congruent eigensystems and their projectors, has not been established (H6–H7 and H10–H11). [Round 95 source audit and written deduction](round95-hecke-joint-spectral-decomposition.md)

## Round 96. Relative prefix metrics and endpoint arithmetic descent

The original determinant comparison (H8–H9) has a new archimedean shape bound at the defining embedding, from uniform split vacuum estimates after cancellation of the common nonsplit factors. The actual auxiliary basis and conjugate-place gauges give algebraic scaled endpoint Gram matrices (H6–H7), without an all-place dual-lattice comparison on the intermediate images. Theorem B retains its original selected family, and there is no new scale-compatibility input (H10–H12). [Round 96 pinned dependencies and deductions](round96-adelic-metric-rigidity.md)

## Round 97. Projective endpoint metrics and the arithmetic cost of dispersion

H6–H7 now have a paired defect identity for the scaled individual endpoint tests. H8–H9 have uniform projective attenuation at the defining embedding and a root-free deformation-cost lower bound from the product formula. The determinant certificate has no proved bound for that projective invariant. H10–H12 retain the same selection and scale supply; the actual dimension lower bound prevents the available normalized estimates from controlling ordinary trace errors. [Round 97 pinned source audit](round97-asymptotic-adelic-metric-rigidity.md)

## Round 98. Scalar–projective separation

H6–H7 retain the original paired gauges and now bound local eigenvalue-ratio denominator depth by the sum of two Gram determinant valuations away from the twist conductor. H8–H9 separate the actual normalized scalar and the small split residual, and have a four-evaluation shape witness on the unchanged auxiliary basis. H10–H12 still require the original filtered selection and scale supply. The same-twist certificates apply to the unchanged determinant ratio, while replacing the lifted forms by scalar models has no compatibility theorem. [Round 98 source audit](round98-scalar-projective-arithmetic-capacity.md)

## Round 99. Coefficient-to-pairing and inverse-height certificate

H6–H7 retain the labelled derivative allocation, indicator and character factors in the original twisted pairings, with the same twist in both conjugate gauges. H8–H9 use the resulting numerical height bound with the independent Rallis determinant comparison. H10–H12 still need the original projection, surviving rank and scale supply. The fixed rank-one tests do not furnish a rank theorem on the good space. [Source audit and dependency table](round99-coefficient-level-siegel-weil-rallis-sharpness.md)

## Round 100. Carrying, spanning and marked rank

H6–H7 give an all-order minor denominator bound under the original paired carrying on auxiliary evaluations. H8–H9 retain the independent top Gram comparison; the inverse Gram is the needed metric on the auxiliary evaluations. H10–H12 use Theorem B's analytic spreading and actual chosen translates. The marked rank-one kernel matrix has higher Fourier/flat-block ideal comparisons of its own; it has no pinned transport to the good-space columns. [Round 100 report](round100-rank-sensitive-arithmetic-evaluation.md)
