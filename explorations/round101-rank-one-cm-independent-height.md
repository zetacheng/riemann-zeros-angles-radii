# Round 101 — Rank-one CM arithmetic and independent height comparison

**Conclusion.** At the defining embedding, rank-one values and explicit normalization factors describe the relative volume per dimension up to an exponentially small logarithmic error. The exact arithmetic comparison still contains a higher-rank compressed determinant with a separate finite-place certificate. The point \(z=1\) is critical and already has a different integral period realization in the pinned proof. No CM replacement of the independent family-height comparison was established.

The baseline is main at 43f8e2146e2f97baeb3c98f90045e6dce28ebe00, which introduced [Claude's review](review-rounds94-100.md), after Round 100 at eb9095ed473b5deafcc60d0b7d963ae472f6196e. V44 Parts VIII–IX, the Round 88–100 reports and all three divisibility and pairing tutorials set the comparisons below. The source paths in this package are relative to the pinned [Alpöge source](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src) unless otherwise indicated. The height interface is on [TauCeti's pinned tree](https://github.com/TauCetiProject/TauCeti/blob/2a9233e5be32675476ae438bef6f6dd4ba93eb64/TauCeti/NumberTheory/Height/FamilyOverPairs.lean#L66-L96).

- [Exact character and budget inventory](theorem-c-arithmetic-budget-decomposition.md)
- [Literature applicability and hypotheses](cm-special-value-applicability-matrix.md)
- [Proof walkthrough](tutorial-cm-periods-and-independent-height.md)

## 1. Three hypotheses at different levels

| Hypothesis | Decision | Mathematical scope |
| --- | --- | --- |
| H1, analytic scalar reduction | Holds in the approximate per-dimension sense | At the defining embedding the split Rallis remainder is bounded in logarithm by \(32mr[E:\mathbb Q]2^{-r}\). The exact formula has a split determinant. This approximation provides no local-place estimate. |
| H2, arithmetic scalar reduction | Partial; strong version unproved | Fixed-twist period norms and endpoint determinant ratios are algebraic. Existing proofs control the arithmetic ratio through different witnesses in the two directions. The split-place proximity estimate supplies neither denominator nor all-conjugate bounds. |
| H3, independent height replacement | No replacement found with the screened inputs | The special-value results cover criticality and algebraicity, and bridge certain ordinary local interpolations. They do not yield the same selected family, paired valuations, common multiplier and inverse-direction bounds. The compressed determinant also needs its own independent estimate. |

## 2. The point \(z=1\) at the three relevant levels

For a critical pair write \(\nu\) for the unitary norm-one idelic character of compact weight \(-c_\tau\), and \(\eta\) for a finite-order tame twist, with sign \(s\in\{1,-1\}\). Its Hecke base change in the actual numerator is
\[
\chi_\eta(x)=(\nu\eta^s)^{-1}(x/\bar x).
\]
At the chosen complex embedding in each pair its idelic type is \((c_\tau,-c_\tau)\); writing the algebraic character on ideals reverses these exponents. It has weight zero and \(\chi_\eta^c=\chi_\eta^{-1}\). At a real integer \(z\) the complete local factors for the character and its functional-equation dual have gamma arguments \(z+c_\tau\) and \(1-z+c_\tau\). Both are positive for \(1\le z\le\min_\tau c_\tau\). More generally the critical integers are \(1-\min_\tau c_\tau\) through \(\min_\tau c_\tau\). Omitting the paired finite factors does not change this gamma calculation. Thus \(1\) is a critical value. It is at the boundary of absolute Euler convergence. The actual imprimitive value at 1 is the right limit specified in upstream, whose nonvanishing is supplied there. No derivative, gamma pole, or trivial-zero correction appears. [ChosenPlaces, CriticalPair](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Field/ChosenPlaces.lean#L265-L284) · [HeckeBaseChange, L and L_ne_zero](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/ClassField/Avatar/HeckeBaseChange.lean#L73-L138)

**Actual endpoint realization.** The usual algebraic part uses a rank \(2z\) lift and its declaration requires \(z\ge2\). For the ramified critical pairs at \(z=1\) the proof instead takes \(\Lambda_\eta=\mathrm{detPeriod}(\nu\eta\upsilon)\) on \(U(2)\), using determinant weight \(c_\tau-1\), the modulus with exponent two at the chosen places and exponent one at the twist places and the corresponding residue character. The period is a finite class pairing of a determinant kernel against the translated character. Explicit matching gives a nonzero constant \(C\) independent of the twist and
\[
 C|\Lambda_\eta|^2
 = \Big(\prod_{w\in C_{\rm ch}\cup Q_\eta}q_w\Big)
 |L_E^{(C_{\rm ch}\cup Q_\eta)^\pm}(1,\chi_\eta)|^2 .
\]
Here \(C_{\rm ch}\) is the chosen-place set, and \({}^\pm\) denotes its union with its conjugate. A fixed clearing factor for the pair gives a twist measure \(F_1\) with
\[
 F_1(\eta)=F_1(1)\,NQ_\eta\,R_1(\eta)^2.
\]
At each modulus \(F_1\) is obtained by evaluation on a finite group with coefficients integral away from the modulus. Its insertion law has exponents \(0,1\). This is a relation for the integral measure and includes the conductor correction. At \(z\ge2\) the measure instead gives \(F_z(\eta)=F_z(1)R_z(\eta)\), with insertion exponent \(z\). [PeriodAtOne, detKernel and detPeriod](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/PeriodAtOne.lean#L55-L79) · [ClassSums, exists_mul_norm_sq_detPeriod_eq and exists_isTwistMeasure](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Congruences/Selmer/ClassSums.lean#L164-L392)

**New written deduction for the stated normalization.** For any fixed eligible twist choose a rational prime outside its modulus. The above integrality holds for every isomorphism \(\mathbb C\simeq\mathbb C_p\) there. Apply the pinned algebraicity criterion separately to \(F_z(\eta)\) and \(F_z(1)\); the latter is nonzero. Therefore \(R_1(\eta)^2\) is algebraic by the displayed identity, and \(R_1(\eta)\) is algebraic as its positive square root. The same argument gives algebraicity of \(R_z(\eta)\) directly for \(z\ge2\). The nonzero endpoint normalization from the turns has \(|\gamma_\theta|^2=(NQ_\theta)^e\prod R_z(\theta^{j+1})^2\), hence its squared norm is algebraic. In the common auxiliary basis, Round 96–98's scaled matrices \(F_\theta=|\gamma_\theta|^2H_\theta\) and \(F_1=H_1\) are algebraic by the same finite-place criterion and the two gauges. Consequently the fixed-twist endpoint ratio is
\[
 Z(\theta)/Z(1)=\frac{\det F_\theta}{|\gamma_\theta|^{2d_T}\det F_1}\in\overline{\mathbb Q}.
\]
This does not bound conjugates of \(|\gamma_\theta|^{-2}\) or transport the phase of \(\gamma_\theta\). The proof uses the existing rank-two exchange for \(z=1\) and the original endpoint basis. At a nonexceptional place \(NQ_\eta\) is a unit, so the finite relation gives \(v(R_1^2)\ge-v(F_1(1))\). It gives no upper bound on \(v(R_1^2)\), which is the direction needed for bounding the inverse at the place. [PadicLimitsValuation, isAlgebraic_of_norm_complexToCp_le](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/General/NumberTheory/PadicLimitsValuation.lean#L62-L84) · [LongForms, IsAuxiliaryForm and turn ratio](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Determinant/Twist/LongForms.lean#L52-L134)

## 3. Independence audit

Fix the same admissible datum, main pair, original twist selector \(\iota\mapsto\theta_\iota\), paired gauges \(\iota,\iota\circ\mathrm{conj}\), and derivative orders as the proof. The existing inverse test uses one nonzero common clearing factor and allows the derivative allocation/residue indicator and auxiliary factorization to depend on the chosen place. Its direction is a *lower* bound on the norm of a pairing after normalization, needed to bound the inverse. Positive values, an upper bound on their sizes, or integral interpolation alone give no such bound.

| Proposed input | Same value after matching? | Common multiplier, paired lower bound, and original selector | What it could replace |
| --- | --- | --- | --- |
| H-A critical-value algebraicity and denominators | Yes for the critical value with appropriate periods | Algebraicity supplies no quantitative denominators or lower bound. Clearing denominators of the reciprocal by definition need not satisfy the archimedean budget. | The abstract algebraicity assertion only |
| H-B Chowla–Selberg | Applies to the elliptic period in the vacuum, with the pinned all-embedding refinement | This input already occurs upstream. It does not evaluate the twisted test pairing or the compressed determinant. | A description of a period normalization |
| H-C Shimura reciprocity and conjugate estimates | Gives a rule for suitable CM moduli and level data | No uniform estimate proved for the transported paired certifying forms; no transport of the adaptive selector proved. | The conjugate-identification step if normalization and estimates can be supplied |
| H-D ordinary Katz and nonordinary interpolations | Ordinary theorem at appropriate split primes. The tested inert theorem has a different base/conductor scope. | Even integral interpolation only bounds the numerator's valuation from below. It supplies no uniform inverse valuation bound, paired certificate or archimedean bound. | A local numerator estimate in its applicable regime |
| H-E combining the above | Period cancellations can be used within a fixed critical pair | Neither the missing inert inverse bound nor the good-space compression estimate follows. | No independent family-height replacement established |

Upstream obtains the inverse rank-one bound through an integral test form and a rank-one projection, with values controlled at each of the two gauges. It obtains the finite-place compressed determinant bound through clearing the projection on the full good-lift image and the original frame operator. The latter requires no additional prime-sensitive coefficient identity, but contributes at the same assigned pre-envelope order as the inverse CM budget. These statements concern the actual available proof budgets. They give neither a lower bound on the true compression cost nor a theorem that every proof must use Rallis. [TwistedValueHeights, exists_isTestForm_le_norm_inner_trivialLift and heightLe_inv_ratio](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L811-L1099) · [LiftVolumeHeight, heightLe_liftDeterminant_ratio](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L715-L767)

Theorem A's marked formal-group coefficients, CM partner subtraction and prime-power conversion remain unchanged. The same test ratio does not specify those coefficient marks or their simultaneous sharpness. Theorem B supplies projected translates and surviving dimension. Its saturation, carrying and completion requirements remain even if a special-value formula computes every rank-one factor. The current assembly still compares the original twists, lattices and reciprocal quantities. No new relation to the zeros results. Spectral bridge remains **S2**.

## 4. Status and decision gate

| Question | Answer |
| --- | --- |
| H1 | Approximate per-dimension analytic statement at the defining embedding. |
| H2 | Fixed-twist algebraicity, with existing non-rank-one arithmetic certificates. Independent family control is open. |
| H3 | No screened candidate gives the required independent inequality. |
| \(z=1\) | Critical and nonzero. Rank-two integral period branch handles it. Independent paired quantitative control remains open. |
| Damerell–Shimura | In the CM critical-value context, use the general CM theorem of Blasius with the corrected period normalization. This covers the complex values up to periods and Euler factors. |
| Chowla–Selberg | Gives a useful, already-used elliptic period normalization. No new comparison of twisted inverse heights. |
| Shimura reciprocity | Organizes conjugate CM data. Uniform conjugate and paired-gauge size estimates were not obtained. |
| Katz | Ordinary theory works only with the requisite ordinary type; it does not cover the operative inert height-two inputs. The screened nonordinary theorem does not cover the actual family. |
| High rank | The good-image compressed determinant, its projection clearing and the lattice completion remain in the exact comparison. Its assigned finite-place budget is not lower order than the rank-one budget before the final log envelope. |
| Next test | For the actual main-pair normalized CM value and a prescribed inert comparison prime, prove an **upper valuation bound on its numerator with one controlled common multiplier**, simultaneously for the two specified gauges, without the existing rank-one projection identity. Reject a candidate interpolation if it changes the base, adds \(p\)-power conductor, or only proves integrality. Even success here leaves the independent compression certificate. |

**Classification.** B2 for the actual critical range and the boundary-period audit. B1 (decomposition and assigned-budget comparison) and C (applicability screening and fixed-twist deduction). D identifies the precise inverse-valuation, conductor and higher-rank interfaces missing from the proposed replacement. No B3–B5 or A result.

**Verification scope.** The Lean module checks the gamma-argument inequality, conductor-normalized squared-ratio identity and inverse-volume compression identity. The special-value, automorphic, and arithmetic consequences above are source inputs or written deductions. The exact script tests coefficient and local-budget phenomena in illustrative CM fields and algebraic models.

**Claude review handoff.** Independently check the idelic-to-ideal type convention in the criticality table, the modulus scope of the \(U(2)\) period and the two uses of algebraicity in the fixed-twist endpoint deduction. Audit the per-step compression budget against the inverse CM budget before the common logarithmic envelope. The external interpolation screen should be checked against the original comparison places and the exact conductor, before considering v45 integration.
