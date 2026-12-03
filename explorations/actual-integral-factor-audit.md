# The integral factor in the level-one theta construction

Fix a standard space \(V\), \(f\in\operatorname{standardData}(V,1)\), the embedding \(\iota_p\), inert \(p\), and the common integral scale \(\alpha=\iota_p(c_{\rm jet}P.\mathrm{periodFactor}(s))\). Put \(O=\mathcal O_{\mathbf C_p}\) and normalize \(v_p(p)=1\). The original variables are indexed by infinite places \(\Phi\) and columns of \(V\) (the Hom column index contains both matrix indices for the application). Write \(G_f\) for the series obtained from the resulting \(p\)-adic jet by further rescaling by \(\varpi\).

| Pinned file below src/New/Derivatives | Declaration and role |
| --- | --- |
| FormalGroup/Resolution.lean:65 | \(\operatorname{IsResolution}(u,m)\) is the weighted Hermitian frame identity. |
| FormalGroup/Exponent.lean:656 | \(\operatorname{CMLattice.exists\_exponent\_tsum}\) fixes \(\varpi,\Xi,W_1,l\) together. The one-curve initial factor \(W_1\) is integral after \(\varpi\)-normalization. |
| FormalGroup/FrobeniusCongruence.lean | The one-curve Frobenius congruence enters the exponent construction. ThetaProducts.lean:251, via the sum of powers of the dagger forms, gives the labelled \(\Gamma_e\). See the [pinned moment audit](pinned-theta-cm-carrier-audit.md) for the domains and place permutation. |
| Vacuum/StandardDataProducts.lean:476 | \(\operatorname{exists\_jetSeries\_map\_eq\_thetaProd\_pow\_mul}\) at level one, \(N=1\), gives \(\prod_j\theta(L_j)^{m_j}H_w\) at the base scale \(P.\mathrm{areaScale}/P.\mathrm{cmPeriod}\). |
| FormalGroup/ThetaProducts.lean:411,449 | \(\operatorname{rescale\_thetaProd\_eq\_mul\_expSubst}\), \(\operatorname{exists\_hasNormalForm}\) supply the rescaled initial factor, the resolved exponent, and its reference congruence. |
| Vacuum/Divisibility.lean:186 | \(\operatorname{exists\_hasNormalForm\_jetSeries}\) applies the common scale \(\alpha\), using the prime-to-\(p\) period factor and local integrality of the resolution. |
| Vacuum/JetIntegrality.lean:111,121,141 | \(\operatorname{jetRing}\), \(\operatorname{mem\_jetRing\_of\_mem\_multiSeriesRing}\), \(\operatorname{thetaProd\_mem\_jetRing}\) provide source jet integrality. |
| Divisibility/NormalForm.lean:152,177 | \(\operatorname{HasNormalForm.of\_dvd\_sub}\) absorbs exponent error into the factor. The substitution theorem takes the resulting pair to the direction variables. |
| Divisibility/Count.lean:338,583 and Divisibility/NullFrames.lean:409 | Charged coupling divisibility, the new directions and the factorial determinant estimate. |

With \(L_j=\operatorname{daggerForms}(u)_j\), set \(c_\varpi=\varpi^{p+1}/p\), \(v_p(c_\varpi)=1/(p-1)-1\). In the following research notation the source factorization is
\[
W_w=H_w(\varpi\alpha\mathbf z)\prod_j W_1(\alpha L_j)^{m_j},\qquad
E_w=\sum_n \Xi_n\alpha^n\sum_jm_j L_j^n,\qquad
G_f=W_w \exp(c_\varpi E_w).
\]
The one-curve factor is explicitly \(W_1=\operatorname{rescale}_\varpi\exp(L^\flat-L)\) with \(L=-\log\theta\) and the source congruence-part extraction \(L^\flat\) (Exponent.lean:255). The source calls the integral realization of rescaled \(H_w\) \(V\) in the proof of \(\operatorname{exists\_hasNormalForm}\). The integral absorbed factor below is a different series. Freeze the one-curve choices once and put
\[
K=\sum_{e>0\ \mathrm{odd},\,r\ge0}\lambda\alpha^{p^r(p^e+1)}\Gamma_e^{p^r}.
\]
Here \(\lambda\) is the common inert unit identified in Round 136. The choice of witness varies \(u,m,H_w\). The proof at StandardDataProducts:476 obtains a finite tight frame from \(\operatorname{exists\_isVacuumExpansion}\), makes finitely many prime-to-\(p\) rational translation choices, and takes a common clearing integer \(k\). Its output resolution vectors use denominator \(bk\) and have multiplicity \(k^2\). These choices affect both \(W_w\) and \(E_w\). The reference \(K\) is fixed by the normalization and the chart. At inert \(p\) the pinned congruence gives \(E_w-K\in pO[[\mathbf z]]\).

Since the normalized theta has constant coefficient 1, \(W_1(0)=1\) and \(W_w(0)=H_w(0)=G_f(0)\). Level-one standard data are an integral span, including zero and multiples by \(p\). There is no general unit-constant hypothesis on this factor.

## Coefficient access from a presentation of the datum

Given a finite span expression for \(f\), the vacuum expansion in StandardDataProducts:278–407 provides a finite collection of translated one-curve products with integral scalar weights, including the Heisenberg scalar when translations are composed. Use the rational translations and common denominator in :476–542. The construction of \(\operatorname{mem\_thetaMultiples\_of\_jetSeries\_eq\_prod}\) and \(\operatorname{exists\_prod\_twistedTranslate\_eq\_thetaProd\_mul}\) then divides each translated theta product by the indicated unshifted theta power. That power alone has constant coefficient 1. Its coefficients at any finite degree can therefore be divided by formal power-series recursion, given the one-curve coefficients at the indicated torsion shifts. The source theorem supplies integrality in the multi-series ring. Combining these quotient products with the span weights computes \(H_w\). The formula above and the known exponential of \(E_w-K\) give any requested coefficient of the absorbed factor without calling the determinant.

This is access from a presented datum and its pinned geometric inputs. It gives neither a complexity bound nor access from the moment module alone. For the reviewed CM(-7) example the exact control computes an invariant combination of coefficients of \(W_1\) through its formal logarithm. At \(p\ge5\) in the sampled set it gives \([z^4]\log W_1=-\varpi^4/12\). At \(p=3\) the flat degree 4 is removed and \([z^6]\log W_1=-a\varpi^6/90\), with \(a^2=63/16\). Its negative valuation at \(p=3\) is compatible with integrality of \(W_1\), since the formal logarithm itself has denominators. Numerical evaluation of a complete nontrivial level-one datum, its integral factor and its actual charged chart remains open in these experiments. [Pinned source](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives)
