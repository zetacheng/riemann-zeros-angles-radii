# Backward reconstruction and joint scale differences

Round 47 uses $R(x)=\psi(x)-x$ from v22 §25. Write $U_bf(x)=f(bx)$ and $\Delta_b=U_b-bI$. The analytic inputs below are unconditional. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 46](v22-dyadic-chebyshev-transfer.md)

## Reconstruction and common scale identities

For any fixed $b>1$ and $x\ge1$, put $r(x)=R(x)/x$. Then
$$
\sum_{n=0}^{N-1}\frac{\Delta_bR(xb^n)}{xb^{n+1}}
=r(xb^N)-r(x).
$$
The qualitative prime number theorem yields the ordinary limit of the partial sums. For absolute convergence use the unconditional weaker envelope
$$
|r(y)|\le \frac{C}{(1+\log y)^2}\qquad(y\ge1)
$$
deduced from the quantitative prime number theorem recorded in round 43, enlarging $C$ on the bounded initial range. Since $1+\log(xb^n)\ge \min(1,\log b)(n+1)$, the norms of the sampled values and of their successive differences are summable. Lean checks the absolutely convergent series with this explicit envelope as a premise. The pinned Mathlib checkout has the prerequisites for the prime number theorem, so the external quantitative input is stated as a hypothesis of the Lean declaration. The abstract telescoping proof also holds in any Banach space. [Lean theorem chebyshev_hasSum_backward_scale](../lean/RiemannResearch.lean) · [Quantitative prime number theorem input](v22-chebyshev-energy.md#unconditional-bound-for-the-whole-energy)

For a nonnegative integer $j$ and the block $b^j\le x\le b^{j+1}$, use the fixed interval $1\le t\le b$ with measure $dt/t^2$, and set
$$
F_{b,j}(t)=b^{-j/2}R(b^jt),\qquad
G_{b,j}(t)=b^{-(j+1)/2}\Delta_bR(b^jt).
$$
Then $F_{b,j+1}=\sqrt b\,F_{b,j}+G_{b,j}$ and
$$
F_{b,j}=-\sum_{n=0}^{\infty} b^{-(n+1)/2}G_{b,j+n}.
$$
The normalized summands are $b^{j/2}t$ times the summands of the scalar series at $x=b^jt$. Their norms are uniformly $O_{b,j}((n+1)^{-2})$ for $1\le t\le b$. Thus the block series converges uniformly and absolutely in $L^2(dt/t^2)$. The finite remainder after $N$ terms is $b^{-N/2}F_{b,j+N}$. With $E_{b,j}=\|F_{b,j}\|^2$, the energy relation is
$$
 E_{b,j+1}-bE_{b,j}=2\sqrt b\,\langle F_{b,j},G_{b,j}\rangle+\|G_{b,j}\|^2.
$$
As in the dyadic case, its geometrically weighted sum telescopes to the negative initial weighted energy. This holds for every integer base $b\ge2$ and more generally for real $b>1$.

For an arbitrary function $f$, the two paths from $x$ to $bcx$ give
$$
\Delta_{bc}f=U_c\Delta_b f+b\Delta_c f
            =U_b\Delta_c f+c\Delta_b f,\qquad
\Delta_b\Delta_c f=\Delta_c\Delta_b f.
$$
Equivalently the changes of $f(x)/x$ add along either path. These compatibility identities use only multiplication of scales. The series uses the decay of the relative residual in addition. The coexistence of these identities supplies no size estimate on the signed energy terms.

## Actual logarithmic amplitudes and a joint divisor estimate

For $H(y)=\log(\lfloor y\rfloor!)$, the actual von Mangoldt identity $\mathbf1*\Lambda=\log$ gives $\psi(x)=\sum_{d\ge1}\mu(d)H(x/d)$, a finite sum. A single $\Delta_bH(y)$ has linear term $by\log b$, which is removed after Möbius inversion in the centered formula of round 46. For the joint operator
$$
\mathcal L=(U_2-I)\Delta_2\Delta_3,\qquad
K=\mathcal L H,\qquad
\mathcal L R(x)=\sum_{d\le12x}\mu(d)K(x/d),
$$
the kernel is identically zero for $y<1/12$, and the formula has no infinite compensating tail. Indeed $U_b$ commutes with every $U_c$; one $\Delta_b$ sends $y\log y$ to $by\log b$, a second kills linear terms, and $U_2-I$ kills constants. Explicitly,
$$
\mathcal L=U_{12}-3U_6-3U_4+2U_3+9U_2-6I.
$$

For $y\ge1$, uniform Stirling expansion at the floor gives
$$
H(y)=y\log y-y+(1/2-\{y\})\log y+\tfrac12\log(2\pi)+O(1/y).
$$
The floor expansion follows by substituting $y-\{y\}$ in Stirling and Taylor expanding the smooth terms. If $a_m$ denotes the coefficient of $U_m$ in $\mathcal L$, then
$$
K(y)=q(y)\log y+q_0(y)+O(1/y),\quad
q(y)=\sum_m a_m(1/2-\{my\}),\quad
q_0(y)=\sum_m a_m\log m\,(1/2-\{my\}).
$$
Both functions are $1$-periodic with mean zero and bounded variation. The linear and constant parts of Stirling vanish identically. With a single centered dilation difference the constant instead produces a multiple of $M(D)$ on truncation at divisor $D$.

For any such periodic $q$, coefficients $|z_d|\le1$, and $D\ge1$, the separated-frequency mean-value inequality gives
$$
\int_X^{2X}\left|\sum_{d\le D}z_d q(x/d)\right|^2\,dx
\ll_q (X+D^2)D.
$$
For details, expand $q$ in Fourier coefficients $c_k=O_q(1/|k|)$ with $k\ne0$. For a reduced frequency $a/r$, all contributions have $d=r\ell,\ k=a\ell,\ \ell\le D/r$. The coefficient sum is bounded by $O_q((1+\log(D/r))/|a|)$. Its total squared norm is $O_q(D)$ after summing $\sum_{a\ne0}|a|^{-2}$ and $\sum_{r\le D}(1+\log(D/r))^2$. Distinct reduced frequencies are separated by $D^{-2}$. Apply Montgomery–Vaughan to finite Fejér approximations of $q$, using the same coefficient bounds, and pass to the $L^2([X,2X])$ limit. For fixed $D$ this convergence follows from periodic $L^2$ convergence after substituting $x/d$ in each term. [Montgomery and Vaughan, Hilbert's inequality](https://doi.org/10.1112/jlms/s2-8.1.73)

Take $1\le D\le X$ and write $P_D(x)=\sum_{d\le D}\mu(d)K(x/d)$. In the term with $q$, split $\log(x/d)=\log x-\log d$ and apply the preceding estimate to the two coefficient sequences. The remainder from Stirling costs $O(D^2/X)$ pointwise. This gives the **unconditional filtered divisor-block bound**
$$
\int_X^{2X}|P_D(x)|^2\,\frac{dx}{x^2}
\ll (\log(2X))^2\left(\frac{D}{X}+\frac{D^3}{X^2}\right)
      +\frac{D^4}{X^3}.
$$
In particular the energy of this part is $O(1)$ per block for
$$
D=\left\lfloor \frac{X^{2/3}}{(\log(2X))^{2/3}}\right\rfloor
$$
for sufficiently large $X$. For this same kernel, absolute values would give $|P_D(x)|\ll D\log(2X)$ and the $O(1)$ block budget only up to $D\ll\sqrt X/\log(2X)$, as in round 46. The joint estimate controls the larger initial portion in mean square. The cancellation used here comes from the explicit Stirling kernel and the spacing of its reduced rational frequencies. The mean-square estimate uses only $|\mu(d)|\le1$ once that kernel is in place.

## The remaining signed large divisors

All scale arguments $m$ in $\mathcal L$ divide $12$. With $r=\lfloor12x/d\rfloor$ one has $\lfloor mx/d\rfloor=\lfloor mr/12\rfloor$. Thus the complementary part is exactly
$$
\sum_{1\le r\le12x/D}k(r)
 \left[M(12x/r)-M\big(\max(D,12x/(r+1))\big)\right],
\qquad k(r)=\sum_m a_m\log(\lfloor mr/12\rfloor!).
$$
The $r=12x/D$ term, when integral, has zero increment. The weight is $O(\log(2+r))$ by the cancellation of Stirling main terms. At the chosen cutoff the remaining sum has $O(X^{1/3}(\log(2X))^{2/3})$ grouped windows on $x\in[X,2X]$. There is also an exact periodic sign pattern in the divisor-index increments. Put $J=\lfloor 12x/D\rfloor$ and $k(0)=0$. Summation by parts rewrites the large-divisor contribution as
$$
\sum_{r=1}^J [k(r)-k(r-1)]M(12x/r)-k(J)M(D).
$$
The coefficient is
$$
k(r)-k(r-1)
=\sum_{m:\,12/m\mid r}a_m\log(mr/12)=B(r)\log r+C(r),
$$
where $B(r)=\sum_{12/m\mid r}a_m$ and $C(r)=\sum_{12/m\mid r}a_m\log(m/12)$. Both $B$ and $C$ are $12$-periodic with mean zero. The means are zero because $\sum_m ma_m=\sum_m ma_m\log m=0$. This is signed arithmetic structure in the large-divisor range. To use it in the energy one still needs cancellation against the varying samples $M(12x/r)$ and the final boundary term. Applying current global Mertens bounds separately to the endpoints of the original grouped formula gives a bound of shape $O(X(\log X)^2e^{-cV(D)})$, where $V(u)=(\log u)^{3/5}(\log\log u)^{-1/5}$. It does not give square-root-scale forcing. In particular the quantitative prime number theorem applied directly at the finitely many scales in $\mathcal L R$ still gives the strongest bound for the whole filtered energy proved here, of order $O(Xe^{-c'V(X)})$. The upper bound for the original Chebyshev energy is likewise unchanged. [Mertens estimate used previously](v22-chebyshev-low-frequency.md#what-the-möbius-and-prime-power-identities-cancel)

## Perturbation test at more than one base

For the round 45 perturbation let $w(x)=e^{-av(\log x)}$ at large $x$, where $v(u)=u^{3/5}(\log u)^{-1/5}$ and $a>0$ is smaller than the unconditional prime number theorem constant. Round 46 gives $\widetilde R(x)=\int_{x_0}^x w(t)\,dt+O(xe^{-d'v(\log x)})$, with $d'>a$. The same dilation calculation there gives, for every fixed $b>1$,
$$
\Delta_b\widetilde R(x)\sim -ab\log b\,xw(x)v'(\log x).
$$
These asymptotics hold jointly for every fixed finite set of bases, in particular for $b=2,3$ and their fixed products. Each adjacent energy ratio tends to its base, while the relative transfer tends to zero. The general compatibility and backward identities also hold for the perturbed model.

Even the second-order forcing is small relative to the residual. The function $W(u)=w(e^u)$ satisfies $W''(u)\sim a^2v'(u)^2 W(u)$ since $v''=o((v')^2)$. The rectangular finite difference of $W$ with steps $\log b,\log c$ is the double integral of $W''$ on that rectangle. After integration in $x$, this gives
$$
\Delta_b\Delta_c\widetilde R(x)\sim
bc\,a^2\log b\,\log c\,xw(x)v'(\log x)^2 .
$$
The integral of $w(t)v'(\log t)^2$ is asymptotic to its endpoint value times $x$, by differentiating $xw(x)v'(\log x)^2$. The error from the round 46 representation is smaller than this expression at all the fixed scales. For the specific $\mathcal L$ above, the additional $U_2-I$ leaves the same leading term as $\Delta_2\Delta_3$, since $w(2x)/w(x)\to1$ and $v'(\log(2x))/v'(\log x)\to1$. Its block energy is consequently of order $Xw(X)^2v'(\log X)^4$, which exceeds every fixed power of $\log X$. This tests joint scale identities and small relative transfer. The perturbation changes $\mathbf1*\Lambda=\log$, so it does not reproduce the actual factorial kernel and its signed large-divisor problem. [Perturbation input from round 46](v22-dyadic-chebyshev-transfer.md#perturbation-test-and-unconditional-size)
