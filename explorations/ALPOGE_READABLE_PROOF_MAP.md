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
