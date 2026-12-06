# Round 141 · Strict minor inclusion at the first partner coefficient

## The theorem

In the pinned positive rank-one level-one family at an odd inert \(p\nmid dq_1\), fix a place \(\tau\), with partner \(\tau'=(-p)\tau\ne\tau\). Take the explicit pair
\[
\alpha=0,\qquad \beta=p e_\tau+e_{\tau'} .
\]
For this pair \(A=B_1\ne0\), the two actual rows are independent, and
\[
1-\frac1{p-1}\ \le\
\inf v_p(\mathfrak d)-\inf v_p(J_1)\ \le\ 1.
\]
In particular \(\mathfrak d\subsetneq J_1\). This determines strictness on the displayed local family without a numerical vacuum or projection-minimum assumption. It applies to all six tested settings, including the noncollision controls. The original Round 139 pair is still unresolved. This is a result about the two normalized observations. It supplies neither a stronger absolute Count inequality nor a global cutoff statement.

## The valuation rings

Put \(K_\iota=\iota(\mathbb C)\), \(O=\mathcal O_{\mathbf C_p}\), and \(R=K_\iota\cap O\). For every nonzero \(x\in K_\iota\), either \(v_p(x)\ge0\) or \(v_p(x^{-1})\ge0\). Thus \(R\) is the valuation ring of the restricted valuation on \(K_\iota\). For nonzero \(c\in R\), \(x\in cR\) for \(x\in R\) exactly when \(x/c\in R\), or \(v_p(x)\ge v_p(c)\). The same quotient test in \(O\) gives \(cO\cap R=cR\). Use \(v_p(0)=+\infty\). The pinned ring `embValRing` identifies with \(R\) under \(\iota\). [Standard data and scalar ring](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/JetIntegrality.lean#L242-L257)

## Keep the actual Fourier weights

Write \(I=\mathrm{intVacuum}(V)\). Use the particular proof of `exists_intVacuum_eq_sum_of_isThetaFunction` within `exists_isVacuumExpansion`. Its tight frame has length \(b^2\), \(p\nmid b\), and its auxiliary finite-part vector \(F\) has \(\theta(F)=1\). The points and weights are
\[
x_i=\operatorname{finiteImage}(\mathrm{pt}_i),\qquad
a_i=M^{-1}I(\operatorname{finVec}x_i),\qquad
M=(b^2)^{|\Phi\times n|}.
\]
The witness `hpt` puts \(b\,\mathrm{pt}_i\) in the ideal lattice. By `mem_idealLattice` and linearity of the finite-image map, \(b x_i\in\mathrm{stdLattice}\). Since \(b\) is a unit at every place above \(p\), \(x_i\) is integral at each of these places, and \(f_i=H(x_i)I\) belongs to \(L_1=\mathrm{standardData}(V,1)\) by `finHeisenbergOp_intVacuum_mem_standardData`. Also \(\iota(M)\in R^\times\), since \(M\) is a power of \(b^2\). The same lattice calculation with `hperiod` and `hpt` puts \(b y_{ij}\) in the standard lattice for \(y_{ij}=\operatorname{finiteImage}(\mathrm{period}_j-\mathrm{pt}_i)\). [Fourier lattice witnesses](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/FourierInversion.lean#L443-L459) · [Weights and shifts](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/StandardDataProducts.lean#L319-L350) · [Admitted generator](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/JetIntegrality.lean#L249-L257)

The vacuum \(I\) is a scalar multiple of the vacuum vector in the finite part. This subspace is stable under \(H(x_i)\), and `projReal_eq_self_of_mem_finitePart` fixes \(f_i\) under the real projector. At the same \(J\) as the coefficient rows, `constantCoeff_jetSeries` followed by `theta_rho` gives
\[
 a(f_i)=\iota(\theta(f_i))=
 \iota(\mathrm{semichar}(x_i))\,\iota(I(\operatorname{finVec}x_i)).
\]
This is the pinned identity `GearHeisenberg.signedVacuum_constant`. The source defines `semichar` as a value of `selfDualAddChar`, of finite order by `isOfFinOrder_semichar`. The image of a root of unity has valuation zero because some positive power equals one, including when the order is divisible by \(p\). Thus
\[
 \iota(a_i)=\big(\iota(M)\iota(\mathrm{semichar}(x_i))\big)^{-1}a(f_i)\in A.
\]
[Finite part and real projection](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/VacuumProjections.lean#L780-L800) · [Constant jet](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/ThetaJets.lean#L130-L139) · [Theta evaluation](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/AdelicRepresentation.lean#L1100-L1107) · [Finite order of the signed phase](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/FiniteMultiplier.lean#L244-L251)

The explicit multiplier in `finHeisenbergOp_rho_finVec` is \(\psi(c_0\,\mathrm{half}\,x^*x+\mathrm{half}\,y^*x)\), with the contractions of the source. This specific character value has norm one under \(\iota\) by `norm_map_selfDualAddChar`. For \(r_{ij}\) chosen by `exists_finHeisenbergOp_rho_eq_smul` in the Fourier sum, only integrality is required. One may use the explicit character scalar, while an arbitrary existential witness is used only with the integrality promised by its statement. The same distinction applies to subsequent multipliers from signed shifts. [Explicit multiplier](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/VacuumProjections.lean#L106-L114) · [Character norm](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/TightFrames.lean#L601-L605) · [Existential integral scalar](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/StandardDataProducts.lean#L267-L273)

## Fix the normal form before translating

In `P.exists_hasNormalForm s hp_nonsplit` the quantifier order is \(\exists(\varpi,l)\), the radius and inert unit properties, then \(\forall(n,J_{\rm res},u,m)\) satisfying resolution and integrality, then \(\forall H\) in the prescribed multi-series ring. Fix \((\varpi,l)\) once. For any integral-above-\(p\) finite shift \(z\), apply the pinned local `h_translate` argument to the same auxiliary \(F\). Its finite-part property enables a rational representative with a prime-to-\(p\) clearing integer. With \(\delta=N=1\), the individual unscaled jet of \(\rho(\operatorname{finVec}z)F\) is the product from the resolution \(w/(bk)\), multiplicities \(k^2\), and a permitted integral multiplier. Choose \(k\) equal to the nonzero prime-to-\(p\) divisor supplied in `h_translate`, namely the clearing integer times \(b\). The tight-frame relation gives the resolution and the prime-to-\(p\) denominators give integrality above \(p\). Therefore the same \((\varpi,l)\) applies to every such auxiliary translate and every admissible resolution. This step uses the individual translate proof and has no requirement that \(F\) belong to \(L_1\). [Individual translate and resolution](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/StandardDataProducts.lean#L476-L510) · [Quantifier order](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L449-L457)

The fixed scale is \(J=P.\mathrm{jetScale}(s)=P.\mathrm{periodFactor}(s)(P.\mathrm{areaScale}/P.\mathrm{cmPeriod})\), with \(\mathrm{periodFactor}=\mathrm{vacuumRoot}/\mathrm{chowlaSelbergUnit}\). Thus **from the unscaled jet to \(J\)** the substitution sends \(\mathbf z\) to \(\xi\mathbf z\), with \(\xi=\iota(P.\mathrm{periodFactor}(s))\), by `jetSeries_mul_eq_rescale` and `map_rescale`. The source `norm_iota_periodFactor_eq_one` applies since \(p\nmid q_1\). Scaling commutes with the common radius substitution. The remainder coefficient of \(\mathbf z^\nu\) is multiplied by \(\xi^{|\nu|}\), preserving the integral coefficient ring and any extended ideal bound. Homogeneity of \(\Gamma_e^{p^j}\) gives, as in `HasNormalForm.rescale`,
\[
 l'_{ej}=\xi^{(p^e+1)p^j}l_{ej}.
\]
These same coefficients work for every translate and every input. In particular \(l'_{1,0}\) is a unit by the inert unit clause and \(\xi\in O^\times\). The substitution uses the already normalized vacuum. [Scale definitions](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/TightFrames.lean#L128-L137) · [Period unit](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/TightFrames.lean#L288-L302) · [Scale transfer](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/Divisibility.lean#L190-L211) · [Normal-form rescaling](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/NormalForm.lean#L194-L207)

## The attained minimum

Let \(A'=(\iota(a_i))_i\subseteq R\). The evaluations give \(A'\subseteq A\). If every weight were zero, the particular Fourier expansion would give \(I=0\), contradicting the nonzero vacuum vector and its nonzero normalizing scalar. The finite list therefore contains a nonzero weight \(c=\iota(a_{i_0})\) of least valuation, and the quotient criterion gives \(A'=cR\).

The chain begins with \(\iota(a_i)\in A'\subseteq A\), so \(\iota(a_i r_{ij})\in A'\). Applying an admitted \(H(x)\) replaces \(y_{ij}\) by the admissible shift \(x+y_{ij}\) and multiplies the weight by an integral scalar from `exists_finHeisenbergOp_rho_eq_smul`. For finite \(R\)-linear combinations the weights stay in \(A'\). Factoring out the common exponential, each coefficient of \(U_f\) is a finite sum of products of these weights and integral coefficients. Hence \([z^\nu]U_f\in A'O\subseteq AO\). At degree zero \(a(f)=U_f(0)\in A'O\cap R=A'\), proving \(A=A'\). For \(f_0=f_{i_0}\), \(a(f_0)\) differs from \(c\) by the displayed unit and attains \(u=v_p(c)=\inf v_p(A)\). The argument uses the particular Fourier weights throughout.

## Extract the first partner coefficient

At \(\varpi z\), write
\[
F_f(\varpi z)=U_f(z)\exp\!\left(
\frac{\varpi^{p+1}}p\sum_{e\ {\rm odd},\,j\ge0}
l'_{ej}\Gamma_e^{p^j}\right).
\]
The inert partner exponents are positive odd integers. Each summand in the source coupling sum is homogeneous of degree \((p^e+1)p^j\), so only \((e,j)=(1,0)\) contributes at degree \(p+1\). This degree calculation uses finite truncation of the formal exponential. The exponent has no term below degree \(p+1\), so powers of order at least two begin at degree \(2(p+1)\). Therefore the exponential has constant term one, no terms in degrees 1 through \(p\), and degree-\((p+1)\) part \(\varpi^{p+1}l'_{1,0}\Gamma_1/p\). The coefficient of \(z^\beta\) in \(\Gamma_1\) is exactly one, since \(p>1\) and \(\tau\ne\tau'\). Since \(U_f(0)=a_0(f)\) and \(\beta!=p!\), the literal fixed-scale factorial row satisfies
\[
b(f)=\kappa a(f)+e(f),
\qquad
\kappa=(p-1)!l'_{1,0}\in O^\times,\quad
e(f)=p!\,\varpi^{-(p+1)}[z^\beta]U_f .
\]
Put \(u=\inf v_p(A)\) and \(\epsilon=1-1/(p-1)>0\). The inert radius has \(v_p(\varpi)=1/(p^2-1)\). Since \(v_p(p!)=1\), the error bound is \(u+1-(p+1)/(p^2-1)=u+\epsilon\). This error estimate is relative to the actual projection ideal. It is unchanged in relative units by a common nonzero rescaling of the vacuum, and it does not presume that \(a(f)\) is a unit.

The unit \(\kappa\) gives \(v_p(\kappa a(f))\ge u\), while \(v_p(e(f))>u\), so \(v_p(b(f))\ge u\). Since \(b(f)\in R\), this means \(b(f)\in a(f_0)R=A\). At \(f_0\) the main term has valuation \(u\) and the error has strictly larger valuation. Thus \(v_p(b(f_0))=u\), and \(b(f_0)R=A\) by the quotient test. Since \(B_1\) contains \(b(f_0)\) and is an \(R\)-module, it follows that \(B_1=A\), with both minima attained by the same admitted signed generator.

Calculate in \(\mathbf C_p\) for all \(f,g\):
\[
 D(f,g)=a(f)b(g)-a(g)b(f)=a(f)e(g)-a(g)e(f),\qquad
 v_p(D(f,g))\ge 2u+\epsilon .
\]
The common leading term cancels in this ambient field even if \(\kappa\notin K_\iota\). The left side is in \(R\), and the bound persists under finite integral linear combinations. The product ideal \(J_1=A^2\) has a generator of valuation \(2u\). This proves strict inclusion using neither discreteness nor coefficient independence. Moreover,
\[
 v_p\!\left(\frac{b(f)}{b(f_0)}-\frac{a(f)}{a(f_0)}\right)
 =v_p(D(f_0,f))-2u\ge\epsilon
\]
because the denominator \(a(f_0)b(f_0)\) has valuation \(2u\). The normalized residue image is the diagonal line: the congruence puts it in that line and \(f_0\) gives \((1,1)\).

For the upper bound, let \(x\) be the residue of the rotation at \(\tau\). By norm-one and the embedding convention its residue at \((-p)\tau\) is \(x^{-p}\). The character for \(\beta\) therefore reduces to \((x^p x^{-p})^{-1}=1\). The exponents include \(1\), so \(m=0\). The attained [character-gap calculation](round141-character-gap.md) gives \(\mathfrak c_{0,\beta}=pR\), and the Round 140 minor identity yields \(pJ_1\subseteq\mathfrak d\). Thus some actual minor is nonzero. The original coefficient rows are independent over \(K_\iota\) despite their dependent normalized residues. This upper inclusion gives the valuation gap at most \(1\) and leaves the exact gap open.

This local restriction comes from the source theta exponential and Fourier weights and works in collision and noncollision settings. The original fixed Round 139 pair, the exact gap, numerical pinned theta coefficients, higher-partner coupling, multi-row determinant accumulation, and the bridge from this relative estimate to global Count remain open.
