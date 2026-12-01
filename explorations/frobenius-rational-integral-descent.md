# Rational and integral descent

Use the site order \(e_{2j},e_{2j+1}\), identifying the even and odd strings with two copies of \(R=\mathbb Z[x]/(x^r-1)\). Multiplication by \(x\) shifts \(j\) forward. On \(R^2\),
\[
 U=\begin{pmatrix}0&x\\1&0\end{pmatrix},\qquad
 P=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad U^2=xI.
\]
The integral generated order is the free \(R\)-span of \(1,P,U,PU\). The relations reduce all words to this span; comparing entries in the torsion-free ring establishes independence. In entries it is exactly
\[
 \mathscr A=\left\{\begin{pmatrix}a&xb\\c&d\end{pmatrix}:a\equiv d\bmod 2R,\ b\equiv c\bmod2R\right\}.
\]
Indeed sums and differences of the diagonal coefficients are \(a,d\), and those of the off-diagonal coefficients are \(b,c\). The element \(x\) is a unit. The two congruences give the additive quotient \((R/2R)^2\) and index \(2^{2r}\). Its largest two-sided ideal that is also an ideal of \(M_2(R)\) is \(2M_2(R)\): matrix units force each individual entry of an element in such an ideal to satisfy the same congruences in isolation. The centre of the order is \(RI\), as seen by commuting in the rational matrix algebra and intersecting with the order. The separate projectors require dividing by 2 in this order, even though they are integral endomorphisms of the ambient even/odd lattice.

After inverting 2 projectors give both diagonal units; \(U\) and the unit \(x\) give the off-diagonal ones. Over \(\mathbb Q\) the result is
\[
 \mathcal A_{r,\mathbb Q}=M_2(\mathbb Q[x]/(x^r-1))
       \simeq\prod_{d\mid r}M_2(\mathbb Q(\zeta_d)).
\]
Each simple component is split over its centre. The commutant on the original rational space is the scalar module \( \mathbb Q[x]/(x^r-1)\) acting on both strings. The cyclotomic product over \(\mathbb Q\) does not give an integral factorization. At an odd prime \(\ell\) one still gets the full matrix algebra over \(\mathbb Z_\ell[x]/(x^r-1)\); its reduction can have nilpotents if \(\ell\mid r\).

There are two different objects at 2. The **image on the reduced lattice** is \(\mathbb F_2[U]\cong \mathbb F_2[y]/(y^{2r}-1)\), since the image of \(P\) is 1 and the point basis is cyclic for \(U\). The **abstract reduction of the order** retains two independent generators and is \(\mathbb F_2[y,z]/(y^{2r}-1,z^2-1)\) with \(y=U,z=P\). Its displayed monomials are a basis by integral freeness; anticommutation becomes commutation. The nonzero square-zero element \(z-1\) generates the kernel of its action on the reduced lattice. Even the lattice image can have nilpotents, since \(y^{2r}-1=(y^r-1)^2\) in this characteristic. This failure of faithful reduction is at 2, distinct from the division prime of the inert CM quaternion algebra.

[Quaternion comparison](supersingular-quaternion-comparison.md) · [Exact index tests](../scripts/round118_frobenius_quaternion.py)
