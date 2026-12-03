# Fixed-chart return on the actual Count image

Work on the reviewed compatible inert domain. At the same fixed PadicPlace, write \(F_f=\iota_*\operatorname{jetSeries}(J)f\), \(a_c=\varpi_c\iota(c_{\rm scale})\), and \(Q_c(f)=Z_c^*(F_f(a_c z))\). Thus \(Q_c\) is the full charged series. Denote its determinant at degree \(B\) by \(S_c\). In this note \(c_0=c^\sigma\) is the transported chart and the input in both charts is the same \(Lf\). The destination \(c_*\) is independently given.

## Exact determinant return on a common raw minor

Open the pinned Count.lean:115–127, :163–207 and :207–254. The theorem \(\operatorname{jet\_columnDetProd\_subst}\) gives the algebraic equality, prior to taking norms,
\[
 S_c(f)= a_c^B p^{m_c}\prod_{\tau,h}\det(g_{c,\tau,h})^{\kappa_{\tau,h}}\;
   \operatorname{jetPairing}\bigl(\operatorname{minorProd}(i'_c,y_c),F_f\bigr).
\]
Here \(m_c\) is the filling charge and the period and radius in \(a_c\) belong to the actual scale of \(Q_c\). The homogeneous rescaling follows from the pinned degree of columnDetProd and jet rescaling. Multiplicities are those of the actual occupying columns.

Suppose, after identifying their label sets, the two admitted charts have the same raw minor, with common degree \(B\), and nonzero occupied frame determinants and scales. Put \(d_c=p^{m_c}\prod\det(g_{c,\tau,h})^{\kappa_{\tau,h}}\). Then
\[
 S_{c_*}(L f)=
   (a_*/a_0)^B(d_*/d_0)\,\sigma_p(S_c(f)).
\]
The ratio is independent of \(f\). Its exact valuation is \(Bv_p(a_*/a_0)+(m_*-m_0)+\sum_{\tau,h}\kappa_{\tau,h}v_p(\det g_{*,\tau,h}/\det g_{0,\tau,h})\) when the filling is shared. For the same raw minor represented by different products, use \(v_p(d_*)-v_p(d_0)\). Dividing by the ratio costs its valuation when that valuation is positive. At a negative valuation a source congruence must be that much deeper for the forward return. The identity applies regardless of whether the full directional matrices are integrally equivalent. The common-minor hypothesis is a source comparison that can be tested independently of the determinant value. Admission of \(Lf\) itself is already given by Round 136D. [Pinned chain rule](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L207-L254)

## Return on factor coefficients

If the charged linear substitutions satisfy \(Z_*=Z_0\circ C\) for a specified integral linear \(C\) and \(r=a_*/a_0\) is integral, let \(D=rC\). Then \(Q_*=Q_0\circ D\). Internal height-block changes at fixed raw directions and charges have \(C\) equal to the repeated block transposes proved in Round 132. The chain rule gives the weighted determinant character on each block, which need not be \(1\). If \(r\) and the block changes are units, the full truncated charged series transformation is an integral isomorphism. The hypothesis requires a comparison of the directions; stability of the datum does not choose such a matrix.

Write \(Q_i=w_i A_i\), with \(A_i\) the charged reference exponential. The exact absorbed-factor transfer to an independently chosen admissible reference is
\[
    w_*=(w_0\circ D)\frac{A_0\circ D}{A_*}.
\]
Both charged exponents have depth at least \(\delta=1/(p-1)\) after multiplication by \(c_{\varpi}\), through the cutoff. After exponentiation their positive-degree differences from \(1\) have depth at least \(\delta\), by the Round 136B factorial estimate. Therefore the ratio is a known integral unit, inverse integral, with positive-degree difference from \(1\) of depth at least \(\delta\). It need not be \(1\), since it is the exponential of the explicit difference of two charged references. For a nonzero term in that difference, its first nonzero homogeneous degree also occurs in the ratio. Reference change cancels completely for the full determinant formula above. It may mix factor coordinates: if \(M\) is the matrix of the displayed coefficient map, the sufficient coordinatewise test is \(v_p(M_{ij})+r_j\ge r'_i\) for the two precision vectors. In general the exact criterion on the actual module is the kernel inclusion for those observations. Uniform precision is preserved for an integral map. Invertibility on full series alone does not give invertibility on separately pruned observations.

## Obstruction from an actual shrinking chart

The obstruction can be realized with a nonzero positive-degree target test on a datum with zero constant term. In the Round 136D standard Hom space with one column and two rows, at least two vectors among \(I,H(x)I,H(y)I\) are linearly independent by the nontrivial finite Heisenberg commutator used there. Choose \(I,f_1\) independent. Their jet constants are their finite vacuum values at zero, integral by the finite-value bound and the phase formula for \(H(x)I\). If both constants vanish, use \(I\). Otherwise use \(f=\operatorname{const}(f_1)I-\operatorname{const}(I)f_1\). This is a nonzero level-one datum with zero constant term. Jet injectivity produces a nonzero positive-degree coefficient. The height-one filling and admitted frame construction in the reviewed example then give a fixed \(c_*\) with \(S_{c_*}(f)\ne0\).

Independently choose a small chart \(c_0\) from the same directions, radius, frame and shape by multiplying the scale by \(p^m\) and using the rescaled admissible reference. The source allows this common integral scale. Then \(w_0(s)=w_*(p^m s)\) and \(S_{c_0}(f)=p^{mB}S_{c_*}(f)\). The constant term of \(w_*\) is zero, because the reference exponential has constant term one. For any \(h>v_p(S_{c_*}(f))\), take integer \(m\ge h\). All nonconstant observed factor coefficients of \(c_0\) vanish modulo \(I_h\), and the constant coefficient is zero already. The separately retained precision thresholds in \(c_0\) are at most \(h\) since its reverse row is integral. Thus \(\mathcal O_{c_0}(f)=\mathcal O_{c_0}(0)\), whereas the target determinants differ modulo \(I_h\). This also applies to a transported small chart: invert the reviewed synchronized transport on the chart and on \(f\). Inverse scale change is a unit, so the required source remains admissible. It follows that an unconditional return from the existing factor residues, even a nonlinear return, cannot hold for independently specified admitted destinations. Both chart rows here detect nonzero values exactly. The failure comes from precision, not a zero test.

For charts with unrelated raw minors and no coefficient relation, the missing source input is a comparison of the actual projected rows or their kernels on \(\mathcal L_1\), not a further identity for the reference unit.
