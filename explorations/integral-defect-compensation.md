# Integral defect and exponential compensation

The raw moment remains subject to the Round 136 defect
\[
\Delta_n=\lambda\alpha^{qn}\big(M_{qn}-M_n(\mathbf z^q)\big),\quad
v_p(\Delta_n)\ge 1+qn\,v_p(\alpha),\quad q=p^2.
\]
The norm of a polynomial here means the minimum coefficient valuation. At unit scale, under \(u_j\mapsto s^{-1}u_j,\ m_j\mapsto s^2 m_j\), the moment scales by \(s^{2-n}\). For an anchor of degree \(n=p+1\) choose \(s=1+p\). If the two coefficients in the raw defect reduce to the same unit \(u\), the difference of the new and old defects modulo \(p^2\), divided by \(p\), is \((n-qn)u\) up to the common unit scale, hence nonzero. At least one defect has exact depth one when the cutoff contains \(qn\). Both witness factors for the same datum are permitted by StandardDataProducts.lean:495–542, using the clearing integer and its multiple \(s\). The same rescaling of the leading exponent term can produce an exponent difference of depth one. Its leading coefficient in the compensating exponential then has depth \(\delta=1/(p-1)\) exactly. Higher powers cannot contribute at that leading degree.

For an input \(H\) with positive order \(d\) and coefficient valuations \(\ge a\), Legendre gives
\[
v_p([z^\nu](\exp(\pm c_\varpi H)-1))
 \ge \min_{1\le j\le\lfloor|\nu|/d\rfloor}
 \left(j(a-1)+\delta s_p(j)\right).
\]
The empty minimum is \(+\infty\). One may minimize instead only over homogeneous degree decompositions with nonzero contributing factors, adding their individual valuation bounds before the factorial loss. The uniform positive-degree bounds for \(a=1\) and \(a=2\) are respectively \(\delta\) and \(1+\delta\). Both are attained by a term of order \(d\) and depth exactly \(a\). The proof applies equally to inverse exponential factors.

For a continuous scalar-linear substitution \(\mathscr V\) preserving the positive-degree ideal, \(H=E'-\mathscr V E\) and \(W_{\mathrm{comp}}=\mathscr V(W)\exp(-c_\varpi H)\) give \(W_{\mathrm{comp}}\exp(c_\varpi E')=\mathscr V(G_f)\). No division by \(W\) occurs. This gives an integral factor whenever the substituted factor is integral and the exponential bound applies to \(H\), for instance when \(H\in pO[[\mathbf z]]\). The integral property is a property of the normalized pair, not a sharpening of the raw moment defect.
