# Round 143 · Cross-tooth coefficients and support

## Actual domain

Use the positive rank-one level-one module \(L_1=\operatorname{standardData}(V,1)\) and its pinned jet scale \(J=P.\operatorname{jetScale}(s)\). Let \(R=\iota(\mathbb C)\cap O_{\mathbf C_p}\), with \(v(p)=1\), and take odd inert \(p\nmid dq_1\) and \(o=\operatorname{ord}_{q_1}(-p)>2\). The teeth are \(G=(\mathbb Z/q_1)^\times\), and \(g=-p\) acts by translation on \(G\). Reduced noncollision for the empty removed set is the subdomain where \(o_0=\operatorname{ord}_{q_0}(-p)\) is even. The arguments also allow reduced odd order. A local reduced collision candidate supplies no complete global Data or IsExceptional witness. [Accepted Round 142 extraction](round142-higher-partner-structure.md) · [Reduced collision criterion](prime-gearbox-collision-gear.md)

Choose a finite nonempty set \(S\subseteq G\) of \(N\) distinct starting teeth. Set \(w_i=z_i^p z_{gi}\), and use the same letters for the corresponding exponent vector when indexing coefficients. Observe the constant \(a\), the factorial-weighted raw rows \(b_i\) at \(w_i\) and \(d_i\) at \(pw_i\). Choose any set \(\mathcal P\) of \(M\) unordered pairs of distinct elements of \(S\), and include \(m_{ij}\) at \(w_i+w_j\) for those pairs. The coefficient caps below allow shared vertices and cross edges between the two starts. In the unmixed observations each coefficient is extracted on its own support, so adjacency causes no joint extraction requirement. Starts in the same full orbit and in distinct orbits are both allowed.

Write \(\rho=1/(p^2-1)\), \(\epsilon=1-1/(p-1)\), \(c=\varpi^{p+1}/p\), with \(v(\varpi)=\rho\). The actual fixed-scale jet \(F_f=\iota_*\operatorname{jetSeries}(J)f\) has the Round 141 ideal-valued normal form
\[
F_f(\varpi z)=U_f(z)\exp(Q),\qquad
Q=c\sum_{e>0\ {\rm odd},\,j\ge0}l'_{ej}\Gamma_e^{p^j}.
\]
Each coefficient of \(U_f\) belongs to \(a_* O_{\mathbf C_p}\), where one actual signed Fourier generator \(f_*\) attains \(a_*=a(f_*)\ne0\) and \(u=v(a_*)\). All \(l'_{ej}=\xi^{(p^e+1)p^j}\lambda\) come from the same inert unit and the fixed period rescaling \(\xi=\iota(P.\operatorname{periodFactor}(s))\). In particular, the constants used below are uniform across inputs and teeth. The exponent is used in characteristic zero. [Ideal-valued normal form](round141-first-partner-strictness.md) · [Pinned common coefficients and scale](round142-higher-partner-structure.md#domain-and-normalization)

## Exact extraction of low-baseline rows

On the support of one \(w_i\), the coordinate caps for \(pw_i\) are \((p^2,p)\). The reverse edge of \(\Gamma_1\) requires \(o\mid2\), and no \(e\ge3\) term fits the total degree \(p(p+1)<p^3+1\). Loops of \(\Gamma_1\) are excluded by \(o>2\). Thus the restricted exponential is \(\exp(C_0 w_i+C_1 w_i^p)\) to the required cap, with \(C_j=c l'_{1j}\) and \(v(C_j)=-\epsilon\). Put \(E_r=[w^r]\exp(C_0w+C_1w^p)\) for \(0\le r\le p\). In particular \(E_r=C_0^r/r!\) for \(r<p\), and \(E_p=C_0^p/p!+C_1\), with unique minimum at the first term, since \(v(C_1)-v(C_0^p/p!)=(p-1)\epsilon+1>0\). Let
\[
L=(p!)\,\varpi^{-(p+1)}C_0,\quad
D=(p^2)!\,p!\,\varpi^{-p(p+1)}E_p,\qquad
H=1/C_0,\qquad H_r=E_{p-r}/E_p.
\]
The factorial valuations give \(v(L)=0,\ v(D)=1,\ v(H)=\epsilon,\ v(H_r)=1+r\epsilon\) for \(1\le r\le p\). For example \(v((pn)!)=n+v(n!)\) follows by listing its multiples of \(p\); applying this at \(n=1,p\) and undoing the radius gives the asserted leading scales. With \(W_{i,r}=[rw_i]U_f\), the exact rows are
\[
 b_i/L=a+H W_{i,1},\qquad
 d_i/D=a+\sum_{r=1}^p H_r W_{i,r}.
\]
In particular the only remainder shared by these two projections on the same edge is \(W_{i,1}\). These formulas account for the repeated first-partner powers and the additional \(C_1\) term.

At the cap of \(w_i+w_j\), only the two starting vertices have exponents at least \(p\). Every other vertex has exponent at most one, so an unwanted first-partner edge must leave a vertex whose cap excludes it. The two starts each have exactly one outgoing edge, and their caps are at most \(p+1<2p\). Thus only \(w_i,w_j\) survive among the edges, and neither square fits. The terms of the exponent with \(j\ge1\) exceed \(2(p+1)\) because \(p>2\), as do all \(e\ge3\) terms. The quadratic exponential contributes \(C_0^2w_iw_j\) because the two orderings cancel \(2!\). Put
\[
L_{ij}=(w_i+w_j)!\,\varpi^{-2(p+1)} C_0^2 .
\]
For disjoint supports \(L_{ij}=L^2\). If one start is the partner of the other, there is a single shared vertex and the exponents are \(p,p+1,1\). Then \(L_{ij}=(p+1)L^2\), so \(v(L_{ij})=0\) in both cases. The raw row is
\[
 m_{ij}/L_{ij}=a+H(W_{i,1}+W_{j,1})+H^2 [w_i+w_j]U_f .
\]
The same \(W_{i,1}\) can occur in many mixed rows. Subtracting the two first rows with the indicated leading scales and adding the constant cancels both shared terms, with one distinct mixed coordinate as pivot. This argument uses the directed permutation and the bound on the caps. For three or more edges the same proof need not apply.

After canceling \(a\), then \(W_{i,1}\) in every first-Frobenius row via its own first row, and canceling the two shared terms in each mixed row, the absolute lower bounds on the remaining rows are
\[
 u,\quad (u+\epsilon)^{[N]},\quad
 (u+2\epsilon)^{[M]},\quad (u+2+2\epsilon)^{[N]}.
\]
Here brackets denote multiplicity. In raw units the multipliers are integral, for example the constant multiplier for \(d_i\) has valuation \(1\) and its first-row multiplier \(DH_1/(LH)\) has valuation \(2\). The mixed elimination multipliers are units. These are unitriangular operations over \(O_{\mathbf C_p}\). They can be approximated by unitriangular operations over \(R\) to precision above the largest displayed threshold after division by \(a_*\), using the density of the embedded algebraic numbers as in Round 142. The original raw projection baselines, attained simultaneously at \(f_*\), are \(u\) for the constant, first and mixed rows, and \(u+1\) for every first-Frobenius row. This follows from the strict valuations of the uneliminated errors after dividing by the leading scalars. [Actual independence](round143-cross-tooth-independence.md)

## Pinned local examples and exact controls

| \(d,s,p\) | \(q_1\) | Reduced order | Full order | Full orbits | Same-orbit separated pair | Distinct-orbit pair |
| --- | ---: | ---: | ---: | ---: | --- | --- |
| \(230999,1,13\) | 8981280 | 20 | 9720 | 192 | \(1,8979083\) | \(1,13\) |
| \(230999,1,479\) | 8981280 | 15 | 1215 | 1536 | \(1,6854401\) | \(1,13\) |
| \(46199,0,10559\) | 4490640 | 3 | 243 | 3840 | \(1,3603601\) | \(1,13\) |

The script checks primality, the pinned discriminant congruence, inertness, \(p\nmid dq_1\), full orbit data and the exact support cap for adjacent starts and for both displayed pairs. For either displayed pair take \(N=2,M=1\), giving six actual rows with normalized residue rank one and relative determinant gap in \([2+8\epsilon,10]\). For the first and mixed rows together, four rows have baseline \(u\), and three local directions are lost relative to their scalar projection box before the first threshold \(u+\epsilon\). The pairs in different orbits and in the same orbit both enjoy this conclusion. The first line is a noncollision control; the other two are local collision candidates. The exact arithmetic controls retain the full characteristic-zero finite-cap exponential with its ordinary powers and factorials before checking the isolation formulas. They use synthetic coefficients on small cycles to test the formulas. No actual translated theta coefficients or numerical value of \(u\) were computed. [Exact script](../scripts/round143_cross_tooth.py)
