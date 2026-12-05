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

## Keep the actual Fourier weights

Let \(O=\mathcal O_{\mathbf C_p}\) and \(I=\mathrm{intVacuum}(V)\). The pinned proof constructs its level-one expansion using a tight frame of length \(b^2\) with \(p\nmid b\) and a finite-part vector \(F\) with \(\theta(F)=1\). Use the particular expansion in the proof of `exists_intVacuum_eq_sum_of_isThetaFunction`, rather than an arbitrary witness of `IsVacuumExpansion`. The intermediate weights are
\[
 a_i=M^{-1}I(\operatorname{finVec}(\operatorname{finiteImage}(\mathrm{pt}_i))),
 \qquad M=(b^2)^{|\Phi|}.
\]
Here \(b\,\mathrm{pt}_i\) lies in the ideal lattice. Thus \(\operatorname{finiteImage}(\mathrm{pt}_i)\) is integral above \(p\). The vacuum and its signed translates belong to the finite part, so the real projector fixes them. The pinned constant jet formula and `theta_rho` then identify the finite value in \(a_i\) with the constant coefficient of an **admitted signed translate**, up to its signed phase. Both that phase and \(M\) are \(p\)-units in the image field. Consequently \(\iota(a_i)\in A\). Passing to the full expansion indexed by \((i,j)\) only multiplies \(a_i\) by the signed phase \(r_{ij}\) of the pinned proof. Every expansion weight therefore lies in \(A\), and every shift \(y_{ij}=\operatorname{finiteImage}(\mathrm{period}_j-\mathrm{pt}_i)\) is integral above \(p\). If \(A=0\), the expansion would give \(I=0\), contradicting the nonzero vacuum scale and vacuum vector. [Pinned coefficients, shifts and phases](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/StandardDataProducts.lean#L307-L371) · [Fourier lattice condition](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/FourierInversion.lean#L443-L459) · [Constant jet](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/ThetaJets.lean#L130-L139) · [Real projection on the finite part](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/VacuumProjections.lean#L792-L800)

Fix the common \(\varpi,l\) from `P.exists_hasNormalForm`, before choosing any input or resolution. For any admitted finite shift \(z\), the ordinary translate \(\rho(\operatorname{finVec}z)F\) of the auxiliary \(F\) has the common exponent at the unscaled CM jet scale. This step does **not** require \(F\in L_1\). Use the pinned `exists_rho_finiteImage_eq_and_coprime_mul_mem` on \(F\) and \(z\) at level one. The local `h_translate` step in `exists_jetSeries_map_eq_thetaProd_pow_mul` expresses precisely this individual translate as the unshifted theta product with frame \(w/(bk)\) and multiplicities \(k^2\), times an element of the permitted multi-series ring. Choose \(k=mb\) as there. The frame is a resolution and integral above \(p\) by the same frame and finite-image lemmas used in the source. Apply the universal conclusion of `P.exists_hasNormalForm` to that product and multiplier. Finally rescale by the fixed \(\iota(\mathrm{periodFactor})\) to \(J\), replacing every \(l_{ej}\) by \(l'_{ej}=\iota(\mathrm{periodFactor})^{(p^e+1)p^j}l_{ej}\), uniformly for all translates. The pinned period factor and \(l_{1,0}\) are units, so \(l'_{1,0}\) is a unit. [Individual translate step](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/StandardDataProducts.lean#L476-L507) · [Uniform normal form and unit](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L441-L486) · [Scale transfer](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/Divisibility.lean#L190-L211)

An actual signed translate \(H(x)I\) is a finite sum of these auxiliary ordinary translates with weights still in \(A\): use \(x+y_{ij}\) and the integral signed multiplier from `exists_finHeisenbergOp_rho_eq_smul`. The same is true for finite \(R\)-linear combinations. The common exponential factors out, and the remaining series \(U_f\) has every coefficient in \(AO\), not merely in \(O\). This refinement uses the displayed Fourier weights; it would not follow just from an existential integral normal form for \(f\).

## Extract the first partner coefficient

At \(\varpi z\), write
\[
F_f(\varpi z)=U_f(z)\exp\!\left(
\frac{\varpi^{p+1}}p\sum_{e\ {\rm odd},\,j\ge0}
l'_{ej}\Gamma_e^{p^j}\right).
\]
The exponential has constant term one and no terms in degrees 1 through \(p\). Its degree-\((p+1)\) part is \(\varpi^{p+1}l'_{1,0}\Gamma_1/p\): all higher exponents and all nonlinear exponential powers have higher degree. The coefficient of \(z^\beta\) in \(\Gamma_1\) is exactly one, since \(p>1\) and \(\tau\ne\tau'\). Since \(U_f(0)=a_0(f)\) and \(\beta!=p!\), the literal fixed-scale factorial row satisfies
\[
b(f)=\kappa a(f)+e(f),
\qquad
\kappa=(p!/p)l'_{1,0}\in O^\times,\quad
e(f)=p!\,\varpi^{-(p+1)}[z^\beta]U_f .
\]
Put \(u=\inf v_p(A)\) and \(\epsilon=1-1/(p-1)>0\). The exact radius gives \(v_p(e(f))\ge u+\epsilon\) since \(v_p(p!)=1\). This error estimate is relative to the actual projection ideal. It is unchanged in relative units by a common nonzero rescaling of the vacuum, and it does not presume that \(a(f)\) is a unit.

Both \(a,b\) take values in \(R\). Every \(b(f)\) lies in \(A\), since the error is strictly above its lower cut and the main term has the valuation of \(a(f)\). Both terms have valuation \(>u\) if the cut is open. Conversely, for a nonzero \(y\in A\) with \(v_p(y)<u+\epsilon\), choose \(a(f)=y\) to get \(v_p(b(f))=v_p(y)\). For \(v_p(y)\ge u+\epsilon\), choose \(a(f)\) at any attained value below \(u+\epsilon\), which exists by the infimum. Divisibility in \(R\) then puts \(y\) in \(B_1\). Thus \(B_1=A\), including its endpoint.

For all \(f,g\) the common \(\kappa\) cancels:
\[
D(f,g)=a(f)e(g)-a(g)e(f).
\]
Even if \(\kappa\notin K\), the identity holds in \(\mathbf C_p\) and the resulting minor belongs to \(R\). Its valuation is at least \(2u+\epsilon\), whereas \(\inf v_p(J_1)=2u\). If \(A\) does not attain \(u\), every nonzero Fourier weight has valuation strictly above \(u\), so every nonzero minor is strictly above \(2u+\epsilon\) by the finite-sum argument. The character calculation gives \(\mathfrak c_{0,\beta}=pR\), so \(pJ_1\subseteq\mathfrak d\). This also proves the two rows are genuinely nonzero and independent on the actual signed-generator module. At attained minima one may divide by two chosen nonzero minima: the displayed relation becomes a nonzero scalar line in the residue field, since the normalized error has positive valuation. Over an open cut the positive infimum gap already proves strictness.

The normalized joint-image criterion of Round 139 thus exhibits an actual coupled restriction for these particular two height-one observations. The same mechanism works without a reduced collision, so it is sourced in the first partner term of the common theta exponential and the Fourier weights, independently of periodicity. The exact optimal minor cut inside this interval and numerical projections remain open.
