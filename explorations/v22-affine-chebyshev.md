# Additive and multiplicative shifts for the Chebyshev residual

Round 45 uses the positive-integer Hilbert space from v22 §§38–41 and the triangular additive correlation kernel from round 44. The mixed relation gives exact restrictions on additive gaps and a natural place for the von Mangoldt operator. The estimates below use classical unconditional inputs. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 44](v22-chebyshev-low-frequency.md)

## The affine relation and common invariants

Let $Te_n=e_{n+1}$ and $S_ae_n=e_{an}$, for $a,n\ge1$. Both are isometries since each map sends the orthonormal basis to distinct basis vectors. The identities
$$
S_aT^h=T^{ah}S_a,\qquad S_aS_c=S_{ac}
$$
follow on the basis and extend by continuity. They implement $(b,a)(d,c)=(b+ad,ac)$ by $(b,a)\mapsto T^bS_a$, for $b,d\ge0$. Lean checks the first identity on complex finite-support vectors with positive-integer indices. For $a>1$, the ranges of $T^aS_a$ and $TS_a$ are orthogonal, so $\|[S_a,T]\|=\sqrt2$. Moreover,
$$
 S_a^*T^hS_a=
 \begin{cases}T^{h/a},&a\mid h,\$$2pt]0,&a\nmid h.\end{cases}
$$
This is exact decimation of integral additive gaps. For instance, invariance of a state $\omega$ under $A\mapsto S_a^* A S_a$, for just one $a>1$, would force $\omega(T^h)=0$ for every $h>0$. Repeatedly divide $h$ by $a$ until it is indivisible. Thus such a stationarity assumption deletes actual additive correlations, including the positive gap-one contribution from $2,3$ for the uncentered finite von Mangoldt vector.

The bounded common commutant of $T$ and any one $S_a$ with $a>1$ is scalar, even without imposing commutation with the adjoints. Indeed, if $A$ commutes with $T$, then $Ae_n=T^{n-1}u$ where $u=Ae_1$. Commutation with $S_a$ at $e_1$ gives $T^{a-1}u=S_a u$. Comparing the coefficient at $e_{a+j}$ yields $u_{1+j}=0$ if $a\nmid j$, and $u_{1+j}=u_{1+j/a}$ if $a\mid j$. Every positive $j$ eventually falls in the first case. Thus $u=u_1e_1$ and $A=u_1 I$.

On the doubled space, simultaneous translation preserves $m-n$, while simultaneous dilation sends it to $a(m-n)$. The common diagonal invariants of the simultaneous translation and all prime dilations therefore depend only on the sign of $m-n$, including zero. Translation reduces a diagonal invariant to a function of the difference. Two positive differences can each be dilated to their common multiple, and the same argument applies to negative differences. The ratio $m/n$ of the purely multiplicative model changes under simultaneous translation whenever $m\ne n$.

Let $D e_n=(\log n)e_n$ as in v22, and $U_t=e^{-itD}$. On basis vectors with $n\ge Z>0$, the norm of $[U_t,T^h]$ is at most $|t|\log(1+h/Z)\le |t|h/Z$. The coefficient difference is exactly controlled by the phase $t\log(1+h/n)$. Thus on a band $|t|\le U$, nearby positions with $h\ll Z/U$ have almost the same phase. Affine covariance itself yields no oscillatory cancellation among those near pairs. [Lean source](../lean/RiemannResearch.lean)

## Weights and the positive triangular kernel

The boundary projection $P_1=I-TT^*$ selects $e_1$. The projection $S_nP_1S_n^*$ selects $e_n$, so the finite von Mangoldt diagonal operator is
$$
L_N=\sum_{p^k\le N}(\log p) S_{p^k}P_1S_{p^k}^*.
$$
The coefficient $\log p$ is the increment in $D$ along the primitive dilation $S_p$, since $[D,S_p]=(\log p)S_p$. Equivalently, on the finite-support core the untruncated diagonal is the locally finite sum $\sum_{d\ge1}\mu(d)S_d D S_d^*$. Its entry at $n$ is $\sum_{d\mid n}\mu(d)\log(n/d)=\Lambda(n)$. This uses the actual logarithmic weights. The operators $T^{i-1}P_1T^{*(j-1)}$ also give every matrix unit. Thus every finite positive diagonal lies in the algebra. The arithmetic input is the formula for the logarithmic amplitudes, beyond membership in the algebra. The untruncated Möbius sum is used only on the core.

For an integer $H\ge1$, let $F_H=\sum_{j=0}^{H-1}T^j$. Then
$$
 F_H^*F_H=H I+\sum_{h=1}^{H-1}(H-h)(T^h+T^{*h}).
$$
The matrix kernel is $(H-|m-n|)_+$, agreeing with the integral formula of round 44 for finite real vectors. The positive form comes from $T$ alone. Its Fourier symbol on the additive circle is the usual Fejér weight multiplied by $H$, namely $|\sum_{j=0}^{H-1}e^{ij\theta}|^2$. This additive Fourier variable is distinct from the logarithmic Mellin frequency used by the tapered Chebyshev residual. In particular the centered vector $b^{(N)}=\sum_{n\le N}(\Lambda(n)-1)e_n$ gives the full additive short-window energy as the positive quadratic form $\|F_Hb^{(N)}\|^2$. The affine relation also gives
$$
 F_{aH}S_a=F_a S_a F_H,\qquad
 \|F_{aH}S_av\|^2=a\|F_Hv\|^2 .
$$
Split the $aH$ shifts into indices $aj+r$ for $0\le r<a$. The images of the $a$ translates $T^rS_a$ are orthogonal by their distinct residues. This describes one dilated residue component. For a sum of different residue components, translating can put them in the same output residue and creates mixed terms.

Positivity alone cannot improve the trivial $H^2\|v\|^2$ bound, even with exact zero sum. For $N$ even, take coefficients $+1$ on the first $N/2$ sites and $-1$ on the next $N/2$. At least $N-2H$ output windows contain $H$ copies of a single sign when $H\le N/2$. Thus at $H\le N/4$ the energy is at least $H^2N/2$. This obstruction concerns a general centered vector. The arithmetic test below also enforces prime-power support and known unconditional estimates.

## Genuine additive restrictions from prime-power support

The pullback of the cutoff weights along multiplication by a prime $p$ has entries $\Lambda(pn)\mathbf1_{pn\le N}$. For an uncut coefficient, $\Lambda(pn)=\log p$ exactly when $n$ is a nonnegative power of $p$, and it is $0$ otherwise. If two distinct primes divide the dilation factor, its pullback vanishes identically. In particular
$$
\sum_{\substack{n\le N\\ p\mid n}}\Lambda(n)^2\le(\log p)\log N .
$$
At an odd gap $h$, one of $n,n+h$ is even, so if the product is nonzero that endpoint must be a power of $2$. Uniformly for positive odd $h<N$,
$$
 C_h(N)=\sum_{1\le n\le N-h}\Lambda(n)\Lambda(n+h)
        \ll(\log N)^2 .
$$
There are at most $2\log N/\log2$ candidate terms, each bounded by $(\log2)\log N$. Lean verifies the prime pullback and the odd-gap support. This is real additive information. It does not bound the centered correlations at even gaps.

For integer $N,h$ write $R(x)=\psi(x)-x$. The centered correlation is exactly
$$
\sum_{1\le n\le N-h}(\Lambda(n)-1)(\Lambda(n+h)-1)
= C_h(N)-(N-h)-R(N-h)-R(N)+R(h).
$$
For odd $h\le N/2$ the prime number theorem therefore gives $-(N-h)+o(N)$ uniformly, since $\sup_{t\le N}|R(t)|=o(N)$. The eliminated prime pairs produce a negative centered contribution of order $N$. If $\log N=o(H)$ and $H=o(N)$, summing these centered odd-gap correlations with weights $H-h$ gives $-(1/4+o(1))NH^2$, since the weights at odd gaps sum to $\lfloor H^2/4\rfloor$. The diagonal term of $F_H^*F_H$ costs $O(HN\log N)$ by the second moment of $\Lambda$. Positivity therefore forces the sum of the centered even-gap correlations with the same weights to be at least $(1/4-o(1))NH^2$. This is a bound for a signed, averaged additive quantity. The omitted odd uncentered pairs have not made the full variance small. Upper control requires matching the two extensive contributions to sufficient accuracy.

One can change the reference to a residue-adapted background. For fixed squarefree $W\ge2$, let $\rho_W(n)=(W/\varphi(W))\mathbf1_{(n,W)=1}$. Its exact periodic two-point average is
$$
\frac1W\sum_{r\bmod W}\rho_W(r)\rho_W(r+h)
=\prod_{p\mid W}\frac{p(p-\nu_p(h))}{(p-1)^2},
\qquad \nu_p(h)=\#\{0,-h\bmod p\}.
$$
This follows from the Chinese remainder theorem and is the finite product of the usual prime-pair local factors. With $W=2$, both the filtered prime weights and the background are supported on odd indices, so the filtered centered correlations at odd gaps are exactly zero.

More generally the prefix sum of $\Lambda(n)\mathbf1_{(n,W)=1}-\rho_W(n)$ differs from $R(x)$ by $O_W(1+\log x)$. The removed prime powers contribute at most $\omega(W)\log x$. Inclusion–exclusion bounds the discrepancy of $\sum_{n\le x}\rho_W(n)$ from $x$ by $(W/\varphi(W))2^{\omega(W)}$. The two square roots of the energies on $[2,Y]$ with weight $dx/x^2$ differ by $O_W(1)$, because the squared error is integrable on $[2,\infty)$. The finite local factors provide a reference for the additive correlations. They give no error estimate for comparing the actual pair sums with those factors uniformly in the gap. [Hardy and Littlewood, prime-pair local factors](https://doi.org/10.1007/BF02403921)

## Counterexample at the scale of the known estimates

A perturbed arithmetic weight shows what the affine relations and the preceding local restrictions can imply without a further argument using the exact logarithmic weights. Let $V(x)=(\log x)^{3/5}(\log\log x)^{-1/5}$ for large $x$. For primes above a fixed threshold put $w(p)=e^{-aV(p)}$ with $a>0$, and set $w=0$ below that threshold. Define
$$
\widetilde\Lambda(p^k)=(\log p)(1+w(p)),\quad k\ge1,
\qquad \widetilde\Lambda(n)=0\ \text{off prime powers}.
$$
This preserves prime-power support, constant weight along each prime-power chain, vanishing restrictions by residues, the orders of the local bounds up to absolute constants, and the exact weights at any specified finite set of primes. The same operators and triangular form act on the perturbed sequence. The full identity with $\log p$ in $L_N$ fixes the actual weights and distinguishes the perturbation.

Choose $a$ smaller than a constant $d$ in the unconditional pointwise estimate $R(x)=O(xe^{-dV(x)})$. By partial summation and the prime number theorem,
$$
\sum_{p\le x}(\log p)w(p)\sim x e^{-aV(x)} .
$$
In detail, $xw'(x)/w(x)\to0$ on the tail and $(xw(x))'\sim w(x)$. Partial summation with $\vartheta(x)\sim x$ then leaves an error $o(xw(x))$ from the integral of $\vartheta(t)w'(t)$. The proper powers contribute $O(\sqrt x(\log x)^2)$, smaller than $xw(x)$. It follows that $\widetilde R(x)\sim xe^{-aV(x)}$, and
$$
\widetilde{\mathcal E}(Y)\sim Y e^{-2aV(Y)}
$$
by the same derivative calculation for $xw(x)^2$. The perturbed weights still satisfy a prime number theorem of Vinogradov–Korobov order, with a smaller constant in the exponential.

They also satisfy the unconditional short-interval estimate used in round 44, throughout $Z^{-3/4}<\delta\le1$ and $Z$ large. For $x\in[Z,2Z]$, the extra prime contribution to an increment is bounded by $O(e^{-aV(Z)}[\psi((1+\delta)x)-\psi(x)])$. Its squared integral is $O(e^{-2aV(Z)}\delta^2 Z^3)$ by the classical short-interval bound and the continuous main term. For each proper exponent $k\ge2$, there are $O(1+\delta Z^{1/k})$ candidate bases, by taking $k$-th roots. Their total extra weight over all exponents is $O((1+\delta\sqrt Z)(\log Z)^2)$, smaller than $\delta Z$ by a power of $Z$ in this range. Thus the extra increment also has squared integral $O(\delta^2 Z^3 e^{-c(\log Z/\log\log Z)^{1/3}})$.

The second moments of the perturbed weights obey the same order bounds since $0\le\widetilde\Lambda\le2\Lambda$. Hence the round 43 high tail estimate holds, and the round 44 transfer also holds on the required dyadic blocks. In particular the bounded high-frequency tail coexists with a compensated low-frequency energy of order $Y e^{-2aV(Y)}$, by Plancherel and the taper lower bound. This grows faster than any fixed power of $\log Y$. The example tests the listed structural and analytic inputs. It makes no assertion of growth for the actual von Mangoldt residual. [Round 43 pointwise input and high tail](v22-chebyshev-energy.md) · [Round 44 short-interval input](v22-chebyshev-low-frequency.md)

## Relation to existing operator algebras

- The covariance $S_aT=T^aS_a$ is the established affine semigroup relation. The positive-origin representation used here cannot simply be identified with Laca–Raeburn's Toeplitz presentation. For $a>1$ it has
  $$
  T^*S_a-T^{a-1}S_aT^*=|a-1\rangle\langle1|,
  $$
  because the two sides agree on $e_n$ for $n\ge2$ and differ on $e_1$. Laca–Raeburn's (T4) has zero defect for their generators. Cuntz's boundary quotient also requires a unitary translation and residue range relations. Here $T$ is unilateral and $I-TT^*$ is retained. [Laca and Raeburn, §4](https://arxiv.org/pdf/0907.3760) · [Cuntz](https://arxiv.org/abs/math/0611541)
- In the standard positive-integer representation of the Bost–Connes system, the multiplicative isometries are accompanied by diagonal rational characters $E_r e_n=e^{2\pi i r n}e_n$ for $r\in\mathbb Q/\mathbb Z$. The Hamiltonian $D$ has partition function $\operatorname{Tr}(e^{-sD})=\zeta(s)$ for real $s>1$. In this setup $-\zeta'/\zeta$ is the Dirichlet series of the one-point weights $\Lambda(n)$. The character operators measure residues, and the added unilateral $T$ moves positions. In fact $E_rT=e^{2\pi i r}TE_r$. The additive two-point coefficients $\langle b^{(N)},T^hb^{(N)}\rangle$ require an additional estimate beyond the partition function or the commutation law. [Bost and Connes](https://doi.org/10.1007/BF01589495)

The affine model identifies the exact gap decimation, the diagonal weight operator, and the positive window kernel. It gives no improvement of round 44's estimate for the actual compensated low-frequency energy. A further bound would have to exploit the amplitudes fixed by $\log p$ in the admissible mixed correlations, beyond the support restrictions, local factors, or classical short-interval input tested here.
