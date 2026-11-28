# Quantitative Buffering Gap Assessment

Round 58 evaluates the existing arithmetic buffering mechanism for the actual signal $X(u)=e^{-u/2}R(e^u)$, where $R(x)=\psi(x)-x$. Write $I_Y=[\log Y,\log(2Y)]$, $E(Y)=\|X\|_{L^2(I_Y)}^2$, and $\mathcal E(L)=\int_{\log2}^L |X(u)|^2du$. The finite prime stage always retains the remaining coprime Möbius transfer. The resulting estimates separate restrictions on an estimation method from the unknown behavior of the true arithmetic signal. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 56 arithmetic capacity](v22-arithmetic-buffering.md) · [Round 57 delayed stages](v22-buffering-dynamics.md)

## Energy benchmarks and the exact detection threshold

Use $V(Y)=(\log Y)^{3/5}(\log\log Y)^{-1/5}$ for large $Y$, and let $F$ and $D=0.1982767\ldots$ be the explicit functions and constant recorded in round 43. The strongest whole-energy benchmark retained here is
$$
E(Y)\ll Y e^{-2D F(\log Y)},\qquad
\mathcal E(L)\ll e^L e^{-2D F(L)} .
$$
The first follows from the second at $\log(2Y)$, since $F'(u)\to0$. A polylogarithmic block bound $E(Y)\ll (1+\log Y)^A$ would give $\mathcal E(L)\ll(1+L)^{A+1}$ by summing dyadic blocks. The weaker condition $E(Y)\ll_\varepsilon Y^\varepsilon$ for every $\varepsilon>0$ also suffices. Indeed with
$$
g=\limsup_{L\to\infty}\frac{\log(1+\mathcal E(L))}{L},
$$
one has $g=0$ exactly when all the round 42 damped energies are finite. Each finite damped energy $I_\delta$ gives $\mathcal E(L)\le e^{\delta L}I_\delta$. Conversely, $g=0$ gives $\mathcal E(L)\ll_\delta e^{\delta L/2}$, and integration by parts gives $I_\delta<\infty$. Summing subpower block bounds proves $g=0$, and the converse follows by monotonicity. The round 42 equivalence then connects this exact threshold to RH. A fixed polynomial cumulative bound is a sufficient stronger target. The benchmark above proves only $g\le1$ and supplies no positive lower bound on the actual $g$. [Round 43 quantitative benchmark](v22-chebyshev-energy.md#unconditional-bound-for-the-whole-energy) · [Round 42 energy criterion](v22-proof-audit.md)

## Sharp absolute grouping under a completion budget

Let $P$ be a squarefree product and put $U_P=\prod_{p\mid P}(1+1/p)$, $V_P=\varphi(P)/P$, and $r_P=V_P/U_P$. Use $c=1+\gamma$ and $W=-B_0$, so $W(t)=ct+O(1+\log t)$ for $t\ge1$. Let $L(x)$ be the total absolute routing charge and $L_P(x)$ the sum of absolute residuals after grouping by the squarefree part $q$ coprime to $P$, as in round 56. The following is uniform even over incomplete orbits:
$$
L_P(x)=(1+o(1))\,r_P\frac{c}{\zeta(2)}x\log x
\qquad\bigl(\log P\le(\log x)^B,\quad B>0\text{ fixed}\bigr).
\tag{1}
$$
In particular it covers every completion budget $P\le x$. The proof does not require every orbit to be complete or estimate its loss by $x\log P$.

Replacing $W(x/n)$ by $cx/n$ changes the grouped absolute sum by $O(x)$, exactly as in round 56. For the harmonic weights on $d\mid P$, normalize $1/d$ by $U_P$. Under this measure the mean of $\log d$ is $\sum_{p\mid P}\log p/(p+1)\ll_B 1+\log\log x$. To see uniformity, split the primes at $(\log x)^{\max(1,B)}$, apply the elementary prime harmonic log bound below the cut, and above it use $\sum_{p\mid P}\log p=\log P$. The same split and Mertens' prime product give $r_P\gg_B (\log\log x)^{-2}$ since the sum of prime reciprocals above the cut is $O_B(1/\log\log x)$.

Set $s=\sqrt{\log x}$ and $Q=x e^{-s}$. For $q\le Q$, the omitted divisor weight $d>x/q$ is at most $\eta U_P$ with $\eta\ll_B(1+\log\log x)/s$ by Markov's inequality. As $\eta=o(r_P)$, the absolute truncated signed weight differs from its complete value $V_P$ by $o(V_P)$ uniformly in these $q$. The unsigned identity with squarefree factors gives
$$
\sum_{n\le Q}\frac{\mu(n)^2}{n}
\le U_P\sum_{q\le Q,\,(q,P)=1}\frac{\mu(q)^2}{q}
\le \frac{1}{1-\eta}\sum_{n\le x}\frac{\mu(n)^2}{n}.
$$
The first inequality extends all the divisor weights of each included base. The second uses the fraction at least $1-\eta$ of these weights already present at $x$. The standard squarefree harmonic estimate makes both ends $(1+o(1))\log x/\zeta(2)$. The bases $q>Q$ have only routes $n>Q$, hence their actual absolute charge is $O(x(1+s))$ by the same harmonic estimate and $W(t)\ll t$. This is $o(xr_P\log x)$. These facts prove (1), including control of revaluation through the uniform $O(x)$ difference from the linear source. Lean checks the absolute truncation inequality used in the proof. [Round 56 charge formulas](v22-arithmetic-buffering.md#an-arithmetic-capacity-from-complete-divisor-orbits)

Among $P\le x$ the smallest $r_P$ comes from the longest feasible primorial, by the round 57 selection argument. Thus (1) gives the sharp optimum
$$
\inf_{P\le x} L_P(x)\sim c e^{-2\gamma}
       \frac{x\log x}{(\log\log x)^2}.
$$
If instead a fixed $P\le Y$ is chosen for $[Y,2Y]$, the same leading asymptotic is attained uniformly by the longest primorial fitting $Y$, and is a uniform lower bound in leading order for all choices including pointwise adaptive ones. The best energy envelope obtained by the triangle bound $|R(x)|\le L_P(x)$ in either model is therefore of order $Y(\log Y)^2/(\log\log Y)^4$. It is weaker than the PNT benchmark. For the more general budget $\log P\le(\log x)^B$, the longest primorial has largest prime asymptotic to $(\log x)^B$. The same uniform result gives minimum grouped charge asymptotic to $c e^{-2\gamma}x\log x/[B^2(\log\log x)^2]$. This proves an exponent-one restriction on the absolute grouping envelope for all of these fixed-power log budgets. If arbitrary budgets are allowed, choosing every prime up to $x$ gives one orbit and $L_P(x)=|R(x)|$, so (1) makes no claim for such choices. [Round 57 completion optimization](v22-buffering-dynamics.md#prime-selection-under-the-completion-cost)

## Jump cancellation and the actual large-block centered energy

Keep the finite prime stage on the exact source $B_0(x)=-cx+A(x)$, and define $A_P(x)=\sum_{d\mid P}\mu(d)A(x/d)$ with causal extension. The round 57 jump formula gives zero at integers sharing at least two selected primes, up to the finite corrections $c\mu(n)\mathbf1_{n\mid P}$. These integers have density
$$
1-V_P\left(1+\sum_{p\mid P}\frac1{p-1}\right).
$$
The coprime jumps have harmonic squared sum $V_P(\log T)^3/3$ to leading order. The singly shared prime contributes $\log p$ per jump with weighted squared sum at most $O((1+\log T)\sum_{p\mid P}(\log p)^2/p)$; the finite corrections have squared sum $O(\sum_{n\mid P}1/n)$ in the log-time normalization. Their mixed term with the other jumps is $O(1+\sum_{p\mid P}\log p/p)$ because overlap occurs only at $1$ and selected primes. These are statements about jumps, including the high-frequency improvement already proved in round 57.

To measure the entire block, write $b(t)=1/2-\{t\}$, $K=\tfrac12\log(2\pi)$, and set
$$
G_P(x)=\sum_{d\mid P}\mu(d)b(x/d),\qquad
H_P(x)=\sum_{d\mid P}\mu(d)\log d\ b(x/d).
$$
The sawtooth expansion of the actual source gives, on $x\ge P$,
$$
A_P(x)=K\mathbf1_{P=1}+ (\log x-1)G_P(x)-H_P(x)
                   +O\left(x^{-1}\sum_{d\mid P}d\right).
$$
Both periodic sums have period $P$ and mean zero. The continuous part of the evolution is included by evaluating this full profile between jumps. Equivalently, between integers its exact physical derivative is $\sum_{d\mid P}(\mu(d)/d)(c-H_{\lfloor x/d\rfloor}^{\rm harm})$, with $H_n^{\rm harm}=\sum_{j\le n}1/j$. For $x\ge P$ this derivative equals $V_P(1-\log x)-V_P\sum_{p\mid P}\log p/(p-1)+O(2^{\omega(P)}/x)$, by expanding each harmonic number and differentiating the finite Euler product. The number of surviving jumps does not determine the energy of this continuous motion.

For positive integers $d,e\mid P$ the period covariance of $b(x/d)$ and $b(x/e)$ is $\gcd(d,e)^2/(12de)$. For instance the nonzero Fourier coefficients of $b$ have modulus $1/(2\pi |k|)$. Common frequencies solve $k/d=l/e$ so $k=(d/\gcd(d,e))m$, $l=(e/\gcd(d,e))m$, and the matched sum gives the stated covariance. Unique factorization makes the signed double sum factor into $2-2/p$ at each $p\mid P$. Thus the period mean of $G_P^2$ is $2^{\omega(P)}V_P/12$. Lean verifies the algebraic factor when the prime covariance entries are supplied.

For every fixed $b_0>0$, uniformly for $P\le (\log Y)^{b_0}$,
$$
\int_Y^{2Y}|A_P(x)|^2\frac{dx}{x^2}
  =(1+o(1))\frac{2^{\omega(P)}V_P}{24Y}(\log Y)^2 .
\tag{2}
$$
The weight $x^{-2}$ integrates to $1/(2Y)$ and replacing its periodic squared factor by the mean costs $O(P4^{\omega(P)}/Y^2)$ by boundedness of a primitive over one period. The other terms in the profile are lower order by $2^{\omega(P)}=(\log Y)^{o(1)}$, $\log P=O(\log\log Y)$ and $\sum_{d\mid P}d=P U_P$. The leading coefficient $2^{\omega(P)}V_P\ge1$ ensures uniform relative errors. Thus even though the high-frequency jump coefficient decreases by $V_P$, the complete-block centered energy has leading factor $2^{\omega(P)}V_P=\prod_{p\mid P}(2-2/p)$ relative to the unfiltered centered block. It increases if an odd prime is included. On the same completed block the intermediate linear energy is exactly $c^2V_P^2Y$, and Cauchy–Schwarz bounds the absolute linear–centered cross term there by $O(c V_P\sqrt{2^{\omega(P)}V_P}\log Y)$. These are estimates for the actual intermediate input, before the remaining coprime transfer. [Round 57 jump and translation results](v22-buffering-dynamics.md#additional-cancellation-on-the-actual-centered-source)

## Frequency response and actual overlap with amplification

For a primorial $P_y$, where $H=\log P_y\sim y$, write $S_y=\sum_{p\le y}p^{-1/2}\sim 2\sqrt y/\log y$. The guaranteed band $|\xi|\le\pi/(3\log y)$ of round 57 has gain at most $e^{-c_0 S_y}$; at zero $\log |m_{P_y}(0)|=-S_y+O(1+\log\log y)$. For bounded real $\xi$, the Euler factors and the prime number theorem give, uniformly on compact frequency sets,
$$
\log |m_{P_y}(i\xi)|
=-\operatorname{Re}\frac{y^{1/2-i\xi}}{(1/2-i\xi)\log y}
+o\left(\frac{\sqrt y}{\log y}\right).
\tag{3}
$$
Indeed the logarithm differs from $-\operatorname{Re}\sum_{p\le y}p^{-1/2-i\xi}$ by $O(1+\log\log y)$. Partial summation replaces the prime sum by $\int_2^y t^{-1/2-i\xi}dt/\log t$ with lower-order error, and integration by parts gives (3). At fixed nonzero $\xi$, the phase rotates with $\log y$, giving growing subsequences of either sign on the log-gain scale $\sqrt y/\log y$. When $\xi=\theta/\log y$ with bounded $\theta$, the leading log gain is $-S_y\cos\theta$. In particular amplified bands approach zero as $y$ grows.

There is genuine overlap with the actual centered source $a(u)=e^{-u/2}A(e^u)$, extended causally. Its Fourier transform is analytic in a neighborhood of the real line by exponential decay and is not identically zero. Its possible zero at the origin has finite order. On $|\xi-\pi/\log y|\le (\log y)^{-2}$, its modulus is consequently bounded below by a fixed power of $(\log y)^{-1}$ times a positive constant, and (3) gives log gain $(1+o(1))S_y$ uniformly. Integrating over this band and using the full operator upper bound $\prod_{p\le y}(1+p^{-1/2})$ gives the actual full-line squared-energy gain
$$
\log\frac{\|M_{P_y}a\|_2^2}{\|a\|_2^2}=(2+o(1))S_y .
\tag{4}
$$
In particular the source-weighted average gain outside the guaranteed suppression band reaches the worst-case exponential order. The estimate is for the intermediate signal across the full log line. It is consistent with the late-block result (2) and supplies no lower bound on the final Chebyshev energy after coprime routing. [Round 57 finite memory band](v22-buffering-dynamics.md#the-finite-memory-kernel-and-a-stable-frequency-band)

## Joint estimate including the remaining coprime routes

Let $P\le(\log Y)^b$ for fixed $b>0$, and take $N=\lfloor2Y\rfloor$. Extend the centered signal to the full log line by zero at negative time. Factorization of each squarefree routing index as $qd$ with $(q,P)=1$ and $d\mid P$ gives, pointwise on $I_Y$,
$$
X(u)=X_{\rm lin}(u)+C_{P,N} M_Pa(u),\qquad
X_{\rm lin}(u)=-c e^{u/2}\sum_{n\le e^u}\frac{\mu(n)}n,
\qquad
C_{P,N} f(u)=\sum_{\substack{q\le N\\(q,P)=1}}
                  \frac{\mu(q)}{\sqrt q}f(u-\log q).
\tag{5}
$$
The translations in $C_{P,N}$ are full-line translations; causality is imposed by the input. Equation (5) keeps incomplete routes automatically, including those that enter from the latest cohort. The linear term, if grouped first by $P$, uses the exact truncated coefficient $\sum_{d\mid P,d\le e^u/q}\mu(d)/d$ before completion. Thus weight reduction of the completed ramp, jump cancellation of the centered source, and frequency filtering all act through the same finite stage, on different observables. They cannot be taken as three scalar reduction factors of the original energy. The cross term between the linear and centered responses is bounded by Cauchy–Schwarz, or by $\|X\|^2\le2\|X_{\rm lin}\|^2+2\|C_{P,N}M_Pa\|^2$ on the block.

For clarity the coprime multiplier admits the following unconditional bound with fixed $d_0>0$ sufficiently small:
$$
|\widehat C_{P,N}(\xi)|\ll
\min\bigl(\sqrt Y,(1+|\xi|)\sqrt Y e^{-d_0V(Y)}\bigr).
\tag{6}
$$
The first term is the absolute coefficient sum. For the second, the coprime-restricted Möbius function is the Dirichlet convolution of $\mu$ with the indicator of integers supported on the primes of $P$. If $t\ge Y^{1/4}$, split the latter divisor variable at $\sqrt t$. The small variables give $t e^{-d V(t)}\prod_{p\mid P}(1-1/p)^{-1}$ by the classical Mertens estimate, with some fixed $d>0$. The large variables contribute $O(t^{3/4}\prod_{p\mid P}(1-p^{-1/2})^{-1})$ by comparison of $1/n$ with $t^{-1/4}/\sqrt n$. The products are $e^{O(\sqrt{\log(2P)})}$ by ordering the prime factors, and are absorbed by a small decrease of the constant in the exponent. Below $Y^{1/4}$ the trivial Mertens bound suffices. Partial summation up to $N$ now gives (6). The same estimates and partial summation of $\sum\mu(n)/n$ show $\|X_{\rm lin}\|_{I_Y}^2\ll Y e^{-d_1V(Y)}$ for fixed $d_1>0$. For the linear boundary sector $q>x/P$, summing in $d\mid P$ first and applying the coprime bound to the harmonic sums over $x/P<q\le x/d$ gives physical error $O(xU_P(1+\log P)e^{-d_2V(Y)})$ on $[Y,2Y]$, after reducing the fixed constant. The centered boundary sector is already included in (5) and is never dropped. [Round 56 source response](v22-arithmetic-buffering.md#the-actual-source-and-its-spectrum)

Split $M_P a$ into Fourier bands $|\xi|\le T_0$, $T_0<|\xi|\le T$, and $|\xi|>T$. The three full-line centered outputs remain orthogonal under $C_{P,N}$, and their summed energy bounds the restricted centered energy on $I_Y$. Put $T_0=e^{d_0V(Y)}$ and take $T=Y^\eta$ with fixed $\eta>0$. From the round 56 source tail and the full-line bound $\|M_P\|\le e^{O(\sqrt{\log(2P)})}$, integration of the tail yields
$$
\int_{|\xi|\le T_0}(1+|\xi|)^2|\widehat{M_P a}(\xi)|^2d\xi
 \ll e^{O(\sqrt{\log(2P)})}T_0(1+\log T_0)^3 .
$$
This weighted second moment, combined with (6), bounds the low output by $Y e^{-(d_0-o(1))V(Y)}$. The middle output, by the same input tail with the absolute transfer bound, has the same upper order. With a general $T_0=e^{\lambda V(Y)}$ the two exponential saving coefficients before lower-order factors are $2d_0-\lambda$ and $\lambda$. Equality at $\lambda=d_0$ optimizes this particular low/middle estimate. At $T=Y^\eta$, the uniform improved round 57 tail applies in the stated $P$ range. The high output is at most
$$
B_{\rm high}(Y)\ll
Y\,V_P\frac{(1+\log T)^3}{T}
=O\bigl(Y^{1-\eta} V_P(1+\log Y)^3\bigr).
$$
For $T=Y(1+\log Y)^3$ it is $O(V_P)$. In the polylogarithmic product budget for $P$ one may choose a primorial with $y$ a sufficiently small constant times $\log\log Y$. Then $H\asymp\log\log Y$, the high-frequency factor has order $1/\log\log\log Y$, and the same low/mid estimates hold. These choices quantify an admissible improvement in the high tail and optimize the low/mid split for (6); they provide no general spectral optimization over larger prime budgets. The guarantee for the full physical block from this split is $Y e^{-d_3V(Y)}$ for some fixed $d_3>0$. Taking the better of this estimate and the existing quantitative PNT benchmark gives no proved improvement on the explicit benchmark in the first section. [Round 57 uniform tail estimate](v22-buffering-dynamics.md#additional-cancellation-on-the-actual-centered-source)

## Remaining powers and sufficiency verdict

| Quantity or method | Scale for a block | What it controls |
|---|---|---|
| Best retained explicit benchmark | $Y e^{-2D F(\log Y)}$ | Original signed energy unconditionally |
| Optimal absolute grouping, completion budget $P\le Y$ | Order $Y(\log Y)^2/(\log\log Y)^4$ | Upper envelope by the triangle inequality, with matching lower order for that envelope |
| Joint signed estimate in (5)–(6) | $Y e^{-d_3 V(Y)}$ | Original energy with boundary, coprime transfer and linear/centered cross term included |
| High centered output alone, $T=Y(1+\log Y)^3$ | $O(V_P)$ | Orthogonal full-line output channel after the remaining coprime transfer |
| Sufficient polylogarithmic threshold | $O((1+\log Y)^A)$ | Gives polynomial cumulative energy |
| Exact subpower threshold | $O_\varepsilon(Y^\varepsilon)$ for every $\varepsilon>0$ | Equivalent to $g=0$ and the round 42 damped criterion |

The strongest retained upper bound has exponent $\alpha=1$ and subpower factor $e^{-2D F(\log Y)}$. To reach the polynomial target relative to this benchmark, the upper envelope would need to be multiplied by $Y^{-1}e^{2D F(\log Y)}(1+\log Y)^A$. To reach the weaker exact threshold the analogous factor is $Y^{-1+\varepsilon}e^{2D F(\log Y)}$ for every fixed $\varepsilon>0$. Thus the exponent gap between the available upper bound on $g$ and zero is one. The identified limit of the absolute grouping envelope has the same exponent, with its own logarithmic factor. These figures compare upper bounds and one method envelope; they do not identify the actual energy growth rate.

The bottleneck in the joint estimate is the signed linear response and the low/middle part of the coprime multiplier acting on the actual source. Even after moving the high cutoff far enough to bound the high output, each of those remaining estimates allows exponent one. The linear boundary term admits signed Mertens-scale control, but that still allows the same exponent; the centered boundary is included in the spectral estimates. The cross term is bounded in terms of these two unresolved responses, so bounding the high channel or the boundary alone would not close the gap. Long memory is kept exactly by the causal decomposition and gives no independent damping bound. A subpower estimate for the sum of the low and middle centered energies and the linear block energy would suffice together with the high bound. Another route could instead use a signed estimate on their combined block energy, retaining possible cancellations between channels.

**Verdict.** Case B holds for the current estimates of the true arithmetic mechanism. No required subpower bound has been shown, and (1), (2), and (4) do not disprove such a bound for the final signed signal. Case C holds for the specified absolute grouping envelope and for treating the three intermediate effects as independent energy contractions. In particular (2) and (4) give actual source gains despite the reduced jump tail. Earlier perturbations still exhibit the common-mode gap of geometric or local estimates; none is substituted for the actual source in (1)–(6). At fixed finite $P$, $m_P(z)$ has no zero for $\Re z\ge0$, and exact factorization (5) and retained detail channels preserve the original signal. The earlier noncritical Mellin poles therefore remain detectable. No square-root Möbius rate, RH-dependent input, or second buffering layer is used. [Round 57 pole and perturbation tests](v22-buffering-dynamics.md#remaining-arithmetic-condition-and-noncircularity)
