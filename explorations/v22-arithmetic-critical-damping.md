# Arithmetic Critical Damping Assessment

Round 59 evaluates Zeta's proposal to allow irreversible arithmetic observations and to distinguish intrinsic dissipation from an auxiliary dynamical model. Put $X(u)=e^{-u/2}(\psi(e^u)-e^u)$ on $u\ge0$, with zero extension to the left whenever needed. Changing the lower energy endpoint from $0$ to $\log2$ adds a fixed term. Write $g(f)=\limsup_{L\to\infty}L^{-1}\log(1+\int_0^L|f|^2)$. The round 58 benchmark is $g(X)\le1$. The round 42 detection threshold $g(X)=0$ is equivalent to finiteness of all positively damped square energies. The two time variables are $u$, which is the arithmetic log scale, and $\tau$, which is an auxiliary evolution parameter. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 58 energy benchmark](v22-quantitative-buffering-gap.md#energy-benchmarks-and-the-exact-detection-threshold)

## The prime Gram operator and its domain

On $L^2([0,\infty))$, $S_p$ is the causal right shift by $t_p=\log p$, with $S_p^*f(u)=f(u+t_p)$ and $S_p^*S_p=I$. Set $a_p=p^{-1/2}$ and take a nonempty finite squarefree $P$ with $w_p>0$. The proposed Gram operator is
$$
\mathcal L_P=\sum_{p\mid P}w_p[(1+a_p^2)I-a_p(S_p+S_p^*)],
\qquad
\ell_\pm=\sum_{p\mid P}w_p(1\pm a_p)^2.
$$
It is bounded, closed and self-adjoint on the whole Hilbert space. Triangle and reverse triangle inequalities give $\ell_- I\le\mathcal L_P\le\ell_+ I$, so its kernel is zero and it has a positive gap. This gap is present even for a single prime, due to the factor $a_p<1$. On the full line its real symbol is $\sum w_p(1+a_p^2-2a_p\cos(t_p\xi))$. The spectrum is exactly $[\ell_-,\ell_+]$ also on the half-line. The continuously varying symbol approaches both endpoints by simultaneous prime phase approximation, using rational independence of the finitely many prime logarithms. A normalized plane wave truncated far to the right on an interval of length tending to infinity is a Weyl sequence at its symbol value, since only bounded strips at the two ends of the interval incur shift error. Taking the closure of the symbol range gives the entire interval. Lean checks the finite symbol inequalities. [Lean formulas](../lean/RiemannResearch.lean) · [Round 55 phase density](v22-arithmetic-renormalization-network.md#signed-möbius-routing-and-its-sharp-worst-case-gain)

If $\sum_p w_p<\infty$, the infinite Gram sum converges in operator norm and retains these domain, self-adjointness and gap statements with the infinite sums. If $\sum_p w_p=\infty$, the proposed positive form is infinite on every nonzero vector, since $1-a_p\ge1-2^{-1/2}$. Its form domain is then $\{0\}$ and it supplies no densely defined limit with these weights. In particular dropping the diagonal to obtain a different operator is an extra renormalization. The factor $p^{-1/2}$ is fixed by the actual Möbius delay decomposition, but the square sum and the positive numbers $w_p$ are extra choices. The adjoint uses future values in $u$, so this generator is causal only in its separate evolution parameter $\tau$.

## Auxiliary dissipation and modal criticality

For the heat flow $Z(\tau)=e^{-\tau\mathcal L_P}Z_0$,
$$
\frac{d}{d\tau}\|Z\|^2=-2\langle Z,\mathcal L_PZ\rangle,
\qquad
e^{-2\ell_+\tau}\|Z_0\|^2\le\|Z(\tau)\|^2
\le e^{-2\ell_-\tau}\|Z_0\|^2.
$$
This is strict dissipation on nonzero unweighted $L^2$ data, even though the finite-time map has the bounded inverse $e^{\tau\mathcal L_P}$. For the second order evolution with bounded self-adjoint $\mathcal C\ge0$, taking the inner product with $\dot Z$ gives
$$
\frac{d}{d\tau}\left(\tfrac12\|\dot Z\|^2+
                         \tfrac12\langle Z,\mathcal L_PZ\rangle\right)
=-\langle\dot Z,\mathcal C\dot Z\rangle.
$$
The scalar mode interpretation requires $\mathcal C$ to act as a function of $\mathcal L_P$. In a mode with $\lambda>0$ and scalar $c\ge0$, the slow decay rate in $\tau$ is $c/2$ below and at $c=2\sqrt\lambda$, and $(c-\sqrt{c^2-4\lambda})/2$ above. It is maximized at criticality separately for each mode. At the double root the solution has a linear polynomial times its exponential, so this comparison concerns exponential rates, rather than an optimal finite-time estimate for every initial state. A single constant $c$ cannot be critical across a nontrivial spectral interval. The choice $\mathcal C=2\sqrt{\mathcal L_P}$ is a spectral construction which enforces the condition. With zero initial velocity its position map is
$$
h_\tau(\mathcal L_P),\qquad h_\tau(\lambda)=(1+\tau\sqrt\lambda)e^{-\tau\sqrt\lambda}.
$$
Each fixed map is invertible on unweighted $L^2$, while its inverse cost can grow with $\tau$ and its infinite-time limit is zero. The intrinsic delay equation is a first-order equation with nonlocal memory. Its critical condition would involve the zeros of its analytic characteristic function, not the discriminant of a quadratic imposed on the auxiliary problem.

## Fixed-time pole tests on the true arithmetic signal

A positive Hilbert-space gap alone does not show what the operation does to the actual wave, which need not be in unweighted $L^2$. It is in $L^2(e^{-u}du)$ by the unconditional quantitative prime number theorem. For any fixed real $\beta$, exponential conjugation $f\mapsto e^{-\beta u}f$ changes $S_p$ and $S_p^*$ to $e^{-\beta t_p}S_p$ and $e^{\beta t_p}S_p^*$. Finite Gram heat and its inverse are bounded on each such weighted space by the bounded generator series. The series agree on intersections. At $\beta=1/2$ the conjugated operator is accretive because
$$
\operatorname{Re}\langle f,\mathcal L_{P,\beta}f\rangle\ge
\left(\sum w_p[1+a_p^2-2a_p\cosh(\beta t_p)]\right)\|f\|^2,
$$
and the coefficient in parentheses is zero at $\beta=1/2$. Thus the weighted heat operators there are uniformly contractive. In particular fixed heat time preserves $g$ itself on the actual input, using both bounded maps on every positive exponential weight and the equivalence between weighted membership and a growth-rate upper bound. The following transform test identifies the specific poles as well.

Define the entire symbol
$$
\ell_P(z)=\sum w_p[1+a_p^2-a_p(e^{-zt_p}+e^{zt_p})].
$$
For the half-line heat output $f_\tau$, its Laplace transform satisfies
$$
\widehat f_\tau(z)=e^{-\tau\ell_P(z)}\widehat X(z)
 -\int_0^\tau e^{-(\tau-s)\ell_P(z)}B_s(z)ds,\qquad
B_s(z)=\sum w_pa_pe^{zt_p}\int_0^{t_p}e^{-zv}f_s(v)dv .
\tag{1}
$$
The boundary term comes from the actual adjoint, since the transform of a left shift subtracts the interval $[0,t_p]$. Equation (1) holds initially for $\Re z>1/2$ by weighted boundedness and differentiation in the auxiliary time. The correction is entire for each finite $\tau$ by local uniform bounds on the finite intervals. The exponential is entire and nonzero. Every hypothetical off-line pole of $\widehat X$ with $0<\Re z<1/2$ therefore persists. This test also applies to simultaneous modes through the meromorphic identity, without estimating their pointwise interference.

There is a corresponding test for the critical position with zero velocity. For $\tau>0$ use the positive subordination identity
$$
h_\tau(\lambda)=\int_0^\infty e^{-t\lambda}
        \frac{\tau^3}{4\sqrt\pi}t^{-5/2}e^{-\tau^2/(4t)}dt .
$$
It follows by applying $1-\tau\partial_\tau$ to the standard Gaussian subordination formula for $e^{-\tau\sqrt\lambda}$. The density has total mass one. This extends the position map to the actual data by weighted contraction at $\beta=1/2$. On the whole open strip $|\Re z|<1/2$, $\operatorname{Re}\ell_P(z)>0$ by the displayed accretivity bound with $\beta=\Re z$. There is an open overlap with $\Re z>1/2$ around any boundary frequency with at least one nonzero phase modulo $2\pi$. In the union of the strip and such an overlap, the correction in (1) is bounded uniformly in heat time on compact subsets with $\Re\ell_P>0$, since $B_s$ is uniformly bounded there by weighted contraction. Subordination therefore gives the meromorphic continuation $h_\tau(\ell_P(z))\widehat X(z)$ plus a holomorphic correction. On the strip the square root has positive real part, so the multiplier is nonzero. A subpower energy bound for this critical observable still excludes off-line poles by round 42. Initial velocity zero is part of this test; a second freely chosen signal could introduce additional cancellations.

The infinite-time limit loses the information. On ordinary $L^2$ the gap forces both maps to zero. The same strong limit holds in the weighted space at $\beta=1/2$ on the actual data: after conjugation the heat expansion is bounded in absolute value by the bilateral translation semigroup applied to the zero extension of $|f|$, using the nonnegative coefficients $w_pa_p^2$ and $w_p$ for the right and left shifts. The diagonal is their total mass, and terms of the half-line expansion are those surviving the boundary at each shift. The real part of the bilateral symbol is $\sum w_p(1+a_p^2)(1-\cos(t_p\xi))$, positive almost everywhere. Dominated convergence in Plancherel gives strong convergence to zero there and hence for the half-line output. The position limit follows by subordination since its mixing time tends to infinity in probability as $\tau\to\infty$. The zero observable cannot distinguish any pole. For real growing exponents $z=a$, the auxiliary symbol vanishes at $a=1/2$ and is positive for $0\le a<1/2$. The boundary $a=1/2$ corresponds to $s=1$ in Mellin variables. It is distinct from $a=0$, the marginal arithmetic stability line for a mode $e^{au+i\gamma u}$. [Round 56 source poles](v22-arithmetic-buffering.md#the-actual-source-and-its-spectrum)

## An Euler-product causal dissipative comparison

There is a causal auxiliary semigroup with rates supplied by the Euler factors themselves. Fix an abscissa $\sigma>1$, and for each prime power use $r_{p,k}=1/(k p^{k\sigma})$. These are the coefficients of $\log\zeta(\sigma)$, so $r=\sum r_{p,k}<\infty$. Define
$$
G_\sigma=\sum_{p,k}r_{p,k}(S_{p^k}-I),\qquad
T_\tau=e^{\tau G_\sigma}.
$$
These weights arise from the logarithmic Euler product and the choice of abscissa is external. Expanding yields a probability distribution of the total delay from a compound Poisson sum. The forward evolution is causal in $u$ and
$$
\frac{d}{d\tau}\|T_\tau f\|^2
=-\sum_{p,k}r_{p,k}\|(S_{p^k}-I)T_\tau f\|^2.
$$
The rate has no uniform positive gap, as can be seen on large normalized constant intervals and then controlling the tail of the summable coefficients. The finite-time causal inverse is bounded by $e^{2\tau r}$ uniformly on any finite horizon. Its transform is
$$
H_\tau(z)=\exp\{\tau[\log\zeta(\sigma+z)-\log\zeta(\sigma)]\}.
$$
The Euler-series logarithm is analytic on $\Re(\sigma+z)>1$, so $H_\tau$ is bounded and nonzero on $\Re z\ge0$. It preserves each detecting pole and $g$ at fixed $\tau$. The positive boundary in this construction follows from absolute Euler convergence and does not select $s=1/2$. The limit as $\tau\to\infty$ loses the information: the probability that the total delay remains in any fixed interval tends to zero, since every jump is at least $\log2$. Thus on any fixed arithmetic interval the actual locally bounded signal tends to zero under this observation.

This causal example also tests genuinely scale-dependent time. For $f(u)=\mathbf1_{u\ge0}e^{au}$ with $a>0$ and $\tau(u)=cu$, the Poisson representation gives $|T_{\tau(u)}f(u)|\le e^{(a-c\kappa(a))u}$, where $\kappa(a)=\sum r_{p,k}(1-p^{-ka})>0$. Choosing $c>a/\kappa(a)$ hides the growing mode although each fixed-time multiplier is nonzero. A shift of the Laplace variable by artificial attenuation $f\mapsto e^{-cu}f$ similarly maps $g$ to $\max(0,g-2c)$ for finite $g$, as follows by comparing unit block norms. The exact undamped arithmetic memory instead has characteristic function $1+\widehat K(z)=\zeta(1/2+z)$ in its initial half-plane. Assuming its reciprocal is analytic without zeros of the denominator throughout the detecting region would exclude the relevant zeta zeros by assumption. No such input is used here. [Round 56 exact causal equation](v22-arithmetic-buffering.md#exact-causal-feedback-and-its-sign-obstruction)

## Growth-preserving compression and variable block time

There is a genuinely noninjective observation on the actual wave. Keep the coarse density-cell means at the round 54 width and discard their fine details. Transport the projection through the isometry $R(x)\mapsto e^{-u/2}R(e^u)$ of the corresponding weighted energies, and call the output $Z$. Round 54 gives $X-Z\in L^2$ on the half-line, even though the projection has a large kernel. The triangle inequality on every initial interval proves $g(Z)=g(X)$, since the difference of their cumulative square-root energies is bounded. By Cauchy–Schwarz the transform of the discarded part is holomorphic on $\Re z>0$, so it cannot cancel a pole there. More generally an error of growth rate zero suffices for the equality of rates by the same inequality. This is an advantage of permitting irreversible observation: the fine detail channels need not be retained for detection, and the independent round 54 error estimate is the certificate. The resulting coarse energy still requires its original signed bound. An unrelated projection can fail the test: removing the local span of $e^{(a+i\gamma)(u-j)}$ on every unit block annihilates the whole mode $e^{(a+i\gamma)u}$, even when $a>0$. The summable discarded detail for the actual wave is what certifies the density-cell projection. [Round 54 summable details](v22-hierarchical-cell-energy.md#unconditional-bounds-for-intermediate-levels)

A second exact test uses blocks $I_j=[j,j+1)$ and the positive compression $\mathcal L_j$ of the fixed Gram operator to each block by zero extension. Set $E_j(f)=\int_{I_j}|f|^2$. Acting at time $\tau_j$ separately gives
$$
e^{-2\ell_+\tau_j}E_j(X)\le E_j(Z)\le e^{-2\ell_-\tau_j}E_j(X).
$$
Here $g(f)=\max(0,\limsup_{j\to\infty}j^{-1}\log E_j(f))$ for locally square-integrable $f$ of finite growth rate, with $\log0=-\infty$. The upper direction follows by summing the block bounds with any larger positive exponent. Thus $\tau_j=o(j)$ preserves $g$ exactly. More generally for varying generators the same conclusion holds if $\tau_j\|\mathcal L_j\|=o(j)$. The critical zero-velocity block map has the same sublinear-time property, with $\sqrt{\|\mathcal L_j\|}$ in place of $\|\mathcal L_j\|$ for the converse bound, since $h_\tau(\lambda)\ge e^{-\tau\sqrt{\lambda}}$ and $h_\tau(\lambda)\le1$. These are growth tests rather than claims that a blockwise transform is a Laplace multiplier.

If $\tau_j=cj$, the heat observation can subtract up to a full exponent, with
$$
\max(0,g(X)-2c\ell_+)\le g(Z)\le\max(0,g(X)-2c\ell_-).
$$
Large $c$ yields a stable output even for the round 45–58 common-mode perturbations or any other input of bounded exponential rate. Its inverse cost is itself exponential in $j$. Thus the block upper bound at this cooling rate cannot certify stability of the original arithmetic signal. The same obstruction applies to critical position cooling at linear times using its polynomial times exponential envelope. [Earlier common-mode perturbation](v22-hierarchical-cell-energy.md#testing-the-common-mode)

## The actual arithmetic energy balance

There is a canonical dissipative term at the true scale $u$, without introducing $\tau$. Put $x_u=X(u)$, and let $a_n=\Lambda(n)/\sqrt n$ be the jump at $u=\log n$. Away from jumps $X'=-X/2-e^{u/2}$. The exact signed forcing and its causal memory formulation are
$$
dX=-\tfrac12 Xdu+d\nu,\qquad
d\nu=\sum_{n\ge2}a_n\delta_{\log n}-e^{u/2}du,\qquad
X(v)=e^{-(v-w)/2}X(w)+\int_{(w,v]}e^{-(v-u)/2}d\nu(u).
$$
Thus the physical normalization gives a canonical relaxation rate $1/2$ for the homogeneous equation. The forcing remains signed and depends on all prime powers and the continuous background.

For $V=X^2$ the actual energy law is
$$
dV+Vdu=\sum_{n\ge2}a_n^2\delta_{\log n}+2X_-d\nu ,
\tag{2}
$$
where the left limit is used at jumps. The jump identity is $(X_-+a_n)^2-X_-^2=a_n^2+2a_nX_-$. Lean checks this polarization. The first measure on the right is nonnegative and independently small. On $I_j=(j,j+1]$ its mass $J_j$ is $O(1+j)$ since $\Lambda(n)^2\le\log n\,\Lambda(n)$ and $\psi(x)\ll x$. The accumulated diagonal injection is $O((1+L)^2)$. The remaining signed exchange
$$
G_j=2\left(\sum_{j<\log n\le j+1}a_n X((\log n)^-)
             -\int_j^{j+1} e^{u/2}X(u)du\right)
$$
includes the earlier state and its exponentially decaying memory. Neither the fact that the jumps are positive nor the existence of the homogeneous term fixes the sign of this pairing. In particular deriving a bound for this exchange by substituting the energy endpoint identity in (2) would use the energy already being estimated.

The memory of earlier data can be separated exactly from the fresh forcing. Take $I=(j,j+1]$ and substitute the causal formula for $X(u^-)$ in $G_j$. This yields
$$
G_j+J_j
 =2X(j)\int_I e^{-(u-j)/2}d\nu(u)
   +\iint_{I\times I}e^{-|u-v|/2}d\nu(u)d\nu(v).
$$
The diagonal mass of the double integral is $J_j$ because the continuous background has no atoms. The double integral is nonnegative, independently of the signs of the individual prime and background contributions. Indeed its kernel is the integral of $e^{-(t-u)/2}e^{-(t-v)/2}$ over $t\ge\max(u,v)$, so the double integral is a squared causal-response norm over $t\ge j$. This gives a positive memory representation for the fresh signed forcing, while the pairing with the earlier state can have either sign. Positivity places no useful upper bound on the fresh forcing norm or the combined exchange.

Write $Q_j$ for the nonnegative double integral above, and $F_j(t)=\int_{(j,t]}e^{-(t-u)/2}d\nu(u)$ for $j\le t\le j+1$. The response after $j+1$ is $e^{-(t-j-1)/2}F_j(j+1)$, so the squared causal-response representation gives exactly
$$
Q_j=\int_j^{j+1}|F_j(t)|^2dt+|F_j(j+1)|^2.
$$
In physical variables with $Y=e^j$ this is the anchored forcing energy $\int_Y^{eY}|R(x)-R(Y)|^2dx/x^2+|R(eY)-R(Y)|^2/(eY)$. The true arithmetic scale therefore has an unconditional damped recurrence with an arithmetic injection:
$$
V(j+1)\le(2/e)V(j)+2Q_j,\qquad
\int_j^{j+1}V\le 2(1-e^{-1})V(j)+2Q_j .
$$
These follow by applying the squared triangle bound to $X(t)=e^{-(t-j)/2}X(j)+F_j(t)$. Summing gives $\mathcal E(L)\ll V(0)+\sum_{0\le j\le\lfloor L\rfloor}Q_j$ for $L\ge\log2$. Thus subpower $Q_j\ll_\varepsilon e^{\varepsilon j}$ for every $\varepsilon>0$ would suffice for the exact detection threshold, and polynomial $Q_j$ would suffice for the stronger polynomial goal. The available explicit upper bound on $Q_j$ is $O(e^j e^{-2D F(j)})$ from the original pointwise estimate and the displayed formula for $F_j$. It retains exponent one. The physical contraction is proved here; the outstanding estimate concerns the fresh signed injection, not the value of an auxiliary damping coefficient.

For example an independent estimate $G_j\le(1-\kappa)\int_{I_j}V+O((1+j)^B)$ with fixed $\kappa>0$ and finite $B\ge0$ would imply polynomial cumulative energy by summing (2) and using the nonnegative terminal $V$. This identifies an absorption condition and a quantitative injection scale. From the round 58 explicit prime number theorem, the separate absolute estimates on the two exchange terms at $Y=e^j$ are only $O(Y e^{-D F(j)})$. The energy identity itself can improve that upper envelope to $O(Y e^{-2D F(j)}+j)$ using the same original energy and endpoint bounds, and gives no independent improvement. Achieving a directly polynomial bound for the combined exchange from the separate envelopes would require cancellation of a full factor $Y^{1-o(1)}$, up to subpower factors. Alternatively an independent signed estimate that absorbs the correlated part of the present energy could suffice without bounding those two terms separately. The fixed auxiliary gaps, earlier delayed completion, and the round 58 moving amplification band supply no such estimate. [Round 58 residual gap](v22-quantitative-buffering-gap.md#remaining-powers-and-sufficiency-verdict)

## Assessment

| Question | Result |
|---|---|
| Intrinsic arithmetic mechanism | The physical signed forcing and the homogeneous term in (2) are exact. The Euler-product rates give a distinct causal auxiliary semigroup, with a chosen convergence abscissa. |
| Dissipation law | Both auxiliary flows have exact norm or energy dissipation. The physical law has a nonnegative damping term and independently bounded diagonal injection, together with a signed exchange of unknown absorption. |
| Natural criticality | The Gram-square-root choice is critical by construction in auxiliary time. The actual forcing is a memory problem and no arithmetic law selects a critical modal coefficient or equates damping with the marginal zero line. |
| Irreversible advantage | The round 54 coarse projection can discard fine details while preserving detection. Sublinear block cooling also preserves the rate. |
| Detecting off-line zeros | Fixed heat and fixed zero-velocity critical position preserve poles with their boundary corrections. Full cooling and sufficiently fast scale-dependent cooling can lose detection. |
| Improved original growth bound | The original upper exponent remains $g\le1$. The exact threshold is still $g=0$. |
| Missing bound | A signed arithmetic estimate of the exchange in (2) with independent absorption or a subpower net injection. Its currently available envelope still allows one full exponent of growth. |

The results retain the previous perturbations and introduce no second buffering layer or RH-equivalent hypothesis. They separate spectral stability in auxiliary time from marginal growth on the original arithmetic scale.
