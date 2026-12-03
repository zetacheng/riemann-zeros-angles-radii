# Pulling back the actual determinant row

Fix the Count chart: the normalization above, the marked places, new directions with charge exponents, the filling \(i'\), and \(B=\operatorname{boxes}(\kappa,N)\). In Count.lean:583 the variable set after substitution is \(\operatorname{DirectionVar}(\Phi,n',N)\) and the polynomial is \(P_c=\operatorname{columnDetProd}(i')\). Let \(Z_c^*\) be the indicated integral linear substitution, \(w=Z_c^*U_f\), \(A=\exp(c_\varpi Z_c^*K)\), and \(d_\nu=[s^\nu]P_c\,\nu!\) for \(|\nu|=B\). The ordinary coefficient of \(wA\) is the convolution of the two ordinary coefficient rows. The actual factorial pairing therefore has the exact reverse row
\[
S_c(f)=\sum_{|\mu|\le B}\ell_\mu w_\mu,\qquad
\ell_\mu=\sum_{|\eta|=B-|\mu|}d_{\mu+\eta}A_\eta.
\]
For coefficients of the uncharged factor \(U_f\), use instead
\[
L_\beta=\sum_{|\mu|=|\beta|}\ell_\mu [s^\mu]\,Z_c(\mathbf s)^\beta.
\]
The second formula holds because the substitution is homogeneous of degree one. A pre-substitution row obtained by using the uncharged exponential in the first formula without pulling back the chart would give the wrong weights and might have nonintegral coefficients. The displayed row uses the actual charged exponential, which is integral through degree \(B\).

The formulas apply to the raw factor \(W_w\) with its own exponential \(E_w\) as well. In that presentation the row depends on the witness. At fixed \(K\) the row is constant in \(f\), linear on truncated factor coefficients, and has no denominator from the inverse of any factor. [Pinned Count source](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L583)
