# Long-order short integral spanning forms

## The pinned output

`New.Data.span_short_integralRamified_eq_top` states that for each admissible \(D\), the complex span in \(\mathrm{src}=D.\mathrm{ramifiedSourceForms}\) of
\[
\left\{\phi:\ \phi\in D.\mathrm{integralRamified},\
\forall s\in D.\mathrm{chosenGL}\ \forall \sigma:\mathbb C\simeq\mathbb C,\quad
 \|\Theta_1(D.\mathrm{normalizedPoincare}(s)\phi)\|_\sigma^2
 \le e^{M_{\rm dir}-m\mathcal R+fa(\log b)^4}\right\}
\]
is the entire source. Here \(\sigma\) is a field automorphism, \(\Theta_1\) is the target chain for the trivial twist, and source integrality is taken at every prime and every embedding in the corresponding \(p\)-adic gauge. The norm in this statement is a squared norm on the lifted normalized image. The source family is built at \(D.\mathrm{levelX}\ 0\). Theorem A(b) supplies a carrying-index bound for any finite target family drawn from normalized images of integral sources in a finite translate set \(t\):
\[
\mathrm{IndexLe}(y,\ |t|\,\dim_\mathbb{C}(\mathrm{src})\,2fa(\log b)^3).
\]
This formulation does not require every such target vector to be integral at every gauge. A specified local submodule of the source gives the required colength bound.
[Pinned A(a)](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L195) · [Pinned A(b)](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L300)

## The source span exists before the prime normalization

The proof of the general `New.span_isShort_eq_top` uses freeness of the level to decompose forms into delta forms on finite classes. For each class \(c\) a short adelic lattice basis \(Y(c)\) gives integral vectors under the Weyl representation, including determinant powers via separate bases. Weyl evaluation at tuples of roots of unity spans the coefficient representation. The root entries are units at finite gauges and have absolute value one at every complex embedding. The resulting pointwise squared-norm bound is \(C^{6B_{\rm boxes}}\) with \(C=6(q_1d)(fk)^2\) in the instance, and \(B_{\rm boxes}=fk+fa\) suffices. The positive integer in the different used in that theorem is \(q_1d\), distinct from the level prime \(N\).

The instance starts with \(e^{faL^3}/4^f\)-short forms on the free `levelX 0`. For each of the \(f\) places dividing \(\pi_N\), subtract the central translate \(z_w\) using \(1-z_w\). Their product has image exactly the ramified source subspace. The difference preserves finite integrality and increases the squared size bound by at most \(4\) per place. Therefore \(e^{faL^3}\)-short vectors span the ramified source. No long-order prime saving was required to prove this initial span.
[Free-level construction](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L375) · [Ramifying operator and short span](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L979)

| Function | Actual mechanism |
| --- | --- |
| A-spanning | Free-level class delta forms and short integral coefficient frames, followed by the image of the ramifying operator. |
| A-integrality | Pointwise finite-gauge integrality at the source. At the target, the normalized map on a local submodule plus the colength theorem gives carrying. |
| A-size | Row-size bounds through the seesaw chain, the level restriction, projection and the positive rational gain scalar; the squared norm doubles the logarithm of the scalar. |
| A-uniformity | Root-of-unity coordinates and all-conjugate coefficient bounds at the source; all complex automorphisms and all finite-group translates in the lifted size statement; all admissible twists and chain data in the local colength theorem. |

These are separable inputs in the proof. In particular the factor that reduces size is also the factor whose negative finite valuations must be justified in carrying.
