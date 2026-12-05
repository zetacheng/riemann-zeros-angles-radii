# Round 139 · Count normalization and witness cost

Fix the Round 138 all-marked height-one charts, an admitted inert \(p\), the level-one parameter \(1\), the pinned Taylor scale \(J\), and the same prescribed radius \(\varpi\) of valuation \(\rho=1/(p^2-1)\). Keep the common source scale \(1\). Write \(F_f=\iota_*\operatorname{jetSeries}(J)f\), use \(\nu_i\) for the raw monomial index of chart \(i\), and put \(T_i=\operatorname{jetPairing}(z^{\nu_i},F_f)\). The scored charged row is \(S_i\). The sources are at the reviewed upstream pin. [Count chain rule, lines 207–254](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L207-L254)

The pre-norm identity is \(S_i=\varpi^B p^{m_{\rm fill}} \Delta_g T_i\), where \(\Delta_g=\prod_{\tau,h}\det(g_{\tau,h})^{\kappa_{\tau,h}}\). Here \(m_{\rm fill}=B\), \(\Delta_g=1\), and the deduction \(D=0\). Set \(k=(p\varpi)^B\). The pinned theorem gives
\[
 v_p(T_i)+m_{\rm fill}\ge\gamma_pB-v_p(\pi_p)D-L_{\rm det},
 \qquad L_{\rm det}=|\Phi|\,N^3(1+\lfloor\log_p B\rfloor),
 \qquad \gamma_p=1/(p-1)-\rho .
\]
The theorem scores the **raw** jet. In the charged target of the Round 138 witness its literal threshold is
\[
 C_{\rm Count}=\rho B+\gamma_p B-L_{\rm det}
              =B/(p-1)-L_{\rm det}.
\]
The same threshold in raw units is \(C_{\rm Count}-v_p(k)=\gamma_p B-B-L_{\rm det}\). Adding \(B\) again to the Count threshold in charged units would double-count the filling charge. The error term is the pinned uniform estimate, with \(N=m\) for this family. [Count, lines 566–641](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L566-L641) · [Inert radius and \(\gamma_p\)](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/CM/FormalGroup/PrimeNotation.lean#L117-L153)

There are two already available coordinate bounds. In the charged proof of Count the substituted coefficient is integral at degree \(B\). Evaluating the single monomial gives the exact known factorial contribution
\[
 L_\nu=v_p(\beta!)+(m-1)v_p(\alpha!)
       =\sum_{\tau,r\ge1}\left(\left\lfloor\beta_\tau/p^r\right\rfloor
                        +(m-1)\left\lfloor\alpha_\tau/p^r\right\rfloor\right).
\]
Thus \(v_p(S_i)\ge L_\nu\), even before replacing the factorial by the uniform digit-sum error. More strongly, the pinned *independent* jet-integrality theorem gives \(v_p(T_i)\ge0\): apply it at level \(1\) to the monomial and divide the homogeneous rescaling by \(d^B\), a unit at inert \(p\ne d\). Hence \(v_p(S_i)\ge B+\rho B=v_p(k)\). It follows that the **literal uniform Count box cannot be filled**, since \(C_{\rm Count}<v_p(k)\) for these primes and \(B>0\). This upper image bound is an application of a previously existing upstream theorem to a special family. It supplies no improvement to the Count theorem or the long-order argument. The relevant independence problem starts after this known common factor is removed. [Monomial jet integrality and scale, lines 57–99](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/Divisibility.lean#L57-L99)

Write \(f_\alpha^0,g_\beta^0\) for the raw coefficients of \(F_f,F_g\), prior to the radius. The witness normalization is
\[
 C_{\rm witness}=v_p(\lambda)=B+\rho B+L_\nu
             +(m-1)v_p(f_\alpha^0)+v_p(g_\beta^0),
 \quad
 \Delta_{\rm witness}=B(1-\gamma_p)+L_{\rm det}
                   +L_\nu+(m-1)v_p(f_\alpha^0)+v_p(g_\beta^0).
\]
For a different allowed common pre-scale \(c\), record \(Bv_p(\iota c)\) separately; no such change is made here. The first term \(B\) is the filling charge. The next term is the radius. Occupied frames contribute zero. The two raw coefficient valuations already include the CM geometry, the integral vacuum scalar and \(J\), whose factorization is audited separately. For example on a generator \(v_p(f_\alpha^0)=v_p(\iota(\mathrm{vacuumScale}))+|\alpha|v_p(\iota J)+v_p(\iota[\alpha]\operatorname{jetSeries}(1)(H(x)\mathrm{vacElem}))\). For a linear combination the valuation of the sum must be used. No independent CM cost can be added to those same coefficients. Normalizing by the radius inside the coefficients instead absorbs \(\rho B\) into them. Tensorization adds the factor valuations with multiplicities and supplies no extra multiplier. The remaining cancellation cost is isolated in the [pivot calculation](round139-coefficient-minors.md). In derivative units the factorials have already been included, so the witness excess above \(v_p(k)\) is simply \((m-1)v_p(a_f)+v_p(b_g)\).
