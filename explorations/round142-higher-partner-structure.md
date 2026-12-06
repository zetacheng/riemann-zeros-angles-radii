# Round 142 · Higher-partner structure and actual coefficient extraction

## Domain and normalization

Work at the pinned source revision 5b395ffb49b628e2f373f664a8160f4fbfb7e88c, on the positive rank-one standard space \(V\), the actual level-one module \(L_1=\mathrm{standardData}(V,1)\), and odd inert \(p\nmid dq_1\). Let \(R=\iota(\mathbb C)\cap O\), where \(O=\mathcal O_{\mathbf C_p}\). The fixed Taylor scale is \(J=P.\mathrm{jetScale}(s)\). Set
\[
F_f=\iota_*\mathrm{jetSeries}_V(J)f,\quad
a_\mu(f)=\mu![z^\mu]F_f,\quad a=a_0,\quad
\rho=v_p(\varpi)=\frac1{p^2-1},\quad
\epsilon=1-\frac1{p-1},\quad c=\frac{\varpi^{p+1}}p .
\]
Thus \(v_p(c)=-\epsilon\). Round 141 supplies a single fixed Fourier expansion, \(A=a(L_1)=a(f_0)R\ne0\) with \(f_0\) an actual signed generator, and the uniform normal form \(F_f(\varpi z)=U_f\exp(Q)\) with every coefficient of \(U_f\) in \(AO\). Write \(u=v_p(a(f_0))\). The normalized exponent is
\[
Q=c\sum_{e>0\ {\rm odd},\,j\ge0} l'_{ej}\Gamma_e^{p^j},
\quad l'_{ej}=\xi^{(p^e+1)p^j}\lambda,\quad \xi=\iota(P.\mathrm{periodFactor}(s)).
\]
Here \(\lambda\) is the unit chosen by the inert upstream construction, and \(\xi\) is the unit for \(p\nmid q_1\). These are exact identities of this chosen characteristic-zero normal form. The common coefficient need not be recovered uniquely from the integral theta series. The estimates below only need the displayed coefficients to be units. [Round 141 ideal-valued normal form](round141-first-partner-strictness.md) · [Pinned inert choice](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L656-L689) · [Pinned rescaling](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/NormalForm.lean#L194-L207)

## Formal structure

Use the full place set \(G=(\mathbf Z/q_1)^\times\), \(g=-p\) in \(G\), and \(r=p^2\) in \(G\). For odd \(e\), the partner is \(g^e\tau\). It is a self-partner exactly when \(o=\operatorname{ord}_{q_1}(g)\) divides \(e\). The permutations for \(e,e'\) agree exactly when \(o\mid(e-e')\). Reduced order modulo \(q_0\) controls the reduced collision test and can be strictly smaller. Neither a reduced collision nor a repeated full permutation equates monomials of different degrees.

The nonzero homogeneous polynomials \(\Gamma_e^{p^j}\) are linearly independent over a field of characteristic zero or \(p\). Their total degrees \((p^e+1)p^j\) are distinct by the two positions with digit one in base \(p\), and in characteristic zero or \(p\) at least one pure edge power survives with coefficient one. In characteristic zero a power can include mixed edges. In characteristic \(p\) the powers are just sums of individual powered edges, and no two \((e,j)\) share monomial support. For a fixed \(e\), functions at different \(j\) are algebraically dependent in either characteristic by the power relation. The full family also lies in a polynomial algebra of finite transcendence degree. Linear independence of these polynomials establishes neither independence of the actual coefficient tests nor independence of their normalized restrictions.

In characteristic \(p\) there is a multivariate version of the PR #51 identity:
\[
Y_\tau=\sum_{k\ge0}z_{r^{-k}\tau}^{p^{2k}},\qquad
Y_\tau-Y_{r^{-1}\tau}^{p^2}=z_\tau,\qquad
\sum_\tau Y_\tau^pY_{g\tau}=\sum_{e>0\ {\rm odd},\,j\ge0}\Gamma_e^{p^j}.
\]
These are coefficientwise locally finite series over any characteristic-\(p\) coefficient ring. For the product term with indices \(i,k\), the exponents are \(p^{2i+1},p^{2k}\) and the places are \(r^{-i}\tau,r^{-k}g\tau\). If the odd position is larger, the smaller place is \(-p^{2i+1-2k}\) times the larger place. If the even position is larger, the corresponding ratio is \(-p^{2k-2i-1}\). The smaller digit position and the odd difference give the bijection of PR #51. For each fixed \(i,k\), the larger place ranges over all places by a permutation. This proves the identity, also when some partner is the same place. The necessary indexing data are the invertible \(r,g\) and the relation \(g^2=r\). Characteristic-zero exponent extraction below uses the full exponential. [Single-variable identity](claude-cm-coupling-mechanism.md#3-the-generating-identity-yp1) · [Pinned coupling and partner](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L108-L114)

## Exact extraction with any partner order

For a target \(\beta=\beta_{e_0,j,\tau}\), set \(S=\operatorname{supp}\beta\). Set all variables outside \(S\) to zero in \(U_f\) and \(Q\). For two distinct places \(x=\tau,y=g^{e_0}\tau\), the restricted \(\Gamma_e\) is the sum of the following applicable terms:
\[
{\bf1}_{o\mid e}(z_x^{p^e+1}+z_y^{p^e+1})
+{\bf1}_{o\mid e-e_0}z_x^{p^e}z_y
+{\bf1}_{o\mid e+e_0}z_y^{p^e}z_x .
\]
For \(x=y\) the restriction is \({\bf1}_{o\mid e}z_x^{p^e+1}\). These formulas follow by testing each start and endpoint in \(S\). A self-partner target has factorial \((p^{e_0+j}+p^j)!\) in its single coordinate. With distinct places it has \((p^{e_0+j})!(p^j)!\).

The exact formula valid also in the coincident cases is
\[
a_\beta(f)=\beta!\varpi^{-|\beta|}\sum_{\mu\le\beta} (U_f)_\mu
\sum_{\{k_\gamma\}:\ \sum k_\gamma\gamma=\beta-\mu}
\prod_\gamma\frac{\big([z^\gamma](Q|_S)\big)^{k_\gamma}}{k_\gamma!},
\]
Equivalently multiply \(\exp(q_\gamma z^\gamma)\) over \(q_\gamma=[z^\gamma](Q|_S)\). Only \(\gamma\le\beta\) and bounded tuples contribute. To compute \(q_\gamma\), take the ordinary characteristic-zero powers of the restricted sums above. For the four requested pairs only \(e=1,3\) can contribute by degree. This prescription includes loops, reversed edges, mixed powers, all repeated products and the full remainder. If the order is small, multiple summands can have the same valuation, so the estimates below are restricted to their stated support conditions.

## Isolated supports and the four observations

Assume \(o>2\). Use \(w=z_\tau^p z_{g\tau}\) and \(v=z_\tau^{p^3}z_{g^3\tau}\), and denote their exponent vectors by \(w_*,v_*\). The first edge has distinct places. For its support, the largest target is \((p^3,p^2)\). The \(e=1\) reverse edge is absent since \(o\nmid2\). An \(e=3\) forward edge would require \(o\mid2\), a reverse edge has second exponent \(p^3>p^2\), and either loop has exponent \(p^3+1\), exceeding both coordinate caps. All \(e\ge5\) exceed total degree. Thus only the forward \(e=1\) monomial and its powers survive the coefficient truncation.

For the support of \(v\), if the places are distinct, the caps are \((p^3,1)\). An \(e=1\) forward edge would require \(o\mid2\), and a reverse edge has second exponent \(p>1\). There are no \(e=1\) loops. The reverse \(e=3\) edge, if present, also exceeds the second cap. If the third partner coincides with the original place, then \(o=3\). The restricted target is \(z_\tau^{p^3+1}\), and only the \(e=3\) loop survives. In both cases the only nonconstant term of the restricted exponent within the target cap is \(C_v v\).
Thus the characteristic-zero exponential coefficients needed here are
\[
E_m=[w^m]\exp\left(\sum_{j=0}^2 C_j w^{p^j}\right),\quad C_j=c\,l'_{1j},\quad 0\le m\le p^2,
\qquad C_v=c\,l'_{30}.
\]
For \(m=0,1,\ldots,p^2\),
\[
E_m=\sum_{\sum_j p^j k_j=m}\prod_j C_j^{k_j}/k_j!,
\qquad v_p(E_m)=-m\epsilon-v_p(m!).
\]
Indeed \(C_0^m/m!\) is the unique term of least valuation: a different partition has \(s_0=\sum_j k_j<m\), and its excess valuation is \((m-s_0)\epsilon+v_p(m!)-\sum_jv_p(k_j!)>0\). The second difference is nonnegative by integrality of the multinomial coefficient, including \(m-s_0\) extra singleton parts. This handles cancellation even when several nonleading terms have equal valuations.

Write \(W_r(f)=(U_f)_{r w_*}\) and \(W_v(f)=(U_f)_{v_*}\), and use \(U_f(0)=a(f)\). The literal four rows, with all mixed terms included, are
\[
\begin{aligned}
b_1&=(p!)\,\varpi^{-p-1}\left(E_1a+W_1\right),\\
b_p&=(p^2)!\,p!\,\varpi^{-(p+1)p}\left(E_pa+\sum_{r=1}^p E_{p-r}W_r\right),\\
b_v&=v_*!\,\varpi^{-(p^3+1)}(C_va+W_v),\\
b_{p^2}&=(p^3)!\,(p^2)!\,\varpi^{-(p+1)p^2}
       \left(E_{p^2}a+\sum_{r=1}^{p^2} E_{p^2-r}W_r\right).
\end{aligned}
\]
The characteristic-zero powers of \(\Gamma_e\) are accounted for by the support restriction before the exponential. In the convolution, the remainder contributes only in the indicated exponent differences. The factors \(\varpi^{-|\beta|}\) convert the radius-scaled coefficient back to the raw row, so the common period in \(J\) is already accounted for.

Divide the w-rows by \(L_n=(pn)!\,n!\,\varpi^{-(p+1)n}E_n\) and the v-row by \(L_v=v_*!\varpi^{-(p^3+1)}C_v\). The quotient rows over the ambient field are
\[
Z_n=a+\sum_{r=1}^n H_{n,r}W_r,\quad H_{n,r}=E_{n-r}/E_n,\qquad
Z_v=a+C_v^{-1}W_v .
\]
For the three \(w\)-rows \(n\in\{1,p,p^2\}\), the checked value \(v_p(E_n)=-n\epsilon-v_p(n!)\) cancels the \(v_p(n!)\) contributed by the second variable's factorial. Thus
\[
v_p(L_n)=v_p((pn)!)-(p+1)n/(p^2-1)-n\epsilon
        =v_p((pn)!)-n=v_p(n!).
\]
The middle equality uses \(1/(p-1)+\epsilon=1\). The factorial identity \(v_p((pn)!)=n+v_p(n!)\) holds for every integer \(n\ge0\), since the multiples of \(p\) among \(1,\ldots,pn\) are exactly \(p,2p,\ldots,np\). Its use for the actual leading scales above is at \(n=1,p,p^2\).

For the \(v\)-row, both \(v_p((p^3)!)\) and \(v_p((p^3+1)!)\) equal \(p^2+p+1\) by the same factorial identity and \(p\nmid p^3+1\). This covers distinct places and the self-partner respectively. Hence \(v_p(L_v)=(p^2+p+1)-(p^3+1)/(p^2-1)-\epsilon=p^2\). The four absolute projection costs above \(u\) are \(0,1,p^2,p+1\) in the displayed order. [Elimination and rank](round142-independent-divisibility-rank.md)
