# Arithmetic convolution kernels and stable energy decomposition

Round 51 records Zeta's proposal to use convolution kernels for the collective action of many primes. It distinguishes signed arithmetic convolution, Haar projections on prime phases, and observations of the actual logarithmic Chebyshev signal. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 50](v22-intrinsic-arithmetic-compactness.md)

## The actual signed convolution on logarithmic time

Write $\nu=\sum_{n\ge1}\delta_{\log n}$, $\mathfrak m=\sum_n\mu(n)\delta_{\log n}$, $\lambda=\sum_n\Lambda(n)\delta_{\log n}$, and $L=\sum_n(\log n)\delta_{\log n}$. These are locally finite measures on the nonnegative half-line. Convolution is well-defined on every bounded interval because all factors are supported in that half-line. It implements Dirichlet convolution of their coefficient sequences. In particular $\lambda*\nu=L$ and $\mathfrak m*\nu=\delta_0$. For the measure of single primes $\sum_p\delta_{\log p}$, its $r$-fold convolution has coefficient $r!/\prod_p v_p(n)!$ at $\log n$ when $\sum_p v_p(n)=r$, and zero otherwise. This counts ordered tuples. Unique factorization identifies the labels and supplies no bound for correlations between distinct labels.

Let $\rho=\delta_0+\mathbf1_{u\ge0}e^u\,du$. Its cumulative mass at $u\ge0$ is $e^u$, so the signed arithmetic residual is exactly
$$
\kappa=\lambda-\rho=\mathfrak m*(L-\nu*\rho).
$$
Set $B=L-\nu*\rho$. Its cumulative value at $u\ge0$ is the exact factorial-minus-reference expression
$$
B([0,u])=\log(\lfloor e^u\rfloor!)
             -e^u\sum_{d\le e^u}\frac1d.
$$
For a measure $\eta$ denote by $\eta_{1/2}$ its tilt by $e^{-u/2}$, which commutes with convolution because the tilt is multiplicative in the two arguments. Put $H(u)=e^{-u/2}\mathbf1_{u\ge0}$. Then the actual normalized Chebyshev signal on the nonnegative half-line is
$$
g(u)=\mathbf1_{u\ge0}e^{-u/2}R(e^u)
    =H*\kappa_{1/2}
    =H*\mathfrak m_{1/2}*B_{1/2}(u),
\quad R(x)=\psi(x)-x.
$$
The atom at zero in $\rho$ accounts for the initial unit of the continuous reference and is needed for the displayed exact equality.

Use the existing taper $f_Y(u)=\chi(e^u/Y)e^{-u/2}R(e^u)$, with $\chi=1$ up to $1$, linear down to $0$ at $2$, and zero above that. The negative-time part is fixed and has squared norm $1$ for $Y\ge2$. For any bounded $L^2$ convolution operator $S$, the nonnegative-time contribution to $Sf_Y$ is exactly
$$
 S[\chi(e^{\,\cdot}/Y)g]
   =\sum_{d\le2Y}\frac{\mu(d)}{\sqrt d}\,
      S\big[\chi(e^{\,\cdot}/Y)\,(H*B_{1/2})(\,\cdot-\log d)\big].
$$
The multiplication by the taper precedes smoothing. In particular the square norm is a finite Gram sum, with off-diagonal coefficients $\mu(d)\mu(e)/\sqrt{de}$ and entries the inner products of the tapered kernel responses. This identifies the remaining signed large-divisor correlation problem in a kernel formulation. Positivity of the Gram matrix does not estimate that sum. Eliminating the bounded negative-time part changes the smoothed norm by at most a constant for a contraction. [Round 47 large-divisor analysis](v22-multiscale-chebyshev.md#the-remaining-signed-large-divisors)

## Haar phase coordinates and real-window martingales

On the v20 product torus, convolution by a probability measure is a contraction in $L^2$ of Haar measure. A character indexed by a positive rational $r$ is an eigenfunction, with multiplier given by the corresponding Fourier coefficient of the measure. An autocorrelation measure $\eta*\widetilde\eta$, where $\widetilde\eta$ is the conjugated reflected measure, has multipliers $|\widehat\eta(r)|^2$ and gives a nonnegative quadratic form. Conditional expectation onto the first $n$ prime coordinates keeps exactly the characters supported on those primes. These projections are nested and converge strongly to the identity, by the density of finite-coordinate characters. The corresponding martingale differences are orthogonal in Haar $L^2$. This energy decomposition is for functions on the phase group. The round 49 results give no identification of this norm with the tapered log-time norm of the actual signal.

There is also a martingale on the real observation line. For mesh $h$ and offset $s$, let $P_{h,s}$ average on the half-open cells $[s+jh,s+(j+1)h)$, $j\in\mathbb Z$. At a fixed offset the dyadic refinements give nested orthogonal projections, converging strongly to the identity on $L^2(\mathbb R)$ by density of compactly supported continuous functions. The energy is the coarse mean energy plus the sum of the squared martingale differences, with coefficient one. Averaging the squared projection norm over $s$ uniform in $[0,h)$ gives the translation-invariant quadratic form with triangular convolution kernel
$$
\frac1h\int_0^h\|P_{h,s}f\|_2^2\,ds
    =\langle f,B_h*f\rangle,\qquad
B_h(t)=h^{-1}(1-|t|/h)_+.
$$
Two points separated by $t$ lie in the same cell for a fraction $(1-|t|/h)_+$ of the offsets. This explains the connection with the Selberg interval-variance overlap of round 44. The triangular convolution is an averaged quadratic form, whereas the individual martingale differences are orthogonal at a fixed offset.

## A causal filter with bounded reconstruction loss

Use $k_a(u)=a e^{-a u}\mathbf1_{u\ge0}$ for $a>0$, and $S_af=k_a*f$. Its Laplace multiplier at exponent $z$ is $m_a(z)=a/(a+z)$. For real frequency $\xi$,
$$
|m_a(i\xi)|^2+|1-m_a(i\xi)|^2=1,\qquad
|m_a(i\xi)|^2\ge1/2\quad (|\xi|\le a).
$$
Lean checks both identities and the absence of zeros of the multiplier on the closed right half-plane. By Plancherel,
$$
\|f\|_2^2=\|S_af\|_2^2+\|(I-S_a)f\|_2^2 .
$$
The two parts need not be orthogonal as functions in the original space. The sum of squared norms is the exact complementary identity. Iterating with rates $a_j\to\infty$ on the successive residuals $r_0=f,\ r_{j+1}=(I-S_{a_j})r_j$ gives an exact energy decomposition and reconstruction by $\sum_j S_{a_j}r_j=f$ in $L^2$. Indeed the residual multiplier is a product of factors of modulus at most one and its last factor tends to zero at each fixed frequency. Dominated convergence gives the norm limit. Equivalently the analysis multipliers have sum of squared moduli one, so the adjoint synthesis on these channels has no energy amplification. This is a Littlewood–Paley type decomposition by smooth overlapping filters, separate from the orthogonal dyadic martingale above. A single fixed $S_a$ has no bounded inverse on all frequencies since its multiplier decays there. Pushing $k_a(u)\,du$ forward by the phase homomorphism gives the same multipliers evaluated at $\log r$ (up to the Fourier sign convention) on compact-group characters. It gives the same complementary identity in Haar $L^2$. It does not identify a Haar phase observable with $f_Y$. [Lean multiplier verification](../lean/RiemannResearch.lean)

For the actual tapered signal let $a=T_1(Y)=\sqrt Y\,e^{-c_1 S(Y)}$ from round 44, where $S(Y)=(\log Y/\log\log Y)^{1/3}$ and $0<c_1<c/2$ for the constant $c$ in the band estimate there. For some $c_2>0$ one has
$$
\|(I-S_a)f_Y\|_2^2=O(e^{-c_2 S(Y)}),\qquad
\|(I-P_{h,s})f_Y\|_2^2=O(e^{-c_2 S(Y)})
       \quad(0<h\le a^{-1},\ s\in\mathbb R).
$$
To retain a decaying error, extend the round 44 band estimate up to $T_* =Y^{1/2+\eta}$, fixing $0<\eta<1/16$. Its proof on the large blocks $Z\ge Y^{3/4}$ uses $\delta\gg U^{-1}>Y^{-9/16}$ for large $Y$, which still holds for $U\le T_*$. The small-block argument and the taper bound are unchanged. Above $T_*$ the round 43 estimate is $O((\log(2Y))^2/T_*+Y\log(2Y)/T_*^2)$, decaying by a power of $Y$. Summing the extended band bounds between $a$ and $T_*$ gives $O((\log(2Y))^2/a+Ye^{-cS(Y)}/a^2)$.

The squared multiplier of the residual filter is at most $\min(1,\xi^2/a^2)$. For every $|t|\le a^{-1}$, the translation difference has squared multiplier $|e^{i t\xi}-1|^2\le4\min(1,\xi^2/a^2)$. Below $1$, the weighted energy is bounded by $O(a^{-2}\|f_Y\|^2)$, whose quantitative prime number theorem saving dominates $2c_1 S(Y)$. On dyadic bands $1\le U\le a$, multiply the round 44 estimate by $O(U^2/a^2)$ and sum. The two terms are bounded by
$$
 O\!\left(\frac{(\log(2Y))^2}{a}\right)
 +O\!\left(\frac{Y e^{-cS(Y)}\log(2Y)}{a^2}\right).
$$
Combining these ranges proves the claimed bound, taking any $0<c_2<c-2c_1$ and absorbing logarithmic factors.
For each cell $I$ the variance around its mean is $(2h)^{-1}\int_I\int_I |f(u)-f(v)|^2\,du\,dv$. Summing this and enlarging to all pairs with $|u-v|\le h$ bounds the loss by $(2h)^{-1}\int_{-h}^{h}\|f(\cdot+t)-f\|^2\,dt$. The translation estimate proves uniformity in the offset.

Thus the actual squared tapered norm equals either $\|S_a f_Y\|^2+O(e^{-c_2S(Y)})$ or $\|P_{h,s}f_Y\|^2+O(e^{-c_2S(Y)})$ at these resolutions. The total energy of all finer martingale details obeys the same decaying bound for the same offset. This is an unconditional transfer of the short-interval band estimate, with an additive loss for the unsmoothed signal at the chosen resolution. It uses a rate growing with the cutoff. It does not bound the remaining coarse or low-frequency energy or improve the full unconditional bound. [Round 44 band estimate](v22-chebyshev-low-frequency.md#frequency-intervals-and-short-interval-variance)

## Growth modes and the perturbation test

For $e^{zu}$ with $\Re z\ge0$, convolution by $k_a$ multiplies the mode by $m_a(z)$ directly. At an off-line exponent $z=\rho-1/2$ with $\Re\rho>1/2$, this multiplier is nonzero. For $0\le\Re z\le1/2$, $|\Im z|\le a$, and $a\ge1$, its modulus is at least $1/\sqrt{(3/2)^2+1}$. This protects modes uniformly on that band. There is attenuation at arbitrarily large imaginary parts for fixed $a$. For the one-sided Chebyshev signal, its Laplace transform is initially defined sufficiently far to the right and is the Mellin transform shifted by $1/2$. Multiplication by $m_a(z)$ leaves the nonzero residue at such an isolated pole nonzero on meromorphic continuation. This is a pole test, not a termwise lower bound on an infinite sum of modes. For comparison, a positive two-point kernel $\alpha\delta_0+(1-\alpha)\delta_h$ with $0<\alpha<1/2$ has a transform zero with positive real part, $(\log((1-\alpha)/\alpha)+i\pi)/h$. Positivity of the averaging measure alone can therefore hide an off-line exponent. The example can also be convolved with the exponential kernel to obtain an integrable positive density with the same zero.

For the earlier perturbed weights the normalized signal is asymptotic to $e^{u/2}w(e^u)$, where $w(e^u)=e^{-a_0v(u)}$ and $v'(u)\to0$. For each fixed $t$, the ratio of its values at $u-t$ and $u$ tends to $e^{-t/2}$. For large $u-t$ it is bounded by a constant times $e^{-t/4}$, using the derivative of $\log(e^{u/2}w(e^u))$. The remaining causal tail from bounded arguments is exponentially small after convolution. Dominated convergence gives a smoothed signal asymptotic to $a/(a+1/2)$ times the original, for fixed $a>0$. Thus this filter retains the perturbation's growth, rather than manufacturing small energy. At growing resolution the short-interval bounds already verified for that model give the same fine-tail transfer, leaving its excessive energy in the remaining channels. The perturbation changes the fixed signed arithmetic law $\mathbf1*\Lambda=\log$. [Rounds 45–47 perturbations](v22-multiscale-chebyshev.md#perturbation-test-at-more-than-one-base)

Weil positivity concerns the full explicit-formula quadratic form on its test class, with a signed prime side and zero-side data. Positivity of a Gram matrix of truncated divisor responses comes from its Hilbert space and does not supply Weil positivity. The classical Selberg integral supplies the short-window estimates that control the fine energy above. The filter and martingale identities organize the information with explicit reconstruction gains. The unsolved part remains the low-frequency energy contribution of actual cross-prime and large-divisor correlations. [v22 proof audit](v22-proof-audit.md)
