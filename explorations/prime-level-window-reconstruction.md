# Reconstructing the prime level window

All source references use Alpöge commit 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. Put \(L=\log b\), \(\bar K=f^{-1}\sum_\tau\log\kappa_\tau\), \(G=\log(M\operatorname{rd}_E/(2\pi))\), and \(n_a=|\Phi_a|\). The field is \(E=K(\zeta_{q_1})\), where \(K=\mathbb Q(\sqrt{-d})\), \(q_1=q_0\operatorname{towerDeg}(s)\), \(q_2=(q_0d)^{s+6}\), and \(s=22\log_2 m\). The admissible choices use \(m\) and \(r\) the least powers of two and three above \(\sqrt{x}\) and \(x^5\), respectively, \(k=r+1-m\), and \(a=xb\). With the profile fixed, the endpoints are
\[
L_-=m\bar K+(m-1)G-\tfrac{15}{2}L,\qquad L_+=L_-+\sqrt L.
\]
The discrete data require \(N\) a rational prime, \(N\equiv1\bmod q_2^2\), and \(\pi_N\in\mathcal O_E\) with \(\pi_N\bar\pi_N=N\). The congruence implies splitting completely in the ambient cyclotomic field of conductor \(q_1d\), hence in \(E\), and excludes primes dividing that conductor. The \(f\) primes dividing \((\pi_N)\) each have residue degree and ramification index one, each has norm \(N\), and precisely one lies above every conjugate pair over \(N\). The ideal \((\pi_N)\) has absolute norm \(N^f\).

The principal level \(M=p_0p_1\) uses distinct primes in \([b^{10},b^{11}]\) and their separate CM norm datum \(\pi_M\). The declaration \(\texttt{chosenLevel}=\texttt{levelOf}\ D.\texttt{chosenPlace}\ \bot\) is the subgroup reducing to the identity at divisors of \(\pi_M\). The actual source stage \(\texttt{levelX}\) intersects this subgroup with a last-row congruence modulo \(\pi_N\). In particular the \(N\)-condition does not define \(\texttt{chosenLevel}\). Tame twisting support \(Q\) must give \(\gcd(\operatorname{Nm}Q,MN)=1\). Its role is separate from the rational prime used for a local gauge, which can itself equal \(N\). The level congruence modulus \(q_2^2\), the auxiliary cyclotomic conductor \(q_1d\), and the theta modulus \(M\) have separate roles. \(N\) is distinct from \(p_i\) by \(mL\le\log N\), \(m\ge10^4\), \(p_i\le b^{11}\).
[Data and endpoints](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/AdmissibleData.lean#L69) · [Principal level](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Objects/LiftChains.lean#L462) · [Norm places and stage levels](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Objects/Columns.lean#L609) · [Twist coprimality](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/LevelAndTwists.lean#L284)

## Lower endpoint

The scalar in `weylNormSq_restrictToY_le` is \(\prod_\tau\Phi_\tau(\bar\pi_N)^{-\mathrm{branchExponent}(\tau)}\); its exact log squared norm at each archimedean embedding is \(-A\log N\), with \(A=n_a a-fm\,\mathrm{halfGap}\). This uses \(|\Phi_\tau(\pi_N)|^2=N\) and the actual branch weight identity in `Weights.sum_branchExponent`. The passage from the identity for the scalar to a norm inequality for the restricted series incurs \(x^{70}\). In `ArchimedeanSize.weylNormSq_restrictedChain_le`, the \(fm\,\mathrm{halfGap}\log N\) part is included in the error budget, leaving \(-n_a a\log N\) against the main long-order jet cost.

With \(s_\infty(a)=\log(a!)+a\log(M/\Omega)\), \(s_{\rm main}=a(\log a-\bar K+c_1)\), the period identity \(\log(M/\Omega)=1+c_1+G\) gives
\[
m(s_\infty(a)-s_{\rm main})-a\log N
=a(G+\tfrac{15}{2}L-\Delta)+mF(a),\quad
F(a)=\log(a!)-a\log a+a,\quad \Delta=\log N-L_-.
\]
The bounds \(G\le23L\), \(F(a)\le1+\tfrac12\log a\), \(m(1+\tfrac12\log a)\le aL\), and \(\Delta\ge0\) give the pinned \(32aL\) envelope. Multiply by \(n_a\le f\), as in `card_aPlaces_mul_excess_le`. This is a sufficient lower endpoint for a proved upper estimate. It supplies no lower bound on the norm of any source form.
[Branch scalar](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/ChainValuation.lean#L364) · [Archimedean compensation](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L76)

## Upper endpoint

`mainSecondMoment_div_identitySecondMoment_eq` gives
\[
\frac{\mathrm{mainSecondMoment}}{\mathrm{identitySecondMoment}}
=\frac{d_{\rm Bes}(N^k-1)^f\,\mathrm{mass}(E,k)}
{\mathrm{besselDegree}\,\mathrm{mass}(E,r)\,\mathrm{unipotentOrder}}.
\]
The explicit logarithmic contribution is \(fk\log N-f\log(N^k/(N^k-1))\), the penalty being bounded by \(2f/N\). The proof bounds \(fk\Delta\) by \(fk\sqrt L\) inside the \(fkL/4\) error for the center \(fk(\log M-15L/2)+\log(d_{\rm Bes}((k-1)!)^f)\). Its two-sided conclusion uses both endpoints. It yields the moment interval from \(b^{11kf}\) to \((M/b^6)^{kf}\). `N_le_pow` supplies an additional coarse \(N\le b^{60\,\mathrm{shape.n}}\) for `filling.IsAdmissible`. Spread of `goodPoincare`, then the codimension estimate \(f/(N-1)\) on ramified source forms, yields Theorem B. The same translate set satisfies both \(|t|\dim(\mathrm{src})\le 5d_T\log(1+2b^2)\) and retained dimension \(\ge(1-4/b^2)d_T\). Theorem A(b) charges that translate count in the carrying index. A relaxation of the final retained-rank inequality alone leaves the filling hypotheses intact. No optimal upper endpoint or rank–carrying trade-off outside the chosen window is established.
[Second moments, coarse bound and filling](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Spanning/Unfolding/FillingAdmissible.lean#L535) · [Spread](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Spanning/SecondMoment/SpanningTheorem.lean#L340) · [Rank and carrying](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L329)
