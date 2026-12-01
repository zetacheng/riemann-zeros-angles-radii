# Common submodules and the actual forward coordinate tests

## Finite free source chart over the actual valuation ring

For every \(p,\iota\), choose integral-above-\(p\) representatives of the finite \(\mathrm{StdClasses}(D.\mathrm{levelX}\ 0)\) via \(\mathrm{exists\_reps\_integralAbove}\). The free-level isomorphism identifies the complex source with the product of the Weyl coordinate spaces at those representatives. The subgroup \(\mathrm{levelX}\ 0\) lies in the standard level, so the gauge is invariant under the allowed right action, and rational points preserve the gauge by equivariance. At the representatives it is the coordinate sup norm. The pinned \(\mathrm{sourceFormOfValues}\) and \(\mathrm{range\_sourceFormOfValues}\), with injectivity from evaluation at the representatives, therefore give
\[
R^{\,\mathrm{StdClasses}\times\mathrm{WeylIndex}}\simeq L,\qquad
\mathrm{rank}_R L=\dim_{\mathbb C}V.
\]
This argument uses the free-level construction in the Hecke-edges file and no estimate about marked Hecke powers. It introduces no finite extension descent and works at \(N\) for the source \(L\) itself. The additional target or source conditions at \(N\) still require their own proof.
[Representatives and Weyl gauges](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Adelic/AutomorphicForms/PAdicGauge.lean#L238) · [Integral chart](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/HeckeEdges.lean#L714)

## Which rows would have to be controlled?

For each admissible \((\theta,\Psi)\), each adelic \(g\) and each Weyl index \(i\) of \(Y_m\), compose the actual lift with evaluation at \(g\), the embedded Weyl change at \(g^{-1}\) (including its determinant twist), and the \(i\)-th coordinate extraction. This yields an \(\iota\)-linear row on the above chart with values in \(\mathbb C_p\). A common inverse-image condition at threshold \(h\) is *exactly* that every row takes values of valuation \(\ge h\). With \(L_{\rm ram}=L\cap V_{\rm ram}\), the set of vectors passing the ramified implication is
\[
S_{\mathrm{imp}}=\{u\in L: u\in V_{\rm ram}\Rightarrow \text{all row inequalities hold at }u\}
\]
The displayed implication need not define a submodule. The actual linear target condition is an intersection on \(L_{\rm ram}\). A certificate chooses \(S\subseteq L\) whose intersection with \(L_{\rm ram}\) lies in that intersection, with a colength bound **measured against \(L\)**. Away from \(N\) the unmarked chain also gives a condition on the whole \(L\), and the scalar construction uses it. A finite subset of coordinate tests can be stacked over a common valuation field if the coefficients and gauges descend, but exactness of that finite subset for the original intersection has not been proved.

The span over \(\mathcal O_{\mathbb C_p}\) of suitably scaled rows expresses the same unit-ball test whenever one has fixed a common scaling factor, since the norm is ultrametric. This observation gives no generators with bounded determinantal profile. The admissible \(\Psi\) and evaluations have infinitely many indices, and finite rank over the fraction field gives no finite integral generating set. Even in rank one the rows \(p^{1/n}\) generate a nonprincipal ideal in \(R\); with threshold \(1\) in \(v_p\)-units, their common condition is \(v_p(u)\ge1\), whereas every finite subset allows a smaller valuation. Thus uniform bounded denominators and finite source rank do not imply finite control of the intersection over this ring. Over a common finite DVR descent, noetherianity would give finite generation of integral rows after clearing uniform denominators, but the cost of the stacked map would still require a bound. No such simultaneous descent or global row-module filtration preserving the labelled long gain was obtained.

## Exact failures of shortcuts

For rows \((1,0)\), \((0,1)\) over a DVR and threshold \(g>0\), each has pullback length \(g\); stacked they have length \(2g\). Replacing the second row by the first preserves each separate Smith spectrum and reduces the common length to \(g\). This is independent of any choice of basis. Separate Hecke spectra also do not compose componentwise: for \(D_0=\mathrm{diag}(\varpi,1)\), \(D_0^2\) has exponents \((0,2)\), while \(D_0\mathrm{diag}(1,\varpi)\) has \((1,1)\). One can use the second factor \(P D_0\) with \(P\) the swap to get \((1,1)\) with a noncommuting pair of factors. The upstream composition lemma correctly supplies upper bounds for carriers of images modulo \(p^J\). The proofs of the finite examples are unrelated to the actual exceptional local budgets.

**Decision.** The actual finite free chart and row condition are exact. The unmarked scalar construction controls a common submodule on a proved subclass. The sharper full-family Smith or row-module bound remains unresolved.
