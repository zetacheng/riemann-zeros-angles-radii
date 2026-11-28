# Arithmetic buffering and the signed causal equation

Round 56 records Zeta's acid–base buffer analogy and question about intrinsic arithmetic self-regulation. Let $R(x)=\psi(x)-x$, $X(u)=e^{-u/2}R(e^u)$, and $U=\log Y$. For the causal formulas take the signal on $u\ge0$ and extend by zero to the left. The actual energy starts at $\log2$, so this convention changes it by a fixed finite term. The source, active signal, and all signed details use the reconstruction of round 55. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 55 arithmetic network](v22-arithmetic-renormalization-network.md)

## The actual source and its spectrum

Write $c=1+\gamma$ with Euler's constant $\gamma$, and
$$
B_0(t)=\log(\lfloor t\rfloor!)-t H_{\lfloor t\rfloor},
\qquad A(t)=B_0(t)+ct,\qquad W(t)=-B_0(t),
$$
for $t\ge1$, with all three profiles zero on $0<t<1$. The signed inversion is $R(x)=\sum_{d\le x}\mu(d)B_0(x/d)$ for $x\ge1$. As $H_{k-1}\ge\log k\ge H_k-1$ by integral comparison, summing these bounds to $n=\lfloor t\rfloor$ gives $t\le W(t)\le2t$. More precisely, Stirling's formula and the harmonic expansion with $n=t-\{t\}$ give
$$
A(t)=\tfrac12\log(2\pi)+\bigl(\tfrac12-\{t\}\bigr)(\log t-1)+O(t^{-1}).
\tag{1}
$$
Between integers $A'(t)=c-H_{\lfloor t\rfloor}$, and the jump at integer $n\ge2$ is $\log n-1$. The centered part has a prescribed sawtooth and logarithmic amplitude. Neither the sign of $B_0$ nor (1) supplies a sign for products of the shifted centered parts at different scales.

For $\mathcal M f(s)=\int_1^\infty f(x)x^{-s-1}\,dx$, absolute convergence and integration of the two summatory functions give
$$
\mathcal M B_0(s)
 =-\frac{\zeta'(s)}s-\frac{\zeta(s)}{s-1},\qquad
\mathcal M R(s)=\frac{\mathcal M B_0(s)}{\zeta(s)}
 =-\frac{\zeta'(s)}{s\zeta(s)}-\frac1{s-1}
 \quad (\Re s>1).
\tag{2}
$$
For the second source term, $\int_n^\infty x^{-s}dx/n=n^{-s}/(s-1)$, which accounts for its denominator. The source pole at $s=1$ has residue $-c$, and the zero of $1/\zeta$ cancels it. By (1), $\mathcal M A(s)$ is holomorphic for $\Re s>0$. After removing $\frac12\log(2\pi)/s$ it is holomorphic for $\Re s>-1$, since $\tfrac12-\{t\}$ has a bounded primitive and integration by parts against $(\log t-1)t^{-s-1}$ gives a locally uniformly absolutely convergent integral. The $O(t^{-1})$ term also converges on that half-plane. At a nontrivial zero $\rho$ of order $m$, the source in (2) has exactly order $m-1$, coming from the derivative term. The transfer cancels $m-1$ orders but leaves a simple pole of residue $-m/\rho$. Thus the exact source helps cancel the main pole, while any hypothetical off-line pole of the actual Chebyshev wave remains detectable. The Mellin variable for the half-weighted wave in log time is $s=1/2+z$.

A finite-horizon comparison separates the true source from the worst-case gain in round 55. Let $a(u)=e^{-u/2}A(e^u)$ on $u\ge0$ and zero otherwise. This belongs to $L^2$. Under causal Möbius transmission the linear input $e^{u/2}$ on $u\ge0$ gives $e^{u/2}S(e^u)$, with $S(x)=\sum_{d\le x}\mu(d)/d$. The unconditional Mertens estimate $M(x)\ll x e^{-c_1 V(x)}$, $V(x)=(\log x)^{3/5}(\log\log x)^{-1/5}$, and partial summation give $S(x)\ll e^{-c_2 V(x)}$. Here $\sum_{d\ge1}\mu(d)/d=0$ follows by the same convergence and the real limit of $1/\zeta(s)$ at $1$.

For the response to $A$, split $\sum_{d\le x}\mu(d)A(x/d)$ at $D=\lfloor\sqrt x\rfloor$. The small-divisor sum is $O(\sqrt x\log(2x))$. On $d>D$ apply summation by parts to the bounded-variation weight $A(x/d)$. The endpoint terms are $O(x\log(2x)e^{-c_1 V(D)})$. The variation term is bounded by a constant times
$$
x e^{-c_1 V(D)}\int_{1^-}^{x/D}\frac{|dA(t)|}{t}
 \ll x e^{-c_1 V(D)}(1+\log x)^2 .
$$
The integral includes both the smooth derivatives and the jumps described above; endpoint choices at jumps change the integration-by-parts bound by at most including their absolute variations. Thus the centered response is $O(xe^{-c_3 V(x)})$. Its squared norm in the Chebyshev energy on $[1,Y]$ is $O(Y e^{-c_4 V(Y)})$, since $V$ varies slowly on a logarithmic scale and the derivative of $x e^{-c_4 V(x)}$ is eventually comparable to $e^{-c_4 V(x)}$. The full input $e^{-u/2}B_0(e^u)$ has norm comparable to $e^{U/2}$ on $[0,U]$, and its actual output/input norm ratio is $O(e^{-c_5 V(e^U)})$. For the centered input the norm ratio is at most $O(e^{U/2-c_5 V(e^U)})$, compared with worst-case $e^{U/2}$. These estimates are consequences of classical Mertens cancellation and do not improve the previously recorded unconditional upper bound for the whole energy. They do quantify the source-specific gain without treating the two types of input as arbitrary horizon signals. [Round 44 Mertens input](v22-chebyshev-low-frequency.md#what-the-möbius-and-prime-power-identities-cancel) · [Round 55 worst-case gain](v22-arithmetic-renormalization-network.md#signed-möbius-routing-and-its-sharp-worst-case-gain)

For ordinary low log frequencies the finite shared-source multiplier has a uniform upper bound. The same Mertens estimate and partial summation give
$$
\left|\sum_{d\le D}\mu(d)d^{-1/2-i\xi}\right|
 \ll (1+|\xi|)\sqrt D\,e^{-c_6 V(D)} .
$$
Indeed the endpoint term costs $|M(D)|/\sqrt D$, and the derivative contributes $(1+|\xi|)\int_1^D |M(t)|t^{-3/2}dt$, which has the same size by differentiating $\sqrt t\,e^{-c_6 V(t)}$ for large $t$. Thus on $|\xi|\le e^{c_6 V(D)/2}$ the multiplier is smaller by an exponential in $V(D)$ than the worst-case norm from round 55. The bound in this band still grows with $D$; in particular it provides no uniform control of the $\xi=0$ component.

There is also an unconditional high-frequency bound on the centered input:
$$
\int_{|\xi|>T}|\widehat a(\xi)|^2d\xi
 \ll \frac{(1+\log T)^3}{T},\qquad T\ge2 .
\tag{3}
$$
To see it, for $0<h\ll1$ truncate at $u=L_h=\log(1/(4h))$. The squared norm of the removed tail is $O(h(1+\log(1/h))^2)$. On the truncated support, the smooth derivative is $O((1+u)e^{u/2})$, so its shift difference at lag $h$ has squared norm $O(h^2 e^{L_h}(1+L_h)^2)$ by the integral Cauchy–Schwarz inequality. Jump intervals of length $h$ at the points $\log n\le L_h$ are disjoint because consecutive such points are separated by more than $h$. Their squared shift contributions sum to $O(h\sum_{n\le 1/(4h)}(1+\log n)^2/n)$, including the initial jump. The artificial terminal jump adds $O(h|a(L_h^-)|^2)$ even if its interval overlaps a genuine jump. Hence $\|a(\cdot+h)-a\|_2^2\ll h(1+\log(1/h))^3$. Average the Plancherel weight for $0<h<1/T$, which is bounded below by a positive constant for $|\xi|>T$, to obtain (3). For the truncated shared-source operator $L_D$ of round 55, the centered input above $T$ contributes squared norm $O(D(1+\log T)^3/T)$, also after restriction to any output horizon. Taking $D=\lfloor e^U\rfloor$ and $T=e^U(1+U)^b$, $b>3$, makes this contribution small. This comparison uses a full-line Fourier decomposition of the centered input with both channels retained. It controls the extreme tail that could support phase resonance; it gives no bound for the transfer on the remaining low-frequency band.

## An arithmetic capacity from complete divisor orbits

Let $P$ be a squarefree product of selected primes with $1\le P\le x$. Write a squarefree routing index uniquely as $d=qa$, where $(q,P)=1$ and $a\mid P$. Each orbit consists of the terms $a\mid P$ with $qa\le x$. It is complete if $q\le x/P$. For general multiplicative weights $a^{-\sigma}$ with $\sigma>0$, the signed and unsigned sums on a complete orbit are
$$
\prod_{p\mid P}(1-p^{-\sigma}),\qquad
\prod_{p\mid P}(1+p^{-\sigma}).
$$
Lean verifies both finite product identities. The unweighted subset signs cancel for any nonempty complete prime set. Even for $P=6$, at $\sigma=1$ the signed mass is $1/3$ and the unsigned mass is $2$, so equal parity counts do not imply weighted balance. A truncated unweighted example is $n=30$ with divisor cutoff $5$: the terms $1,2,3,5$ give signed sum $-2$ even though the full sum is zero. [Finite Lean identities](../lean/RiemannResearch.lean)

The linear part $ct$ of the charge contributes $c x/d$ on route $d$. Set
$$
U_P=\prod_{p\mid P}(1+1/p),\quad V_P=\prod_{p\mid P}(1-1/p),
\quad r_P=V_P/U_P .
$$
Define the available capacity to be the smaller of the two parity classes of the **leading reference weights in each complete orbit**, summed over those orbits:
$$
C_P(x)=\frac{c x}{2}(U_P-V_P)
       \sum_{\substack{q\le x/P\\(q,P)=1}}\frac{\mu(q)^2}{q}.
\tag{4}
$$
Every factor in (4) is specified by the selected primes and the known linear coefficient of the source. It uses neither the Chebyshev fluctuation nor a target energy bound. For a complete orbit with squarefree $q$, twice its capacity is the unsigned leading mass removed by combining its opposite signs. With a single prime $p$ the pairing is $q\leftrightarrow pq$. For the actual profile $W(pt)\ge pt\ge 2t\ge W(t)$, so the smaller charge is exactly the multiplied route's $W(t)$. The actual local capacity is then $\sum_{q\le x/p,\,(q,p)=1}\mu(q)^2W(x/(pq))$, computed before any signed global sum. It differs from (4) with $P=p$ by $O(x)$, and the leading surviving fraction is $(p-1)/(p+1)$. The cut-off orbits require explicit treatment.

Define the total absolute charge before combining and the absolute charge of the resulting signed orbits by
$$
L(x)=\sum_{d\le x}\mu(d)^2W(x/d),\qquad
L_P(x)=\sum_{\substack{q\le x\\(q,P)=1}}\mu(q)^2
       \left|\sum_{\substack{a\mid P\\qa\le x}}\mu(a)W(x/(qa))\right|.
$$
Uniformly in $P$,
$$
L(x)=\frac{c}{\zeta(2)}x\log x+O(x),\qquad
L_P(x)=r_P L(x)+O\bigl(x(1+\log P)\bigr).
\tag{5}
$$
Indeed $W(t)=ct+O(\log(2t))$ from (1). The total variation in all weights on replacing $W$ by its linear part is $O(\sum_{d\le x}\log(2x/d))=O(x)$; the same error bound works after grouping and taking absolute values. The unsigned harmonic sum follows by partial summation of $\sum_{n\le x}\mu(n)^2=x/\zeta(2)+O(\sqrt x)$, itself obtained by the squarefree divisor identity. On complete orbits the ratio $r_P$ is exact for their leading weights, and incomplete orbits have $d\ge q>x/P$, with total mass $O(x(1+\log P))$. The same comparison gives $L(x)-L_P(x)=2C_P(x)+O(x(1+\log P))$. This proves (5) and quantifies what the complete-orbit capacity accounts for. In particular for fixed $P$, complete orbit cancellation removes an asymptotic fraction $1-r_P$ of the unsigned mass. This is $2/3$ with $P=2$.

For $P=\prod_{p\le y}p$, $y=(\log x)^{1/2}$, Chebyshev's upper bound gives $\log P\ll y$ and the classical Mertens prime product gives $r_P\ll (\log y)^{-2}$, since $(1-1/p)/(1+1/p)=(1-1/p)^2/(1-1/p^2)$. Thus $L_P(x)\ll x\log x/(\log\log x)^2$. There is a boundary obstruction to any square-root-scale upper bound by this absolute grouping. Whenever all primes dividing $P$ are at most $x/2$, primes $q\in(x/2,x]$ are singleton orbits with weight $W(x/q)\ge1$. The prime number theorem gives $L_P(x)\gg x/\log x$ from these orbits alone. Moreover they all have the same outer sign $\mu(q)=-1$. The actual output is the signed sum across orbits, $R(x)=-\sum_{q}\mu(q)\sum_{a}\mu(a)W(x/(qa))$. It can be much smaller than $L_P$ only through cancellation between different orbits. The capacity in (4) controls within-orbit leading mass, while the boundary lower bound quantifies its limitation. It does not give a lower bound for $|R(x)|$. [Round 55 signed routing](v22-arithmetic-renormalization-network.md#signed-möbius-routing-and-its-sharp-worst-case-gain)

The positive and negative charges $P_+(x)=\sum_{\mu(d)=1}W(x/d)$ and $P_-(x)=\sum_{\mu(d)=-1}W(x/d)$ give $R=P_- -P_+$. Treat them as two auxiliary channels. The orthogonal sum-and-difference transform, dividing both outputs by $\sqrt2$, preserves their two-channel energy and is self-inverse. It retains the common charge and the signed difference. The physical energy is the square of the signed difference, with its actual cross term. The auxiliary rotation may be composed with the round 55 network, carrying both channels and the boundary contributions so there is no inverse loss or artificial attenuation.

## Exact causal feedback and its sign obstruction

On $L^2([0,U])$, let $S_d f(u)=\mathbf1_{u\ge\log d} f(u-\log d)$. The round 55 inverse gives the actual causal equation
$$
b=X+K_U X,\qquad
K_U=\sum_{2\le d\le e^U}d^{-1/2}S_d,\qquad
b(u)=e^{-u/2}B_0(e^u).
\tag{6}
$$
This is a finite-delay Volterra or renewal-type equation on each horizon, with the sign in $X=b-K_UX$ specified by exact inversion. The delay measure is positive, but its quadratic form is not sign definite. For $0<\epsilon<\tfrac12\min(\log2,\log(3/2))$ and $U\ge\log2+\epsilon$, use $f_\pm=\mathbf1_{[0,\epsilon]}\pm\mathbf1_{[\log2,\log2+\epsilon]}$. The only contributing delay in $\langle f_\pm,K_Uf_\pm\rangle$ is $\log2$, so the value is $\pm\epsilon/\sqrt2$. A feedback sign in a delayed update therefore gives no general sign for the Lyapunov cross term of its response. The exact energy identity is
$$
\|b\|^2=\|X\|^2+\|K_U X\|^2+
                   2\operatorname{Re}\langle X,K_U X\rangle .
$$
On the actual wave, the cross term is a weighted two-window arithmetic correlation. A useful negative-feedback inequality would have to provide an independent sign and magnitude for an appropriate blockwise pairing, together with an independently small injection. The raw source on the right already has squared norm of order $e^U$. The cumulative energy is nondecreasing, so a damping inequality intended for this purpose must concern a block or another observable with a proved reconstruction estimate.

For comparison, tilt both channels by $e^{-(\sigma-1/2)u}$ for $\sigma>1$. The delay weights become $d^{-\sigma}$ and their total mass is $\zeta(\sigma)-1$. This is also the $L^2$ norm of the causal delay sum on the half-line: the triangle inequality gives the upper bound, and unit-normalized long constant functions give the lower bound for every fixed finite collection of delays before letting the collection grow. A small-gain argument based on this norm works when $\zeta(\sigma)-1<1$. Exact inversion on that tilted space already follows for every $\sigma>1$ from the absolutely summable coefficients $\mu(d)d^{-\sigma}$. Both stability statements are about the damped norm, where the direct pole test is automatic. Recovering the original wave requires removal of the tilt, whose possible horizon gain is $e^{(\sigma-1/2)U}$.

For example, if block energies obeyed $E_{j+1}\le(1-\kappa)E_j+J_j$ with a fixed $0<\kappa\le1$ and $0\le J_j\ll (1+j)^A$ for $A\ge0$, iteration of the geometric kernel would give $E_j\ll (1+j)^A$ and hence the round 42 polynomial cumulative bound. This implication would make simultaneous uniform damping and polynomial injection a substantial arithmetic result. Neither estimate follows from (6) or the capacities (4). Similarly, assuming $S(x)\ll x^{-1/2}\log^A(2x)$ to control the linear mode in (2) would already exclude off-line zeros: $(s-1)\int_1^\infty S(x)x^{-s}dx$ would continue $1/\zeta(s)$ holomorphically to $\Re s>1/2$. The same warning applies to assuming a square-root Mertens bound with a fixed logarithmic loss. These are sufficient conditions for RH; no reverse fixed-logarithmic bound is used. [Round 42 criterion](v22-proof-audit.md)

## Comparisons and perturbation tests

Selberg's symmetry formula combines $\Lambda(n)\log n$ with $\Lambda*\Lambda$; at the coefficient level their sum equals $\mu*(\log^2)$. Its transform is $F^2-F'$ for $F=-\zeta'/\zeta$. This is a second-order convolution identity, and its leading pole vanishes at simple zeros. It differs from the causal inverse in (6), whose actual output preserves every nontrivial zero pole by (2). Classical Möbius cancellation is used in the source-specific upper bound above. The pair and orbit calculations instead quantify arithmetic capacity and the unavoidable boundary sector before inter-orbit cancellation. The renewal and Volterra viewpoints supply the causal order of the equations; feedback and Lyapunov estimates would require a sign condition which is absent on general input. [Selberg's elementary proof and symmetry formula](https://www.math.lsu.edu/~mahlburg/teaching/handouts/2014-7230/Selberg-ElemPNT1949.pdf) · [Round 52 higher convolution](v22-higher-arithmetic-convolution.md#convolution-powers-generalized-weights-and-connected-terms)

The rounds 45–55 perturbation still has small local differences, large common energy, and the same unweighted identities for the auxiliary $\mu$. It changes the exact source: if its residual is $\widetilde R$, the actual right side for it in the unnormalized renewal equation is $B_0(t)+\sum_{n\le t}(\widetilde R(t/n)-R(t/n))$. This distinction is enforced by $\Lambda*\mathbf1=\log$. A second diagnostic isolates which properties of $B_0$ matter. Alter $B_0$ by a small smooth pulse supported strictly inside $(1,2)$, keeping $-B_0$ between $t$ and $2t$ there by using a nonpositive pulse of sufficiently small amplitude. This preserves the full large-$t$ asymptotic, (3) for the centered input, and the leading capacity (4). For any proposed off-line zero $\rho$, the pulse can have nonzero Mellin transform there: choose narrow support so that $t^{-\rho-1}$ varies by less than half its modulus at an interior point. Its signed response has a pole from division by $\zeta$. This is a conditional diagnostic of the information lost by replacing the exact source with generic sign, asymptotic, or spectral-tail bounds; it makes no assumption about the existence of such a zero. Finally the phase-aligned worst cases of round 55 are arbitrary input modes, while the true centered input satisfies (3). Neither tail control nor within-orbit cancellation proves a bound for its signed low-frequency output. [Earlier perturbation and common energy](v22-hierarchical-cell-energy.md#testing-the-common-mode)

This round supplies an independent arithmetic capacity with a quantitative boundary obstruction, an exact source-spectrum calculation and gain comparisons, and an explicit failure of automatic damping for the causal equation. The unconditional whole-energy bound remains the one recorded in round 43. In the retained-cell network the missing estimate is a signed inter-orbit pairing, including the common low-frequency channel. [Whole-energy benchmark](v22-chebyshev-energy.md#unconditional-bound-for-the-whole-energy)
