# Marked Hecke edges and intertwiner obstructions

Fix admissible \(D\), exceptional inert \(p\), a full mark and a marked \(\mathfrak l\). Put \(r_p=\lceil\log_p m\rceil\) and \(A_{\mathfrak l}=a|\{\tau\in\Phi_a:\operatorname{inducedPlace}(\tau)=\mathfrak l\}|\). The operator is \(H_{\mathfrak l}=p^{A_{\mathfrak l}}T_{\mathfrak l,r_p}\) on the source forms; the unscaled operator sums over the spherical double coset, with no average normalization. In the free Weyl chart the pinned private lemma \(\mathrm{scaledHeckeOperator\_comp\_sourceFormOfValues}\) describes the edge action. The cycle letters carry degree-\(a\) coefficient arrays with multinomial weights \((a!)^{n_{\mathrm{orb}}}/\beta!\) and odd-letter conjugation towards the marked place. Each edge into class \(x\) with coset \(b\) contributes
\[
 \left(\rho(g_{\rm orig})\,\operatorname{diag}(p^{\operatorname{depth}(\beta)})
             \,\rho(g_{\rm term})\right)^T\otimes U_{x,b}.
\]
This is a linear action over the actual embedded valuation ring on the weighted coefficient chart, with integral invertible outside-cycle factor \(U_{x,b}\). Contributions are added over origins. The operator respects the ramified source subspace via commutation with the central translations defining it. The edge restrictions and their pairing, including the changes of basis, are inputs to the determinant-carrier theorem.

## Tests of proposed maps

| Candidate | Domain, codomain and exact effect |
| --- | --- |
| Relabel the cycle variables by a one-step orbit shift | This gives an invertible linear permutation on the cycle's weighted monomial chart since the factorial weights are unchanged. It has zero kernel and unit determinant. It changes the parity of every letter, so a depth-\(d\) monomial becomes depth \(n_{\rm orb}a-d\) for a fixed mark and \(0<r_p<k\). A monomial supported on one deep coordinate at every letter has depth \(n_{\rm orb}a\) and goes to depth zero. The relabeling is therefore not an automorphism of the marked depth filtration. The two-step relabeling preserves the raw depths, with no commutation with all edge matrices established. |
| Swap the mark along with the letter labels | Switching both changes the depth convention to the conjugate mark rather than an endomorphism of one marked edge space. A full mark orients all relevant letters above the finite conjugate pair at once. No descent of the edge restrictions, source evaluation maps or ramified subspace under this swap is proved. |
| Intertwine the original orbit shift with an arithmetic uniformizer | For any additive map \(I\) from the original orbit lattice to a \(p\)-adic lattice with \(F^2=-p\) (linear or semilinear), \(IU=FI\) implies \(I=(-p)^r I\). The integer \(1-(-p)^r\) is a \(p\)-adic unit, so \(I=0\). The same obstruction holds over fields and given reductions of the lattices. That map has full kernel and zero image, with no determinant transport. |
| Identify the entire untwisted local block algebra with \(D_p\) | The split matrix idempotents give an obstruction for the \(\mathbb Q_p\)-centred block. A map from \(D_p\) to a representation of larger dimension can exist, but it is additional structure. A splitting-field matrix representation on an auxiliary lattice has no specified map into the pinned source or edge restrictions. |

The finite-order obstruction is independent of basis, and the depth example uses the actual definition of \(\operatorname{depth}\). They rule out the respective direct proposals. They do not assert impossibility of every intertwiner to all possible jet subquotients or after changing the operator being intertwined. The pinned exact intertwiner pairs the source-value chart with the weighted Hecke edge operator; it does not have the orbit label module as its domain. Neither \(U,P\) nor the normalized spin block has a verified action respecting the full weighted edge diagram.

No new determinant or gain bound follows. The existing theorem retains its scalar reserve \(J\) and gives
\[
 i_{\mathfrak l}\le\left(\frac{12 A_{\mathfrak l}}{mp}
                       +\frac{J}{m^2 f}\right)\dim_{\mathbb C}V
\]
for the colength of the image with \(p^J L\) added. It depends on weighted edge restriction and carrier estimates over the embedded valuation ring. Cyclic block size and spin norm alone give neither the varying depth diagonal nor the effects of pairing the edge restrictions.

[Pinned edge intertwiner](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/HeckeEdges.lean#L823) · [Pinned depth](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/ElementaryDivisors/TwistingData.lean#L156) · [Source-coordinate and carrier reconstruction](marked-hecke-single-step-mechanism.md)
