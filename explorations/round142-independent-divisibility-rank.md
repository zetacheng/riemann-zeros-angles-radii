# Round 142 · Independent divisibility rank

## The actual five observations

Use the odd inert local level-one domain and full partner order \(o>2\) of the [coefficient extraction](round142-higher-partner-structure.md). In order, take \(a,b_1,b_p,b_v,b_{p^2}\), with indices \(0,w_*,pw_*,v_*,p^2w_*\). Their projection ideals \(A_i\) are all attained by the same actual Fourier signed generator \(f_0\) of Round 141. To see this, put \(a_*=a(f_0)\), with \(v_p(a_*)=u\). All \(W_r,W_v\) take values of valuation at least \(u\). In the formulas for \(Z_i\), every coefficient of such a remainder has positive valuation. Thus \(v_p(Z_i(f))\ge u\) for every admitted input and \(v_p(Z_i(f_0))=u\). The principal ideal criterion in \(R\) then gives
\[
(A_0,A_1,A_2,A_3,A_4)
=(a_*R,\ b_1(f_0)R,\ b_p(f_0)R,\ b_v(f_0)R,\ b_{p^2}(f_0)R),
\quad
(v_p(A_i))_i=u+(0,0,1,p^2,p+1).
\]
The \(L_i\) used in the proof may belong to the ambient field only. The generators of the ideals here are actual coefficient values in \(R\).

Divide the raw rows by these attained values to obtain the normalized image \(M_*\subseteq R^5\). Its image over the residue field is the diagonal line. Indeed the preceding estimates give \(Z_i(f)/Z_i(f_0)\equiv a(f)/a_*\) even modulo \(I_\epsilon\) in \(O\), where \(I_t=\{x:v_p(x)\ge t\}\). The image contains every diagonal residue by taking \(r f_0\), for \(r\in R\). In particular the rank defect at the maximal ideal is exactly four, even though the image has fraction-field rank five by the rotation argument in the [determinant report](round142-multirow-determinant.md).

## Eliminate shared remainders in order

For \(n=p^j\) and \(1\le r\le n\), the exact coefficient estimates give
\[
v_p(H_{n,r})=r\epsilon+v_p(n!)-v_p((n-r)!)\ \ge\ r\epsilon+j.
\]
Equality holds for \(1\le r\le\min(p,n)\) because the only integer divisible by \(p\) in \(n-r+1,\ldots,n\) is \(n\), in that range. All required pivots \(H_{1,1},H_{p,2},H_{p^2,2}\) are nonzero. Define the intermediate rows
\[
B_1=Z_1-a=H_{1,1}W_1,\qquad
B_n=Z_n-a-\frac{H_{n,1}}{H_{1,1}}B_1=\sum_{r=2}^n H_{n,r}W_r
\quad(n=p,p^2).
\]
The proportional first-remainder terms at their respective first thresholds therefore carry the same arithmetic information. Eliminate the second remainder by subtracting \((H_{p^2,2}/H_{p,2}) B_p\) from \(B_{p^2}\). This multiplier has valuation \(1\). The resulting row is
\[
B_{p^2}'=\sum_{r=3}^{p^2}
\left(H_{p^2,r}-\frac{H_{p^2,2}}{H_{p,2}}H_{p,r}\right)W_r ,
\]
with \(H_{p,r}=0\) when \(r>p\). There is one further unit of valuation beyond the direct triangle estimate. By the partition proof,
\[
E_m=\frac{C_0^m}{m!}(1+\delta_m),\qquad v_p(\delta_m)\ge(p-1)\epsilon=p-2\ge1
\]
for all required \(m\): any nonsingleton part reduces the number of parts by at least \(p-1\). For \(n=p,p^2\) and \(3\le r\le p\), write
\[
\frac{H_{n,r}}{H_{n,2}}=
 C_0^{2-r}\prod_{a=2}^{r-1}(n-a)\,
 \frac{1+\delta_{n-r}}{1+\delta_{n-2}}.
\]
The two integer products agree modulo \(p\) for \(n=p,p^2\), and the last quotient is \(1\) modulo \(pO\). It follows that the difference of these two ratios has valuation at least \(1+(r-2)\epsilon\). Multiplying by \(H_{p^2,2}\) gives \(3+r\epsilon\) for the coefficient of \(W_r\). For \(p<r\le p^2\) only \(H_{p^2,r}\) contributes, and the factorial interval contains both \(p^2\) and \(p^2-p\), again giving \(3+r\epsilon\). For \(p\ge5\) the coefficient at \(r=3\) has exactly the stated bound, since the integer product difference is \(p^2-p\) and the relative exponential corrections have valuation at least \(p-2>1\). This is a valuation of an explicit row coefficient. Claude's independent computations at \(p=3,5,7\) found that the symbolic lower estimate for an elimination coefficient equals \(3+r\epsilon\) for some \(r\) in each of six runs. Those calculations use truncated Laurent polynomials with sampled rational units. The actual error row can have higher valuation because of the admitted values of \(W_r(f)\) or their cancellations. Neither the coefficient calculation nor the symbolic experiment supplies an input tuple attaining the determinant lower bound. [Independent computation](review-round142.md#4-independent-recomputation)

The other support gives \(Z_v-a=C_v^{-1}W_v\) with relative threshold \(\epsilon\). Thus the determinant-one row operations give
\[
\begin{array}{c|ccccc}
 & a & B_1 & B_p & Z_v-a & B_{p^2}'\\
\hline
v_p-u\ \text{at least} &0&\epsilon&1+2\epsilon&\epsilon&3+3\epsilon .
\end{array}
\]
The two off-diagonal coefficients \(H_{n,1}/H_{1,1}\) have valuation \(j\), so the full triangular change and its inverse are integral over \(O\). Each changed row has its own original coordinate with coefficient one. Thus these are four independent congruence tests on the normalized observation space, with the stated thresholds. Their count uses the successive coefficients \(W_1,W_2\) only once as pivots. It does not assert that the residual rows in the actual remainder map are independent at the listed thresholds.

More explicitly let \(x_i=b_i(f)/b_i(f_0)\) (and \(x_0=a(f)/a_*\)). Passing from \(x\) to \(Z_i/a_*\) scales each coordinate by a unit of \(O\), and conjugating the triangular change by this diagonal unit matrix gives a unitriangular change \(S\) on \(x\) satisfying the same bounds. The congruences make sense on \(R^5\) through the embedding into \(O^5\). They can also be stated over \(R\) by approximating each off-diagonal coefficient of \(S\) within \(I_{3+3\epsilon}\) by an element of \(R\). This is possible because the image contains all algebraic numbers over \(\mathbb Q\), which are dense in \(\mathbf C_p\): approximate a defining polynomial over \(\mathbb Q_p\) by polynomials over \(\mathbb Q\) and use the continuity of simple roots, then complete. The unitriangular approximation \(S_R\) has inverse over \(R\) and induces the same tests. Hence the ambient row operations incur no denominator costs, even though their exact coefficients need not lie in the embedded coefficient field.

## What the filtration detects

For \(t\ge0\) in the value group of \(R\), choose \(z_t\in R\) of valuation \(t\). A coordinate-independent test is
\[
V_t=\operatorname{im}_{R/\mathfrak m_R}\bigl(
z_t^{-1}(M_*\cap z_t R^5)\longrightarrow (R/\mathfrak m_R)^5\bigr).
\]
The rank is independent of the choice of \(z_t\), and \(V_t\) grows with \(t\) by multiplication of representatives of \(M_*\) by \(z_{t'}/z_t\) when \(t'\ge t\). At \(t=0\) the rank is exactly one. At other levels the congruences force the rows whose thresholds exceed \(t\) to vanish after reduction in the triangular chart. The diagonal copy generated by \(f_0\), scaled by \(z_t\), always supplies one direction, giving exact rank one for \(0\le t<\epsilon\). The supported axes from the character construction give rank at least three for \(t\ge4\) and at least four for \(t\ge6\), by adding the diagonal direction to the available axes. It also gives \(p^7 R^5\subseteq M_*\), so \(V_t\) has rank five for \(t\ge7\). Intermediate dimensions and attainment at the lower thresholds are undetermined.

Fix the input depth \(t\) in a common integral chart, put \(k=R/\mathfrak m_R\), and let \(C_t\subseteq (k^5)^\vee\) be the span of the previously established vanishing covectors at that layer. A proposed congruence at threshold \(h>t\) yields a leading residue covector \(\ell\) on the scaled slice. It imposes no additional restriction on the actual \(V_t\) precisely when \(\ell\in V_t^\perp\). If \(\ell\) does not vanish on \(V_t\), some actual class at depth \(t\) violates that proposed vanishing. By contrast, \(\ell\in C_t\) means the vanishing already follows from the established covectors, even on the full space \(C_t^\perp\) they allow. We have \(C_t\subseteq V_t^\perp\), and these tests coincide exactly when \(C_t=V_t^\perp\). Completeness is not assumed. At deeper thresholds one must test the sliced image again.

The four tests of the triangular chart yield a cumulative valuation bound for the five actual observations attached to one selected tooth, its first edge and Frobenius powers, and its third partner. This gives no cross-tooth independence. [Bounds and upper witnesses](round142-multirow-determinant.md)
