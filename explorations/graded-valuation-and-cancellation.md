# Valuation on a multigraded fibre

## The actual coefficient expansion

Inside a finite derivative box, after extending scalars to \(\mathbb C_p\), every positive-degree monomial acts nilpotently and all formal exponential expansions truncate. Use the pinned exact normal form
\[
 F(\varpi z)=W(z)\exp\!\left(c_\varpi\sum_{e,h}\lambda_{e,h}\Gamma_e^{p^h}\right),
 \qquad \Gamma_e=\sum_{u\text{ at }e} z^{a_u}.
\]
The unit factor is integral for the shape needed by Sharpness, and in the actual theta product its constant is 1. The \(\mathcal O_{\mathbb C_p}\)-monomial algebra describes the exponent support. It does not by itself include all \(W\)-coefficients or the rational exponential denominators. Do the exponential expansion over the field, while tracking the valuation. [Pinned normal form](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/NormalForm.lean#L39-L65)

Label each multinomial term of \(\Gamma_e^{p^h}\) by \(\mathbf r\), with \(\sum r_u=p^h\) within layer \(e\). Give it degree \(b_\beta=\sum_u r_u a_u\) and coefficient \(d_\beta=c_\varpi\lambda_{e,h}\binom{p^h}{\mathbf r}\). Here \(\beta=(e,h,\mathbf r)\), and equal degrees may still have different labels. For degree \(d\) in the scaled series the exact contribution sum is
\[
 C_d=\sum_{\eta+\sum_\beta j_\beta b_\beta=d}
   W_\eta \prod_\beta\frac{d_\beta^{j_\beta}}{j_\beta!}.
\]
This uses the product rule for exponentials in the truncated characteristic-zero algebra. Zero summands have valuation \(+\infty\), and the sum is finite. At fixed degree its tropical lower bound is
\[
 v_p(C_d)\ge\min_{\eta+\sum j_\beta b_\beta=d}
     \left(v_p(W_\eta)+\sum_\beta (j_\beta v_p(d_\beta)-v_p(j_\beta!))\right).
\]
Undoing the common rescaling subtracts \(\rho_p|d|\), and taking a derivative in these coordinates adds \(\sum_i v_p(d_i!)\). The same operations work copy by copy with independent tags. The factorial \(\prod_\sigma l_\sigma!\) on the realized indicator uses the total degree per place and need not equal the product of the factorials of an allocation. The pinned extraction and near-pair comparison account for those differences.

For the actual inert \(h=0\) part before adding higher Frobenius powers or the unit factor, \(\lambda_{e,0}\) is a unit and \(v_p(d_\beta)=1/(p-1)-1\). Legendre then gives the exact scaled contribution valuation
\[
 \sum_u\left(j_u v_p(d_u)-v_p(j_u!)\right)
 =-\sum_u j_u+\frac{\sum_u s_p^{\rm digits}(j_u)}{p-1}.
\]
Here \(s_p^{\rm digits}\) is the sum of base-\(p\) digits, unrelated to the upstream partner weight. The corresponding loss \(D_p=\sum j_u-\sum s_p^{\rm digits}(j_u)/(p-1)\) has an arithmetic source and is nonlinear. For example \(D_p(p)-pD_p(1)=1\) on a single coordinate. Higher powers \(\Gamma_e^{p^h}\) bring new labels and multinomial valuations. In a mixed term of \(\Gamma_e^p\), the coefficient of the pattern \((p-1,1)\) already includes a factor \(p\). Thus neither the leading loss nor the full objective is the constant-weight LP of the cover comparison.

## Initial forms and exact failures

Use \(\operatorname{gr}_v(\mathbb C_p)\), with all valuation degrees allowed, for coefficients with possibly negative valuation. For the scaled degree \(d\), take the minimum \(r\) of the summand valuations. Then equality \(v_p(C_d)=r\) holds exactly when the sum of the initial forms of the summands at \(r\) is nonzero. Divide by any summand of valuation \(r\) and reduce modulo the maximal ideal to see this. Thus a unique lowest term suffices, and ties can either add to a unit or cancel. One needs the coefficients and their filtration, not only the semigroup algebra or its toric ideal.

A smallest shared-degree test uses an abstract self-partner at \(p=3\) with \(M_1=z^4\), \(M_3=z^{28}=M_1^7\). The degree-28 coefficient of \(\exp(z^4+\lambda z^{28}/7!)\) is \((1+\lambda)/7!\), with two equally low candidates for \(\lambda=-1,2,1\). The outcomes are respectively zero, valuation one above the candidate, and the minimum valuation. The chosen coefficients are artificial and carry no claim of satisfying the actual unit restrictions.

There is also a cancellation visible in the **actual upstream scaled theta product**. Assume the inert normal-form and six-dilation hypotheses in `Couplings.lean`. Put \(G(z)=\Theta(\varpi z)\), of constant term 1. The first exponent degree is \(p+1\), with \(h=0,e=1\). Its monomials are distinct because \(p>2\) singles out the source, including a loop. Hence for a first-layer column \(a_u\)
\[
 [z^{a_u}]G = W_{a_u}+c_\varpi\lambda_{1,0},
 \qquad v_p([z^{a_u}]G)=v_p(c_\varpi)<0.
\]
Every smaller-degree coefficient is integral. In six distinct copy variables this coefficient in the zeroth factor remains at negative valuation when all the other degrees are zero. In the same-degree coefficient on the diagonal \(\prod_c G(\delta_c z)\), the only nonintegral candidates are the degree-\(p+1\) terms from a single factor against constants. Their sum modulo integral contributions is \(c_\varpi\lambda_{1,0}\sum_c\delta_c^{p+1}\). The pinned choices have \(\delta_c\in\mathbb Z_p\), \(\delta_0=1\), and \(\sum_c\delta_c^2=0\). Since \(\delta_c^{p+1}\equiv\delta_c^2\bmod p\), their sum is divisible by \(p\), and \(v_p(c_\varpi)>-1\). This proves cancellation of the negative valuation layer on the diagonal at that first degree, without guessing a residue for \(W\). It exhibits a loss of information in identifying the copy variables. It does not prove that any smaller number of copies fails. [Scaled sixfold product](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/Couplings.lean#L538-L586) · [Square-sum construction](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/LeastValuation.lean#L504-L543)

## The marked Sharpness initial term

For the **actual** two-block witness the source substitutes \(z_0=z'+z''\), \(z_c=\delta_c z'\) for \(c>0\). If \(\nu'\) and \(\nu''\) come from a permitted family with multiplicities \(j_\tau\) and \(J_0=\sum j_\tau\), the identity is
\[
     |\,\nu''!\,|_p\,\big|[z'^{\nu'}z''^{\nu''}]\,G_{\rm two\ blocks}\big|_p
           = |c_\varpi|_p^{J_0}
\]
in scaled variables. The proof first differentiates in the partner block, divides out \(c_\varpi^{J_0}\), and reduces the remaining derivative factor. It is the product of derivatives of the coupling sum in the allowed partner directions. The strict lowest term at the marked source exponent contributes a unit, and multiplying by the unit series with constant 1 from the diagonal does not kill that lowest term. This is an initial-term assertion after specialized substitution and reduction, with a degree selection inside the derivative. It is stronger than "a feasible monomial exists" and different from a general equality of the tropical minimum with every coefficient. The use of \(\nu''!\) and the subsequent undoing of \(\varpi\)-rescaling are necessary for the valuation formula above. [Coupling family and strict term](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/Couplings.lean#L52-L78) · [Marked coefficient identity](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/Couplings.lean#L371-L453)

NearPairs enforces this degree separation and shared usage for small primes using b-place sparsity. It is not just a search over neighbouring graded components. At a fixed prescribed \(l\) the copy allocations can vary, but the allowed profile was fixed in advance. A direct equivalence between this specialized initial-form construction and a single price optimality condition would also have to recover the integral \(H_c\), tight-frame and indicator realization. No such equivalence was obtained.
