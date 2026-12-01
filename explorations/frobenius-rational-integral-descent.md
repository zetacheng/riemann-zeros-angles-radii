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

## A split factor forced by the actual tower

The exceptional branch supplies \(m=2^b,\ s=22b,\ 2^{s+1}\mid q_1\), \(p\not\equiv\pm1\bmod m\) and even \(n=\operatorname{ord}_{q_1}(-p)\). In particular \(b\ge3\), since every odd unit modulo 4 is \(\pm1\). In this setting the order bound can be strengthened for the comparison. Since \((-p)^n\equiv1\bmod 2^{s+1}\),
\[
 s+1\le v_2((-p)^n-1)
   =v_2(p-1)+v_2(p+1)+v_2(n)-1
   \le b+v_2(n)-1 .
\]
The equality follows by writing \(n=2^a n'\) with \(n'\) odd. The odd-power factor has odd geometric quotient, the first squaring contributes both \(v_2(p-1),v_2(p+1)\), and each later squaring contributes one from \(p^{2^j}+1\). One of \(p-1,p+1\) has valuation exactly one, and neither has valuation \(\ge b\). Thus \(v_2(n)\ge21b+2\), so \(m\mid r=n/2\). The rational orbit algebra always has the cyclotomic factor \(M_2(F_m)\), \(F_m=\mathbb Q(\zeta_m)\), in this branch.

This factor is a concrete splitting site for \(B_{p,\infty}\). It is totally imaginary. Since \(p\) is odd it is unramified at \(p\), where the local degree is \(\operatorname{ord}_m(p)\). This is even because the unit group modulo the power of two \(m\) is a 2-group and \(p\not\equiv1\bmod m\). Multiplication of the invariants at \(p,\infty\) by the respective local degrees kills them. Thus \(B_{p,\infty}\otimes F_m\simeq M_2(F_m)\). The central factor is specified by the arithmetic lift count; an isomorphism with its matrix algebra still requires a choice. There is a \(\mathbb Q\)-embedding into this *single* factor. The factor over \(\mathbb Q\) still rules out a unital embedding into the full rational product. No identification of the cycle lattice, formal-group coordinate, or marked edge diagram follows from this splitting.

[Pinned two-power divisor](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/FieldsAndPlaces.lean#L370) · [Pinned tower and exceptional input](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/MarkedPrimes.lean#L154) · [Local invariant criterion](supersingular-quaternion-comparison.md)
