# Carrying with the partial local replacement

For any admissible \(D\), choose the new scalar certificate at small exceptional primes satisfying its exact test and the original certificates elsewhere. This is a choice per \(p,\iota\), as in the pinned proof. The gauge and colength output are identical. There is no extra loss, and no change to \(D\), the source span or the set of twists being tested.

In \(\mathrm{normalizedPoincare\_mem\_integralVectors}\) the threshold is lowered to \(g_p=\lfloor g_p^{\rm real}-\mathrm{allowedLoss}(p)\rfloor\), so multiplication by the same rational \(c_B=\prod p^{-g_p}\) makes all twists prime to \(p\) integral at the target. This uses the seesaw identity, equivariance for the normalized translates, and the floor inequality. For \(\mathrm{indexLe\_of\_mem\_image\_normalizedPoincare}\), pull the local carrier to the ramified source by its inclusion, then push it along the given normalized Poincaré map. These operations preserve the determinant bound and use the original common-module quantifiers. The factor \(2\,\mathrm{errorUnit}\) in the carrying argument still bounds the resulting sum per source dimension. A smaller \(j\) at a particular prime is not used to claim a smaller global constant.
[Pinned normalization and index assembly](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L237)

The squared norm still uses \(2\log c_B\) and the same rounding cost. The identity
\[
M_{\rm dir}-m\mathcal R+2\sum_{p\ \mathrm{small\ nonsplit}}g_p^{\rm real}\log p
=m|\Phi_a|s_{\rm main}+mk\sum_\tau\mathrm{jetSize}(\kappa_\tau)
\]
has the same \(m\mathcal R\) coefficient. Thus Theorem A, rank selection, completion and the reciprocal product-formula comparison retain \(m\mathcal R\le fa(\log b)^5\). This is a mixed proof, retaining the upstream exceptional argument on primes outside the proved subclass.
[Exact gain identity](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L171) · [Terminal comparison](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/MainInequality.lean#L93)

For each fixed \(P\) and final exponent tolerance \(\eta>0\), choose a fixed \(0<\epsilon<\min(1/100,\eta/6)\) and the original data for **every sufficiently large integer \(x\)**. The conversion after division by \(ma|\Phi_b|\) gives a term \(\varphi(q_0)(\log b)^6/m \le 64\varphi(q_0)x^{-1/2+6\epsilon}\) and the unchanged negligible terms at \(x_1\). Constants and thresholds may depend on \(P,\eta,\epsilon\). In particular the nonvacuity proof for the new local subclass, which selected a subsequence, is not being used to select the global scales. The original residue classes, smoothing, multiplicity-sensitive Mellin poles and one-sided Landau hypotheses remain available for the mixed proof. No new zero-detection mechanism follows.
[Analytic criterion and quantifiers](minimal-analytic-zero-detection.md)
