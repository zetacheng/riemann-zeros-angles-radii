# Higher-order Mangoldt convolution and collective interactions

Round 52 records Zeta's proposal to treat several primes collectively through $k$-fold convolution. Three operations are kept distinct: ordinary arithmetic convolution, differentiation and partition inversion of a logarithmic generator, and repeated application of an observation kernel. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 51](v22-arithmetic-convolution-kernels.md)

## Convolution powers, generalized weights, and connected terms

Let $M=\sum_{n\ge1}\Lambda(n)\delta_{\log n}$ on nonnegative logarithmic time. It includes all prime powers. Write $F(s)=-\zeta'(s)/\zeta(s)$. With $M^{*0}=\delta_0$, the coefficients and transforms are
$$
M^{*k}(\{\log n\})=\sum_{n_1\cdots n_k=n}\prod_i\Lambda(n_i),
\qquad
\mathcal L(M^{*k})(s)=F(s)^k,\qquad \Re s>1.
$$
The coefficient expression is Dirichlet convolution. Each nonzero term has $n_i\ge2$. Thus for a fixed bounded interval of logarithmic time only finitely many positive orders can contribute. In the half-plane of convergence, positive total variation at the real abscissa bounds the product integral and justifies the transform. Lean verifies the absolute convergence and value of the Dirichlet series for every $k$. At $n=\prod_p p^{a_p}$, an ordered factorization into prime powers with $k_p$ slots of prime $p$ contributes a multiplicity $k!/\prod k_p!$ times $\prod_p \binom{a_p-1}{k_p-1}(\log p)^{k_p}$, summed over $1\le k_p\le a_p$, $\sum k_p=k$. The binomial counts the positive exponent compositions in those slots. [Lean transform](../lean/RiemannResearch.lean) · [Banks and Sinha, both higher-order families](https://arxiv.org/abs/2209.11768)

The established generalized Mangoldt functions are $L_k=\mu*(\log^k)$, with transforms $(-1)^k\zeta^{(k)}/\zeta$. To obtain their partition expansion, write
$$
G_s(t)=\frac{\zeta(s-t)}{\zeta(s)},\qquad
\log G_s(t)=\sum_{j\ge1}(-1)^{j-1}F^{(j-1)}(s)\frac{t^j}{j!}
$$
for sufficiently small $t$ when $\Re s>1$, choosing the analytic logarithm with value zero at $t=0$. The exponential identity expands into a sum over set partitions of $k$ labeled positions, with each block of size $j$ contributing $C_j=(-1)^{j-1}F^{(j-1)}$. Partition Möbius inversion recovers the $C_j$. In orders two and three this gives $F^2-F'$ and $F^3-3FF'+F''$. Each connected transform $C_j$ is the transform of $u^{j-1}M$. Consequently the connected terms in this particular arithmetic generating function are already determined by the one-prime-power distribution. In coefficient form $(\mu*n^t)(p^m)=p^{mt}-p^{(m-1)t}$, and the product over distinct primes shows that the coefficient of order $k$ vanishes if more than $k$ distinct primes divide $n$. This is a multiplicative partition statement. [Selberg's second-order formula](https://www.math.lsu.edu/~mahlburg/teaching/handouts/2014-7230/Selberg-ElemPNT1949.pdf)

A connected *additive* correlation is a different object. For example, choose a finite log window with its normalized Lebesgue law and let $Z_i(u)=Z(u+h_i)$ for a tapered signed response $Z$. With $m(A)=\mathbb E\prod_{i\in A}Z_i$, the joint cumulant is
$$
\operatorname{cum}(Z_1,\ldots,Z_k)
 = \sum_{\pi} (|\pi|-1)!(-1)^{|\pi|-1}\prod_{A\in\pi} m(A).
$$
It is covariance for two positions and subtracts the three single-times-pair terms, then adds twice the product of means, for three. For the round 51 smoothed divisor response $Z=\sum_{d\le2Y}(\mu(d)/\sqrt d)\phi_d$, the cumulant is exactly the corresponding finite sum of joint cumulants of the $\phi_{d_i}$, with products of those signed coefficients. This follows from multilinearity. At order two the uncentered inner-product version is the divisor Gram form. Dirichlet multiplication and the preceding partition identities give no estimate on these shifted cross terms. Comparably, the higher correlations studied by Goldston and Yıldırım involve shifted products and averages of divisor sums. Those estimates are separate analytic inputs. [Goldston and Yıldırım, higher correlations](https://doi.org/10.1112/plms/pdm010) · [Round 51 signed responses](v22-arithmetic-convolution-kernels.md#the-actual-signed-convolution-on-logarithmic-time)

## A signed hierarchy that cancels the pole at one

An arithmetic choice with a different cancellation sign comes from the reciprocal zeta function. For $k\ge1$ put
$$
a_k(n)=\sum_{d\mid n}\mu(d)(-\log d)^k,\qquad
H_k(s)=\zeta(s)(1/\zeta)^{(k)}(s),\qquad
c_k=(1/\zeta)^{(k)}(1).
$$
Then $H_k$ is the Dirichlet series of $a_k$ for $\Re s>1$. This uses the actual Möbius inverse and differentiation on the absolutely convergent half-plane. The underlying generating quotient is $\zeta(s)/\zeta(s+t)$. Its coefficients are the Bell polynomials with connected inputs $F^{(j-1)}(s)$, so $H_1=F$, $H_2=F^2+F'$, and $H_3=F^3+3FF'+F''$. Define the renormalized transform $J_k=H_k-c_k F$, with signed coefficients $a_k-c_k\Lambda$.

The simple pole of $\zeta$ at $1$ gives a simple zero of $1/\zeta$ there, so the pole of $H_k$ there is at most simple with residue $c_k$. The residue of $F$ is $1$; therefore $J_k$ is analytic at $1$. At an isolated zeta zero $\rho$ of multiplicity $m$, the leading coefficient of $H_k$ at order $k$ is $(-1)^k m(m+1)\cdots(m+k-1)$. This follows by differentiating the leading pole of the reciprocal and multiplying by the leading zero of $\zeta$. It survives in $J_k$ for every $k\ge2$. In particular $c_2=-2\gamma_{\!E}$, where $\gamma_{\!E}$ is Euler's constant, so the second signed field is $F^2+F'+2\gamma_{\!E}F$. The ordinary power $F^k$ raises every pole to order $k$, including the pole at $1$. The Selberg combination $F^2-F'$ has a double leading pole at $1$, while its order-two coefficient at a zero is $m(m-1)$ and vanishes for a simple zero. These local checks explain why the sign and the order of the pole matter. The reciprocal hierarchy avoids that cancellation of the leading zero term. These are pole tests, independent of a global bound on any arithmetic block.

There is an unconditional size estimate for the signed coefficients, uniform enough to identify a range of growing orders. With $V(X)=(\log X)^{3/5}(\log\log X)^{-1/5}$ for sufficiently large $X$, some fixed $C,c>0$ give
$$
\left|\sum_{n\le X}(a_k(n)-c_k\Lambda(n))\right|
 \ \le\ C^{k+1}(2k+2)!\,X e^{-cV(X)},\qquad k\ge1.
$$
Here are the estimates and limit justification. The unconditional Mertens bound and partial summation give
$$
\left|\sum_{d\le y}\mu(d)(-\log d)^k\right|
 \ll (1+k)y(1+\log y)^k e^{-c_0V(y)}
$$
for all $k$ with constants independent of $k$. In the partial summation integral use $(\log t)^{k-1}\le(1+\log y)^k$, and $\int_1^y e^{-c_0V(t)}dt\ll y e^{-c_0V(y)}$, by differentiation on the tail. The moment $\sum_d\mu(d)(-\log d)^k/d$ converges for each fixed $k$ by this bound. Its value is $c_k$, by taking the real limit from $\Re s>1$ in the differentiated reciprocal series, with the tails uniformly controlled for real $s\ge1$. These are convergent signed moments, not absolutely convergent sums of the individual terms.

In $\sum_{d\le X}\mu(d)(-\log d)^k\lfloor X/d\rfloor$, replace the floor by $X/d$ for $d\le D=\lfloor\sqrt X\rfloor$, with error $O(D(1+\log X)^k)$. For $d>D$, sum first over the other factor $m\le X/D$. The differences of the weighted Mertens sums at $X/m$ and $D$ are bounded in total by $O((1+k)X(1+\log X)^{k+1}e^{-c_0 V(D)})$. The tail of the main moment is bounded by the partial summation boundary and $(1+k)\int_D^\infty(1+\log y)^k e^{-c_0 V(y)}\,dy/y$. Retain half the exponential in this integral for decay at $D$, and use $V(y)\gg\sqrt{1+\log y}$ on its tail for the remaining half. The substitution $v=\sqrt{1+\log y}$ bounds the remaining integral by a constant to the power $k+1$ times $(2k+1)!$. The same elementary exponential moment bound absorbs $(1+k)(1+\log X)^{k+1}$ in the large-divisor bound after giving up a fixed fraction of the decay, and absorbs the logarithm in the rounding error using the factor $D/X$. This proves the estimate for $\sum_{n\le X}a_k(n)-c_k X$, since $V(D)\asymp V(X)$. Analyticity of $1/\zeta$ on a fixed disk about $1$ gives $|c_k|\ll C^{k+1}k!$ by Cauchy's estimate. Subtracting $c_k(\psi(X)-X)$ gives the displayed bound. [Unconditional Mertens input](v22-chebyshev-low-frequency.md#what-the-möbius-and-prime-power-identities-cancel) · [Unconditional Chebyshev input](v22-chebyshev-energy.md#unconditional-bound-for-the-whole-energy)

In particular the estimate retains exponential savings when $k\log(k+2)$ is at most a sufficiently small fixed multiple of $V(X)$. It controls these new signed summatory fields, with the pole at one removed, at the classical subexponential error scale. It supplies no estimate on the original low-frequency energy. The factorial envelope also cannot justify exchanging an unrestricted sum over $k$ with a large-cutoff estimate. Even the convergent fixed-$s$ Taylor sum of the unrenormalized $H_k$ must be handled with care: the radius in $t$ can shrink to zero as $s$ approaches a zeta zero, and the quotient at a fixed nonzero $t$ can be regular and zero at that zero if the denominator stays nonzero there.

## All orders in a weighted convolution algebra

For $\sigma>1$, tilt $M$ by $e^{-\sigma u}$ to obtain the finite positive measure $M_\sigma$ with mass $A_\sigma=F(\sigma)$. In the Banach algebra of finite measures with the total variation norm, the convolution exponential $\exp_*(tM_\sigma)$ converges for all complex $t$. For real $t\ge0$ its mass-normalized version
$$
P_{\sigma,t}=e^{-tA_\sigma}\exp_*(tM_\sigma)
$$
is the compound Poisson law on the nonnegative half-line. Its characteristic transform has logarithm $t(F(\sigma+i\xi)-F(\sigma))$ in the transform sign convention $e^{-i\xi u}$. Hence its ordinary cumulants of order $j\ge1$ are $t\int u^j\,dM_\sigma(u)$. The normalized semigroup and its cumulants follow for any such finite positive intensity. A probability measure on $[0,\infty)$ which is idempotent under convolution must be $\delta_0$: its positive Laplace transform squares to itself and hence equals $1$ at every positive rate.

On $\|P_{\sigma,t}-\delta_0\|\le q<1$, the series for the convolution logarithm converges absolutely and is Lipschitz with constant $(1-q)^{-1}$ on this ball. The latter follows by telescoping the difference of the $k$-th powers before multiplying by $1/k$. The ball condition holds when $2(1-e^{-tA_\sigma})\le q$, since the zero-event mass is $e^{-tA_\sigma}$ and the remaining mass is supported away from zero. The same norm bound holds on the whole path with parameter $0\le v\le t$. Termwise differentiation of the logarithm on this path gives its derivative $P_{\sigma,v}^{-1}*P'_{\sigma,v}=M_\sigma-A_\sigma\delta_0$, using commutativity. Integration from zero yields $t(M_\sigma-A_\sigma\delta_0)$. Recovering the original mass uses the atom at zero, and requires division by $t>0$. The weight needed to undo the tilt on the log horizon $U$ costs as much as $e^{(\sigma-1/2)U}$ in total variation when aiming for the half-weighted arithmetic channel. The local logarithm bound yields no uniform control at $\sigma=1$ or after undoing this tilt.

The old perturbed prime-power weights admit the same damped algebra and compound Poisson construction throughout $\sigma>1$, while their undamped block energies remain large. The fixed identity $\Lambda*\mathbf1=\log$ and the specified inverse $\mu$ are the arithmetic data that exclude them from the reciprocal hierarchy with the actual zeta function. The positivity of the tilted convolution powers alone does not exclude them. Also, the geometric resummation $1/(1-tF)$, where defined by its convergent series and then meromorphically continued, is analytic with a zero at a pole of $F$ for $t\ne0$. The exponential instead has an essential singularity there, giving no uniform lower modulus bound. Preservation of a pole by each term is insufficient for detectable growth after an arbitrary resummation. [Earlier perturbation tests](v22-multiscale-chebyshev.md#perturbation-test-at-more-than-one-base)

## Repeated observation kernels with explicit order control

Applying the causal operator $S_a$ of round 51 $k$ times to a signal gives multiplier $m_a(z)^k$, with $m_a(z)=a/(a+z)$. This operation does not raise the arithmetic factor $F$ to the $k$-th power. For example, applying it to the $k$-fold arithmetic field gives the product $m_a^k F^k$ in their common transform region, while applying it to the initial field has product $m_a^k F$ before any main-term subtraction. These formulas use the same transform variable. For the half-weighted field the arithmetic argument is shifted by $1/2$, and the multiplier is evaluated at the growth exponent. A pole remains at any fixed order since $m_a$ is nonzero in the closed right half-plane. Uniform detectability as $k$ grows needs a rate condition.

For real frequencies put $p=|m_a(i\xi)|^2$. The exact repeated complementary identity is
$$
p^k+\sum_{j=0}^{k-1}(1-p)p^j=1.
$$
By Plancherel the final average $S_a^k f$ together with all exits $(I-S_a)S_a^j f$ gives an exact energy partition with no reconstruction amplification. Lean verifies the scalar identity. If only the final average is kept, the squared inverse gain at $|\xi|\le T$ can be $(1+T^2/a^2)^k$. Choosing $a\ge\sqrt{k}\,T$ bounds this gain by $e$. For a growth exponent $z=\beta+i\xi$ with $0\le\beta\le1/2$ and $|\xi|\le T$ one has
$$
|m_a(z)|^{-2k}
 \le \exp\!\left(k\big(2\beta/a+(\beta^2+T^2)/a^2\big)\right).
$$
Thus $a\ge k+\sqrt{k}\,T$ with $k\ge1$ gives a uniform bound on that complex band as well. Fixed positive $a$ and increasing $k$ generally attenuate such modes despite nonvanishing at each finite order. [Lean repeated partition](../lean/RiemannResearch.lean) · [Round 51 growth-mode test](v22-arithmetic-convolution-kernels.md#growth-modes-and-the-perturbation-test)

For the actual tapered Chebyshev signal $f_Y$, use $T=T_1(Y)$ from round 51. The loss of squared energy is governed by $1-p^k\le\min(1,k(1-p))\le\min(1,k\xi^2/a^2)$. Thus at $a\ge\sqrt{k}\,T_1(Y)$ it obeys the same unconditional decaying error as in round 51, uniformly over $k\ge1$, by the same band sum. This is an energy statement. For a waveform estimate, $|1-m_a^k|\le k|1-m_a|$ gives the same error for the squared $L^2$ difference at the stronger rate $a\ge kT_1(Y)$. Neither statement bounds the final retained coarse energy. The prior perturbations likewise keep their large block energy under these rate choices, since their fine tail satisfies the corresponding unconditional estimates. The signed cross-divisor terms of the actual retained field still require an independent estimate. There is no improvement of the full unconditional Chebyshev energy bound in this round. [Round 51 reconstruction estimate](v22-arithmetic-convolution-kernels.md#a-causal-filter-with-bounded-reconstruction-loss)
