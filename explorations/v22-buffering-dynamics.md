# Arithmetic buffering dynamics and delayed cancellation

Round 57 develops Zeta's proposal to test the existing divisor orbits through scale evolution, delayed completion, and memory. The orbit grouping and the source are those of round 56. Put $W=-B_0$, $c=1+\gamma$, $A(t)=B_0(t)+ct$ for $t\ge1$, and extend these profiles by zero below one. The earlier bounds $t\le W(t)\le2t$, $W(t)=ct+O(1+\log t)$, and the exact source identity are used throughout. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 56 source and capacity](v22-arithmetic-buffering.md)

## Prime selection under the completion cost

Write $U_P=\prod_{p\mid P}(1+1/p)$, $V_P=\prod_{p\mid P}(1-1/p)$ and $r_P=V_P/U_P$. Appending $p$ multiplies the complete linear orbit ratio by $(p-1)/(p+1)$, a relative improvement $2/(p+1)$, and costs $\log p$ in the maximum completion delay. The logarithmic reduction per unit cost is $\log((p+1)/(p-1))/\log p$, decreasing in $p$. For a budget $\log P\le H$, the best complete-orbit ratio is achieved by the longest initial sequence of primes whose product fits. Indeed for any selection of $k$ primes, the first $k$ primes are componentwise smaller, so their product fits whenever that selection fits and their ratio is no larger. The optimum then uses the largest feasible $k$. For a prescribed set, taking its smaller primes first minimizes the intermediate ratios and the corresponding completion costs for every prefix of a given length. The final product is independent of the order. This optimization is for the complete leading-weight ratio.

For the primorial $P_y=\prod_{p\le y}p$, the prime number theorem and Mertens prime product give
$$
\log P_y\sim y,\qquad r_{P_y}
=\frac{\prod_{p\le y}(1-1/p)^2}{\prod_{p\le y}(1-1/p^2)}
\sim \frac{\zeta(2)e^{-2\gamma}}{(\log y)^2}.
$$
Consequently the ideal complete ratio under horizon $H$ is asymptotic to $\zeta(2)e^{-2\gamma}/(\log H)^2$ as $H\to\infty$. For actual weighted orbits at $x$ one may choose $y=\log x/(\log\log x)^3$. The round 56 error $O(x(1+\log P_y))$ is then smaller than the leading grouped absolute mass. The resulting ratio of grouped to original absolute mass is asymptotic to $\zeta(2)e^{-2\gamma}/(\log\log x)^2$. This example attains the leading complete-ratio scale with room for boundary error. Incomplete orbits can have accidental extra cancellation: for the linear weights on divisors of $6$, stopping at $3$ gives signed-to-unsigned ratio $1/11$, while completing at $6$ gives $1/6$. Thus the minimization for complete orbits gives no optimality claim over all incomplete physical orbits. [Round 56 boundary estimate](v22-arithmetic-buffering.md#an-arithmetic-capacity-from-complete-divisor-orbits)

At fixed $x$, adding a prime merges disjoint groups of the already present routes. In a group let $p_+$ and $p_-$ be its positive and negative charges. Its realized matched charge is $\min(p_+,p_-)$ and its absolute residual is $|p_+-p_-|$. Their exact accounting identity is $2\min(p_+,p_-)+|p_+-p_-|=p_++p_-$. Across a merge, the increase in matched charge equals half the drop in summed absolute residuals and is nonnegative by the triangle inequality. Summing increments telescopes; the same charge cannot be counted at two stages. Different orders can change intermediate residuals of the actual groups. The final grouping and its matched charge are independent of the order. This is a rearrangement of the original orbit grouping, with no extra cancellation process between final orbits. Lean verifies the two-charge and merge identities. [Lean accounting](../lean/RiemannResearch.lean)

## Exact pending and completed amounts for one prime

Fix a prime $p$ and use only squarefree base labels $q$ with $p\nmid q$. The positive charge of route $q$ is $a_q(x)=W(x/q)$ and that of route $pq$ is $b_q(x)=W(x/(pq))$. The routes have opposite signs. The first enters at $x=q$ and the second at $x=pq$. The delay is exactly $\log p$. Since $W(pt)\ge pt\ge2t\ge W(t)$, completion pairs the actual smaller charge $b_q$ against part of $a_q$. At the completion event the new leg contributes $W(1)=1$ and the old leg has revalued to $W(p)$. The new leg offsets the fraction $1/W(p)\sim1/(cp)$ as $p\to\infty$, with the old leg evaluated at that same event. For fixed $p$ the late-time fraction $b_q/a_q$ tends to $1/p$ as $x/q\to\infty$.

Define the pending count $N_p(x)$, pending active charge $Q_p(x)$, and realized matched charge $C_p(x)$ by
$$
N_p(x)=\sum_{x/p<q\le x}^{*}1,\qquad
Q_p(x)=\sum_{x/p<q\le x}^{*}a_q(x),\qquad
C_p(x)=\sum_{q\le x/p}^{*}b_q(x),
$$
where the star denotes the squarefree bases coprime to $p$. The count is also the sum of the known future birth charges of the missing legs, each of size one in physical coordinates. These future charges are separate from present capacity. The active unsigned charge, grouped absolute residual, and signed output are exactly
$$
\begin{aligned}
L(x)&=Q_p(x)+\sum_{q\le x/p}^{*}(a_q(x)+b_q(x)),\\
L_p(x)&=Q_p(x)+\sum_{q\le x/p}^{*}(a_q(x)-b_q(x))=L(x)-2C_p(x),\\
R(x)&=-\sum_{x/p<q\le x}^{*}\mu(q)a_q(x)
       -\sum_{q\le x/p}^{*}\mu(q)(a_q(x)-b_q(x)).
\end{aligned}
$$
Here $C_p$ is the actual current capacity already realized when combining disjoint pairs. These variables have pointwise definitions for noninteger as well as integer scales.

For $y>x$ the exact change in pending count is the number of starts $x<q\le y$ minus the number of completions $x<pq\le y$. With normalized log time this also gives the residence identity
$$
\int_0^U N_p(e^u)du
 =\sum_{q\le e^U}^{*}\min(\log p,U-\log q).
$$
For weighted flow use the Stieltjes differential of each right-continuous charge. In $dQ_p$, the entry at $q$ adds one, the exit at $pq$ removes $W(p^-)$, and the interior $q<x<pq$ has the full variation $d a_q(x)$. In $dC_p$, each completion adds one and the already completed legs revalue by $d b_q(x)$ for $x>pq$. These are identities of locally finite signed measures because only finitely many routes enter a bounded scale range. At $pq$ the raw total charge changes for this pair by $W(p)+1-W(p^-)$; its residual changes by $W(p)-1-W(p^-)$. Here $W(p)-W(p^-)=1-\log p$, so the instantaneous drop in this pair's absolute residual at completion is exactly $\log p$. It combines the one unit of new offset with the old leg's revaluation. The residual level after the event is still $W(p)-1$. Other routes' jumps add independently. In the $e^{-u/2}$ coordinates the same identities acquire the ordinary derivative of that prefactor. The variation need not be positive since $W$ has downward jumps at integers $n\ge3$.

The squarefree count coprime to $p$ is $\delta_p x+O(\sqrt x)$ with $\delta_p=p/((p+1)\zeta(2))$. This follows by summing $\mu(d)$ over $d^2\mid q$ and then excluding the multiples of $p$; the integer-part error and the absolutely convergent tail are $O(\sqrt x)$, uniformly in $p$. For fixed $p$,
$$
\begin{aligned}
N_p(x)&=\delta_p(1-1/p)x+O(\sqrt x),\\
Q_p(x)&=\delta_p x\int_1^p W(t)t^{-2}dt+O_p(\sqrt x),\\
C_p(x)&=\frac{c\delta_p}{p}x\log x+O_p(x).
\end{aligned}
$$
The second line follows by summation by parts against $W(x/q)$ on the pending interval, since $W$ has bounded variation on $[1,p]$. The third uses $W(t)=ct+O(1+\log t)$ and the squarefree harmonic sum. These estimates also describe growing $p$. For $2\le p\le x$, the pending-charge error is $O(\sqrt{xp}(1+\log p))$. The uniform squarefree remainder at $q=x/t$ is $O(\sqrt x/\sqrt t)$, and the endpoint charges and weighted total variation $\int_1^p |dW(t)|/\sqrt t$ are $O(\sqrt p(1+\log p))$ by the explicit slopes and jumps of $W$. The same harmonic calculation gives $C_p(x)=c\delta_p (x/p)\log(x/p)+O(x/p)$ uniformly. The pending integral is $c\log p+O(1)$ as $p$ grows. Hence for $p\asymp x^\theta$ with fixed $0<\theta<1$, pending active charge is of order $x\log p$, while realized matched charge is of order $(x/p)\log(x/p)$. In this regime the first is larger by order $p$. This comparison concerns absolute charge, independent of the signs of the bases. Over any fixed ratio interval $(x,bx]$, $b>1$, the leading start and completion counts are $\delta_p(b-1)x$ and $\delta_p(b-1)x/p$, respectively. Every individual waiting pair completes, but newly entering pairs keep the pending stock of linear size. The capacity stock and the active pending charge have different weight and age dependence. Neither their comparison nor eventual completion bounds the signed present energy.

The signed pending charge can be much smaller than the positive stock. Put $M_p(t)=\sum_{q\le t,\,p\nmid q}\mu(q)$. From $M(t)=M_p(t)-M_p(t/p)$ one gets $M_p(t)=\sum_{k\ge0}M(t/p^k)$, a finite sum. Splitting it at $t/p^k=\sqrt t$ and summing two geometric series gives $M_p(t)\ll t e^{-c_1 V(t)}$ uniformly in $p$, where $V(t)=(\log t)^{3/5}(\log\log t)^{-1/5}$ for large $t$, by the round 56 Mertens estimate and the trivial bound for the small arguments. Partial summation against $W(x/q)$ now gives
$$
\left|\sum_{x/p<q\le x,\,p\nmid q}\mu(q)W(x/q)\right|
 \ll x(1+\log p)^2 e^{-c_1 V(x/p)}
$$
for $x/p$ large, decreasing the fixed constant in the exponent if needed. The weighted variation is bounded by $x\int_1^p|dW(t)|/t$ plus endpoints. In particular for $p\le x^{1-\varepsilon}$ this supplies an unconditional subexponential saving in the signed stock, using actual cancellation of the bases. It is a Mertens-scale estimate and falls short of a square-root bound. [Round 56 classical Mertens input](v22-arithmetic-buffering.md#the-actual-source-and-its-spectrum)

For a fixed finite prime set, an orbit first enters at $q$ and is complete at $qP$. Its partially present routes enter at the fixed dates $qa$, $a\mid P$. Pending future birth charge can be counted as one per missing route in each entered orbit, while present matched charge is computed by the two-sign accounting above. This counts each route once. All present weights revalue between and at entry dates, with the same local Stieltjes accounting. [Round 56 orbit structure](v22-arithmetic-buffering.md#an-arithmetic-capacity-from-complete-divisor-orbits)

## The finite memory kernel and a stable frequency band

On the causal logarithmic line, $D_p=p^{-1/2}S_p$ with $S_pf(u)=f(u-\log p)\mathbf1_{u\ge\log p}$. The finite product has the exact signed kernel and multiplier
$$
M_P=\prod_{p\mid P}(I-D_p),\qquad
k_P=\sum_{d\mid P}\frac{\mu(d)}{\sqrt d}\delta_{\log d},
\qquad m_P(z)=\prod_{p\mid P}(1-p^{-1/2-z}).
$$
Distributing the product uses commutation of delays and unique factorization. Its support is in $[0,\log P]$, and on a horizon $U$ only terms with $\log d\le U$ can act. The total variation of the full measure is $\prod_{p\mid P}(1+p^{-1/2})$. Normalizing that absolute measure gives a product distribution on subsets, with independent inclusion probability $1/(1+\sqrt p)$ for $p\mid P$. This is an exact distribution of unsigned memory weights, with mean delay $\sum_{p\mid P}\log p/(1+\sqrt p)$. For $P=P_y$ this is asymptotic to $2\sqrt y$ by the prime number theorem and partial summation, while the longest delay is asymptotic to $y$. The signed kernel for all primes has locally finite total variation. Its exponentially tilted total variation is finite for real tilt greater than $1/2$, and diverges at and below $1/2$ already on prime atoms. Finite-horizon stabilization therefore gives no globally absolutely integrable kernel in the original norm.

On the full log line the same finite delays have frequency response $m_P(i\xi)$. Each factor has smallest modulus at zero phase. The exact minimum of the product is $\prod(1-p^{-1/2})$, attained at $\xi=0$. The supremum is $\prod(1+p^{-1/2})$, by the dense torus flow of the finitely many prime logarithms. With $p\le y$, the band $|\xi|\log y\le\pi/3$ gives $\cos(\xi\log p)\ge1/2$. Consequently
$$
|m_P(i\xi)|\le
  \exp\left(-c_0\sum_{p\mid P}p^{-1/2}\right)
$$
there for an absolute $c_0>0$, by $|1-ae^{-i\theta}|^2=1-2a\cos\theta+a^2$ and $a\le1/\sqrt2$. Frequencies outside this band can amplify, even for a single prime at phase $\pi$. Each finite factor is invertible on the causal energy space by its geometric series. Its inverse cost is at most $\prod(1-p^{-1/2})^{-1}$ for the product. To retain all original channels one can keep the delayed terms alongside their difference at each step, or use exact inversion at a fixed finite set. A varying $P$ has the same pointwise arithmetic routing, and the fixed-set Fourier multiplier calculation does not give a Fourier multiplier for that variable-set operation. [Round 55 phase and causal inverse tests](v22-arithmetic-renormalization-network.md#signed-möbius-routing-and-its-sharp-worst-case-gain)

## Additional cancellation on the actual centered source

Let $a(u)=e^{-u/2}A(e^u)$, with the original causal extension, and $a_P=M_P a$. The source has unweighted jump $\log n-1$ at integer $n\ge2$. Its initial jump is $\gamma$, which differs from the formula at $n=1$ by $c$. For the physical profile $A_P(x)=\sum_{d\mid P}\mu(d)A(x/d)$, the exact jump at integer $n\ge1$ is
$$
J_P(n)=
\begin{cases}
\log n-1,&(n,P)=1,\\
\log p,&\gcd(n,P)=p\text{ prime},\\
0,&\omega(\gcd(n,P))\ge2
\end{cases}
+c\mu(n)\mathbf1_{n\mid P}.
\tag{1}
$$
The jump of $a_P$ at $\log n$ is $J_P(n)/\sqrt n$. For the proof, sum $\mu(d)(\log(n/d)-1)$ over $d\mid\gcd(n,P)$ and add the initial correction when $d=n$. The constant cancels whenever the gcd is nontrivial. In the $\log d$ part, each prime's logarithm is multiplied by the alternating sum over the other prime factors. This is zero whenever that set is nonempty. Thus the first-order correction at a single shared prime is exactly $\log p$, and two shared primes cancel the jump except for the finite initial-source correction. This uses the actual source and is stronger than the linear leading-weight model, which has no such centered jumps. [Round 56 sawtooth expansion](v22-arithmetic-buffering.md#the-actual-source-and-its-spectrum)

As a consequence the squared small-translation modulus satisfies
$$
\|a_P(\cdot+h)-a_P\|_2^2
 = (1+o(1))\frac{\varphi(P)}{3P}\,
                h\bigl(\log(1/h)\bigr)^3
 \qquad(h\downarrow0).
\tag{2}
$$
This holds for fixed $P$ and uniformly for $P\le (\log(1/h))^b$ for any fixed $b>0$. To check it, truncate at $u_0=\log(1/(4h))$. The source bounds $|A(x)|\ll1+\log x$ and $|A'(x)|\ll1+\log x$ between integers give bounds for the removed squared tail and the squared smooth shift contribution of $O(4^{\omega(P)}h(1+u_0)^2)$. Indeed the damped sum has size at most $C2^{\omega(P)}(1+u)e^{-u/2}$, and its piecewise derivative is at most $C2^{\omega(P)}(1+u)e^{u/2}$. A terminal jump of the truncation costs no more than this error. Natural jump intervals of length $h$ below the cut are disjoint, and their squared norm is $h\sum_{n<e^{u_0}}J_P(n)^2/n$. The coprime integers supply $(\varphi(P)/P)u_0^3/3$ in this sum, up to error $O(2^{\omega(P)}(1+\log P)^3(1+u_0)^2)$, by finite inclusion–exclusion and integral comparison of the logarithmic harmonic sums. One may omit an endpoint at the cut at the cost of at most one jump square. The singly shared prime terms cost $O((\log P)^2(1+u_0))$ and the finitely many corrections cost $O(2^{\omega(P)}(1+\log P)^2)$, by (1). In the indicated range $P$ is a power of $\log(1/h)$, so $2^{\omega(P)}=(\log(1/h))^{o(1)}$ uniformly by $P\ge\omega(P)!$. Also $\varphi(P)/P\ge2^{-\omega(P)}$. The squared error bounds and their cross terms are therefore of lower order, giving (2).

Averaging (2) over shifts $0<h<1/T$ and using the Plancherel weight as in round 56 gives
$$
\int_{|\xi|>T}|\widehat a_P(\xi)|^2d\xi
 \ll_b \frac{\varphi(P)}P\frac{(1+\log T)^3}{T},
 \qquad P\le(\log T)^b .
\tag{3}
$$
The factor $\varphi(P)/P$ improves the previous source tail and gives the exact leading jump-energy factor in (2). For a primorial with $y$ of order $\log\log T$ within this budget it is of order $1/\log\log\log T$. This is a source-specific high-frequency estimate after the selected delays. The remaining signed routing to the final Chebyshev signal is outside (3).

For the linear component of the source, $M_P$ multiplies the normalized ramp $e^{u/2}$ by $V_P$ once $u\ge\log P$. Before completion, its coefficient is the exact truncated sum $\sum_{d\mid P,d\le e^u}\mu(d)/d$. On $[\log P,U]$ the absolute cross term between the filtered linear part and the filtered centered part is at most $O(cV_P 2^{\omega(P)}(1+U)^2)$ by the pointwise bound on $a_P$. The signed cross term after the remaining routes still needs arithmetic estimates. These formulas give separate control of the complete linear profile, centered jumps, and the finite-stage cross term. The full signed routing provides a consistency check. At an integer $n>1$, take all prime factors of $n$ in (1), since only divisors of $n$ can affect the jump there. The centered component then contributes $\Lambda(n)+c\mu(n)$ in physical coordinates, and the linear component contributes $-c\mu(n)$ at that same entry date. Their combined jump is exactly $\Lambda(n)$.

## Remaining arithmetic condition and noncircularity

The round 56 Volterra equation and the counterexamples of both signs for its general quadratic term remain valid. The finite memory stage gives a stable frequency band and the actual-source cancellations (1)–(3). Neither the residence count nor all future cancellations supply a Lyapunov estimate for present common-mode energy. The earlier perturbation can still have small local differences and growing common energy. It preserves the combinatorial route delays when the same Möbius relation is used, while changing the exact factorial source. The centered jump improvement uses the source's exact jump law rather than that perturbation or any conjectural Möbius rate.

The full transfer factors exactly into selected-prime delays and the remaining coprime routing, by unique factorization and locally finite convolution. The multiplier $m_P(z)$ has no zeros for $\Re z\ge0$, including any hypothetical off-line exponent $z=\rho-1/2$ in the detecting half-plane. A finite stage can suppress observable amplitudes and alter the tail, while exact reconstruction retains those poles and their information. For growing selections, the finite-horizon identities keep the remaining coprime routes and boundary terms. A limit of the complete ratio alone does not control them. The global upper bound for the actual Chebyshev energy is unchanged. The results here establish the delay stock and capacity, an optimal leading completion budget, and an additional cancellation on the genuine centered source without assuming a square-root Möbius rate or adding a second buffering layer. [Round 56 causal feedback](v22-arithmetic-buffering.md#exact-causal-feedback-and-its-sign-obstruction) · [Earlier common-mode test](v22-hierarchical-cell-energy.md#testing-the-common-mode) · [Round 42 detection criterion](v22-proof-audit.md)
