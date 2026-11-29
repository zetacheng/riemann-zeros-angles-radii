# Round 82 — Arithmetic Spinors, Divisibility and Double-Cover Symmetry

**C for structural understanding. E for confinement from symmetry, positive mirror norms or a partition trace alone.** The square root of divisibility density is exactly an \(L^2\) norm. The same Haar modulus gives the exponent in unitary Fourier dilation and the center of its Mellin duality. There is a genuine restricted Spin cover of the even sign-change group on prime coordinates. Neither cover supplies an estimate on the real parts of actual zeta zeros. The new local arithmetic calculation identifies the half-density of the finite-dimensional \(Up\) comparison with its signed determinant index and describes how it changes across gauges. This changes the interpretation of the established index, with no improvement to its bound.

The working base was the latest main at **v29**, commit \(\texttt{aff5a42cb1edddb9c74c5c650b9770dc542d4a47}\), containing the required Round 81 baseline. The checked-in PDF has 50 pages. Claude's contribution record reports a warning-free build. The formal manuscript is preserved. All citations to the readable proof use **5b395ffb49b628e2f373f664a8160f4fbfb7e88c**. The three source files cited in §8 were compared byte for byte with the pin. [v29](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Rounds 77–81](round77-81-unified-arithmetic-framework.md) · [Research map](RESEARCH_MAP.md) · [Attribution](../CONTRIBUTIONS_LOG.md)

## 1. Divisibility and three covers

Unique factorization gives a group isomorphism \(\mathbb Q_{>0}^{\times}\to\bigoplus_p\mathbb Z\) by \(q\mapsto(v_p(q))\). Multiplication adds coordinates. The positive-integer monoid is the nonnegative cone, and \(a\mid b\) is exactly coordinatewise comparison. The corresponding integral ideal inclusion goes in reverse, \(b\mathbb Z\subseteq a\mathbb Z\). In \(\mathbb Z_p\) the coordinate is the depth of the principal ideal. Inverting a rational scale is always possible in the group and need not preserve the integral cone. The identities
\[
 \log q=\sum_p v_p(q)\log p,\qquad \log |q|_\infty+\sum_p\log |q|_p=0
\]
follow with \(|p|_p=p^{-1}\). An integer square has even coordinates, and halving those coordinates stays in the integral cone. A rational square can have even coordinates of either sign. [Round 66 product-formula ledger](v23-radial-momentum-impulse-ledger.md)

Write \(G=\mathbb Q_{>0}^{\times}\) and \(\widetilde G=\{q^{1/2}:q\in G\}\subset\mathbb R_{>0}^{\times}\). Squaring induces an isomorphism \(\widetilde G\to G\) and takes its subgroup \(G\) onto \(G^2\). Thus both \(G/G^2\) and \(\widetilde G/G\) are \(\bigoplus_p\mathbb Z/2\mathbb Z\). These are independent parity coordinates. The positive square root is unique. Enlarging the source to \(\{\pm1\}\widetilde G\) gives a two-to-one map with a global multiplicative section \(q\mapsto\sqrt q\), hence a split extension.

There is a different genuine double cover attached to a finite set \(P\) of primes. Put \(V=\mathbb R^P\) with its coordinate Euclidean form and use the Clifford convention \(e_p^2=-1\). The sign characters of \(V\) are naturally indexed by parity sets. The full parity group acts by diagonal signs in \(O(V)\), with determinant \(+1\) for even subsets. In \(\operatorname{Pin}(V)\), the preimage of this group consists of \(\pm e_A\), products of the unit coordinate vectors for \(A\subseteq P\). The twisted adjoint of each generator is reflection in the coordinate hyperplane, so \(\pm e_A\) give exactly the two lifts of the corresponding sign change. The even preimage in \(\operatorname{Spin}(V)\) is its restriction over the even sign subgroup. For \(|P|\ge2\), a sign change on two coordinates has order two but both lifts square to \(-1\). The extension over the even subgroup is therefore nonsplit. Relative to any ordered section the cocycle on parity vectors \(a,b\) is
\[
 (-1)^{\sum_{i>j}a_i b_j+\sum_i a_i b_i}.
\]
The terms count commuting generators past each other and the diagonal squares. The commutator is \((-1)^{|A||B|-|A\cap B|}\) and is independent of the order used for the section. This is a prime-labelled realization of standard Pin and Spin theory. The Euclidean sign representation supplies the new structure in this realization. The original multiplication acts by commuting parity toggles and has no lift with these nontrivial commutators. For instance two even subsets meeting in exactly one prime anticommute. No action of this restricted Spin group on the actual automorphic forms or zero set has been established.

## 2. Divisibility indicators and their spectral geometry

Let \(H=L^2(\widehat{\mathbb Z},\mu)\) with normalized additive Haar measure. Multiplication by \(n\) is a bijection onto \(n\widehat{\mathbb Z}\); injectivity follows in every \(\mathbb Z_p\). The quotient is \(\mathbb Z/n\mathbb Z\) by the Chinese remainder theorem. The equal masses of its cosets give \(\mu(n\widehat{\mathbb Z})=1/n\). For \(f_n=\mathbf 1_{n\widehat{\mathbb Z}}\) we get \(\|f_n\|_2^2=1/n\). Intersecting the two subgroups takes the maximum of each local depth, so
\[
 \langle f_m,f_n\rangle=1/\operatorname{lcm}(m,n),\qquad
 \langle\sqrt m f_m,\sqrt n f_n\rangle
 =\frac{\gcd(m,n)}{\sqrt{mn}}
 =\prod_p p^{-|v_p(m)-v_p(n)|/2}.
\]
The complex oscillatory phase of an Euler term is extra data. Its modulus at \(s=1/2+it\) is exactly \(\|f_{p^k}\|_2\) for the depth-\(k\) term \(p^{-ks}\).

For a finite index set, the factorization of the unnormalized GCD matrix through the incidence columns \(1_{d\mid m}\) with weights \(\phi(d)>0\) follows from \(\sum_{d\mid m}\phi(d)=m\). Columns indexed by the selected \(m\)'s alone form a triangular matrix with diagonal one when ordered increasingly. This proves strict positive definiteness and independence. On a divisor-closed set this factorization is square and gives the normalized Gram determinant \(\prod_d\phi(d)/d\). The corresponding \(f_n\) determinant is \(\prod_d\phi(d)/d^2\). This is the classical Smith determinant with its diagonal scalings. [H. J. S. Smith, 1875](https://doi.org/10.1112/plms/s1-7.1.208)

For a single prime, the factors are \(r^{|j-k|}\) with \(r=p^{-1/2}\). The Fourier coefficients of \((1-r^2)/|1-re^{it}|^2\) give this matrix, so integration against the modulus square of a finite Fourier polynomial bounds all its Rayleigh quotients between \((1-r)/(1+r)\) and \((1+r)/(1-r)\). Rectangles of prime exponents are tensor products of these matrices. There is no uniform upper operator bound over all finite sets of primes. On square-free products of \(P\), the maximum eigenvalue is exactly \(\prod_{p\in P}(1+p^{-1/2})\), by the eigenvector of all ones in each two-dimensional factor. The product diverges as \(P\) exhausts the primes, since \(\sum_p1/p=\infty\). This also rules out a uniformly bounded Gram-map realization of the entire system by the normalized indicators.

Here is a different, orthogonal realization. Let \(c_d\) be the sum of the additive characters of exact denominator \(d\) on \(\widehat{\mathbb Z}\). Distinct characters are orthogonal and \(\|c_d\|^2=\phi(d)\). Orthogonality on \(\mathbb Z/n\mathbb Z\), then Möbius inversion, give
\[
 nf_n=\sum_{d\mid n}c_d,\qquad c_n=\sum_{d\mid n}\mu(n/d)d f_d.
\]
The unit group acts transitively on primitive characters of fixed denominator, by reduction of \(\widehat{\mathbb Z}^{\times}\) onto \((\mathbb Z/d\mathbb Z)^{\times}\). Finite characters span a dense subspace, since locally constant cylinder functions are dense. Fourier coefficients of an invariant function are constant on each orbit. Hence \(g_d=c_d/\sqrt{\phi(d)}\) is an orthonormal basis of the unit-invariant subspace, which is the closed span of the \(f_n\). The basis is canonical without choosing a representative in each orbit. [Ramanujan, 1918](https://ramanujan.sirinudi.org/Volumes/published/ram21.pdf)

## 3. Isometries, a grading and the Euler trace

The pushforward of normalized Haar under \(x\mapsto nx\) is \(n\) times the restriction of ambient Haar to its image. This makes inverse images of null sets null and defines
\[
 (S_nf)(x)=\sqrt n\,\mathbf 1_{n\widehat{\mathbb Z}}(x)f(x/n),\qquad
 (S_n^*g)(y)=n^{-1/2}g(ny).
\]
The same change of variable in the pairing proves the adjoint formula. Thus \(S_n^*S_n=I\), \(S_nS_n^*=P_n\) for the support projection, \(S_mS_n=S_{mn}\), and \(P_mP_n=P_{\mathrm{lcm}(m,n)}\). The modulus \(\sqrt n\) is forced by isometry. On the indicator family \(S_m(\sqrt n f_n)=\sqrt{mn}f_{mn}\). Multiplication operators \(M_g\) obey \(S_nM_gS_n^*=M_{\alpha_n(g)}\) with \(\alpha_n(g)(x)=\mathbf 1_{n\widehat{\mathbb Z}}(x)g(x/n)\). This is a covariant realization of the endomorphism used in the Bost–Connes system. It overlaps the change-of-variables mechanism of wavelet dilations and normalized pullbacks, with a proper range projection on this compact space. No Hecke recovery estimate for Alpöge's lifts follows from this covariance. [Bost and Connes, 1995](https://doi.org/10.1007/BF01589495)

The profinite isometry preserves the unit-invariant subspace, with an explicit formula on its orthonormal basis:
\[
 S_p g_d=
 \begin{cases}
 p^{-1/2}g_d+\sqrt{1-1/p}\,g_{pd}, & p\nmid d,\\
 g_{pd}, & p\mid d .
 \end{cases}
\]
To verify it, expand \(\mathbf1_{p\widehat{\mathbb Z}}(x)e^{2\pi i a(x/p)/d}\) as \(p^{-1}\) times the sum of characters with labels \(b\bmod pd\) and \(b\equiv a\bmod d\). The expansion is zero off \(p\widehat{\mathbb Z}\) by summing a full set of \(p\)-th roots. When \(p\nmid d\), the lifts of primitive labels give exactly the characters of denominators \(d\) and \(pd\), each once. When \(p\mid d\), all the lifts are primitive of denominator \(pd\). The totient factors give the stated coefficients. Thus the canonical profinite model of the log spectrum does not turn these divisibility maps into the unilateral prime shifts used in the earlier uncertainty model. In particular \([H_0,S_p]g_d=(\log p)(S_pg_d-p^{-1/2}g_d)\) for \(p\nmid d\), and the earlier shift commutator holds on the \(p\mid d\) modes. The formulas apply on the finite Ramanujan span. [Earlier prime-shift and uncertainty model](../paper/Exploration_Archive.tex)

On \(H\oplus H\) the proposed \(D_p\) is bounded self-adjoint, odd for \(\operatorname{diag}(1,-1)\), and has square \(\operatorname{diag}(I,P_p)\). It has kernel \(0\oplus(1-P_p)H\), range \(H\oplus P_pH\), and spectrum \(\{-1,0,1\}\), by diagonalizing the interchange between \(H\) and \(S_pH\). Its defect is infinite-dimensional because the complement of \(p\widehat{\mathbb Z}\) contains cosets with arbitrarily fine finite quotients. It is non-Fredholm. Also \(\bigcap_{k\ge0}S_p^kH=0\), as the supports have measure \(p^{-k}\). The resulting orthogonal wandering-space decomposition follows by telescoping the nested projections. Extending the unilateral shift on \(H\ominus S_pH\) to bilateral indices adds negative levels. It gives a unitary dilation for a fixed \(p\), with no pairwise anticommutation from the original arithmetic isometries.

The exterior algebra on the labelled vectors of \(\mathbb C^P\) supplies a fermionic model. The occupation configuration \(A\subseteq P\) determines a line \(\bigwedge^{|A|}\mathbb C^A\). Choosing an order fixes a unit vector on this line. Exterior multiplication \(a_p^\dagger\) and its adjoint contraction \(a_p\) give the CAR. On an ordered monomial, insertion or deletion of \(p\) carries the sign of the number of occupied coordinates preceding it. Interchanging distinct insertions or contractions reverses that sign, and for the same coordinate exactly one of the two creation–annihilation orders fixes each monomial. This proves \(\{a_p,a_q^\dagger\}=\delta_{pq}I\), \(\{a_p,a_q\}=0=\{a_p^\dagger,a_q^\dagger\}\). The real anti-self-adjoint combinations \(a_p^\dagger-a_p\) satisfy \(c_pc_q+c_qc_p=-2\delta_{pq}I\), realizing the Clifford algebra of §1. The exterior algebra is canonical given the labelled Euclidean space. The extra sign is part of that algebra and absent from commuting square-free integer multiplication. Möbius is its parity on square-free configurations and is zero on every nonsquare-free integer.

On the orthonormal \(g_d\) basis of §2 the operator \(H_0g_d=(\log d)g_d\) is self-adjoint on its real diagonal domain, since the adjoint has the same weighted square-summability condition on coefficients. The same specification on distinct \(\sqrt d f_d\) would contradict orthogonality of eigenvectors of a self-adjoint operator. The \(g_d\) operator is unitarily equivalent to the usual diagonal operator on \(\ell^2(\mathbb N)\). For \(\Re s>1\) it gives the following trace-class formulas, familiar from the Euler product:
\[
 \operatorname{Tr}(e^{-sH_0})=\zeta(s),\quad
 \operatorname{Tr}_{\rm sf}(e^{-sH_0})=\frac{\zeta(s)}{\zeta(2s)},\quad
 \operatorname{Str}_{\rm sf}(e^{-sH_0})=\frac1{\zeta(s)}.
\]
The subscript restricts to square-free indices and the supertrace uses \((-1)^{\omega(d)}\) there. On all indices the sign \((-1)^{\sum_p v_p(d)}\) gives instead \(\zeta(2s)/\zeta(s)\). Locally the depth factors separate by \(1/(1-q)=(1+q)/(1-q^2)\), with \(q=p^{-s}\). This is the unique decomposition into prime parity and twice an integral depth. These absolutely converging traces only describe an energy spectrum \(\log d\). The example \(1+2\cdot 2^{-s}\), the trace of a positive diagonal Boltzmann operator on a three-state system at real \(s\), has complex zeros with real part \(1\). Positivity of a real-parameter partition trace supplies no confinement of its complex zeros.

## 4. Fourier, the metaplectic cover and the functional center

For additive Haar and \(a>0\) the unitary dilation is \(D_af(x)=a^{1/2}f(ax)\). The same formula with \(|a|_v^{1/2}\) holds over \(\mathbb Q_v\) for any \(a\ne0\) and normalized additive Haar. A direct change of variable gives \(\mathcal F D_a=D_{1/a}\mathcal F\) for the real Fourier convention \(e^{-2\pi ix\xi}\). In the domain of absolute convergence of \(Z(f,s)=\int_0^\infty f(x)x^s\,dx/x\), \(Z(D_af,s)=a^{1/2-s}Z(f,s)\). Inversion of the unitary dilation sends this Mellin exponent to its negative, corresponding to \(s\mapsto1-s\). For diagonal \(a\in\mathbb Q^\times\), \(\prod_v|a|_v^{1/2}=1\). These absolute-value normalizations use the same square root of the Haar modulus as §2, with the inverse convention depending on pushforward or pullback. [Tate, Fourier analysis in number fields and Hecke's zeta-functions](https://sites.math.rutgers.edu/~alexk/2023S572/Tate1950.pdf)

The unramified local zeta integral is a direct Euler interface. Normalize multiplicative Haar on \(\mathbb Q_p^\times\) by mass one on \(\mathbb Z_p^\times\). Each shell \(p^k\mathbb Z_p^\times\) has mass one for this measure, hence
\[
 Z_p(\mathbf1_{\mathbb Z_p},s)=\sum_{k\ge0}p^{-ks}=(1-p^{-s})^{-1}\qquad(\Re s>0).
\]
The same shell has additive mass \((1-p^{-1})p^{-k}\). At \(s=1/2+it\), the term has the square root of this mass after dividing the mass by \(1-p^{-1}\), with phase \(e^{-ikt\log p}\). Equivalently the mass of the full depth-\(k\) subgroup is \(p^{-k}\). This relates the actual Euler coefficients and local additive probabilities without giving meaning to an unregularized global product on the critical line. [Tate, local zeta integrals](https://sites.math.rutgers.edu/~alexk/2023S572/Tate1950.pdf)

With the above Fourier convention, \(\mathcal F^2\) is reflection and \(\mathcal F^4=I\). For ordinary symplectic rotations, choose the oscillator lift whose Hermite eigenvalues are \(e^{-i(k+1/2)\theta}\). In this convention the quarter turn is \(e^{-i\pi/4}\mathcal F\), using the Hermite eigenvalues \((-i)^k\) of \(\mathcal F\). The rotation lift can also be characterized by conjugating position and momentum with \(e^{-i\theta H_{\rm osc}}\) for the scaled harmonic oscillator with energies \(k+1/2\). The commutators with these two operators give the rotation ODE, up to orientation convention. The lifted \(2\pi\) turn acts by \(-I\), and \(4\pi\) acts by \(I\). This is the restriction of the real metaplectic representation to the rotation double cover. The phase of the lift, fixed by the continuous oscillator group, is essential. A bare fourth-power check on a Fourier matrix does not establish such a lift. [Weil, Sur certains groupes d'opérateurs unitaires](https://doi.org/10.1007/BF02391012) · [de Gosson and Luef, Metaplectic group and fractional Fourier transforms](https://www.sciencedirect.com/science/article/pii/S0022247X14002297)

There are also genuine arithmetic metaplectic cocycles. For the usual double cover of \(\mathrm{SL}_2\), the local torus cocycle on \(t(a)=\operatorname{diag}(a,a^{-1})\) has Hilbert symbol \((a,b)_v\) with a conventional section. Hilbert reciprocity makes its product over all places one on rational pairs. The global Weil index product likewise cancels local phases for a rational quadratic form and coherently normalized adelic Fourier data. These statements require the quadratic form and additive character. At an odd prime, \((u,p)_p\) is the Legendre symbol of a unit \(u\), so valuation parity alone misses some metaplectic signs. These phase products differ from the positive real Haar-modulus product, even when both appear in adelic operators. The pinned normalization of §8 has no verified Weil-index factor. [Weil, local and adelic operators](https://doi.org/10.1007/BF02391012) · [Kubota, Topological covering of SL(2) over a local field](https://doi.org/10.2969/jmsj/01910114)

For \(t>0\), the Fourier transform of \(e^{-\pi t x^2}\) is \(t^{-1/2}e^{-\pi \xi^2/t}\), by scaling the self-dual Gaussian. Poisson summation gives \(\theta(t)=t^{-1/2}\theta(1/t)\) with \(\theta(t)=\sum_{n\in\mathbb Z}e^{-\pi t n^2}\). The factor comes from one-dimensional Gaussian scaling (equivalently the unitary normalization at dilational scale \(\sqrt t\), tracked on both sides of Fourier). For \(\Re s>1\), absolutely integrating \((\theta(t)-1)/2\) gives \(\Lambda(s)=\pi^{-s/2}\Gamma(s/2)\zeta(s)\). Splitting at one, substituting \(t\mapsto1/t\) below one and integrating the two constant terms yields
\[
 \Lambda(s)=\frac1{s-1}-\frac1s+
 \frac12\int_1^\infty(\theta(t)-1)(t^{s/2}+t^{(1-s)/2})\,\frac{dt}{t}.
\]
The integral is entire by exponential decay, uniformly on compact \(s\)-sets. The completed entire \(\xi(s)=s(s-1)\Lambda(s)/2\) therefore obeys \(\xi(s)=\xi(1-s)\). Haar scaling, Fourier duality and the Gaussian give a precise explanation of the center. The proof needs no spin phase. [Tate, global Fourier argument](https://sites.math.rutgers.edu/~alexk/2023S572/Tate1950.pdf)

For an even unimodular rank-eight lattice \(E_8\) the same Poisson calculation in eight real coordinates gives \(t^{-4}\), since the dual lattice equals the original and its covolume is one. Its even norm gives modular translation invariance, and its theta series of modular weight four is \(E_4\) by the dimension and normalized constant term. Under the convention \(\sum_x e^{\pi i\tau\|x\|^2}\) the positive Fourier coefficients are \(240\sigma_3(n)\). The Mellin transform of its nonconstant part is consequently \(240(2\pi)^{-s}\Gamma(s)\zeta(s)\zeta(s-3)\) for \(\Re s>4\), by interchanging the absolutely summed divisor expansion and the integral. Extra factors remain. Triality concerns the vector and half-spin representations of \(\operatorname{Spin}(8)\) of type \(D_4\). The dimension of the \(E_8\) lattice does not establish a triality action on the actual lifts or isolate this Mellin factor. [Earlier E8 height study](v22-e8-arithmetic-height-engine.md) · [E8 spectral transfer](v22-e8-spectral-norm-transfer.md)

## 5. The centered quotient and a symmetry obstruction

Put \(X(z)=\xi(1/2+z)\). Its power series is even, so \(F(u)=\sum_{k\ge0}a_{2k}u^k\) gives \(X(z)=F(z^2)\). The series converges absolutely by evaluating the absolute series for \(X\) at \(|z|=\sqrt{|u|}\). Surjectivity gives uniqueness. At real \(0<s<1\) the eta series is positive by grouping odd and even terms, so \(\zeta(1/2)=\eta(1/2)/(1-\sqrt2)\ne0\). Consequently RH is equivalent to \(F^{-1}(0)\subset(-\infty,0)\). The squaring map is a canonical double cover away from zero and branches at zero. A lift of \(u=re^{i\theta}\) is \(\sqrt r e^{i\theta/2}\), changing sign after one winding and returning after two. This describes the deck involution of the centered spectral parameter. It supplies no canonical extra phase on the even scalar \(X\).

The polynomial \(X_*(z)=z^4+4=(z^2-2i)(z^2+2i)\) is real and even, satisfies \(X_*(iz)=X_*(z)\), and has the off-axis quartet \(\pm(1+i),\pm(1-i)\). Its quotient has roots \(\pm2i\). Its reciprocal radii \(B^{\Re z}\leftrightarrow B^{-\Re z}\) and the positive mirror norms below coexist on all four roots. Thus even the combined order-four, conjugation and reciprocal-radius symmetries with positive local norms fail to imply confinement.

## 6. The local mirror norm and its radial scale

For the model proposed by ChatGPT,
\[
 \Psi_p(z)=p^{-1/2}(e^{z\log p},e^{-z\log p})^\top,\qquad
 \|\Psi_p(z)\|^2=\frac2p\cosh(2d\log p),\quad d=\Re z.
\]
The squared norm is independent of the imaginary part, and its minimum \(2/p\) is attained exactly at \(d=0\), when its moduli agree. Exchange by \(\sigma_x\) gives \(\Psi_p(-z)=\sigma_x\Psi_p(z)\). The choice \(i\sigma_x\) has square \(-I\) and fourth power \(I\), and sends the vector to \(i\Psi_p(-z)\). The extra phase is external to the functional equation. None of the genuine covers in §§1, 4 requires zeros to minimize this norm.

For \(Y\ge2\) set \(E_Y(d)=4\sum_{p\le Y}p^{-1}\sinh^2(d\log p)\). This is even, with unique minimum zero at \(d=0\). Its second derivative is \(8\sum_{p\le Y}p^{-1}(\log p)^2\cosh(2d\log p)>0\), proving strict convexity. When \(|d|\log Y\le1\),
\[
 E_Y(d)=4d^2\sum_{p\le Y}\frac{(\log p)^2}{p}
       +O\left(d^4\sum_{p\le Y}\frac{(\log p)^4}{p}\right).
\]
The uniform remainder follows from the expansion of \(\sinh^2\) on \([-1,1]\). For fixed \(k>0\), partial summation against \(\vartheta(t)=t+o(t)\) gives \(\sum_{p\le Y}(\log p)^k/p\sim(\log Y)^k/k\). To see the error, integrate the weight \((\log t)^{k-1}/t\) against \(d\vartheta\), and split its boundary and integrated derivative terms at a threshold where \(|\vartheta(t)-t|\le\epsilon t\). The bounded initial portion is negligible. In particular \(E_Y''(0)\sim4(\log Y)^2\).

For every fixed \(d\ne0\),
\[
 E_Y(d)\sim\frac{Y^{2|d|}}{2|d|\log Y}.
\]
The summand equals \(p^{-1+2|d|}-2/p+p^{-1-2|d|}\). The last sum is bounded and the middle is \(O(\log\log Y)\). Integrate the first against \(d\pi\), using \(\pi(t)=\operatorname{Li}(t)+o(t/\log t)\) and partial summation. Specifically, the error beyond a fixed threshold is bounded by \(\epsilon\) times the boundary \(Y^{2|d|}/\log Y\) and the integral of \(t^{2|d|-1}/\log t\) times \(|2|d|-1|\). The leading integral is asymptotic to \(Y^{2|d|}/(2|d|\log Y)\) by the substitution \(t=e^v\) and integration by parts. These estimates are uniform for \(|d|\) in compact positive intervals.

On the inverse-logarithmic scale, consider the finite measure with atoms at \(\log p/\log Y\) of weights \((\log p)/(p\log Y)\). Its masses on \([0,u]\) tend to \(u\) by the \(k=1\) estimate, so it converges weakly to uniform measure. Hence
\[
 E_Y(\eta/\log Y)\ \longrightarrow\
 4\int_0^1 \frac{\sinh^2(\eta u)}u\,du.
\]
The test extends continuously at zero. Its family is uniformly continuous on bounded \(\eta\)-intervals, yielding locally uniform convergence by a finite net and the bounded masses. This identifies a scaling profile for exactly the functional previously called \(V_Y\). The mirror norm, the curvature asymptotic and divergence for fixed nonzero displacement already appeared in the Part IX archive. Here the fixed-displacement leading equivalent, the uniform crossover profile and the conditional finite envelope sharpen those calculations. The earlier uncertainty relations are statements about the auxiliary integer shifts and do not provide the missing estimate at a zero. [Earlier stiffness calculation](../paper/Exploration_Archive.tex) [Earlier operator and radial models](v22-e8-spectral-norm-transfer.md) · [Arithmetic ledger](v23-radial-momentum-impulse-ledger.md)

**Conditional envelope theorem.** The inequality \(|\sinh t|\ge|t|\) follows by integrating \(\cosh t\ge1\) and using oddness. For any independently supplied \(E_Y(d)\le B_Y\) this gives
\[
 |d|\le\sqrt{\frac{B_Y}{4\sum_{p\le Y}(\log p)^2/p}}.
\]
A bounded allowance implies \(O(1/\log Y)\) for moving parameters. For a fixed \(d\), any subpower allowance \(B_Y=Y^{o(1)}\) along an unbounded sequence forces \(d=0\), by the fixed-parameter asymptotic. More explicitly, \(\log(1+E_Y(d))/\log Y\to2|d|\) for all real \(d\). A subpower bound at every actual zero would therefore be equivalent to RH and needs an independent arithmetic input. Each finite sum is finite for every real \(d\), including the displacement of the quartet.

## 7. Three routes to an arithmetic bound

| Route | Established | Missing step and obstruction |
|---|---|---|
| Half-density | Exact divisibility norm, local Euler coefficient, Fourier dilation and the actual finite-lattice volume comparison below | Need a zero-dependent test linking \(E_Y\) to the arithmetic size of an admissible vector or determinant. These indicator identities hold for arbitrary spectral parameters. |
| Metaplectic | Fourier inverts unitary dilation. Oscillator rotations and the Weil cocycle give genuine covers in their own spaces. | Need an intertwining map and a bound at actual zeros. The quartic shows that reflection and the centered cover alone allow off-axis zeros. |
| Graded operators | Arithmetic parity supports exterior occupation, CAR and the specified traces. | A partition trace zero need not be an eigenvalue and positivity at real parameters gives no complex confinement, as the three-state trace shows. |

The established arithmetic-output route uses weighted prime remainders and good-twist Mellin pole detection. The fixed square-root limsup in Round 73 tests optimality of a particular output, independently of the cover. These routes have no new estimate on that output. [Round 73](round73-arithmetic-resolution-optimality.md) · [Round 81](round81-coupled-arithmetic-hard-wall.md)

## 8. The precise Alpöge comparison

In New.Data the pinned declarations primeSum and jetSize give, respectively, the sum of \(\lambda_K(\nu)(y/\nu-\kappa(-\nu\sigma))_+\) from \(1\) to \(a\), and \(\log(j!)+j\log(M_0/\Omega)\) with \(M_0=D.M\). The directionAmount sums jet size less prime sum at the actual \(\kappa_\sigma\). The declaration gainExponent defines \(g_\ell=\lfloor\mathrm{gain}_\ell-\mathrm{allowedLoss}_\ell\rfloor\), and invGainFactor is \(c_B=\prod_{\ell\in\mathrm{smallNonsplitPrimes}\cup\{N\}}\ell^{-g_\ell}\). The normalizedPoincare map multiplies projectedPoincare by \(c_B\). The latter contains \(c_{\rm ss}^{-1}\), the translate and the scaled good projector. [Pinned prime sum and jets](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/AdmissibleData.lean#L269) · [Pinned scalar and map](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L59)

For any nonzero image, sesquilinearity gives
\[
 \log\|c_Bv\|^2-\log\|v\|^2=2\log c_B=-2\sum_\ell g_\ell\log\ell.
\]
On an independent \(r\)-family the Gram determinant picks up \(|c_B|^{2r}\), the squared norm on the determinant line. A loss making \(g_\ell<0\) contributes with the opposite sign. The proof of span_short_integralRamified_eq_top uses log_invGainFactor_le to offset its earlier \(2\sum\mathrm{gain}_\ell\log\ell\) and absorbs the remaining allowances. Trivial twist gives the tested norm, while mem_integralVectors_targetLattice tests every \(m\)-fold twist whose modulus norm is coprime to the tested prime. The separate indexLe_normalizedPoincare supplies a uniform finite-place family bound. The factor two here comes from squaring a Hermitian norm. [Pinned shortness and family index](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L209) · [Pinned targetLattice](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/IntegralTargetForms.lean#L70) · [Round 78](round78-theorem-a-arithmetic-shortness.md)

**Half-density of the actual finite \(Up\) comparison.** For full lattices \(L'\subseteq L\) over \(\mathcal O_K\), \(K/\mathbb Q_N\) finite, put \(q_K=|\mathcal O_K/\varpi|\). Coset decomposition gives
\[
 \|\mathbf1_{L'}\|_2/\|\mathbf1_L\|_2
 =[L:L']^{-1/2}=q_K^{-\operatorname{length}_{\mathcal O_K}(L/L')/2}.
\]
For an invertible comparison \(A\) between full lattices with basis matrices \(B_L,B_{L'}\), the ratio of indicator norms for \(AL\) and \(L'\) is \(|\det(B_{L'}^{-1}AB_L)|_K^{1/2}\), where \(|\varpi|_K=q_K^{-1}\) is the additive Haar modulus. Change of variables proves the formula. Fixed-lattice basis changes multiply the determinant by a unit, and successive determinant comparisons multiply with a common intermediate lattice. Changing the intermediate lattice in just one comparison requires the corresponding volume ratio.

In the actual Round 76 finite model take \(L'=Up^hU\) inside \(L=L^L\). The inclusion \(N^B L^L\subseteq Up^h U\subseteq L^L\) has \(B=hfk\) and local rank \(r\). The length is between zero and \(e_KBr\), so the norm ratio belongs to \([N^{-f_Ke_KBr/2},1]\), where \(e_K\) and \(f_K\) are ramification index and residue degree. Extending these particular lattices to a finite \(K'/K\) multiplies elementary divisors by the relative ramification index and changes residue size by the relative residue degree. Consequently the log norm ratio divided by \([K:\mathbb Q_N]\) is stable under this scalar extension and equals \(-\nu_N(\det(B_{L^L}^{-1}Up^h B_U))\log N/2\). This is an exact half-density interpretation of the actual finite source comparison. The finite all-twist target model of Round 75 has the same formula for any valid full-lattice comparison on the same selected span, with its own quotient length. Extending a presentation of a lattice need not give a base-change theorem for newly imposed infinite twist tests. The source inclusion gives no value for the all-twist target length. [Round 76 gauges and inclusion](round76-proportional-rank-minor-witness.md) · [Round 75 all-twist model](round75-all-twist-determinantal-ideals.md)

For a scalar on a rational \(r\)-dimensional model, the placewise half-density is \(|c_B|_v^{r/2}\); its global product equals one by the rational product formula. The archimedean Gram-determinant factor \(|c_B|_\infty^{2r}\) is the fourth power of this archimedean half-density. This compares scalar factors algebraically in a fixed model. The pinned family IndexLe uses nonnegative envelopes over embeddings instead of a single signed determinant, and the two quantities need not agree. Neither this calculation nor the Weil index product removes any loss. [Round 80 fixed-model signed comparison](round80-theorem-c-global-balance.md)

## 9. Four appearances of one-half

| Pair | Relation | Reason |
|---|---|---|
| Haar half-density and theta/Mellin center | Common mathematical origin with an exact intertwining identity | Additive unitary dilation supplies \(1/2-s\); Fourier inverts the dilation. Gaussian Poisson supplies the theta identity. |
| Haar half-density and Alpöge's precision | No established connection between exponents | A local index has an exact volume interpretation. The accuracy theorem requires the full comparison and detector. |
| Haar half-density and Spin half-angle | Structural analogy | A Haar modulus has a unique positive square root, while Spin has sign monodromy. |
| Theta/Mellin center and Alpöge's precision | One-way analytic transfer with further inputs | Pole preservation and eventual arithmetic bounds exclude zeros on the right. The functional equation reflects the result to the left. |
| Theta/Mellin center and Spin half-angle | Structural analogy | Fourier admits a metaplectic rotation phase. Ordinary Gaussian Poisson already gives the scalar functional equation. |
| Alpöge's precision and Spin half-angle | No established connection | The matched arithmetic and analytic estimates use no half-spin action. |

## 10. Experiments, verification and assessment

Run the Python script from the repository root. A checks exact probability and Gram determinants for \(M=12,36,60\), actual finite quotients of profinite divisibility, and checks the finite character lifts in the Ramanujan formula. B checks every CAR relation on a 16-state exterior model. C uses Gaussian rational matrices for normalized size-four Fourier and checks the separate phase via its exact square. D uses rational \(p^d\) for \(p=2,3,5,7\) and checks norm excess and equality. E checks the four roots exactly in Gaussian integers. B–D are finite models, E is a mathematical counterexample, and none is a full instance of the pinned construction. [Exact experiment](../scripts/round82_arithmetic_spinors.py)

Lean verifies valuation parity for a product of nonzero naturals, the GCD–LCM cross-product, the reciprocal exponential identity and its equality case, a weighted finite hyperbolic lower bound, its conditional radial envelope and an off-axis nonreal zero of \(z^4+4\). The Haar/Fourier and metaplectic calculations, asymptotics and actual arithmetic interpretation are written mathematics. [Lean development](../lean/RiemannLocalCost.lean)

The overall classification is **C**, with **E** for confinement from symmetry, mirror positivity or the positivity of a partition trace. New deductions in this project are the fixed-lattice half-density calculation for \(Up\) with its place and basis bookkeeping, the formula for profinite divisibility on the Ramanujan basis, the scaling profile and quantitative envelope for the radial excess model, and the explicit combined-symmetry obstruction. The Pin, Spin and Weil covers, Smith determinant, Ramanujan sums, Bost–Connes covariance and Tate/Gaussian functional equation are existing mathematics. Zeta proposed the research direction and zero-circle interpretation. ChatGPT proposed the mirror model. Codex performed the audit, calculations, experiments and Lean work. Claude integrated the prior programme into v29; independent review of Round 82 is pending. Alpöge and the readable-proof contributors supplied the pinned construction, and Rubinstein's comparison gives historical budget context. [Contributions](../CONTRIBUTIONS_LOG.md)

**Core gap for a possible Round 83.** Can an explicit test from the weighted prime-sum detector, evaluated at a preserved Mellin pole, bound the paired-prime excess by a quantity of independently controlled size on the same finite arithmetic object? No such zero-dependent comparison was proved. Research stops here for author and Claude review.

## Candidate section — Divisibility, Arithmetic Half-Densities and Double-Cover Symmetry

Begin with subgroup measure, Gram kernel and the isometry of §§2–3. State the Mellin dilation and Euler shell lemmas of §4 and derive the scalar functional equation by Poisson summation. Present the prime-parity Spin restriction (§1) and the centered spectral cover (§5), with the quartet as the combined-symmetry counterexample. Give the fixed-lattice comparison for \(Up^hU\) (§8), displaying both the local length and the Gram exponent. Finish with the conditional envelope (§6), whose missing input is an independent comparison at actual zeros. [Claude review material](round82-arithmetic-spinors-claude-review.md)
