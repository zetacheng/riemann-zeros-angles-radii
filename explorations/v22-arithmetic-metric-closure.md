# Spherical closure and the arithmetic observation map

Round 48 tests Zeta's proposal that an arithmetic system closes on a sphere in a positive metric, with actual Chebyshev energy controlled by a part of the state. Write $R(x)=\psi(x)-x$, $W(u)=e^{-u/2}R(e^u)$, and $\ell=\log2$. The dyadic energy is $E_j=\int_{j\ell}^{(j+1)\ell}|W(u)|^2\,du$. The results below concern these interval norms. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 47](v22-multiscale-chebyshev.md)

## A common positive space with an independent complement

For $b>1$ and integer $j\ge1$, let $E_{b,j}$ be the energy on $[j\log b,(j+1)\log b]$ in the logarithmic variable. Define the actual state
$$
q(t)=\mathbf1_{t\ge0}\frac{R(e^t)}{e^t}\ \in L^2(\mathbb R,dt).
$$
The quantitative prime number theorem gives $q(t)=O((1+t)^{-2})$ for large positive $t$, so membership is unconditional. The interval $(0,\log2)$ already gives a nonzero state. This profile is built from the von Mangoldt prefix and its continuous reference. For $b>0$, set $U_bq(t)=q(t+\log b)$. Translation preserves Lebesgue measure, so $U_b$ is unitary with inverse $U_{1/b}$, and $U_bU_c=U_{bc}$. This is a common state space and a positive invariant metric for all scales, derived from the translation action on the specified profile.

For each $b>1$ choose two fixed multiplication operators with symbols
$$
C_b(t)=b^{-1/2}e^{t/2}\mathbf1_{[0,\log b]}(t),\qquad
J_b(t)=\sqrt{1-C_b(t)^2}.
$$
These symbols are real and bounded by $1$. They are fixed independently of any block energy. In particular the complementary energy is the direct arithmetic integral
$$
B_{b,j}=\int_{\mathbb R}J_b(t)^2\,|q(t+j\log b)|^2\,dt .
$$
In physical coordinates this integral counts all relative-residual energy outside the observed interval with weight $dx/x$, and inside the interval with the additional nonnegative weight $1-x/b^{j+1}$. Thus the complement has a fixed arithmetic prescription even before comparing the two norms. The two-channel map $z\mapsto(C_bz,J_bz)$ is an isometry. Its two squared norms on the shifted state satisfy the exact relation
$$
b^{-(j+1)}E_{b,j}+B_{b,j}=\|q\|_2^2 .
$$
Indeed $W(u)=e^{u/2}q(u)$ on the interval being observed. To recover $E_{b,j}$ itself, the linear observation is $b^{(j+1)/2}C_b$. Its operator norm on the ambient Hilbert space is exactly $b^{(j+1)/2}$, since the essential supremum of $C_b$ is $1$. Thus this concrete sphere supplies an exponential bound for the undamped energy. The stronger estimate of round 43 remains available from the prime number theorem. [Round 43 energy bound](v22-chebyshev-energy.md#unconditional-bound-for-the-whole-energy)

For a finite cutoff $q_M=\mathbf1_{[0,M]}q$, the norm tends to that of $q$, and $\|U_b(q_M-q)\|_2=\|q_M-q\|_2$ uniformly in $b$. Both fixed multipliers are contractions. The discounted observations converge uniformly in $j$, and are exact whenever the whole observed interval lies below $M$. Undoing the discount multiplies the cutoff error bound by $b^{(j+1)/2}$. A uniform approximation for the discounted geometry gives no uniform approximation bound for the undamped observation.

The Gram kernel $\langle U_bq,U_cq\rangle$ is positive definite in the sense of nonnegative finite Gram matrices, and invariant under simultaneous scaling of $b,c$. The orbit lies on a sphere, but its sequence along $b=2^j$ converges weakly to zero. For compactly supported test functions and compactly supported approximations of $q$, the translates eventually have disjoint supports. Density and the isometry give weak convergence for all tests. The norms are a fixed nonzero number. Consequently this orbit is not relatively compact in norm, despite lying on a closed sphere.

## The affine metric is rigid on the arithmetic basis

Use the positive-integer basis of round 45, with $Te_n=e_{n+1}$ and $S_ae_n=e_{an}$. Let $G$ be a positive definite Hermitian form on the finite-support vectors that makes $T$ and every prime dilation isometric. The prime shifts generate all integer dilations. Translation invariance makes the matrix of $G$ constant along each diagonal. The dilation of the pair $(1,2)$ to $(a,2a)$ shows that every positive gap shares the same entry $\alpha$, and negative gaps have the conjugate entry. The diagonal entry is constant, say $\gamma$.

To see that $\alpha$ is real and nonnegative, take two vectors given by averages of two successive disjoint blocks of $N$ basis vectors. Their $G$-squared norms are each $\gamma/N+(1-1/N)\Re\alpha$. The inner product between the two averages is $\alpha$ or its conjugate, depending on the inner product convention. Cauchy–Schwarz as $N\to\infty$ gives $|\alpha|\le\Re\alpha$. Testing a difference of two basis vectors gives $\beta=\gamma-\alpha>0$. Thus
$$
\|v\|_G^2=\beta\sum_n|v_n|^2+\alpha\left|\sum_n v_n\right|^2,
\qquad \beta>0,\quad \alpha\ge0 .
$$
Conversely these forms are invariant since $T$ and $S_a$ preserve both the square-sum and the sum on finitely supported vectors. When the form is bounded on the original $\ell^2$, the test vector which is $1/\sqrt N$ at $N$ sites forces $\alpha=0$. If unbounded forms on the finite core are allowed, the extra term is the total-mass coordinate. On balanced vectors it vanishes exactly, even before completing the space. This classification uses the additive shift as well as the dilations. It does not constrain every dilation-only metric. A finite cutoff of the additive shift obtained by projecting after each step is nilpotent, so it cannot be isometric in a positive definite norm on that cutoff space. The full shift and its escaping boundary data must be retained when checking invariance. Lean verifies the real kernel classification and the balanced quadratic-form identity. [Lean source](../lean/RiemannResearch.lean) · [Affine shifts](v22-affine-chebyshev.md)

The natural cumulative observation has an increasing gain even on balanced vectors. With coefficient normalization $v_n=a_n/\sqrt n$, define
$$
(A_Xv)(x)=\frac1x\sum_{n\le x}\sqrt n\,v_n,
\qquad X\le x\le2X ,
$$
as a map to $L^2([X,2X],dx)$. For $a_n=\Lambda(n)-1$ up to the cutoff, the numerator is $R(x)+\{x\}$. The normalized rounding discrepancy has finite square integral over $[2,\infty)$. The known second moment of $\Lambda$ gives an $O((\log X)^2)$ square-sum for the arithmetic input on $n\le2X$, so a uniform observation bound would be enough for polynomial block energy. In fact Cauchy–Schwarz only gives the ambient bound $\|A_X\|^2\ll X$, and the next test shows this order is attained.

Choose three separated subintervals strictly inside $(X,2X)$, each of length a fixed positive fraction of $X$. Use either all integers or only primes in each interval. Write $m_i$ for the three counts and $\eta_i$ for the average of $\sqrt{n/X}$ in interval $i$. The $\eta_i$ are bounded, positive and uniformly separated. Pick three masses $\lambda_i$ with
$$
\lambda_1=1,\qquad \sum_i\lambda_i=0,\qquad
\sum_i\lambda_i\eta_i=0,
$$
by solving the last two equations for $\lambda_2,\lambda_3$. The solution is bounded independently of $X$. Put $v_n=\lambda_i/m_i$ at the chosen sites of interval $i$, zero elsewhere. This satisfies both $\sum_n v_n=0$ and $\sum_n\sqrt n\,v_n=0$, while $\|v\|_2^2=O(1/\min_i m_i)$. In the gap between the first and second intervals the numerator of $A_Xv$ is $\sqrt X\,\eta_1$. Integrating over the gap yields $\|A_Xv\|_2^2\gg1$. The squared operator gain is therefore $\gg X$ for the integer test and $\gg X/\log X$ for the prime test, using the prime number theorem on each fixed relative subinterval. Both tests have zero initial and final prefix mass outside the chosen shell.

For every affine-invariant form above the test vectors have $\|v\|_G^2=\beta\|v\|_2^2$. Thus no uniform bound for this observation on the finite core can come from a fixed such metric, even on balanced prime-supported tests. If cutoff metrics are rescaled to accommodate the prime test, their balanced coefficient $\beta_X$ must grow at least like $X/\log X$ for a fixed observation norm. Even without invariance, if a cutoff metric obeys $\|v\|_{G_X}^2\le C(\log(2X))^r\|v\|_2^2$ on these tests, the squared observation gain in that metric is at least of order $X/(\log(2X))^{r+1}$. Thus a metric with at most polylogarithmic inflation in this geometry cannot give a uniform or polylogarithmic observation bound on the indicated ambient class. These are tests of an ambient inequality. They do not rule out a bound restricted to the actual arithmetic state and using cancellation peculiar to its amplitudes.

## Compact observation is incompatible with the actual undamped blocks

There is an unconditional obstruction on the actual arithmetic signal. If $\rho=1/2+i\gamma$ is a critical-line zero of $\zeta$ of multiplicity $m$, then
$$
\limsup_{L\to\infty}\frac1L\int_0^L |W(u)|^2\,du
   \ \ge\ \frac{m^2}{|\rho|^2}.
$$
Hardy's theorem supplies such a zero. The claim concerns the actual block energies and uses no assertion about the other zeros. [Hardy and Littlewood, critical-line zeros](https://doi.org/10.1007/BF01211614)

For the proof, put $A(L)=\int_0^L|W|^2$. If the left side is infinite the inequality holds. Otherwise write it as $M$. The bound $A(L)=O(1+L)$ ensures weighted square integrability for every positive exponential rate. Cauchy–Schwarz and exponential domination then make
$$
F(s)=\int_1^\infty R(x)x^{-s-1}\,dx
$$
holomorphic on $\Re s>1/2$. On $\Re s>1$ it is $-\zeta'(s)/(s\zeta(s))-1/(s-1)$, by the convergent von Mangoldt Dirichlet series. The identity extends meromorphically throughout the open half-plane. In a punctured neighborhood of $\rho$, the same meromorphic expression has residue $-m/\rho$, so $\epsilon F(\rho+\epsilon)\to-m/\rho$ as $\epsilon\downarrow0$. Cauchy–Schwarz gives
$$
|\epsilon F(\rho+\epsilon)|^2
\le \epsilon\int_0^\infty |W(u)|^2e^{-\epsilon u}\,du
=\epsilon^2\int_0^\infty A(u)e^{-\epsilon u}\,du .
$$
The limsup of the right side is at most $M$, by the definition of $M$ and $\epsilon^2\int_0^\infty u e^{-\epsilon u}\,du=1$. This proves the claim. The Mellin mechanism and the local pole calculation are the same as in the earlier verified continuation and Perron arguments. The lower bound itself is a mathematical derivation in this note. [Lean Mellin continuation and pole calculations](../lean/RiemannResearch.lean)

In particular $W\notin L^2([0,\infty))$, and the dyadic $E_j$ cannot tend to zero, since their Cesàro mean would then tend to zero. The unweighted positive translation metric on the full signal therefore has infinite norm. Also, any fixed compact operator from the relative-residual translation space into a Hilbert space sends $U_{2^j}q$ to a norm-null sequence, because these states are bounded and weakly null. Its output norm cannot represent or uniformly dominate $E_j^{1/2}$. This rules out compact observations of this particular arithmetic lift. General bounded observations on a noncompact orbit need a separate argument.

## What kind of closure would give an upper bound

An equality of algebraic paths does not produce a bounded orbit. For example $U_b z=\sqrt b\,z$ on the real line has the exact multiplicative group law and trivial products on every formal round trip using inverses. With $b>1$ its iterates grow exponentially and no positive invariant norm exists. Multiplying such a representation by a unit-modulus phase leaves the growth. In the positive dilation semigroup there are no nontrivial positive-step returns to scale $1$. Adding inverse steps gives identities on closed scale paths while allowing expansion on each open path. The earlier reflected pair in v22 illustrates the related difference between indefinite invariance and a positive norm. If an arithmetic representation is required to contain a nonzero mode $v_\rho$ with eigenvalue $b^{\rho-1/2}$, invariance of a positive norm immediately forces $\Re\rho=1/2$. A faithful embedding of every such mode must therefore be established independently. An individual Perron residue formula supplies its scalar coefficient and no positive invariant realization.

A genuinely compact closure in the group of bounded invertible operators, with a strongly continuous representation, would provide a uniformly comparable invariant metric by Haar averaging. In detail both $\|U\|$ and $\|U^{-1}\|$ are uniformly bounded by the uniform boundedness principle on the compact group, and averaging $\langle Uv,Uw\rangle$ gives lower and upper norm bounds and exact invariance. A unitary orbit on a Hilbert sphere need not have that compactness, as the relative residual above shows. Positivity of a kernel gives a Hilbert representation for its own coordinates; the observation of the arithmetic interval still needs a norm estimate.

If a geometry supplies $\|z_{j+1}\|_G^2\le(1+C/(j+1))\|z_j\|_G^2$ and $E_j^{1/2}\le C'(1+j)^k\|z_j\|_G$, iterating the first inequality and summing the second yields a polynomial bound on the cumulative energy in $\log Y$. The round 42 Lean criterion then applies. A fixed sphere with a uniformly bounded observation would even give $O(\log Y)$. Existence of a positive invariant metric by itself is unconditional, as the two constructions above show. A permissive requirement of *some* unitary lift with polynomial observation gain and a finite initial vector is equivalent to polynomial energy: if the energy already has a polynomial bound, a heavily downweighted sequence of the observed blocks belongs to $\ell^2$, and a bilateral shift with polynomially rescaled coordinate evaluation gives such a lift. The point requiring independent arithmetic input is the size of the lift or the gain, before using the desired energy estimate. [Round 42 Lean implication](../lean/RiemannResearch.lean)

The perturbations from rounds 45–47 remain in the relative-residual Hilbert space and obey the same affine metric identities and scale compatibility. Their undamped block energy still grows faster than any polynomial in the block index. Those tests eliminate bounds obtained from these structures alone. The true identity $\mathbf1*\Lambda=\log$ distinguishes the actual amplitudes, and round 47 exploits it in the small-divisor kernel. No metric argument here controls the remaining signed correlations at those amplitudes. The round 43 unconditional upper bound for the full energy is unchanged. [Round 47 signed divisor problem](v22-multiscale-chebyshev.md#the-remaining-signed-large-divisors) · [Perturbation](v22-multiscale-chebyshev.md#perturbation-test-at-more-than-one-base)
