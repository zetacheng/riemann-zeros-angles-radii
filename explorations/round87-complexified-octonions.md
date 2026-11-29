# Round 87 — Complexified Octonions, Bigraded Arithmetic and Curvature

**Outcome B, C and D.** Complex octonions have simultaneous Hermitian and composition norm structures. Their defect is exactly four times a real Gram determinant, and its phase-invariant ratio has a precise distance interpretation. Curvature and transform counterexamples rule out several proposed implications. There is a coefficient-valued arithmetic grading on the actual residue quotient, but there is no nonzero additive transport of that entire quotient into the complex algebra. No arithmetic–analytic correspondence for the pinned theta jets is established.

The working base is a619eab2568a7d580ec9853aebf1a40fa753732e. Main already contains Claude's v34 Appendix A.5 integration to v33, and the manuscript files are unchanged by this round. On the available main, Git history and supplied materials, Rounds 83–84 are recorded and no Round 85 or 86 results were available for verification. All kernel inputs here are checked directly in the author's v12 PDF, especially §13 and the two-channel analysis in §14, rather than attributed to a missing round. The pinned comparison remains 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. [Round 83](round83-quaternionic-e8-arithmetic-compatibility.md) · [Round 84](round84-cm-fock-correspondence.md) · [Manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex)

## A. Complexification and the two involutions

Set \(\mathbb O_{\mathbb C}=(\mathbb H\otimes_{\mathbb R}\mathbb C)\oplus(\mathbb H\otimes_{\mathbb R}\mathbb C)\), using Round 83's multiplication
\[
 (a,b)(c,d)=(ac-\bar d b,\ da+b\bar c).
\]
The bar in this formula is quaternionic conjugation extended **complex-linearly**. Its use is necessary for complex bilinearity. In the real Cayley–Dickson basis \(e_0=1,e_1,\ldots,e_7\), write \(Z=X+iY\) with unique real octonions \(X,Y\). Equivalently in each quaternion block split its four complex coordinates into real and imaginary parts. The external scalar \(i\) lies in the center and associates with all products by bilinearity. The quaternion unit \(e_1\) also squares to \(-1\), but has octonion conjugate \(-e_1\) and anticommutes with the other imaginary basis units.

Octonion conjugation is the complex-linear anti-involution \((a,b)\mapsto(\bar a,-b)\). External complex conjugation is coefficientwise, hence a conjugate-linear algebra automorphism since the structure constants are real. Both are involutions. Their commutation follows coordinatewise, fixing or negating \(i\) as dictated by the particular involution. Their composite is a conjugate-linear anti-involution. If we use the real-coordinate decomposition, the product is
\[
 (X+iY)(U+iV)=(XU-YV)+i(XV+YU).
\]
No associativity is used in this bilinear identity. Both alternative identities hold by the polynomial Cayley–Dickson identities. The norm \(N_C(Z)=Z\bar Z=\sum z_k^2\) is complex quadratic and multiplicative. Lean reuses the generic Round 83 norm identity and verifies alternativity and the conjugation laws by coordinates. The norm formula in coordinates follows from the Round 83 reduced norm formula at all three parameters equal to one. [Lean module](../lean/RiemannComplexOctonion.lean) · [Baez, The Octonions](https://math.ucr.edu/home/baez/octonions/octonions.pdf)

The explicit vectors \(Z_\pm=1\pm i e_1\) are both nonzero, both have \(N_C=0\), and \(Z_+Z_-=0\), since \((i e_1)^2=+1\). More generally \(Z\bar Z=0\) makes \(\bar Z\ne0\) an annihilator for any nonzero null vector. A vector with nonzero norm cannot have a left or right annihilator. Indeed \(\bar Z=2z_0-Z\), so the relevant associator vanishes by alternativity and multiplication by \(\bar Z\) gives a nonzero scalar times the candidate annihilator. The Hermitian squares \(H(Z_\pm)\) are both 2; \(H(Z_+Z_-)=0\), which disproves Hermitian multiplicativity.

## B. The Gram defect and normalized geometry

Use \(A=X\cdot X,\ B=Y\cdot Y,\ C=X\cdot Y\). Direct expansion gives
\[
 H=A+B,\qquad N_C=(A-B)+2iC,\qquad
 \Delta=H^2-|N_C|^2=4(AB-C^2)=4\sum_{j<k}(X_jY_k-X_kY_j)^2.
\]
In particular \(0\le\Delta\le H^2\). The equality \(\Delta=0\) holds exactly when the real \(8\times2\) matrix \([X\ \ Y]\) has rank at most one. If \(X\ne0\), choosing a nonzero coordinate of \(X\) and using the vanishing minors gives a single real ratio \(Y_j/X_j\) where defined and \(Y_j=0\) where \(X_j=0\). If \(X=0\) the statement is immediate. Equivalently \(Z\) is a complex scalar times a real octonion. Equality \(\Delta=H^2\) is equivalent to \(N_C=0\), which for nonzero \(Z\) means \(A=B>0\) and \(C=0\). The norm is then null even though \(H\) is positive. Lean verifies both equality tests, including the individual vanishing minors.

The change \(Z\mapsto e^{i\alpha}Z\) preserves \(H\) and multiplies \(N_C\) by \(e^{2i\alpha}\), so \(\Delta\) and \(\eta=\Delta/H^2\) are invariant. In real coordinates the phase action rotates the two columns of \([X\ \ Y]\). Its Gram eigenvalues are
\[
 \lambda_\pm=\frac{H\pm|N_C|}{2},\qquad
 \eta=\frac{4\lambda_+\lambda_-}{(\lambda_++\lambda_-)^2}.
\]
For \(Z\ne0\), the minimum of the squared imaginary component over all phases is exactly \(\lambda_-\), by the Rayleigh quotient of the Gram matrix as the rotated second coordinate traverses the unit circle. In particular \(H(1-\sqrt{1-\eta})/2\) is the squared distance to the set of phase rotations of real vectors, by minimizing over the real part at each phase. This is a geometric interpretation in the complex vector space. It is independent of octonion multiplication. \(\eta\) carries information beyond \(N_C\) alone: \(1\) and \(\sqrt2\,e_0+i e_1\) have identical \(N_C=1\), but \(\eta=0\) and \(\eta=8/9\) respectively. Given \(H\) and \(|N_C|\), \(\eta\) contains no further information. Given \(\eta\) alone, no phase or phase speed is determined. No identification with a zeta zero's radial offset is used.

## C. Arithmetic bidegrees and coefficient loss

At the pinned inert prime, on \(k=\mathbb F_{p^2}\), put \(\sigma(a)=a^p\). Round 84 identifies nonnegative graded quaternion multiplication with \(k[t;\sigma]\), so
\[
 (at^i)(bt^j)=ab^{p^i}t^{i+j}.
\]
This is compatible with additive series **composition** through \(at^i\mapsto az^{p^i}\). Over an integral coefficient ring \(R\), one can retain instead the tail-filtered module \(\prod_{j\ge0} R e_j\) with an independent coefficient filtration \(F^rR\). Its graded pieces are \(M_{j,r}=(F^rR/F^{>r}R)e_j\). For the pinned residue quotient \(R=\mathcal O_{\mathbb C_p}/(p)\), a nonzero coefficient has a well-defined valuation \(0\le r<1\). Its absolute Frobenius raises valuation to \(pr\) if \(pr<1\) and kills the class otherwise. Thus under additive composition the valuation rule is \((i,r),(j,s)\mapsto(i+j,r+p^is)\) provided the resulting class is nonzero. A valuation-preserving coefficient automorphism would instead give \(r+s\). These are distinct operations, even if they agree on degree-zero residue symbols over \(k\).

The associated graded module records initial forms. Keeping the original filtered ring is necessary to retain all coefficient digits and carries. For instance two classes with the same unit initial form can differ by a nonzero class of \(\varpi\) with \(v_p(\varpi)=1/(p^2-1)\). Its \(p^2-1\)-st power vanishes in the quotient modulo \(p\). Reduction to the residue field kills it, and all additive maps from the additive group of the quotient to \(\mathbb O_{\mathbb C}\) vanish because the source is killed by \(p\) and the target has no \(p\)-torsion. Thus no such map preserves even the unit and nonzero coefficients simultaneously. The half-integral quaternion valuation obstruction of Round 84 also persists. The original base-field normalized quaternion depths lie in \(\tfrac12\mathbb Z\), which excludes the pinned fractional scale. A finite local extension carrying that scale has even ramification degree, and the cyclic quaternion becomes split by the unramified norm criterion. Complex Hermitian positivity gives no replacement valuation rule. [Round 84 coefficient and ramification obstructions](round84-cm-fock-correspondence.md)

There is an exact way to store the pinned scale in a **separate characteristic-zero** filtered module. Use the full coefficient field \(L\) of the upstream series with \(F^rL=\{a:v_p(a)\ge r\}\) indexed by its value group. Record the normalized \(Y\) coefficients together with the degree \(n\); the diagonal map from \(T\) to \(Y\) sends \(b_n\mapsto\varpi^{n-1}b_n\), shifting coefficient depth by \((n-1)/(p^2-1)\). It is an invertible comparison of the two resulting fractional coefficient lattices. For the scaled exponent \(c_\varpi\Xi\), the depth shift is the constant \(1/(p-1)-1\). Using the full \(n\) allows this bookkeeping on every degree, not only \(n=p^j\) or \(n=p^i+p^j\). The two-index supports belong to the reduced normal form and do not describe all higher lift coefficients. This construction preserves every coefficient by staying over \(L\) and does not give a multiplication of octonions. As in Round 84, the lifting of absolute Frobenius to a valuation-preserving operator in characteristic zero is additional data.

For ordinary theta multiplication the finite or coefficientwise product uses a **two-index** sector \(e_i\otimes e_j\mapsto z^{p^i+p^j}\), one index even and one odd. Its degrees are injective by the two nonzero base-\(p\) digits, and the first degree is \(1+p\). The unit is still the independent upstream coefficient theorem, and the negative rescaling still needs its original \(p\)-adic valuation. This sector is not closed under ordinary series multiplication. Octonion multiplication is complex-bilinear and alternative, whereas Frobenius on coefficients is semilinear and the skew composition ring is associative. If \(k\)-coefficients were made central, a faithful intertwiner preserving \(t\) in an invertible sector would force \(a=a^p\) for every coefficient. Thus a twist already obstructs the tentative comparison even apart from the characteristic mismatch. The operations can coexist as separate pieces of a coefficient-valued construction. No map to complex octonions has been shown to intertwine them and retain their original arithmetic effects. [Pinned Exponent and odd-coupling unit](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L575) · [Pinned negative valuation](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/Couplings.lean#L442)

## D. The doubled \(E_8\) lattice and orders

In the standard coordinates let \(D_8=\{a\in\mathbb Z^8:\sum a_j\in2\mathbb Z\}\), \(h=(1,\ldots,1)/2\), and \(E_8=D_8\cup(D_8+h)\). The covolume of \(D_8\) is 2 and the extension index is 2. Squared lengths are even on both cosets, so the Euclidean pairing is integral by polarization, and the lattice has covolume 1 and is its own dual. Under the real part of the standard Hermitian inner product, the spaces of \(X\) and \(iY\) are orthogonal, so \(E_8+iE_8\) has real rank 16, even norms, Gram determinant 1 and dual itself. Exact determinants are checked in the experiment. With \(q=e^{2\pi i\tau}\) and theta coefficients \(q^{\|x\|^2/2}\), the theta series is \(E_4(\tau)^2=E_8(\tau)\), using factorization and the one-dimensional space of weight-eight modular forms. The rightmost symbol is the normalized **Eisenstein series of weight eight**. [Rank-eight lattice conventions](round83-quaternionic-e8-arithmetic-compatibility.md)

There is a useful distinction between closure, containing a unit, and metric normalization. In the **specific** unscaled standard coordinates above, the Cayley–Dickson multiplication of §A preserves \(E_8\) as a nonunital ring. To see this, products of two integer vectors with even coordinate sums again have even sums, since each basis product is a signed basis vector. For \(a\in D_8\), both \(ha\) and \(ah\) are integral because multiplication by any basis element is a signed permutation, so all coordinates of \(2ha\) and \(2ah\) reduce modulo 2 to \(\sum a_j\). Their coordinate sums are \(4a_0\): for \(u=2h\) and an imaginary unit \(e_j\), \(\langle u,ue_j\rangle=\langle u,e_ju\rangle=0\), since left and right multiplication by \(e_j\) are orthogonal and square to \(-I\). The \(e_0\) term has sum 8 before division by 2. Finally \(h^2=h-2e_0\in E_8\), since its trace is 1 and its norm is 2. Hence the unscaled complex lattice is closed for this multiplication as well. It lacks the unit \(e_0\), of odd squared length. In contrast the mere dilation \(E_8/\sqrt2\) in these same coordinates fails closure: \((e_0+e_1)/\sqrt2\) belongs, its square is \(e_1\), and \(\sqrt2 e_1\notin E_8\). This is an exact scaling counterexample.

The classical octavian order \(\mathcal O\) is a particular unital integral real-octonion order whose lattice is isometric to \(E_8\) for the pairing \(2\langle\ ,\ \rangle\). This existence statement concerns a chosen order and identification. Given that order, \(\mathcal O+i\mathcal O=\mathcal O\otimes_{\mathbb Z}\mathbb Z[i]\) is closed and unital by bilinearity. Its doubled even-unimodular description uses the doubled metric. Under the standard Hermitian metric it has Gram determinant \(2^{-16}\), rather than 1. Neither normalization removes the algebraic null cone. In the unscaled standard lattice one can take \(X=e_0+e_1,\ Y=e_2+e_3\), so \(N_C(X+iY)=0\) and \(H(X+iY)=4\). In the integral Gaussian order there are also nonzero null vectors after clearing a rational denominator in a rational orthogonal equal-norm pair. Componentwise divisibility on an integral lattice still makes sense, but the just exhibited null vector and the local cancellations of Round 83 exclude recovery of those individual depths from \(N_C\). The Hermitian form is an archimedean comparison. It supplies no information about the pinned \(p\)-adic coefficient filtration. [Baez, integral octonions and their lattice normalization](https://math.ucr.edu/home/baez/octonions/integers/integers_6.html) · [Round 83 local comparison](round83-quaternionic-e8-arithmetic-compatibility.md)

## E. Derivatives, curvature and counterexamples

For a \(C^2\) curve, with primes denoting derivatives, use
\[
 A'=2X\cdot X',\quad A''=2(X'\cdot X'+X\cdot X''),\qquad
 B'=2Y\cdot Y',\quad B''=2(Y'\cdot Y'+Y\cdot Y''),
\]
\[
 C'=X'\cdot Y+X\cdot Y',\qquad
 C''=X''\cdot Y+2X'\cdot Y'+X\cdot Y''.
\]
Then \(H^{(k)}=A^{(k)}+B^{(k)}\) for \(k=1,2\), and
\[
 \Delta'=4(A'B+AB'-2CC'),\quad
 \Delta''=4(A''B+2A'B'+AB''-2(C')^2-2CC'').
\]
Equivalently for \(W=X\wedge Y\), \(\Delta'=8\langle W,W'\rangle\), \(\Delta''=8(\|W'\|^2+\langle W,W''\rangle)\). Here \(W'=X'\wedge Y+X\wedge Y'\) and \(W''=X''\wedge Y+2X'\wedge Y'+X\wedge Y''\). For \(H>0\),
\[
 \eta'=\Delta'/H^2-2\Delta H'/H^3,\quad
 \eta''=\Delta''/H^2-4\Delta'H'/H^3-2\Delta H''/H^3+6\Delta(H')^2/H^4 .
\]
Where \(\Delta>0\), the relative real angle \(\theta\in(0,\pi)\) satisfies \(C=\sqrt{AB}\cos\theta\), giving \(\log\Delta=\log4+\log A+\log B+2\log\sin\theta\). The angle terms in its first and second derivatives are \(2\cot\theta\,\theta'\) and \(2\cot\theta\,\theta''-2\csc^2\theta\,(\theta')^2\). These are identities away from angle degeneracy. For the phase of \(N_C=U+iV\) with \(U=A-B,\ V=2C\) and \(J=U^2+V^2>0\), a local argument \(\alpha\) satisfies
\[
 \alpha'=(UV'-VU')/J,\qquad
 \alpha''=(UV''-VU'')/J-(UV'-VU')J'/J^2.
\]
In particular the phase changes under a time-dependent common phase by twice that phase, while \(\eta\) does not change.

Where \(N_C\ne0\), take logs of \(|N_C|^2=H^2(1-\eta)\) to obtain
\[
 \log |N_C|=\log H+\tfrac12\log(1-\eta),
\quad
 (\log|N_C|)'=(\log H)'-\frac{\eta'}{2(1-\eta)},
\]
\[
 (\log|N_C|)''=(\log H)''
     -\frac{\eta''}{2(1-\eta)}
     -\frac{(\eta')^2}{2(1-\eta)^2},\qquad
 (\log H)''=\frac{H''}{H}-\left(\frac{H'}H\right)^2.
\]
Thus convexity of \(\eta\) on such a region would give a one-sided comparison, but boundedness gives no control of its second derivative. As usual \((\log\Delta)''=\Delta''/\Delta-(\Delta'/\Delta)^2\) when \(\Delta>0\).

1. **A nonnegative defect need not be log-concave.** Take \(X=e_0,\ Y=e^{t^2}e_1\). Then \(\Delta=4e^{2t^2}\) is strictly log-convex.
2. **A strictly log-concave Hermitian square does not preclude norm zeros.** For \(Z=e^{-t^2}(\cos t\,e_0+i\sin t\,e_1)\), \(H=e^{-2t^2}\) and \(N_C=e^{-2t^2}\cos(2t)\).
3. **Bounded \(\eta\) neither controls phase nor curvature.** For \(Z=e^{iMt}e_0\), \(\eta=0\) and the phase speed of \(N_C\) is \(2M\). For \(Z=(e_0+i b(t)e_1)/\sqrt{1+b(t)^2}\) with \(b(t)=a\sin(Mt)\), \(0<a<1\), \(H=1\) and \(\eta\le4a^2/(1+a^2)^2<1\). Yet \((\log|N_C|)''(0)=-4a^2M^2\). Taking \(b(t)=a\cos(Mt)\) gives \(4a^2 M^2/(1-a^4)>0\) at zero with the same defect bound. The gap from the null cone and the norm size can thus be fixed while the curvature in either direction grows arbitrarily.
4. **Matrix positivity and even Fourier positivity do not ensure scalar real-rootedness.** Use \(K(t)=e^{-t^2}(1+\epsilon\cos t)\), \(\epsilon=1/4\), times any identity matrix. It is pointwise positive definite and \((\log K)''\le-2+\epsilon/(1-\epsilon)+\epsilon^2/(1-\epsilon)^2=-2+4/9<0\). For Fourier kernel \(e^{-iut}\), the entire scalar transform is \(\sqrt\pi e^{-u^2/4}(1+\epsilon e^{-1/4}\cosh(u/2))\). It is strictly positive on the real line and has nonreal zeros \(u=2(\pm\operatorname{arcosh}(e^{1/4}/\epsilon)+(2k+1)\pi i)\). The positive Fourier transform on the real line also makes the identity-matrix kernel positive definite in the translation-invariant Bochner sense. Scalar projection onto any diagonal entry has the same counterexample. This is a concrete entire-transform example, independent of any claim about the Riemann kernel.

## F. A limited interface using the actual v12 kernel

V12 is the author's *Finite-Order Schoenberg Signs Across the Riemann Laguerre Kernel Hierarchy*, 8 September 2026, supplied as a PDF with SHA-256 430f0212f0e75fc0c47203f1dd740a6e6697b7a541e4be869cc4d8949fe79555. It proves log-concavity for every \(K_n\) and finite radial signs through order three (Theorem 13.9). The higher complete-monotonicity obstruction there is numerical and limited to \(G_1\). Section 14 has the actual two scalar channels \(\Phi(t)\cosh(yt)\) and \(\Phi(t)\sinh(yt)\) under cosine and sine transforms. This gives a specified vector jet without choosing components to force positivity: take the first component at \(y=0\) and the first \(y\)-derivative of the second at zero. With two fixed real orthogonal coordinates this is
\[
 Z_\Phi(t)=\Phi(t)e_0+i\,t\Phi(t)e_1 .
\]
Projection onto the first coordinate recovers \(\Phi\). Componentwise Fourier transformation in the \(e^{-iut}\) convention gives \(\widehat{Z_\Phi}=\widehat\Phi e_0-\widehat\Phi' e_1\). Differentiation under Fourier is justified by the rapid decay of \(t\Phi(t)\), and the even/odd kernels agree with the corresponding cosine/sine derivatives from v12. The choice of orthogonal axes is an isometric presentation of this two-channel vector. It does not enter the scalar projection.

This actual kernel example has \(H_\Phi=\Phi^2(1+t^2)\), \(N_C(Z_\Phi)=\Phi^2(1-t^2)\), \(\eta_\Phi=4t^2/(1+t^2)^2\). From v12's \(h=-(\log\Phi)''\ge h(0)>18\) one gets \((\log H_\Phi)''<-34\) because \((\log(1+t^2))''\le2\). Nonetheless \(N_C(Z_\Phi)\) vanishes at \(t=\pm1\), whereas \(\Phi>0\) there. These are zeros of the **input curve's** composition norm. They are not spectral zeros of \(\widehat\Phi\). Also, on the real Fourier axis the composition norm reads \(\widehat\Phi^2+(\widehat\Phi')^2\); it can lose simple real zeros of the scalar projection. The same coordinate/derivative packaging works for the v12 \(K_n\) by rapid decay, without yielding information about their real-rootedness. This preserves the given scalar kernels and their Fourier derivative readouts. No map to actual \(p\)-adic theta coefficients, periods, filtration or partner exponents is obtained. Hence the RH implication stops at this point.

## G. Theorems A–C and independent review

| Pinned component | What this round preserves | Missing interface |
|---|---|---|
| A, theta coefficients and partner deductions | The filtered arithmetic coefficient model can retain original coefficients and encode odd/even theta degrees. | The characteristic and value-group obstructions prevent transport into the complex algebra by the proposed scalar/grade maps; neither the unit witness nor the actual partner deductions have been transported. |
| B, surviving rank and integral saturation | The real lattice has doubled rank, and fixed finite graded coefficient models retain their own rank. | Neither yields an intertwiner of the pinned projected translate span or an integral lattice comparison for the selected surviving family. |
| C, Hermitian comparison and simultaneous witness | \(H\) is positive and the doubled geometric lattice has a computable determinant. | Positivity does not compare with the actual Hermitian Gram determinant or its finite-place indices, and no replacement for BoundAttained's simultaneous \(t\) with height control is established. |

The analogue of the actual Count operator remains the weighted occupation construction of Round 84. Doubling a complex coordinate space does not supply a new arithmetic constraint on the pinned family. [Count](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L420) · [Simultaneous witness](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/BoundAttained.lean#L479)

**Verification boundary.** Lean checks the algebraic operations, their alternativity and the displayed null product, the finite-coordinate dual norm identities and equality tests, phase invariance, the scalar log identity on the nonnull set, and the additive obstruction in characteristic \(p\). The metric minimization, lattice closure and normalization, curvature formulas, all transform examples and the specific v12 pairing are written proofs. The experiments use exact integer and rational arithmetic on finite model inputs and are not tests of the pinned theta-jet data. The classical inputs are Cayley–Dickson and octavian theory, elementary modular-form dimension and the previously pinned coefficient results.

**Handoff for Claude.** Independently check that the scaled coordinate counterexample differs from the octavian-order construction, that the arithmetic valuation used in §C is the truncated mod-\(p\) coefficient depth, and that the exponent-weighted grade rule arises from absolute Frobenius. For §F, check the Fourier differentiation sign and the distinction between a zero of \(N_C(Z_\Phi)\), a zero of \(N_C(\widehat Z_\Phi)\), and a zero of the scalar projection. The one genuinely new arithmetic interface that would matter is transport of the actual coefficient-valued sectors through the pinned substitutions and sharpness witnesses, with denominators retained. It is not present here.

[Lean development](../lean/RiemannComplexOctonion.lean) · [Exact experiment](../scripts/round87_complex_octonions.py) · [Attribution](../CONTRIBUTIONS_LOG.md)
