# Compensated low-frequency Chebyshev energy

Round 44 studies the actual residual $R(x)=\psi(x)-x$ from v22 §25. Write $\mathcal E(Y)=\int_2^Y |R(x)|^2x^{-2}\,dx$, and use the round 43 taper $f_Y(u)=\chi(e^u/Y)e^{-u/2}R(e^u)$, where $\chi$ equals $1$ below $1$, decreases linearly to $0$ at $2$, and vanishes thereafter. All estimates in the first three sections are unconditional. [Round 43 arithmetic setup](v22-chebyshev-energy.md)

## Frequency intervals and short-interval variance

For $U\ge1$, set $h=1/(2U)$, $q=e^h$, and $\delta=q-1\asymp U^{-1}$. On $U\le |t|\le2U$ the multiplier $|e^{ith}-q^{-1/2}|$ is bounded below by $\sin(1/2)$. Thus Plancherel gives a bound for the band energy by a constant times $\|f_Y(\cdot+h)-q^{-1/2}f_Y\|_2^2$. At $x=e^u$ the exact difference is
$$
q^{-1/2}x^{-1/2}\big\{
 \chi(qx/Y)[R(qx)-R(x)]+[\chi(qx/Y)-\chi(x/Y)]R(x)
\big\}.
$$
The first term uses the short-interval prime mass *after* subtracting the continuous mass $(q-1)x$. The second accounts for moving the taper. Its squared norm is at most
$O(Y U^{-2}\exp[-c_0F(\log Y)])$ by the quantitative prime number theorem from round 43. Indeed the cutoff difference is $O(U^{-1})$, its support lies in $[Y/q,2Y]$, and both $R(x)/x$ and its bound are evaluated on this fixed multiplicative neighborhood of $Y$. Here $F$ is the function defined in the round 43 note.

For the first term use the multiplicative form of the Selberg integral
$$
J(Z,\delta)=\int_Z^{2Z}|\psi((1+\delta)x)-\psi(x)-\delta x|^2\,dx.
$$
The classical Saffari–Vaughan bound, using the density exponent $12/5$, gives
$$
J(Z,\delta)\ll_\varepsilon \delta^2 Z^3 e^{-c_\varepsilon S(Z)},\qquad
S(Z)=\left(\frac{\log Z}{\log\log Z}\right)^{1/3},\qquad
Z^{-5/6+\varepsilon}<\delta\le1 .
$$
Use this for blocks with $Z\ge Y^{3/4}$, $\varepsilon=1/12$, and $1\le U\le T_0(Y)=\sqrt{Y\log(2Y)}$. For large $Y$ the entire range satisfies $\delta\gg Y^{-1/2}/\sqrt{\log(2Y)}>Y^{-9/16}\ge Z^{-3/4}$. Dividing the bound on each block by $Z^2$ converts it to the energy weight. Summing the block lengths gives $O(Y)$, and $S(Z)\gg S(Y)$ throughout these blocks. [Saffari and Vaughan, §6](https://www.numdam.org/articles/10.5802/aif.649/) · [Use of Lemma 5 in Languasco and Zaccagnini, pp. 358–359](https://www.impan.pl/shop/publication/transaction/download/product/82818)

For the rest of the range, $0<x<A=Y^{3/4}$, put $P(x)=\sum_{x<n\le qx}\Lambda(n)$. Cauchy–Schwarz on the integers in the interval gives $P(x)^2\le(\delta x+1)\sum_{x<n\le qx}\Lambda(n)^2$. A given $n$ can enter only for $x\in[n/q,n)$. Integrating $x^{-2}$ over that interval gives $\delta/n$; integrating $x^{-1}$ gives $\log q\le\delta$. Therefore
$$
\int_0^A \frac{|P(x)-\delta x|^2}{x^2}\,dx
\ll
\delta\sum_{n\le qA}\frac{\Lambda(n)^2}{n}
+\delta^2\sum_{n\le qA}\Lambda(n)^2+\delta^2 A
\ll \delta(\log(2Y))^2+\delta^2 A\log(2Y).
$$
The last term is absorbed by $\delta^2 Y e^{-c S(Y)}$ for large $Y$. With the taper term this proves the band estimate
$$
\boxed{\int_{U\le |t|\le 2U}|\widehat f_Y(t)|^2\,dt
\ll \frac{(\log(2Y))^2}{U}+\frac{Y}{U^2}e^{-c S(Y)}
\quad (1\le U\le T_0(Y)).}
$$
Compared with round 43, the loss $Y\log(2Y)/U^2$ is replaced by $Y e^{-c S(Y)}/U^2$ on these bands. Summing the geometric series and using round 43 above $T_0$ gives $O(1)$ total energy above
$$
T_1(Y)=\sqrt Y\,e^{-c_1 S(Y)}
$$
for some $0<c_1<c/2$. This is still a cutoff tending to infinity. More generally, starting at $T=Y^\gamma$ for fixed $0<\gamma\le1/2$ leaves a tail of size $O(1+(\log(2Y))^2Y^{-\gamma}+Y^{1-2\gamma}e^{-cS(Y)})$. The estimate uses cancellation in the second moment of compensated *increments*, supplied by the unconditional short-interval theorem.

For $1\le U\le T_1$, the smaller of the new band estimate and the round 43 bound for the whole energy applies. On $|t|\le1$ the latter bound still applies. A shift with $h\ll1$ has multiplier of size $h$ in this band, so recovering the band from shorter increments costs $h^{-2}$ and consumes the $\delta^2$ gain in the variance. On the narrower $|t|\le 1/\log Y$, the pointwise inequality $|\widehat f_Y(t)|\le\|f_Y\|_1\ll\sqrt Y\,e^{-DF(\log Y)}$ saves an extra factor $1/\log Y$ after integration. The $L^1$ estimate follows by integrating the round 43 prime number theorem bound with weight $x^{-1/2}dx$. For large $x$, the derivative of $\sqrt x\,e^{-DF(\log x)}$ is at least $\tfrac14x^{-1/2}e^{-DF(\log x)}$ since $F'(\log x)\to0$. None of these bounds shows that any specific low band actually dominates. The unresolved estimate is now a polylogarithmic bound for $|t|\le T_1(Y)$.

## What the Möbius and prime-power identities cancel

Let $\mathbf 1(n)=1$, let $\varepsilon$ be the identity for Dirichlet convolution, and put $\ell(n)=\log n$. The identity $\ell=\mathbf1*\Lambda$ follows by summing the weights of all prime powers dividing $n$. Since $\mu*\mathbf1=\varepsilon$, it gives $\Lambda=\mu*\ell$. In a short interval this is the exact finite decomposition
$$
\psi(qx)-\psi(x)=\sum_{d\le qx}\mu(d)
    \sum_{x/d<j\le qx/d}\log j .
$$
For $D\le x$ the small-divisor part has a continuous approximation, uniformly for $1<q\le2$:
$$
\sum_{d\le D}\mu(d)\sum_{x/d<j\le qx/d}\log j
=\int_x^{qx}\left[\log v \sum_{d\le D}\frac{\mu(d)}d
       -\sum_{d\le D}\frac{\mu(d)\log d}d\right]dv+O(D\log(2x)).
$$
The error follows by comparing the increasing function $\log z$ to its unit-cell integrals, including the two endpoints. The identity exhibits the continuous term directly. Its coefficients are signed Möbius sums. The two completed coefficients are $0,-1$, obtained from $1/\zeta(s)$ and its first derivative at $s=1$ using an unconditional estimate $M(z)=\sum_{d\le z}\mu(d)\ll z e^{-aV(z)}$, where $V(z)=(\log z)^{3/5}(\log\log z)^{-1/5}$. Partial summation gives tails $O(e^{-a'V(D)})$ for any fixed $0<a'<a$ and justifies taking the limits through real $s\downarrow1$. For example, once $z$ is large, the integral of $e^{-(a-a')V(z)}(1+\log z)/z$ converges, so the extra logarithm from the first derivative is harmless. In particular, for $x\asymp Z$ and $D=Z^\eta$, $0<\eta<1$ fixed, this part gives $(q-1)x$ with error
$$
O_\eta\big((q-1)Z\,e^{-c_\eta V(Z)}+D\log Z\big).
$$
The missing piece is the large-divisor part. With $M(v)=\sum_{d\le v}\mu(d)$ for real $v$, it becomes exactly
$$
\sum_{2\le j\le qx/D}(\log j)
\left[M(qx/j)-M\big(\max(D,x/j)\big)\right].
$$
The global bound for $M$ does not capture cancellation between these correlated signed increments at the required scale. Writing $\Delta_j(x)$ for the bracket, set to zero when $qx\le jD$, the squared integral of this sum over $[Z,2Z]$ is
$$
\sum_{2\le j,k\le 2qZ/D}(\log j)(\log k)\int_Z^{2Z}\Delta_j(x)\Delta_k(x)\,dx .
$$
An independent improvement via Möbius inversion would need control of these weighted correlations, including $j\ne k$, or an argument bounding the signed sum before squaring. Bounds on individual global Mertens sums do not supply that estimate. The related finite Vaughan split, for positive cutoffs $D,H$, is
$$
\Lambda=\mu_{\le D}*\ell+\Lambda_{\le H}
         -\mu_{\le D}*\mathbf 1*\Lambda_{\le H}
         +\mu_{>D}*\mathbf1*\Lambda_{>H}.
$$
It follows by splitting $\mu*\ell$ and then using $\mu*\mathbf1=\varepsilon$ on the small-$\Lambda$ factor. It gives a bilinear target for the remaining correlations. The short-interval theorem above also bounds the squared large-divisor sum on $[Z,2Z]$ by $O(\delta^2 Z^3e^{-cS(Z)})$ when $D=Z^{1/5}$ and $Z^{-3/4}<\delta\le1$. To see this, subtract the small-divisor approximation from the compensated increment and apply the square triangle bound. Its squared rounding error costs $O(Z^{7/5}(\log Z)^2)$, absorbed by the Selberg bound because $\delta^2Z^3>Z^{3/2}$. The small-divisor exponential error is stronger than the Selberg saving. This bound for the large-divisor sum uses the already-supplied short-interval cancellation. [Lee and Leong, unconditional estimates for $M$](https://arxiv.org/abs/2208.06141)

For prime powers, let $\vartheta(x)=\sum_{p\le x}\log p$. Then
$$
\psi(x)-\vartheta(x)=\vartheta(\sqrt x)+O(x^{1/3}\log(2x)).
$$
The error bounds all exponents at least $3$ using $\vartheta(z)\ll z$ and at most $O(\log(2x))$ admissible exponents. The classical quantitative prime number theorem for $\vartheta$ gives
$$
e^{-u/2}[\psi(e^u)-\vartheta(e^u)] = 1 + e(u),
\qquad e\in L^2([\log 2,\infty)).
$$
Indeed $\vartheta(e^{u/2})e^{-u/2}-1$ has the prime number theorem exponential decay, and the higher powers give $O(e^{-u/6}(1+u))$. The deterministic square contribution in the tapered profile is $\chi(e^u/Y)\mathbf1_{u\ge\log 2}$. Its $L^2$ energy is $\log Y+O(1)$, and its Fourier transform is $O(\min(\log(2Y),1/|t|))$ by total variation. In particular its energy outside $|t|\le A/\log Y$ is $O(\log Y/A)$ for $A\ge1$. The tapered $e(u)$ error has bounded $L^2$ norm. This locates the deterministic part of the power contribution without discarding its signed cross term with the prime residual. The latter is bounded by Cauchy–Schwarz in terms of the prime residual's still-unknown norm. [Johnston and Yang, quantitative bounds for $\vartheta$ and $\psi$](https://doi.org/10.1016/j.jmaa.2023.127460)

## The continuous channel and the mixed term

There is an exact two-channel expression if one channel carries the actual atoms and the other carries $dt$. In $L^2([2,Y],dx)$, let $v_t(x)=\mathbf1_{t\le x}/x$ for $0<t\le Y$. Then
$$
\int_0^Y v_t(x)\,dt=1,\qquad
K_Y(n,t)=\langle v_n,v_t\rangle
=\frac1{\max(2,n,t)}-\frac1Y .
$$
Integrating the kernel in $t$ gives $\langle v_n,1\rangle=\log(Y/\max(2,n))$. Thus the signed mixed term is exactly the discrete–continuous pairing of the *same* cumulative kernel. Lebesgue measure is determined by the reference mass $x$ if that mass is specified for all $x>0$. On $[2,Y]$ only its total mass below $2$ matters.

The relative scale of this mixed pair is $\log(n/t)$. A kernel invariant under the phases $e^{is\log(n/t)}$ for every real $s$ must vanish off $t=n$. The cumulative kernel instead has $K_Y(n,t)>0$ whenever $n,t<Y$ and $Y>2$. This conflict appears even on intervals of $t$ bounded away from $t=n$. This rules out deriving the mixed pairing as a phase-invariant scalar kernel for the §40 scale difference. The exact continuous-channel representation leaves open a larger coupling with a readout that transforms under that symmetry, and the required norm estimate remains a separate arithmetic problem.

## Which short-interval estimates would reach RH

For finite signed coefficients $b_n$, the additive short-interval energy over the full integration variable is exactly
$$
\int_{\mathbb R}\left|\sum_{x<n\le x+h} b_n\right|^2 dx
=\sum_{m,n} b_m b_n (h-|m-n|)_+,\qquad h>0.
$$
The overlap of the two intervals for $x$ gives the triangular weight. Lean verifies this identity for finite support. Restricting $x$ to a block clips the overlap at its endpoints. For $b_n=\Lambda(n)-1$ on the relevant finite range, the additive compensated prime increment differs from the centered sum by at most $1$, because $\lfloor x+h\rfloor-\lfloor x\rfloor-h=\{x\}-\{x+h\}$. Thus the two square roots of the variance over $[Z,2Z]$ differ by at most $\sqrt Z$. Multiplicative intervals use $[n/q,n)$ in place of $[n-h,n)$, and the centered square contains the atom–atom, atom–reference, and reference–reference contributions. For a fixed $h$ only nearby additive lags enter. The global cumulative kernel receives signed contributions over the full range of gaps. [Lean theorem integral_sq_additiveWindow](../lean/RiemannResearch.lean)

There is a direct equivalence for one fixed macroscopic scale $q>1$. Let $X(u)=e^{-u/2}R(e^u)$, $L=\log Y$, and take the norm on $(-\infty,L]$. Translation $X(u)\mapsto X(u-\log q)$ is a contraction on that truncated interval. The forward and reverse triangle inequalities give
$$
(1-q^{-1/2})\|X\|_2
\le \|X(u)-q^{-1/2}X(u-\log q)\|_2
\le(1+q^{-1/2})\|X\|_2 .
$$
The squared middle norm is $q^{-1}\int_0^{Y/q}|R(qx)-R(x)|^2\,dx/x^2$, and $\|X\|_2^2=\mathcal E(Y)+2$ when $Y\ge2$. Thus a polylogarithmic bound for this cumulative macroscopic variance is equivalent to the same bound for $\mathcal E$. Equivalently, at the level of allowing any fixed logarithmic power, it is enough to have $J(Z,q-1)\ll Z^2(\log Z)^k$ on all large dyadic blocks. Summing those weighted blocks can add one logarithm. The converse follows by bounding the norms of $R(qx)$ and $R(x)$ on a block using their cumulative energy up to $2qZ$.

The round 42 theorem gives RH from such a bound. Conversely, the RH-conditional Chebyshev estimate already in Lean, $R(x)=O(\sqrt x(\log x)^4)$, gives $\mathcal E(Y)=O((\log Y)^9)$, and thus the macroscopic variance bound. This equivalence is a diagnostic of the missing estimate. The unconditional short-interval bound used above gives $O(Z^3 e^{-cS(Z)})$ for a fixed $1<q<2$, which remains larger than $Z^2(\log Z)^k$. Its benefit is on the shrinking relative intervals, where division by $U^2$ yields the improved band estimate. The Möbius decomposition identifies an arithmetic background and a remaining signed sum on those intervals, but yields no improvement of the round 43 bound for the full energy. [Lean theorem primeError_isBigO_sqrt_log_four_of_RH](../lean/RiemannResearch.lean)
