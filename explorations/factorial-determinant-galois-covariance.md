# Exact factorial determinant covariance

With the notation above, set \(J_c f=Z_A^*G_f\) and \(J_{c^\sigma}Lf=Z_{A'}^*G_{Lf}\). The chart identity gives \(J_{c^\sigma}Lf=T_s(J_c f)\). Transport the filling by the place permutation without permuting the internal ordered rows of its determinants. The pin's columnDetProd at Count.lean:163 is a product of these determinants. It follows that the destination polynomial is \(T_s(P_c)\) and has the same degree \(B\). There is no sign from permuting place labels, since it only reorders factors. If a further internal row or column ordering is changed, its sign is the product of the individual determinant signs, with valuation zero. Such a change is unnecessary here.

For the transported multi-index \(\nu^\sigma\), the factorial satisfies \((\nu^\sigma)!=\nu!\) and the automorphism fixes this integer. The finite factorial sum therefore gives
\[
  S_{c^\sigma}(Lf)=\sigma_p(S_c(f)).
\]
This is the simultaneous determinant of the actual level-one module and its transported chart. In particular \(S_c(f)\ne0\) implies \(S_{c^\sigma}(Lf)\ne0\). Nonzero positive-degree tests exist in the admitted domain, as proved in the example audit. The proof does not raise degrees and does not encounter the Round 136C height-block obstruction for the distinct variable-power map. Count's frame and scale corrections all keep their valuations, so this identity preserves the existing Count bound without strengthening it. A return to a numerically fixed chart or an extra arithmetic selection relation would require a separate comparison.
