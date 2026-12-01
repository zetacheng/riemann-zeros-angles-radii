# Rank-one height ledger

The units are logarithmic. \(a=xb\), \(f\) counts infinite places of \(E\), \(k=r+1-m\), \(\sqrt x\le m\le2\sqrt x\), \(x^5\le r\le3x^5\), and \(B=fa(\log b)^3/(mk)>0\). The admissibility conditions include \(10^6\log x\le\log x_1\), \(10^6\log x_1\le\log b\), \((\log x_1)^6\le\log b\), and \(100\log\log b\le\log x\). Class I means a forced identity or a proved lower bound in a specified class. II means a cost of this certificate. III means estimate or uniform envelope. IV means necessity or better replacement unresolved.

Let \(W=x^{33}+8f\), \(U=fmb/k+3x^{34}\), and put \(G=D.\mathrm{chosenGroupOrder}\), \(N=\#\mathrm{StdClasses}_{U(1)}(D.\mathrm{chosenLevel})\). The pointwise charges for the source selector are \(T_\ell=(4f+3)r v_\ell(G)+2^{-\ell}\) and
\[
 \beta_\ell/\log\ell=
 D.\mathrm{localDefectBound}(\ell)+(1+2t)T_\ell+
 D.\mathrm{denominatorError}(\ell)+v_\ell(G)+v_\ell(N).
\]
Here \(t=5r\) is the rank increment parameter, separate from \(t_{\rm sharp}\). Use \(T_{\rm tot}=(4f+3)r\log G+\sum_{\ell\ {\rm prime}}2^{-\ell}\log\ell\le x^{999}\le x_1\). The sum of the \(\beta_\ell\) is bounded by
\[
 C_\beta=4\cdot10^6e^{180}\,f(m/k)b\log b+
 (1+2t)x^{999}+x^{4000}+\log G+x^{30}\le B.
\]
These are the actual sufficient charges, with no lower bound of that order on the optimal clearing norms. The infinite geometric tail is a summable allowance, not an infinite set of proved nontrivial denominator valuations. [Clearing definitions](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Congruences/FirstOrder/TraceRelations.lean#L109-L149) · [Explicit finite-set budgets](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Congruences/FitTwistsExist.lean#L179-L268)

| Item | Exact object and local charge | Archimedean bound and dependencies | Class, lower bound, and effect |
| --- | --- | --- | --- |
| Conductor | \(N_Q^{2z-1}\), valuation 0 at selected \(\ell\nmid N_Q\). Changes between twists. | No separate archimedean charge, since it is removed by local domination with the **same** multiplier. | I for the fixed norm identity, II for this normalization. Removing it from the local upper budget is exact here. |
| Base norm \(w_0\) | Multiplier \(F_{\rm flat}(1)/w_0\) gives everywhere-integral \(F_{\rm flat}(1)\), hence local charge 0. | \(\log|\sigma(F_{\rm flat}(1)/w_0)|\le W-J\). Same rank cancels the common period constant, \(8f\) bounds remainders, \(x^{33}\) bounds the flat integral scaling. Source relaxes \(W\le B\). | II for the flat period comparison, III for its upper estimates and envelope. The signed \(-J\) is essential. No lower bound on the optimum flat normalization charge. |
| Projected pair | \(\langle P_\eta X,P_\eta X'\rangle=D_\eta/\|\phi_\eta\|^2\), local upper exponent \(\beta_\ell/\log\ell\). Includes the local defect, Selmer/twist, denominator error, stabilizer and class-number contributions above. | Multiplier \(1\) and archimedean charge 0. Bounded by \(B\) or by \(C_\beta\) for the explicit selector. | II/III. No known matching lower bound. Needs actual admissible projection control, unlike the formal ratio identity. |
| Auxiliary ratio | \(\rho^{-2}\), local charge \(2T_\ell\) for explicit selector. Its counterpart \(\rho^2\) cancels in the scalar identity. | Multiplier \(1\) for the concrete selector, with total \(2T_{\rm tot}\le2x_1\le2B\). | II/III. This charge concerns the reciprocal auxiliary ratio, separate from the untwisted \(L_{\rm twist}\) inside \(c_0\). |
| Reciprocal pair | \(\rho^2/D_\eta\) with multiplier \(c_0\bar c_0\). Local exponent \(2S_\ell\) from the two test bounds. Finite-set cost \(\le P_*\). | \(2U\le2B\). Sharpness, twist factor and flat geometric mean are all included in \(U\). | II for test and multiplier, III for the envelope. The signed finite ramp is fixed in this certificate, but a necessary cost of that size for all witnesses is unproved. |
| Included normalizations | \(\prod l_\tau!/\alpha!\), \(M^{12f}\), \(c_{\rm vac}\), \(\prod B_\tau^2\), factors inside \(n_L\), and the class-count \(N^2\) in the pairing identity. The proof can discard the latter on the beneficial integral side. | Already accounted for in base norm or reciprocal and line estimates, according to their occurrence. | Exact factorial scaling is I once the coefficient and functional are fixed. The compensating factors are II and their size bounds III. No additional generic denominator budget is inserted. |
| Final absorption | \(P_*\) is the all-prime sum of the nonnegative paired local envelope, so it bounds every partial sum. | \(W+B+2x_1+2U-(J-P_*)\le6B-(J-P_*)\). | III. No new local inequality is needed to retain tighter charges. |

[Base norm bound](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/AlgebraicPartSize.lean#L482-L533) · [Four-term assembly](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L1012-L1103)

## A tighter bound from the identical hypotheses and witnesses

**Written deduction.** Before final absorption the original HeightLe proof gives \(B+W+2x_1+2U-D_{\rm arith}\) for any regular family. With the explicit local selector of exists_isRegularFamily, use its actual pointwise bounds prior to the final packaging. Then the same deduction gives
\[
 \mathrm{HeightLe}(R^{-1},\; C_\beta+W+2x^{999}+2U-D_{\rm arith}).
\]
All original tests, gauges and normalizations remain in the proof. It applies to the single main-pair inverse ratio. It neither replaces the projection argument nor asserts a revised assembled higher-rank bound.

Indeed \( (fmb/k)/B=m^2/(x(\log b)^3)\le4/(\log b)^3\); the defect term divided by \(B\) is at most \(16\cdot10^6e^{180}/(\log b)^2\). With \(k\le3x^5\), \(B\ge f b(\log b)^3/(6x^{9/2})\). Since \(b\ge x^{10^{12}}\) and \(x_1\le b^{10^{-6}}\), the terms \(x^{4000}\), \(t x^{999}\), \(x_1\), \(f\), and \(\log G\le x^{32}\) are each \(o(B)\), uniformly as \(x\to\infty\) in the stated admissible scale regime. In particular all displayed **positive** main-pair charges for the explicit selector total \(o(B)\). The \(\beta_\ell\) bound has the largest displayed possible logarithmic order. This ranks sufficient upper bounds. It supplies neither asymptotic lower bounds for realized costs nor a comparison free from the original Selmer and theta estimates. [Admissibility](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/AdmissibleData.lean#L102-L133) · [Selected local bounds before packaging](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Congruences/FitTwistsExist.lean#L526-L550) · [Group-order magnitude](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Objects/LiftChains.lean#L603-L624)
