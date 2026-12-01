# The actual single marked Hecke operator

Let \(R=\mathrm{embValRing}\subset\mathbb C\), \(V=D.\mathrm{SourceForm}\), and \(L=D.\mathrm{integralSourceForms}\). Fix the comparison embedding and a full mark \(\Lambda\), which chooses exactly one prime in each distinct conjugate pair induced by \(a\)-places. Write \(r_p=\lceil\log_p m\rceil\) for the local Hecke index (distinct from the global rank \(r\)), and set \(A_{\mathfrak l}=a\,|\{\tau\in\Phi_a:\operatorname{inducedPlace}(\tau)=\mathfrak l\}|\).

## Action on source coordinates

The actual endomorphism \(\mathrm{IsMarked.scaledHeckeOperator}\) is
\[
H_{\mathfrak l}=p^{A_{\mathfrak l}}T_{\mathfrak l,r_p}.
\]
Here \(T_{\mathfrak l,r_p}\) is the indicator double-coset operator of \(K_{\mathfrak l}\operatorname{diag}(\pi_{\mathfrak l}I_{r_p},I)K_{\mathfrak l}\) in \(\mathrm{GL}(X_0)(E_{\mathfrak l})\), where \(K_{\mathfrak l}\) is the integral general linear group. The local uniformizer can be taken to be \(p\) since \(p\) is unramified. \(\mathrm{ofSplitPlace}\) embeds the transformation in the finite unitary group with a conjugate inverse-transpose component. The double coset is counted by the Hecke sum on spherical forms. There is no averaging normalization by its size. The level at \(\mathfrak l\) is spherical since \(p\nmid MN\). The output remains in the same source representation and level. The operator is complex linear and then restricted to \(R\). It does not require the ramified-source hypothesis and its single-step theorem asserts preservation of \(L\). Ramification at the separate level \(N\) is a condition of the local theorem's \(N\)-branch, not a hypothesis on these unramified neighbor correspondences. Primes in the twist modulus are excluded by coprimality for transfer.
[Definition and level](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/MarkedPrimes.lean#L407) · [Split double coset](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Unramified/SplitHecke.lean#L87)

The source action has an explicit coordinate intertwining result. In the free Weyl evaluation chart, \(\mathrm{scaledHeckeOperator\_comp\_sourceFormOfValues}\) identifies it with the edge operator on class values. On the cycle of letters inducing \(\mathfrak l\) or \(\overline{\mathfrak l}\) the basis is the degree-\(a\) monomial coefficient basis with weights \((a!)^{n_{\rm orb}}/\beta!\). The odd letters use conjugation in the local embedding. For an edge into class \(x\), with parahoric coset \(b\), multiply the value at the origin by
\[
\left(\rho(g_{\rm orig})\,\operatorname{diag}(p^{\mathrm{depth}(\beta)})\,\rho(g_{\rm term})\right)^{\!t}\otimes U_{x,b}
\]
in the pinned exponent/factor indexing. The outside-cycle factor \(U_{x,b}\) is integral invertible. Sum these contributions over edges entering \(x\). Depth counts degrees in the last \(k-r_p\) coordinates on even letters and the first \(r_p\) on odd letters. Thus one neighbor weights directions differently, with basis changes on both sides. The summed endomorphism has no asserted diagonal form or image basis. The actual theorem controls its image *modulo a scalar reserve*. In order one the cycle has length \(n_{\rm orb}\ge m\) and \(\mathrm{frobExp}=1\). Its even and odd letters are the distinct conjugate fibres; each has half the letters. The residue field used for the letter ring has size \(p^{n_{\rm orb}}\).
[Cycle and residue field](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/MarkOperator.lean#L366) · [Exact intertwiner](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/HeckeEdges.lean#L821) · [Edge matrix and basis](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/ElementaryDivisors/ElementaryDivisorTheorem.lean#L750)

## Why the cost is small and what the gauge argument needs

The source identifies the loss constant before specializing it. For a cycle of length \(n_{\rm orb}\), put \(P_{\rm cyc}=p^{o_0}\) (so \(P_{\rm cyc}=p\) at order one). Then
\[
c_{\rm div}=n_{\rm orb}a\left(P_{\rm cyc}^{-2r_p}+\frac{r_p^2}{kP_{\rm cyc}}\right).
\]
In residue characteristic it bounds the summed dimensions of the spaces whose translates all have depth at least a given level, relative to the total dimension of the letter polynomial space. This estimate is the quantitative link between the nonuniform depth diagonal and the small colength. From \(p^{r_p}\ge m\), \(p^{r_p}\ge p\), \(P_{\rm cyc}\ge p\), and \(mr_p^2\le k\), the two terms are each bounded by \(1/(mp)\). Since \(A_{\mathfrak l}=a n_{\rm orb}/2\), this gives \(3c_{\rm div}\le12A_{\mathfrak l}/(mp)\). The long cycle is also used for the residue-size hypothesis \(a^4\le p^{o_0 n_{\rm orb}}\). These are distinct uses of the size assumptions. [Depth bound](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/ElementaryDivisors/Depth.lean#L734) · [Specialization inequalities](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/MarkOperator.lean#L76)


For any cutoff \(J\ge0\), the theorem gives \(\mathrm{ColengthDvd}(L,H_{\mathfrak l}L+p^J L,p^{i_{\mathfrak l}})\), with
\[
i_{\mathfrak l}\le\left(\frac{12A_{\mathfrak l}}{mp}+\frac{J}{m^2f}\right)\dim_{\mathbb C}V .
\]
The edge theorem factors the weighted operator through two edge restrictions and their pairing. The carrier estimates charge the two end determinants, a scalar in the middle and a bounded number of extra generators at cutoff \(J\). In its notation the per-coordinate allowance is \(3c_{\rm div}+\vartheta J\) and MarkOperator bounds these by \(12A_{\mathfrak l}/(mp)\) and \(J/(m^2 f)\). It uses a residue-large cycle and a large degree, with hypotheses checked in that file. It works over the actual valuation ring via determinant carriers. This explains the selective integral effect beyond treating every value as a scalar multiple. It does not supply the exact rank or Smith spectrum of \(H_{\mathfrak l}\).
[Carrier factorization and theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/ElementaryDivisors/ElementaryDivisorTheorem.lean#L1140) · [Specialization and bound](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/MarkOperator.lean#L353)

| Input and operation | Actual output or bound |
| --- | --- |
| Spherical source \(v\), double-coset sum and scalar \(p^{A_{\mathfrak l}}\) | Same level and Schur weights, integral image for \(v\in L\). |
| Free Weyl chart and scaled neighbor matrix | Degree-dependent depth, inverse dual basis changes, integral factor and sums over origins. |
| Hecke transfer for a chain prefix of length \(j+1\) | Integral combination of target \(T_{\mathfrak l,i}\), \(i\le r_p\), intertwines source \(T_{\mathfrak l,r_p}\) up to \(p^\nu\), with \(\nu=r_pf(n_m+r_p)\). With the scaled source operator the combination acquires \(p^{A_{\mathfrak l}-\nu}\). |
| Standard datum at marked neighbors | Weighted Schur-jet estimate. The gauge exponent is bounded by \(\sum_{\mathfrak l}A_{\mathfrak l}+r_p\sum_{\tau\in S}\mathrm{lowColumns}(j,\tau)-\mathrm{divisibilityBound}(p,j,S)\), where \(S=\mathrm{placesInducing}(\Lambda)\). |
| Neighbors after transfer for all marks | Each \(A_{\mathfrak l}\) cancels from the bound against the transfer scaling; each \(\nu\) remains. The numerator does not come from an independent estimate of particular loop coefficients. |

At a neighbor the \(+1/-1\) box exponents are attached to marked or conjugate-marked indices, and the proof adds charges at selected column heights. The determinant-weight contributions cancel by the balance of weights on paired fibres. The jet count erases marked height-one columns in the comparison diagram. This is a change of the **estimate with charged columns**, with no change of the source derivative profile or its total degree. The surplus \(v_p(\pi_p)|\Phi_a\cap S|a/x_1\) in the matrix-jet inequality pays transfer and low-column charges together with the allowance. It is distinct from setting the residual collision sum to zero by the choice of a full mark.
[Neighbor gauge and charges](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/ValuationAtNonSplitPrimes.lean#L300) · [Transfer and its scaling](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/ValuationAtNonSplitPrimes.lean#L749)

**Ramified subspace compatibility.** The ramified-source subspace is the intersection of kernels of the sums of powers of the central translations \(z_w\) for \(w\mid\pi_N\). Each right translation in the Hecke sum commutes with scalar translations, and so does \(p^{A_{\mathfrak l}}\). Thus the marked operator preserves this subspace. This is an operator-level deduction from the definitions; the small-prime gauge estimate itself does not need the ramification condition.
[Central translations and ramified source](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L722)
