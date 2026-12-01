# The even Frobenius orbit algebra

For a regular cyclic orbit of length \(n=2r>0\), let \(Ue_j=e_{j+1}\) and \(Pe_j=(-1)^je_j\), with indices modulo \(n\). Evenness ensures the sign is well defined at the wrap. On each basis vector \(PU=-UP\), hence \(PU^e=(-1)^eU^eP\) for integer \(e\). Also \(P^*=P=P^{-1}\), \(U^*=U^{-1}\), and \(U^{2r}=1\). Moving the basepoint by \(s\) changes \(P\) to \((-1)^sP\) on the original labels and leaves \(U\) fixed. The actual marking restrictions are in the [arithmetic reconstruction](round118-frobenius-chiral-quaternion-geometry.md).

For \(\lambda^{2r}=1\), the Fourier line spanned by \(\sum_j\lambda^{-j}e_j\) has shift eigenvalue \(\lambda\). Multiplication by \(P\) takes it to the \(-\lambda\) line. More generally \(U(Pv)=-\lambda Pv\) on the \(\lambda\)-eigenspace. These antipodes are complex conjugates only at the imaginary axis. Conjugation in the point basis maps \(\lambda\) to \(\bar\lambda\), reflection \(j\mapsto-j\) inverts the shift, and \(P\) maps \(\lambda\) to \(-\lambda\) at every phase. Round 117's phase sign is a distinct arithmetic construction.

## Chiral operators

The operators \(D_1=(U+U^*)/2\) and \(D_2=(U-U^*)/(2i)\) are self-adjoint. Since \(U^*=U^{-1}\), they commute and the sum of their squares is \(I\). Each anticommutes with \(P\). Their simultaneous eigenvalues are \((\cos(2\pi j/n),\sin(2\pi j/n))\) for \(j\bmod n\), with each joint eigenspace one-dimensional. For \(D_1\), \(\pm1\) each have multiplicity one and all distinct interior eigenvalues have multiplicity two. For \(D_2\), the involution \(j\mapsto r-j\bmod n\) pairs repeated values. If \(4\mid n\), \(\pm1\) each have multiplicity one, with the other values double. If \(4\nmid n\), all values are double and \(\pm1\) are absent. \(D_1\) has two zero modes if \(4\mid n\) and none otherwise. \(D_2\) has the two zero modes \(j=0,r\). In either kernel of dimension two, \(P\) exchanges the two \(U\)-lines, giving one mode of each chirality. Thus the chiral index \(\dim\ker D_j|_{P=+1}-\dim\ker D_j|_{P=-1}\) is zero.

The shift has characteristic polynomial \(z^{2r}-1=\prod_{\mu^r=1}(z^2-\mu)\). With \(T_n(\cos t)=\cos(nt)\) the real parts have monic characteristic polynomial \(2^{1-n}(T_n(z)-1)\). The imaginary parts use \(2^{1-n}(T_n(z)-\cos(n\pi/2))\). These identities follow from the angles and multiplicities above, including the repeated interior roots at the extrema of \(T_n\). The auxiliary self-adjoint spectra depend only on \(n\).

## Canonical blocks and choices

The central element \(U^2\) has simple *labels* \(\mu^r=1\) with two-dimensional eigenspaces \(E_\mu\) spanned by the two antipodal lines. The spectral projectors are polynomials in \(U^2\). On one block choose \(s_\mu^2=\mu\) and put \(S_\mu=s_\mu^{-1}U\). Then \(S_\mu\) is unitary and an involution, hence self-adjoint. In the basis of antipodal eigenvectors \(S_\mu=\operatorname{diag}(1,-1)\) and \(P\) exchanges the basis vectors. \(1,P,S_\mu,PS_\mu\) are a basis of \(M_2(\mathbb C)\). Consequently the canonical block description is
\[
 \mathcal A_r=\bigoplus_{\mu^r=1}\operatorname{End}_{\mathbb C}(E_\mu).
\]
The dimension is \(4r\); the centre and the commutant in \(\operatorname{End}(\mathbb C^{2r})\) both equal \(\mathbb C[U^2]\). The irreducible modules are exactly the natural two-dimensional modules indexed by \(\mu\), each occurring once here.

A simultaneous choice is equivalent to choosing a unitary square root \(s\) of \(U^2\) *in the centre*. There are \(2^r\) such choices, realizable by polynomial interpolation. A spectral branch convention determines a choice, but the square equation alone does not orient the antipodal pair, and \(U\mapsto-U\) fixes \(U^2\). For odd \(r\) the odd-order group gives the choice \(s=(U^2)^{(r+1)/2}\) with \(s^r=1\). If \(r\) is even, the real central summand \(\mu=-1\) obstructs a real central square root. The arithmetic full mark orients \(P\), while this square-root problem concerns \(U^2\).

[Integral descent](frobenius-rational-integral-descent.md) · [Spin blocks](frobenius-spin-su2-so3.md)
