# Exact normalization of the full jet

Write \(J=P.\mathrm{jetScale}(s)=P.\mathrm{periodFactor}(s)P.\mathrm{areaScale}/\Omega_0\). The pinned conjugation gives the complete jet of \(L f\) at \(t=\sigma_\mathbb C(P.\mathrm{periodFactor}(s))P.\mathrm{areaScale}/\Omega\), as the conjugate of the jet of \(f\) at \(J\), with place permutation \(R_q\). The pin requires an archimedean norm condition on \(t\). The additional local condition needed here follows from the actual lattice comparison.

## The period correction is a \(p\)-adic unit

Since some \(\Omega e\in\Lambda_D\) and \(\Lambda_D\) is full CM, write \(\Lambda_D=\Omega\mathfrak a\) with \(\mathfrak a\) a fractional ideal of \(K\): the rational span is a one-dimensional \(K\)-space containing \(e\Omega\). Its norm is \(1\) by the area identity. Equivalently the source proof uses \(\mathfrak a=\mathfrak c^2/N(\mathfrak c)\). At an inert prime there is only one \(\mathfrak p\) above \(p\) and the valuation of \(N(\mathfrak a)\) is twice its ideal valuation at \(\mathfrak p\), so \(\mathfrak a_{\mathfrak p}=\mathcal O_{K_p}\). Choose positive integers \(m,m'\) prime to \(p\) with \(m\mathcal O_K\subset\mathfrak a\) and \(m'\mathfrak a\subset\mathcal O_K\), by clearing the finite quotient denominators away from \(\mathfrak p\). Multiplication by \(m\Omega/\Omega_0\) maps \(\Lambda_C\) into \(\Lambda_D\) and multiplication by \(m'\Omega_0/\Omega\) maps in the other direction. For these normalized CM lattices \(\operatorname{CMLattice.norm\_le\_one\_of\_mapsTo\_lattice}\) applies to both multipliers. Since \(m,m'\) are \(p\)-units, one obtains
\[
  |\iota(\Omega/\Omega_0)|_p=1,\qquad
  \left|\iota(t/J)\right|_p
  =\left|\iota\!\left(
    \frac{\sigma_\mathbb C(P.\mathrm{periodFactor}(s))}
         {P.\mathrm{periodFactor}(s)}
    \frac{\Omega_0}{\Omega}\right)\right|_p=1 .
\]
The first isogenies here certify a scale valuation. The degree-preserving jet identity is still the one from semilinear conjugation, with no pullback through either isogeny. [Pinned integral multiplier theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/CM/Integrality/IsogenyIntegrality.lean#L114-L130)

## Normalized series

For source integral complex scale \(c\), set \(c'=\sigma_\mathbb C(c)\,t/J\). Then \(\iota(c')\) is again integral with the same valuation. The pinned rescaling \(\operatorname{Space.jetSeries\_mul\_eq\_rescale}\) gives
\[
 F_{Lf,c'}= R_{q,*}\sigma_p(F_{f,c}),\qquad
 F_{f,c}=\iota_*\operatorname{jetSeries}(cJ)f .
\]
Indeed \(c'J=\sigma_\mathbb C(c)t\) and all coefficients at homogeneous degree \(n\) pick up precisely the \(n\)-th power of the indicated scale. Transport the source normal-form radius by \(\varpi'=\sigma_p(\varpi)\), and obtain \(G_{Lf,c'}=R_{q,*}\sigma_p(G_{f,c})\) for \(G\) the \(\varpi\)-rescaled series. Here \(c_{\varpi'}=\sigma_p(c_\varpi)\) and \(v_p(\varpi')=v_p(\varpi)\). The \(\alpha\) of the source common-scale coefficient can equivalently be transported in the coefficients \(l\) of the normal form. In terms of the independently parameterized target common scale \(\alpha'=\iota(c'P.\mathrm{periodFactor}(s))\), the extra ratio is \(\iota(\Omega_0/\Omega)\), since \(\alpha'=\sigma_p(\alpha)\iota(\Omega_0/\Omega)\). The transport identity uses the conjugated **normalized exponent**, including its coefficients; replacing its common scale alone would be incorrect.

The coefficient and label transport turns the actual source moment expansion into its conjugate, with the same powers and positive order. The source theta factors have the geometric conjugate interpretation at the scale \(t\). An independently chosen pinned factorization of \(L f\) using \(C\) can use different resolution data. The full jet equality and the normal-form construction below are independent of equality of those witnesses.
