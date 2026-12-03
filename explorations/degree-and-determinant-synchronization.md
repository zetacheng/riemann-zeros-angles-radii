# Degree raising and the actual determinant row

Let the destination degree be \(B'=\operatorname{boxes}(\kappa',N')\). A pure degree raiser or its integral substitution discrepancy only uses the source degree \(n=B'/q\) if \(q\mid B'\). If one compares degree \(B\) with \(qB\), one must specify an independently defined destination shape and filling of that larger degree. For fixed \(B=B'>0\), there is no transport from the single homogeneous jet of degree \(B\) by this mechanism. An observation containing lower degrees is a different input.

Write \(d'_\mu=P'_\mu\mu!\) for the row from the actual destination filling. The dual of pure variable powering on the full jet at degree \(n\) is exactly \(\nu\mapsto\beta^n d'_{q\nu}\), where \(d'_{q\nu}=0\) off the polynomial's support. For each fixed row of a height block, indexed \((\tau,h,k)\), every surviving monomial of \(\operatorname{columnDetProd}\) satisfies
\[
  \sum_b\mu_{\tau,h,k,b}=\kappa_{\tau,h}.
\]
Each box determinant contributes exactly one factor from each of its matrix rows \(k\). Taking the product over the columns establishes the identity, and cancellations of monomials cannot change it. Thus detection of the pure-power jet requires \(q\mid\kappa_{\tau,h}\) for **every occupied height block** \(0<h<N\). Divisibility of just \(B'\) is insufficient. For example a single column of admissible height \(h=q<N\) has \(B'=q\), yet its determinant annihilates every pure-power jet. For multiplicities divisible by \(q\) this is only a necessary test, and the row still depends on the actual filling.

For a supported term,
\[
   v_p((q\nu)!)-v_p(\nu!)=(q-1)|\nu|/(p-1).
\]
Legendre's formula gives equality because multiplying by \(q\) shifts digits. This difference is part of the new row, not an extra gain beyond its valuation or an identification with the source row. The factors \(P'_{q\nu}\), source and destination chart scale, and comparison with the original unscaled determinant are independent. Mixed multinomial errors at integral precision need not have \(q\)-divisible individual exponents and need not be invisible when the pure component is invisible.

An actual coefficient automorphism preserves degree and the integer factorials. With simultaneous relabelling of the whole filling its formal dual is semilinear. Rounds 132–133 give the determinant character only for the specified block-frame changes. Neither twisting operation supplies such a block change automatically. [Column determinant and chain rule](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L151-L222)
