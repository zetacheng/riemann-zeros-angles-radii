# Round 91 — Exterior powers and joint arithmetic compression

**Classification A, written comparison.** On the actual comparison operators, the exterior power of the gluing-frame sum improves the all-conjugate determinant bound. On the same selected twists, retaining the effective clearing estimate before bundling it with the rank-one class-number charge improves the finite-place bound. Both changes enter the original height of the same determinant quotient. The exact local lattice formula also identifies a further possible credit from the compressed image. Its size on the actual family is open.

The starting `main` was v40 at `be271de2819296e44dbd079a2feee4e3027157d6`. The cited upstream is `leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. The paper is untouched. [Round 88](round88-siegel-weil-rallis-norm.md) · [Round 89](round89-theta-unit-sharpness.md) · [Round 90](round90-six-row-global-sharpness.md)

## 1. The actual operators and determinant quotient

Fix admissible data \(D\) and a lift \(1\le j\le m\). Let \(T_\vartheta=\mathrm{goodLift}(\vartheta,j)\) map the good forms on the rank-\(r\) space \(W_j\) into the descent-pair forms on \(V_j\) at twist \(\vartheta\). The good source is selected by \(e_0\). With \(Z_\vartheta=\mathrm{range}(T_\vartheta)\), the orthogonal projection \(P_\vartheta\) maps the entire latter space onto \(Z_\vartheta\). Injectivity and `targetDim_eq_finrank_goodForms_spaceW` give \(d=\dim Z_\vartheta=D.\mathrm{targetDim}\). Write \(G_\vartheta=\mathrm{glue}(j,\vartheta)\), \(a_0=D.\mathrm{chosenGroupOrder}\), and \(h_j=\mathrm{hookNumberMinus}(j)\). The relevant operators and scalar are
\[
 U_\vartheta=a_0 h_j^2G_\vartheta G_\vartheta^*,\qquad
 C_\vartheta=P_\vartheta U_\vartheta|_{Z_\vartheta},\qquad
 D_\vartheta=\det C_\vartheta .
\]
\(U_\vartheta\) is positive semidefinite at the identity embedding. For \(v\in Z_\vartheta\), \(\langle v,C_\vartheta v\rangle=\langle v,U_\vartheta v\rangle\). The common period map is injective and \(G_\vartheta^*T_\vartheta=(\mathrm{twistFactor}(j,\vartheta))^{-1}\mathrm{periodLift}(j)\). This makes \(C_\vartheta\) self-adjoint and positive definite on \(Z_\vartheta\). Invariance of \(Z_\vartheta\) under \(U_\vartheta\) is unnecessary. The actual image assertion used below is \(U_\vartheta Z_\vartheta\subset H_\vartheta\), where \(H_\vartheta\) is the intersection of the orthogonals of the false-lift spaces over the allowed split test places. In particular \(H_\vartheta\supset Z_\vartheta\). [Comparison and period identities, lines 186–250](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L186-L250) · [Projection and dimension, lines 567–627](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L567-L627)

For clarity, the Rallis Gram operator on the good source is a different operator. Its factors are the Hecke series from the doubled local kernel, restricted to the target forms of the chain construction. The chain Gram operator is their ordered product \(\mathrm{rallisProduct}\) times \(c(\xi)c_Q^m\), with \(c_Q\) the local twist factor and \(|c(\xi)|\) expressed by quotient-character Hecke ratios and a modulus power. The compressed operator above is built from gluing the common period. Its pullback \(T_\vartheta^* U_\vartheta T_\vartheta\) is a fixed definite operator times the scalar \(\rho_\vartheta=\mathrm{heckeValueProd}(j,\vartheta)/\mathrm{heckeValueProd}(j,1)\). It follows that, for \(Z_j(\vartheta)=\det(T_\vartheta^*T_\vartheta)\),
\[
 Z_j(\vartheta)D_\vartheta=c_j\rho_\vartheta^d,\qquad
 \frac{Z_j(1)}{Z_j(\vartheta)}=\frac{D_\vartheta}{D_1}\rho_\vartheta^{-d}.
\]
The identity uses the Gram determinant and the top exterior power of the compression. For example an isomorphism \(T_\vartheta\) onto its range yields \(T_\vartheta^*U_\vartheta T_\vartheta=(T_\vartheta^*T_\vartheta)(T_\vartheta^{-1}C_\vartheta T_\vartheta)\), where the inverse is defined on the range. The scalar Hecke data controls the determinant product on the left. An individual spectral bound for \(C_\vartheta\) from the Hecke eigenvalues would require a comparison of the two positive forms in this product. The argument below uses the actual gluing frame directly and makes no assertion of additional commuting operators or spectral distribution. [Rallis product, lines 141–158](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Determinant/Chain/NormOfChain.lean#L141-L158) · [Chain Gram and factorization, lines 311–405](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Determinant/Chain/NormOfChain.lean#L311-L405)

## 2. All-conjugate exterior bound on the actual gluing frame

Set \(A=fmb(\log b)^2\), \(F_j=\#\mathrm{TightFrameIndex}(j)\), and \(N_j=\#(\mathrm{ChoiceIndex}(j)\times\mathrm{SecondFactorClasses})\). In `comparisonOp_eq_sum` at the trivial twist, put \(g_i=G_1(f_i)\) for the chosen frame of tuples. Exactly
\[
 U_1 v = a_0\sum_{i=1}^{F_j} g_i\,\langle g_i,v\rangle .
\]
For every field automorphism \(\sigma\), the norm \(\|v\|_\sigma=\sqrt{\mathrm{normSqAt}(v,\sigma)}\) is the norm from the positive Hermitian metric in the \(\sigma\)-transported coordinates. This follows by evaluating at class representatives and using the weighted direct sum of the positive Weyl Gram norms. Since `normSqAt_smul` is \(\sigma\)-semilinear in the scalars, one can equally use the same vectors with scalar action twisted by \(\sigma^{-1}\). In that complex Hilbert space, the displayed rank-one identity has the functional \(\ell_i(v)=\sigma(\langle g_i,v\rangle)\) and the same \(g_i\) as a vector with the new scalar action. By `norm_map_inner_le` and `normSqAt_glue_le`,
\[
 \|g_i\|_\sigma\le h_j e^A,\qquad
 \|\ell_i|_{Z_1}\|_{\sigma,*}\le \|g_i\|_{\bar\sigma}\le h_j e^A,
 \quad \bar\sigma=\mathrm{conj}\circ\sigma\circ\mathrm{conj}.
\]
This use of both metrics avoids assuming that \(\sigma\) commutes with complex conjugation.

Expand \(\bigwedge^d(U_1|_{Z_1})\) first, before projecting. Cauchy–Binet gives one rank-one map per \(d\)-element subset \(I\) of the frame, with vector \(\bigwedge_{i\in I}g_i\) and functional \(\bigwedge_{i\in I}(\ell_i|_{Z_1})\), multiplied by \(a_0^d\). For an ordered source wedge this follows by multilinear expansion: terms with repeated indices vanish, and summing the permutations of each subset produces the determinant of the functional evaluations. Hadamard on the two Gram determinants bounds each term's norm by \((a_0 h_j^2e^{2A})^d\). The projection theorem applies to the entire subspace \(U_1 Z_1\) by false-lift orthogonality. So \(P_1:U_1 Z_1\to Z_1\) is a contraction for each \(\sigma\) and its top exterior norm is at most one (Gram comparison on this subspace). It need not be a contraction on each individual frame vector. Consequently
\[
 |\sigma D_1|\le \binom{F_j}{d}(a_0 h_j^2e^{2A})^d
      \le (F_j a_0 h_j^2 e^{2A})^d. \tag{1}
\]
Here \(F_j\ge d\) because \(C_1\) has full rank. The identity-embedding version also reads as a sum of squared principal frame minors of the projected vectors. The mixed \((\sigma,\bar\sigma)\) proof supplies the uniform bound actually needed by a height. [Frame and integral action, lines 336–424](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L336-L424) · [Conjugate Cauchy–Schwarz, lines 684–705](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Adelic/AutomorphicForms/PAdicGauge.lean#L684-L705) · [False-lift projection contraction, lines 594–628](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/TestedForms.lean#L594-L628)

In the source triangle-inequality proof the corresponding scalar bound is \(e^{2A}\sqrt{N_j} F_j a_0h_j^2\) before rounding to \(e^{3A}\). In (1) the extra \(\sqrt{N_j}\) has disappeared. Retain the nonnegative factors in `M_pow_denominatorExponent_sq_mul_le_exp`: \((N_j a_0)^2 e^{3b}\le e^A\) since \(M^{2l_1}\ge1\). The frame cardinality is \(F_j=N_j\#\mathrm{ColumnFilling}\) and the two source estimates give \(\#\mathrm{ColumnFilling}\cdot h_j^2\le e^{3x^{999}}\), with \(6x^{999}\le A/2\). Hence
\[
 |\sigma D_1|\le e^{d(3A-g)},\qquad
 g=\frac A4+\frac{3b}{2}>0. \tag{2}
\]
The unrounded variant also saves \(\log(F_j^d/\binom{F_j}{d})\) at determinant level if kept relative to the second bound of (1). It is omitted from the uniform saving below. No counting or small-eigenvalue hypothesis beyond the source estimates is used in (2). [Gluing size and cardinalities, lines 625–684 and 781–818](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/ComparisonOperator/GluingMaps.lean#L625-L684) · [Original norm proof, lines 429–526](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L429-L526)

## 3. Exact local exterior lattice and uniform clearing budget

Fix \(\iota\) over \(\ell\) and \(\vartheta\) prime to \(\ell\). One may work in a finite extension \(K/\mathbf Q_\ell\) for this comparison, with DVR \(R=\mathcal O_K\). Choose bases and put the finitely many matrix entries of \(U_\vartheta,P_\vartheta,Z_\vartheta,H_\vartheta\) and of the finite class-representative gauge tests in \(K\) after applying \(\iota\). For \(H_\vartheta\) take a finite intersection from the family of complex linear subspaces defining it, which suffices by the descending dimension condition. Representatives integral above \(\ell\) and the source `weylGauge_le_one_iff_forall_rep` identify \(L=\mathrm{integralForms}(\iota)\cap V_K\) with the inverse image of a coordinate unit lattice under an injective test matrix. Thus \(L\) is a full lattice over \(R\). This is a finite model of the individual local gauge. The valuation ring of all of \(\overline{\mathbf Q}_\ell\) is not used as a DVR. Enlarging \(K\) preserves these lattices by flat base change applied to the finitely many coordinate tests, intersections and images. Lengths then scale by the relative ramification index, and one uses \(v_\ell(\ell)=1\) for the resulting absolute value. Inclusion of the matrix of a clearing witness in \(K\) is allowed and needs no control of its archimedean conjugates. [Gauge tests and primitive scaling, lines 124–151](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L124-L151) · [Definition of the admissible test subspace](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/TestedForms.lean#L374-L389)

In the lift range put
\[
 W=Z_{\vartheta,K},\qquad L_W=L\cap W,\qquad Q=P_\vartheta(L\cap H_{\vartheta,K}).
\]
\(L_W\) is saturated in \(L\) and \(Q\supset L_W\). The inclusion of \(U_\vartheta(L_W)\) in \(L\cap H_{\vartheta,K}\) is exactly the integral action and false-lift assertion for `comparisonOp`. Thus \(Q\) contains **both** \(L_W\) and \(C_\vartheta L_W\); each has rank \(d\). Let
\[
 \alpha=\operatorname{length}_R(Q/L_W),\qquad
 \gamma=\operatorname{length}_R(Q/C_\vartheta L_W).
\]
In a basis of \(Q\), the two inclusion determinants have uniformizer valuations \(\alpha,\gamma\) by Smith normal form. Their quotient, with compatible source basis \(v\) and image basis \(C_\vartheta v\), is \(\det C_\vartheta\). Therefore
\[
 v_{\varpi}(D_\vartheta)=\gamma-\alpha,\qquad
 \max(0,-v_{\varpi}(D_\vartheta))=\alpha-\min(\alpha,\gamma). \tag{3}
\]
The top wedge records exactly the determinant-level denominator; an individual matrix-entry denominator is a different invariant. The two lengths can also be computed from the separate elementary divisors of the two inclusions, without a simultaneous diagonalization.

To see how saturation enters, let \(J=U_\vartheta L_W\) and \(J^{\rm sat}=L\cap U_\vartheta W\). The restriction \(P_\vartheta:U_\vartheta W\to W\) is an isomorphism, because \(C_\vartheta\) is invertible. Then
\[
 \gamma=\operatorname{length}_R(Q/P_\vartheta J^{\rm sat})
          +\operatorname{length}_R(J^{\rm sat}/J).
\]
For the full test subspace the best determinant of a clearing map has valuation \(\alpha\): any \(\Lambda\) with \(\Lambda Q\subset L_W\) has \(v_{\varpi}(\det\Lambda)\ge\alpha\), with equality attained by taking a basis of \(Q\) to one of \(L_W\). In particular the upstream `ClearsProjection` yields \((\alpha/e_K)\log\ell\le dr\beta_\ell\) for the logarithmic clearing bound \(\beta_\ell\). This recovers the original eigenvector argument and specifies the possible credit \(\min(\alpha,\gamma)\). This local lattice concerns a single twist at a single embedding. The forward certificate continues to use the actual `TwistedLattice.integralVectors`, an intersection over all allowed twists. No comparison with a dual lattice or self-duality is needed. The identity (3) alone gives no strictly positive uniform credit on the pinned family. [Clearing statement, lines 166–200](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Determinant/Twist/FitTwists.lean#L166-L200) · [Source finite determinant estimate, lines 632–673](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L632-L673)

**Uniform finite saving.** Retain the witnesses when choosing \(\theta(\iota)\) in `exists_mFoldTwist_hasDenominatorsLe`. Its proof constructs `h_projection_denominators j` on each of these very twists with
\[
 \beta_\ell^\circ=\mathrm{clearingBound}(D,\ell)\log\ell .
\]
It then enlarges this cap by \(v_\ell(\#\mathrm{StdClasses}_{U(1)})\log\ell\) to bundle the projection and rank-one test pairing. Keep the rank-one bound in full for the original pairing, while applying (3) with \(\beta_\ell^\circ\) to the large compression. The proof of `sum_clearingBound_add_padicValNat_le`, stopped before that extra class-number term, bounds every finite sum of the \(\beta_\ell^\circ\) by
\[
 B_{\rm clr}=4\cdot10^6e^{180} f\,\frac mk\,b\log b
     +(1+2t)x^{999}+x^{4000}+\log a_0,\qquad
 B_{\rm clr}+x^{30}\le B=D.\mathrm{denominatorBudget}. \tag{4}
\]
Indeed the four terms are, in order, the summed local defects, twist errors, denominator errors, and group-order valuations. This retains the prime-only cap at every embedding. A selector can carry these stronger witnesses and the ordinary \(\mathrm{IsRegularFamily}\) properties simultaneously. Starting with an arbitrary regular family specified only by that predicate gives the old finite bound; (4) uses the retained existential construction. Both certificates below use the very same selector. The rank-one allowance is still charged in the inverse Hecke certificate. [Summation, lines 244–267](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Congruences/FitTwistsExist.lean#L244-L267) · [Local and global selection, lines 487–550](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Congruences/FitTwistsExist.lean#L487-L550)

## 4. One common height certificate and its propagation

Use \(D_1\ne0\) as the common multiplier for the family \(D_{\theta(\iota)^j}/D_1\), exactly as in `heightLe_liftDeterminant_ratio`. Its archimedean exponent is \(d(3A-g)\) by (2). After multiplication, the finite numerator exponent at every \(\iota\mid\ell\) is at most \(dr\beta_\ell^\circ\) by (3); its sum is at most \(dr B_{\rm clr}\). The same certificate may also use a prime-wise supremum over embeddings of the positive part in (3), converted to log units. The pointwise cap ensures summability by comparison with (4), even if the supremum is not attained. Any additional saving from the latter choice is left unquantified.

Write \(s=D.\mathrm{directionAmount}\) and let \(\Delta>0\) be Round 90's paired six-row saving. The inverse Hecke product retains its original common multiplier and finite witnesses, including the rank-one projection bound. Its budget is \(10mx_1+k(6B-s)-k\Delta\) per dimension, by the \(k/2\) main pairs before squaring. Multiplying height certificates and using the exact determinant quotient in §1 gives the inverse one-lift bound
\[
 d\bigl(3A-g+rB_{\rm clr}+10mx_1+k(6B-s)-k\Delta\bigr).
\]
The pinned rounding inequality is \(3A+rB+10mx_1+k(6B-s)\le k((\log b)B-s)\). Hence the extra saving per dimension per lift, beyond \(k\Delta\), is at least \(g+r(B-B_{\rm clr})\). Define
\[
 E=m\bigl(g+r(B-B_{\rm clr})\bigr)>0.
\]
Summing the \(m\) lift certificates and keeping the scalar quotient-character charge \(db\) gives inverse chain height \(d(b+S-\mathcal M-mk\Delta-E)\) with \(S=fa(\log b)^4\) and \(\mathcal M=mk s\). Here \(k(\log b)B=S/m\). In the forward direction the original completed basis, two conjugate clearing matrices, auxiliary scalars and selected twists are used. The coprimality condition and the all-twist integrality guarantee both Gram slots for precisely these twists, also at the conjugate of the chosen embedding. Basis determinants cancel in the forward ratio. Its product with the inverse is pointwise \(1\); the product formula applied to the joint witness gives
\[
 d(\mathcal M-S-b+mk\Delta+E)\le c+2\delta+(d-n)(2x_1^2b^2+b).
\]
Apply the source completion absorption and then the same A–B comparison \(c\le n(\mathcal M-m\,\mathrm{totalRemainder}+S)\), \(\delta\le dI\), \(n\le d\), \(I=10\log(1+2b^2)\,\mathrm{errorUnit}\). Since \(mk\Delta+E\ge0\), it can be lowered from the multiplier \(d\) to \(n\) on the left. The proof of `star_inequality` now gives
\[
 \boxed{m\,\mathrm{totalRemainder}+mk\Delta+E\le fa(\log b)^5.}
\]
No local choices of clearing matrices serve as global scalar multipliers. Their effect enters through a uniform finite numerator cap, with the original global denominator \(D_1\). [One-lift height, lines 715–766](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L715-L766) · [Inverse Hecke product, lines 1205–1231](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L1205-L1231) · [Chain and completion, lines 193–291](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Determinant/Twist/LongForms.lean#L193-L291) · [Forward ratio and product formula, lines 463–524](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Lattices/TwistedLattice.lean#L463-L524)

## 5. Budget and limitations

| Entry | Source or Round 90 budget | Round 91 budget |
|---|---:|---:|
| Large-space projection, finite log budget per dimension/lift | \(rB\) | \(rB_{\rm clr}\) |
| Actual determinant denominator at one embedding | upper cap \(dr\beta_\ell\) | \((\log\ell/e_K)\max(0,\alpha-\gamma)\le dr\beta_\ell^\circ\) on retained selector |
| Untwisted compressed determinant, archimedean per dimension/lift | \(3A\) | \(3A-g\); unrounded (1) available |
| Rank-one projection and near-pair losses | charged in Hecke estimate | same allowances |
| Inverse Hecke ratios per dimension/lift | \(10mx_1+k(6B-s)-k\Delta\) | same |
| Forward local index and rank completion | \(2\delta+(d-n)(2x_1^2b^2+b)\) | same |
| Inverse chain height per dimension | \(b+S-\mathcal M-mk\Delta\) | subtract \(E\) |
| Theorem C after completion absorption | \(d(\mathcal M-3S+mk\Delta)\le c+2\delta\) | add \(dE\) on the left |
| Main inequality | \(m\,\mathrm{totalRemainder}+mk\Delta\le fa(\log b)^5\) | add \(E\) on the left |

Under the pinned ranges \(m\asymp\sqrt x\), \(r\asymp k\asymp x^5\), \(a=xb\) and \(b\ge x^{10^{12}}\), (4) gives \(rB_{\rm clr}=O(fmb\log b)\). In this comparison the **finite projection allowance** falls from order \(fmb(\log b)^3\) to order \(fmb\log b\) per lift. Its former scale is an assigned upper budget, with no corresponding lower bound asserted. The archimedean bound improves by a constant fraction of \(A\), while retaining its scale. The combined saving is \(O(fa(\log b)^3)\) against the final displayed \(fa(\log b)^5\) budget. Independently, the unrounded last comparison is at most \(2(4S+2I)\le128S\): \(b\ge3\) gives \(\log(1+2b^2)\le3\log b\). Thus the final log power can already be reduced to four with a fixed constant using the source's A and B bounds. That observation does not come from the new compression. The displayed index and size budgets still have order \(fa(\log b)^4\). No improvement of the square-root scale follows here. [Admissible scales, lines 100–129](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/AdmissibleData.lean#L100-L129) · [Group-order estimate](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Objects/LiftChains.lean#L603-L621) · [Main comparison, lines 93–164](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/MainInequality.lean#L93-L164)

**Exact obstruction in a finite model.** Over \(\mathbf Q_5\) take \(L=\mathbf Z_5^2\), \(W=\mathbf Q_5(1,2)\), and the standard rational orthogonal projection. Then \(Q=\tfrac15 L_W\). The integral positive-definite \(U=\mathrm{diag}(1,2)\) gives \(C=9/5\) and \(\gamma=0\), so the full clearing budget survives. With \(U=1\), \(C=1\) and \(\gamma=\alpha\). With \(U=\mathrm{diag}(1,6)\), \(C=5\) and \(\gamma>\alpha\). Thus a positive Hermitian compression and a saturated starting lattice alone force no specific credit. The exact script also checks the exterior expansion with integer matrices and the addition of height budgets. These finite examples do not settle the value of the actual image index \(\gamma\) for the pinned family. [Exact experiments](../scripts/round91_exterior_compression.py)

## 6. Proof dependencies and independent review

| Step | Pinned declarations | New input |
|---|---|---|
| Gram operator and determinant ratio | `exists_adjoint_chain_comp_eq_smul_rallisProduct`, `exists_chainDeterminant_eq_pow_mul_prod_liftDeterminant`, `IsComparisonOperator.exists_normDet_sq_mul_det_eq` | Quotient kept exactly |
| All-conjugate compression | `comparisonOp_eq_sum`, `normSqAt_glue_le`, `norm_map_inner_le`, `normSqAt_starProjection_range_goodLift_le` | Wedge expansion **before** projection and mixed conjugate bounds |
| Finite comparison | `comparisonOp_mem_integralForms`, `ClearsProjection`, `denominatorLe_range_goodLift` | Common exterior lattice, exact index difference, retain \(\beta_\ell^\circ\) |
| Prime-wise height | `sum_clearingBound_add_padicValNat_le`, `heightLe_liftDeterminant_ratio` | Separate the two local bounds and combine with (2) |
| Six-row interface | `heightLe_inv_ratio`, `heightLe_inv_heckeValueProd_div` | Round 90's \(k\Delta\) on the same selector |
| Product formula and main inequality | `heightLe_chainDeterminant_one_div`, `covolume_add_index_nonneg`, `integral_forms_long`, `star_inequality` | Propagate the additional \(E\) |

Lean 4.19.0 checks the determinant-line and saturation-basis identities, exterior composition, positive part of the local index difference, joint height arithmetic, summation, and final volume inequality. The DVR descent and automorphic estimates are written proofs using the pinned source, which uses a newer Lean toolchain. [Lean module and axiom checks](../lean/RiemannExteriorCompression.lean)

**Claude independent-review handoff.** Check the mixed \(\sigma,\bar\sigma\) functional bound and contraction on \(U_1Z_1\) before estimating (1). Check that `h_projection_denominators` in `FitTwistsExist.lean` is constructed for the identical local twists as the rank-one witnesses, and compare the four terms of \(B_{\rm clr}\) with the five-term cap. Then check the single-lift orientation \(D_\vartheta/D_1\), and the factors \(d\) and \(m\) through Theorem C. The quantitative size of the intrinsic credit \(\min(\alpha,\gamma)\) on the actual embedded images remains open. The priority for any further joint estimate is to quantify those images without changing the selector or losing the all-conjugate control.
