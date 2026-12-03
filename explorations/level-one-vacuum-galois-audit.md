# Exact preservation of the level-one lattice

Assume the compatible fixed embedding of the domain audit, \(p\) inert, and an actual standard space \(V\) over \(E_s\). Put \(I=\operatorname{intVacuum}(V)\) and \(H(x)=V.\mathrm{finHeisenbergOp}(x)\). The lattice \(\mathcal L_1\) is the \(\mathrm{embValRing}\)-span of \(H(x)I\) for \(x\) integral above \(p\), by IntegralVacuum.lean:388–408. The pinned theorem \(\operatorname{Parameters.exists\_isJetConjugation}\) supplies \(L\) on the finite part, with scale \(t\) and \(b\) from the preceding theta product construction. Its proof extends the translate comparison by span and uses jet injectivity for well-definedness. This invokes the source construction on finite representation vectors. It does not define a transformed datum by its desired charged observation.

## The scalar is a unit

Use \(\operatorname{IsJetConjugation.exists\_map\_schrodingerOp}\) with the empty set and \(\operatorname{ScalesTranslations.exists\_eq\_unitary\_mul\_unit}\), choosing the **same** decomposition \(b=u a\) as in the proof of GaloisLaw.lean:406. Here \(u\bar u=1\) and \(a\in\widehat{\mathcal O}_{E_s}^{\times}\). Then \(L I=\lambda\,\omega(u)I\) with
\(\lambda=\sigma_\mathbb C(v_0^{\,n})c/v_0^{\,n}\), where \(v_0=P.\mathrm{vacuumScale}(s)\), \(n\) is the rank and \(L\mathrm{vacElem}=c\,\omega(u)\mathrm{vacElem}\). All terms are nonzero by the pinned finite-part injectivity of \(L\). Since \(b\) is a unit at every place above \(p\) by the inert argument, \(u\) and \(u^{-1}\) are integral there. Hence \(\omega(u)\) and its inverse preserve \(\mathcal L_1\) by JetIntegrality.lean:314. Since \(\omega(u)\) intertwines \(H(x)\) with \(H(ux)\), the same lattice is also spanned by \(H(x)\omega(u)I\) for \(x\) integral above \(p\).

For a finite-part vector put \(M(f)=\sup_x|\iota(f(\operatorname{finVec}x))|_p\) over all finite vectors. The pinned norm formula for signed translations gives \(M(H(y)f)=M(f)\) by translating the supremum, since the phases have finite order. \(M(I)\) is finite by integral vacuum bounds and strictly positive by \(\operatorname{exists\_intVacuum\_ne\_zero}\). For an integral finite span of translates of a vector \(J\), the ultrametric bound gives \(M(f)\le M(J)\) whenever \(M(J)\) is finite. Applying this first with \(J=I\), then with \(J=\omega(u)I\), proves \(M(\omega(u)I)=M(I)\). The pinned \(\operatorname{map\_apply\_finVec}\) formula, bijectivity of multiplication by the idele \(b\), and the isometry of \(\sigma_p\) now give
\[
 M(I)=M(LI)=|\iota(\lambda)|_p M(\omega(u)I)=|\iota(\lambda)|_p M(I).
\]
Thus \(|\iota(\lambda)|_p=1\). This argument needs neither a claim that the chosen integral vacuum has a unit value nor a minimality assumption on \(v_0\).

## Module equality and the actual presentation

The source Heisenberg law gives the generator formula
\[
 L(H(x)I)=\lambda H(bx)\omega(u)I
         =\lambda\omega(u)H(ax)I .
\]
Multiplication by \(a\) bijects the allowed local shifts, \(\sigma_\mathbb C\) bijects the coefficient valuation ring, and \(\lambda\omega(u)\) maps the module onto itself. Thus \(L(\mathcal L_1)=\mathcal L_1\). The generator rule has an independent finite-value description: choose \(y_0\) with \((\omega(u)I)(\operatorname{finVec}y_0)\ne0\) and compute \(\lambda=\sigma_\mathbb C(I(\operatorname{finVec}(b^{-1}y_0)))/(\omega(u)I)(\operatorname{finVec}y_0)\). Such a point exists by the supremum argument and the pinned finite-value identity proves independence of this choice. The rule uses the source representation, auxiliary CM multiplier and vacuum values, with no destination determinant or target higher Taylor coefficient in its definition. Relations between generators are respected because the pin proves the same formula for the well-defined semilinear \(L\). On the full finite part \(L\) is also onto, since the same generator argument uses all finite shifts and arbitrary complex scalars there. This identifies a genuine stable domain for \(L,L^{-1}\) and their compositions.

| Presentation component | Proven transformation or choice |
| --- | --- |
| \(I\) and the generator \(H(x)I\) | The preceding unit-scalar and Weil formula, with \(ax\) integral above \(p\). |
| \(F,w,b_0,y_j,a_j\) in \(\operatorname{IsVacuumExpansion}\) | The source chooses \(F,w,b_0,y_j,a_j\). The image of the sum is \(\sum_j\sigma_\mathbb C(a_j)\rho(b y_j)L F\) by the actual source law. This is an exact equality for the image of that presentation. |
| Weights and Heisenberg multipliers | Semilinearity and the source character law give their actual conjugates. Scalar integrality follows from the fixed-embedding isometry. |
| Finite Weil operator | \(\operatorname{map\_omega}\) inserts \(\sigma_\mathbb C(\Delta(g))/\Delta(g)\) with valuation zero at the compatible embedding. |
| \(b_0\), \(k\) and \(k^2\) in StandardDataProducts.lean:476–542 | Rational integers are fixed. Local-unit translation permits new integral rational representatives and prime-to-\(p\) clearing for the target module by the same source theorem. Equality of chosen source and destination clearing witnesses is unnecessary. |
| Resolution and scale | Coefficient relabelling is exact on the source witness forms. The normalization for the complete target jet uses the unit period correction described separately. |

Transporting a **chosen** IsVacuumExpansion tuple to an independently pinned tuple is stronger than the module theorem. Its equality as a presentation of \(L I\), and the generator formula inside the original module, are enough here. [Finite-part conjugation and evaluation](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Kernels/JetConjugatesAndBounds.lean#L150-L274) · [Vacuum integrality](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/JetIntegrality.lean#L245-L329) · [Evaluation norm formula](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/FourierInversion.lean#L463-L481)
