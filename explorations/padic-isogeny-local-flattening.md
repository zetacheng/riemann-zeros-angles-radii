# Local flattening of the actual isogeny arrows

Work over a common finite extension of \(\mathbb Q_p\) with valuation ring \(R\), normalized by \(v(p)=1\). Set \(I_N=\{u\in R:v(u)\ge N\}\) for \(N\ge0\), and \(v(0)=+\infty\). Extend the coefficient field to realize any rational radius. Integer \(N\) gives \(p^N R\); a nonintegral threshold is interpreted using the value group. Let \(q(T)=\sum_{k\ge1}a_kT^k\) be one of the actual degree-\(p\) isogeny arrows in integral strict coordinates. It has reduction of order \(p\). Write \(h\) for the common valuation of its nonzero kernel points, so \(h_f=\rho=1/(p^2-1)\), \(h_g=p\rho\), and \(d=v(a_1)=(p-1)h\). [Round 119 proof](formal-group-isogeny-valuation-transport.md)

After splitting its kernel, Weierstrass preparation gives \(q(T)=U(T)T\prod_{t\in\ker(q),\,t\ne0}(T-t)\) with \(U\in R[[T]]^\times\). The coefficient of degree \(k\le p\) of the monic polynomial is a sum of products of \(p-k\) roots, so has valuation at least \((p-k)h\). Multiplication by \(U\) retains this bound since the terms from degrees \(j<k\) have valuation at least \((p-j)h\). In particular
\[
v(a_k)\ge (p-k)h\quad(1\le k<p),\qquad v(a_p)=0,\qquad v(a_k)\ge0\quad(k>p).
\]
The degree-one equality follows from the product of all nonzero roots. Cancellation can improve other coefficients.

For \(\varepsilon\ne0\) with \(v(\varepsilon)=r\ge0\), \(q_r(Z)=\varepsilon^{-1}q(\varepsilon Z)\) has coefficient valuations \(v(a_k)+(k-1)r\). In particular \(q_r-a_1 Z\in I_r[[Z]]\) before using the Newton polygon. This is a formal coefficient statement. At \(r>0\), the scaled isogeny also converges on the entire closed unit disc in \(Z\), since its coefficients tend to zero there. At \(r=0\) integrality alone gives convergence on the open unit disc. The normalized linear coefficient after dividing by \(a_1\) is 1; the remaining valuations decrease by \(d\). [Asymmetric radii and sharp thresholds](asymmetric-isogeny-scaling-radii.md)

Sources for the general formal-group construction include [Lubin 1967](https://annals.math.princeton.edu/1967/85-2/p06) and [Lubin–Tate 1965](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/lubin-tate.pdf). The coefficient envelope here uses both actual kernel radii.
