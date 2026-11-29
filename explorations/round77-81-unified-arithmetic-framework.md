# Arithmetic Recoverability, Global Constraints and the Geometry of Riemann Zeros

## Executive summary

The same independent family plays three roles. A upper-bounds the sizes of its individually short normalized images and the cost of making them integral. B supplies enough independent images to use a global determinant. C completes them and prevents the Gram determinant and the finite-place index from being simultaneously too small. Both sides contain the same nominal weight budget. Subtracting it makes the weighted prime remainder the signed output. The entire family of eventual upper bounds detects off-line zeros by the good-twist argument. The author's circle places these zeros on the unit circle because the radius reads only the real part.

This programme adds a more precise **projected kernel and local recovery criterion**, a **tighter row-size majorant**, an **improved complex rank deficit**, **smaller determinant and completion allowances**, and a **coupled lower bound on any effective upper allowance for a fixed certified weight**. It does not establish a positive intrinsic loss at a named prime, a necessary arithmetic restriction \(m\lesssim\sqrt{x}\) for every possible construction, or an independent RH proof.

The formal baseline is v28, commit 9616df258d253237cb73131963383ccf485fcd47, with the main-branch correction 5e6c92672d992acc0b38364c26923652bf64a4f7. The source pin is leanprover-community/riemann-hypothesis at 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The reports cite the exact declarations and paths at that pin. [Source policy](RESEARCH_MAP.md) · [Updated H0–H12 dependencies](ALPOGE_READABLE_PROOF_MAP.md)

## Foundation from Rounds 71–76

Round 71 reconstructs the same-family two-sided covolume comparison and the amplification of the signed remainder by m. Round 72 isolates an optimization of sufficient estimates with the square-root balance \(x/m+m\), distinguishing it from construction necessity. Round 73 certifies a critical-line pole and the real-residue conditions at the fixed admissible weight \((18480,9239)\). Its analytic consequence is the positive square-root limsup, not an exclusion of zeros with this single detector. Round 74 chooses a legal trimmed admissible family and improves the \(N\)-clearing allowance to \(O(mfb/\log b)\). Round 75 replaces the direct Fourier charge \(2fn_jn_{j+1}\) by \(fn_{j+1}\) and gets the all-twist raw-minor formula for the infimal necessary carrying cost. If the glued scalar is moved outside the raw map, the formula becomes \(\max_j(j\lambda_\iota-d_j)\) at the chosen embedding. Round 76 finds an actual opposite coset inverse \(WV=N^{f(k-1)}I\) on the ramified source. It controls the \(Up\) comparison by \(jhf k\) in \(N\)-units, negligible compared with \(j\lambda_\iota\) on these scales. The final projected image still needs a separate witness. [71](round71-star-inequality.md) · [72](round72-square-root-barrier.md) · [73](round73-arithmetic-resolution-optimality.md) · [74](round74-local-elementary-divisors.md) · [75](round75-all-twist-determinantal-ideals.md) · [76](round76-proportional-rank-minor-witness.md)

## How the construction works

### 1. The prime remainder enters through finite divisibility

The differentiated kernels have nominal degree \(\kappa(\tau)\) at an infinite place and one long order \(a=xb\) on the \(a\)-places. A prime-power partner removes part of a degree budget after the shift of place. Surplus degrees are the clipped terms of \(s_p(y,\tau)\). Odd inert powers and the half-weight at the ramified prime are encoded by \((1-\chi_K(p^e))/2\), and split powers make no contribution. Multiplying by \(\log p\) and summing prime powers gives the actual \(\mathrm{primeSum}\). The change from the \(x_1\) ramp to the \(x\) ramp on the \(b\)-places produces the \(q_0\)-class-one signed remainder. Subtracting its mean leaves
\[
 R=a[\#\Phi_b(R_{q_0}(x)-R_{q_0}(x_1))+\#\Phi_aR_1(x_1)].
\]
These are target gains with allowances on input submodules. They are not assumed to be exact valuations of every chosen image. [Round 78, §§2–4](round78-theorem-a-arithmetic-shortness.md)

### 2. The jet, the direct map and the normalization

The chain runs on adelic vacuum translates. Their jets make linear maps of Weyl coordinate spaces. Taylor-to-derivative conversion accounts for \(\log(j!)\); the CM period and principal scale account for \(j\log(M_0/\Omega)\). Sum these row-by-row over the m lifts. The count with one long row and \(k-1\) short rows gives the refined sufficient row budget. At \(N\) the branch restriction removes a large factor from the squared norm. The rational normalizer \(c_B\) removes the certified finite gains and pays the allowed losses and rounding. In the squared norm this contributes \(2\log c_B\); after subtracting the modeled gains, positive \(R\) comes with sign \(-mR\). The result is A(a)'s \(M-mR+S_A\). A(b) separately measures how many logarithmic index units are needed to pass all the allowed twist lattices. The two estimates use the same images. [Round 78, §3](round78-theorem-a-arithmetic-shortness.md#3-exact-unabsorbed-accounting)

The level rewrite identifies a projected upper observable with a nonzero scalar times the lower lift of the projected Poincaré map. The double lift is needed for the glued-datum rewrite. The level \(Up^h\) changes the input gauge, the restriction changes the output gauge, and the scalar records that change in the comparison. The \(Up\) inverse preserves ramified information before lifting and bounds the local loss there. The projected observable preserves precisely the source quotient determined by the lower Poincaré image. The orthogonal projection may discard directions before the lower lift, while the lower lift itself is injective. Finite Fourier recovery of a datum does not invert evaluation on forms. The Rallis adjoint computes the lower Gram operator and separates a scalar, the modulus contribution and the Hecke operator product. A conjugate-integral Gram contraction is a legitimate local inverse criterion; its required valuation, and a reverse from the lower quotient to actual short upper inputs, are unknown. [Round 77](round77-arithmetic-recoverability.md)

### 3. Independent short directions

A over the source gives many individually short vectors, but their images under a single map may land in the same small subspace. The good idempotent e₀ keeps the prescribed good representation types. For the scaled Poincaré map the actual first norm estimate gives near-isometry from below, apart from a small error. The second relative moment bounds the sum of \(\|B^*\rho(g)B\|_{\rm HS}^2\), which is the trace of the square of the averaged frame. In the greedy use of this estimate, some translate places little energy in the already spanned target, so the near-isometry implies that its preimage there has small dimension. That translate adds directions. Keeping both \(b^{-4}\) errors yields the improved recurrence in Round 79 and a near-full complex rank at the same order of translate count. The central ramification restriction has a separate \(f/(N-1)\) loss. Scalar normalization preserves these ranks, and a basis can be selected from the actual short images because they span the same range. In a coherent coefficient model complex independence yields fraction-field independence. The \(N^a I\) example shows why no bound on local minors or rank modulo \(N\) follows. [Round 79](round79-theorem-b-rank-survival.md)

### 4. One determinant and its completion

C extends the independent family to a basis with explicit auxiliary forms. A missing dimension costs \(2x_1^2b^2+b\) in the pinned comparison, so the defect matters even if each available vector is very short. For each place the regular twist admits a nonzero comparison determinant. The one-lift operator is a multiple of glue composed with its adjoint, compressed to the good lift. Its pairing comparison with a common positive definite form produces the quotient of a twisted and untwisted compression determinant times an inverse Hecke factor. The common twist-independent determinant cancels. The one-lift inequalities add over m; the chain contributes quotient factors indexed by pairs of lift positions. These are ratios on their own relevant determinant spaces. Treating them as successive endomorphisms of a common compression would change the proof.

For the completed basis, the forward volume ratio is bounded using two integral Gram arguments at conjugate places, A's index for the selected vectors and the completion scalar for the others. Its inverse is bounded by the determinant comparison. Their product is 1 at the same twist at each place. The product formula applied through the height interface forces the sum of the corresponding upper logarithmic allowances to be nonnegative. This is why the arithmetic basis cannot have arbitrary small global size and index simultaneously. Counting exactly the pair ratios and using the better B deficit yields smaller upper allowances. The retained norm envelope for the one-lift compression contributes \(3fm^2bL^2\) overall, with no matching intrinsic lower bound. [Round 80, §§1–2](round80-theorem-c-global-balance.md)

### 5. Cancellation and analytic output

With \(Q=D_T/n\), the comparison implies
\[
 mR\le S_A+Q(C_0+2I)+(Q-1)(H-M).
\]
Here \(I\) is the per-target-direction index allowance, \(C_0\) the comparison error before completion, and \(H\) the per-missing-direction cost. The common \(M=mk\,\mathrm{directionAmount}\) is dictated by the same nominal jet sizes minus prime gains, not fitted to the selected family. C obtains it from summing the \(k\,\mathrm{directionAmount}\) contributions in the inverse comparisons. The dimension factor is explicit rather than an assumed equality of ranks. With the pinned absorption and \(Q\le2\), this is \(mR\le fa L^5\). Dividing by \(ma\#\Phi_b\) and restoring both signed endpoints gives the normalized \(R_{q_0}\) bound. The scales yield eventual exponents \(-1/2+\varepsilon\) for each fixed admissible weight, first for all large integers and then all large reals. It is the normalized remainder; multiplying by \(x\) gives \(G_w\). [Round 81, §§1, 4](round81-coupled-arithmetic-hard-wall.md)

For potential zeros strictly to the right, arithmetic estimates must cover the whole relevant fixed-modulus residue family as allowed by the source. Choose a good twisting prime for the box of the proposed zero with a threshold \(\beta>1/2\). The Laplace polar residue of the weighted ramp is a difference of zero orders. Nonvanishing of the twisted factors in that box supplies the sign on the real interval and the zero twisted orders at the point. Landau applied with the eventual one-sided bound makes the residue zero. Induction of characters preserves the required nonvanishing comparison by the Euler factors. This is the pinned right-half-plane theorem; reflection gives ζ's critical line for nontrivial zeros. Since \(|w_B(\rho)|=B^{\Re\rho-1/2}\), right and left exclusion give the unit circle. Angle is \(\Im\rho\log B\bmod2\pi\) and is not determined by the radius argument. A certified slab gives a corresponding annulus. Finite-scale numerical bounds for the ramp alone are not a slab theorem. [Round 81, §4](round81-coupled-arithmetic-hard-wall.md#4-feasibility-to-radial-confinement)

## Dependency graph for independent review

~~~mermaid
flowchart TD
  D[Admissible data and scale supply] --> J[Weyl jets and prime partner degrees]
  D --> M[Level and amplitude moments]
  D --> TW[Regular twist family]
  J --> A[A: all-conjugate size and finite index]
  M --> B[B: translate span and ramified rank]
  A --> Y[Same independent short family]
  B --> Y
  TW --> H[One-lift comparison ratios and chain factorization]
  H --> C[C: completion and paired product formula]
  Y --> C
  Y --> X[Eliminate common main amount]
  C --> X
  X --> R[Normalized remainder with both endpoints]
  D --> R
  R --> G[Full-family eventual one-sided bounds]
  G --> L[Good twist and Landau zero detector]
  L --> W[Functional symmetry and unit-circle radius]
  F[Fixed-weight analytic lower witness] --> Q[Coupled restriction on the effective upper allowance]
  R --> Q
~~~

Round 77's mixed Gram criterion is a proposed refinement at the interface from jets and upper evaluations to index. The analytical lower witness does not feed the zero detector as a substitute for the full-family upper bound.

## What the bounds establish

| Question | Result |
|---|---|
| Arithmetic recoverability | Proven for the fraction-space quotient of the projected map. A local inverse-depth test is explicit, but no proportional-rank denominator bound, low minor or absorption fraction for the final image is proved. |
| Rank | New \(O(b^{-4}D_T)\) complex deficit with the same order of translate allowance. Local saturation remains open. |
| Global height | A sharper comparison count and completion charge are proved as upper bounds. No necessary quadratic compression height is proved. |
| Normalization invariance | The coherent signed degree in a fixed number-field model is invariant by the product formula under compatible changes of basis. The actual envelopes of the formal proof require separate treatment. |
| Local barrier | No individual intrinsic major cost is localized. A large scalar can transfer across the intervening lattices. Round 76 excludes large positive \(Up\) exponents in the relevant gauges. |
| Coupled barrier | A new quantitative lower bound on the **effective upper allowance** at the certified fixed weight holds along arbitrarily large integer scales, uniformly over the certified presentations tested at those scales. |
| Structural barrier | Several necessary conditions for retaining specific existing majorants are identified. No theorem rules out a different admissibility or height regime with a larger m. |
| Meaning of square-root scale | The pin proves a sufficient accuracy, and the fixed-weight analytic witness rules out improving that particular signed output by a fixed power with eventual valid supply. There is no deduced necessary local cost from that fact. |

On the trimmed supply the coupled result forces a reserve of order at least \(fxb/\log b\) along a sequence. It accounts for the real-to-integer transfer and both endpoint terms. It remains a bound on the joint certificate, so it does not prove a new normalization-invariant local \(\Omega(fm^2b)\) loss. The generalized multiplicity table in Round 81 separates the scalar inequalities that formally continue from the new data and rank supply that would actually have to be proved. [Coupled constraint and scales](round81-coupled-arithmetic-hard-wall.md#2-quantitative-coupled-constraint-for-the-actual-fixed-weight)

## Interfaces to the earlier research

| Earlier concept | Mathematical status here |
|---|---|
| Radial deviation and zero-pair symmetry | Exact logarithmic radius and reflection sign. A one-sided zero detector plus reflection gives zero radial deviation; it does not constrain height by itself. |
| Impulse ledger and arithmetic capacity | The product formula and signed determinant degree give exact changes at places. The same-family size/index comparison supplies a rigorous one-sided arithmetic budget. No mechanical model is identified with it. |
| CM multiplicity and theta structure | The actual kernels and partner exponents give a rigorous prime-sensitive construction. The previous height-two formal-group and B4 calculations are local examples; they are not identified with the full lift chain. |
| E8 and determinant models | Useful lattice analogies and precise counterexamples in their own models. No implication from E8 to the current arithmetic construction is established. |
| Operator positivity | Positive complex Gram operators justify nonzero volume and spectral rank estimates. They impose no necessary \(p\)-adic inverse depth and give no dynamical law for zeros. |

[Radial ledger](v23-radial-momentum-impulse-ledger.md) · [CM and capacity](v24-arithmetic-capacity-cm-multiplicity.md)

## Candidate manuscript package for independent review

| Section | Precise material to review |
|---|---|
| Arithmetic Recoverability | Round 77 §1 kernel equality under the actual factorization; §2 pinned adjoint; §3 mixed determinant criterion, proof and rational counterexample. |
| The Arithmetic Origin of Shortness | Round 78 exact statements of A(a)/(b), jet convention, prime partner formula and unabsorbed ledger; check retained \(k-1\) row estimate against the specified input inequalities. |
| Rank Supply and Survival | Round 79 exact two moment hypotheses and written proof of the \(O(b^{-4})\) rank deficit; no strengthened local saturation premise. |
| Comparison Determinants and Global Balance | Round 80 exact comparison ratio, completion inequality and signed model invariant, each with its basis and valuation convention. |
| Coupled Arithmetic Constraints and Square-Root Resolution | Round 81 §§1–3 exact elimination and fixed-output lower reserve theorem; existence and endpoints are separate hypotheses. |
| Radial Confinement of Riemann Zeros | Round 81 §4 full-family criterion, reflection symmetry and geometric slab. Distinguish fixed-weight optimality from the proof of the zero exclusion. |

These sections contain the definitions, proofs or proof outlines, and pinned declaration citations. Independent review and official integration of these deductions are separate. Zeta supplied the original geometric and ledger questions; ChatGPT contributed the cross-round research programme; Codex supplied the written deductions, formal interfaces and verification here. Claude reviewed the earlier local results and wrote the v28 baseline. Alpöge and the readable-proof contributors supply A–C and the zero detector; Rubinstein supplies the historical comparison. The independent results above are stated in their narrower scopes. [Contribution record](../CONTRIBUTIONS_LOG.md)

## Verification and remaining work

The local Lean additions verify two reverse-map identities, the signed shortness normalization, the iterative deficit inequality, determinant transport and completion charging, joint elimination and the annulus interface. The new source-level rank argument, determinant budget refinement and analytical coupled theorem are written proofs. The external proof is cited, not imported as a new axiom. The exact small counterexamples in the reports are mathematical models, not numerical instances of the full admissible construction.

| Round | Local and same-commit CI already verified at this report's preparation | Axiom count |
|---|---|---:|
| 77 | 7ed164f8ca8927b1dcded7ea0258fc3eb74bdcf3 · [run 46285369961, job 141416683107](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46285369961/job/141416683107) | 384 |
| 78 | 35db54b88f7344f97d1368d61a48b0cbfef287fc · [run 46285710432, job 141417749747](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46285710432/job/141417749747) | 385 |
| 79 | 18570ac21035b3ec86227a6882c95bc07049921e · [run 46286017924, job 141418716506](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46286017924/job/141418716506) | 386 |
| 80 | b932ffe0c542b95d566bdf123b9692108129faa1 · [run 46286352053, job 141419764243](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46286352053/job/141419764243) | 388 |

The Round 81 delivery records its own commit and actual CI logs separately so that the report does not self-reference a hash. All runs use Lean v4.19.0. The checks permit only the usual propext, Classical.choice and Quot.sound.

**Round 82 core question.** On the actual good-lift compression in C, can one bound the average logarithmic determinant over the same archimedean and finite comparison data by less than the retained \(3fmbL^2\) allowance per dimension, while preserving the regular-twist denominator bound and the same-family completion comparison? A successful answer would test one of the principal sufficient costs against the new coupled constraint. The alternate unresolved route is the short-parent/direct-image valuation comparison; it remains a separate problem. No new manuscript version is proposed by changing the formal draft here.
