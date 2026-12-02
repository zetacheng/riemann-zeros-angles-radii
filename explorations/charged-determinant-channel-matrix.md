# Exact multidegree blocks of the charged pairing

Use the actual directional variables \(s_{\tau,h,k,b}\), where \(h<N=\#n'\), \(k\in\operatorname{Fin}(h)\) and \(b\) is a filled row. The source constructs \(P_{\rm det}\) as a product of determinants with rows the filling and columns indexed by \(k\). Every monomial of a single determinant uses exactly one variable from each \(k\). Thus \(P_{\rm det}\) has **one** multidegree \(\mathbf d\) in the groups \((\tau,h,k)\): the degree there is \(\kappa_{\tau,h}\). Polynomials or truncated jets of degree \(B\) over \(R\) decompose by those multidegrees, by integral coordinate projections. For the factorial pairing \(\langle P,G\rangle=\sum_\alpha P_\alpha \alpha! G_\alpha\), equal monomials are required, and therefore
\[
 B_{\mathbf d,\mathbf e}=0\quad(\mathbf d\ne\mathbf e),\qquad
 B_{\mathbf d,\mathbf d}=\operatorname{diag}(\alpha!)_{\deg_{\rm groups}\alpha=\mathbf d}
\]
in the corresponding monomial bases. The diagonal blocks are nonzero on the ambient characteristic-zero jet and have their exact factorial valuations. The actual test sees only the \(\mathbf d\) column, with row entries \((P_{\rm det})_\alpha\alpha!\). Its block restriction gives no projection of admitted data to admitted data. Global signs of places and of a single \((\tau,h,k)\) group follow as characters of this grading. The chosen fixed directional substitution preserves **place** degrees but generally mixes the groups within a place, since it sums over \(h,k\).

The coupling status for the **actual test** is as follows.

| Candidate block | Status |
| --- | --- |
| Other group multidegrees | Identically zero by the displayed coefficient formula. |
| Selected formal-group and integral-factor contributions | Both can occupy the selected block; no general vanishing from the source. The factorial bound applies. |
| Selected first resolved log layer, multiplied by the remaining integral jet | Extra depth after directions as proved in [partner coupling](frobenius-partner-channel-coupling.md); zero for degree below its support. |
| Higher logarithmic and mixed terms in selected block | No uniform enhanced bound or exact vanishing established on admitted inputs. |

This is an exact block matrix on the pinned polynomial and jet carriers. The numerical script checks independent partner labels and arithmetic identities only. It does not evaluate an admitted \(f\). [Count.lean, directional variables, column determinant and substitution](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L125-L228)

There is also an exact formula for the first-channel contribution in the fixed charged chart. Let \(L_1=[L]_{n_1}\) and \(G_1=F_{\rm dir}\exp(-c_\varpi L_1)\). Expanding the exponential and using the selected degree gives
\[
 S-\langle P_{\rm det},[G_1]_B\rangle
 =\sum_{1\le j\le B/n_1}\frac{c_\varpi^j}{j!}
    \sum_{\deg_{\rm groups}\alpha=\mathbf d}
    (P_{\rm det})_\alpha\alpha!\,
    [\mathbf z^\alpha]\bigl([G_1]_{B-jn_1} L_1^j\bigr).
\]
For \(n_1\le B<2n_1\) only \(j=1\) contributes. This formula uses the actual determinant and factorial-weighted directions, and bounds the block without pretending to know the admitted coefficients of \(G_1\). It cannot certify a nonzero projected value or an M3 numerical measurement.
