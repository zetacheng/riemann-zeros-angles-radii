# Dyadic energy transfer for the Chebyshev residual

Round 46 studies adjacent scales of the actual residual $R(x)=\psi(x)-x$. Use $X=2^j$, $j\ge1$, and the block energy $E_j=\int_X^{2X}|R(x)|^2\,dx/x^2$. The total through $2^{J+1}$ is $\sum_{j=1}^J E_j$. All identities and bounds below use unconditional inputs. [v22 §25](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 45](v22-affine-chebyshev.md)

## Transfer, boundary, and mixed terms

Put $D(x)=R(2x)-2R(x)=\psi(2x)-2\psi(x)$. On the common interval $1\le t\le2$ set
$$
F_j(t)=\frac{R(Xt)}{\sqrt X},\qquad
G_j(t)=\frac{D(Xt)}{\sqrt{2X}}.
$$
Use the inner product with measure $dt/t^2$, so $E_j=\|F_j\|^2$. Then
$$
F_{j+1}=\sqrt2 F_j+G_j,\qquad
E_{j+1}-E_j=E_j+2\sqrt2\langle F_j,G_j\rangle+\|G_j\|^2.       \tag{1}
$$
The continuous term $2x$ cancels exactly in $D$. The factor of two in the energy before the signed correction comes from changing both the cutoff and the normalization. Lean checks the adjacent-block identity in the equivalent log coordinates. [Lean source](../lean/RiemannResearch.lean)

For $X\le x\le2X$ write
$$
R(x)=a+X-x+\sum_r A_r\mathbf1_{r\le x},\qquad
D(x)=b+\sum_s B_s\mathbf1_{s\le x},\qquad a=R(X),\quad b=R(2X)-2R(X).
$$
Here $A_n=\Lambda(n)$ for $X<n\le2X$. The coefficients $B$ come from weights $+\Lambda(n)$ at $s=n/2$ for $2X<n\le4X$, and $-2\Lambda(n)$ at $s=n$ for $X<n\le2X$. Add the coefficients at shared thresholds before splitting the diagonal from the cross terms. In particular, the positive part at an integer threshold $s=n$ is $\Lambda(2n)$, nonzero only when $n$ is a power of two.

Write $K(r,s)=1/\max(X,r,s)-1/(2X)$ for $r,s\in[X,2X]$, $k_r=K(X,r)$, and $L_r=\log(2X/\max(X,r))$. The signed forcing energy on this block before its normalization is
$$
\int_X^{2X} D(x)^2\,\frac{dx}{x^2}
=\frac{b^2}{2X}+2b\sum_s B_s k_s
   +\sum_s B_s^2K(s,s)+\sum_{r\ne s}B_rB_sK(r,s).
$$
To obtain $\|G_j\|^2$, multiply this by $1/2$. The raw mixed integral, equal to $\sqrt2\langle F_j,G_j\rangle$, is
$$
\begin{aligned}
\int_X^{2X} R(x)D(x)\,\frac{dx}{x^2}
={}&\frac{ab}{2X}+b(1/2-\log2)+b\sum_r A_r k_r+a\sum_s B_s k_s\\
 &+\sum_s B_s(Xk_s-L_s)+\sum_{r,s} A_r B_s K(r,s).
\end{aligned}
$$
These formulas follow by integrating products of indicators. They separate the inherited boundary mass, the remaining main-term pairing, and the weighted correlations between scales. The kernel satisfies $K_{2X}(2r,2s)=K_X(r,s)/2$. As with the triangular kernel, scaling the overlap gives its geometric factor. The actual signed coefficients $B_s$ determine the cancellation.

At a dyadic $X=2^j$, the fine-scale interval $(2X,4X)$ contains no even prime powers. Its fine atoms therefore sit at half-integers, disjoint from the integer thresholds of the coarse atoms. The possible shared atom at the endpoint has zero kernel weight. Thus the diagonal of the raw mixed integral is exactly $-2\sum_{X<n\le 2X}\Lambda(n)^2 K(n,n)$. Let $c=\log 2-1/2$. Partial summation from $\sum_{n\le z}\Lambda(n)^2\sim z\log z$ gives
$$
\begin{aligned}
\sum_{X<n\le2X}\Lambda(n)^2K(n,n)&\sim c\log X,\\
\sum_{2X<n\le4X}\Lambda(n)^2K(n/2,n/2)&\sim 2c\log X.
\end{aligned}
$$
For example, the first sum equals $\int_X^{2X} [A(y)-A(X)]\,dy/y^2$ with $A(y)=\sum_{n\le y}\Lambda(n)^2$. Uniformly for $X\le y\le2X$, $A(y)-A(X)=(y-X)\log X+o(X\log X)$. The second sum is twice the corresponding expression at scale $2X$. Consequently the diagonal contribution to $\|G_j\|^2$ is asymptotic to $3c\log X$, and the combined diagonal in the signed correction in (1) is asymptotic to $-c\log X$. In particular the cumulative absolute diagonal cost is $O(J^2)$. Boundary terms and signed off-diagonal terms are the uncontrolled part.

## Integer division and the logarithmic amplitudes

At an integer $N$, pairing the two sites $2n-1,2n$ gives the exact relation
$$
D(N)=\sum_{n\le N}\big[\Lambda(2n-1)-2\Lambda(n)
     +(\log2)\mathbf1_{\{n=2^k,\ k\ge0\}}\big].
$$
Lean verifies it using the actual prime-power weights. The last sum equals $(1+\lfloor\log_2 N\rfloor)\log2$ for $N\ge1$. At real $x$, the same pairing at $N=\lfloor x\rfloor$ has at most one extra term $\Lambda(2N+1)$ when $\lfloor2x\rfloor=2N+1$. The total of these two deterministic-size corrections is $O(\log(2x))$. After normalization their squared block energies sum to a finite value, since on block $j$ the cost is $O((j+1)^2 2^{-j})$. The odd-site sum and the original-scale sum must still be compared. [Lean source](../lean/RiemannResearch.lean)

The exact logarithmic amplitude gives a second representation. Möbius inversion of $\log=\mathbf1*\Lambda$ yields
$$
\psi(y)=\sum_{d\le y}\mu(d)\log(\lfloor y/d\rfloor!),\qquad
D(x)=\sum_{d\le2x}\mu(d) C(x/d),
\quad C(y)=\log(\lfloor2y\rfloor!)-2\log(\lfloor y\rfloor!).
$$
For integer $y$, $C(y)$ is the log of the central binomial coefficient. Grouping by $r=\lfloor2x/d\rfloor$ gives the exact division formula
$$
D(x)=\sum_{1\le r\le2x}
  \big(\log(r!)-2\log(\lfloor r/2\rfloor!)\big)
  \big[M(2x/r)-M(2x/(r+1))\big],
\qquad M(z)=\sum_{n\le z}\mu(n).
$$
The identity $\lfloor x/d\rfloor=\lfloor r/2\rfloor$ handles odd $r$ as well. A bound on individual global $M$ values leaves the signed mixture of increments at different lengths and endpoints unresolved.

Here is one unconditional separation at an energy scale that would suffice if the rest of the sum could be controlled. Stirling's formula gives $C(y)=2y\log2+O(\log(2+y))$. The classical unconditional bound for $M(z)$ gives $\sum_{d\ge1}\mu(d)/d=0$ by partial summation and $1/\zeta(s)\to0$ as $s\downarrow1$. Consequently
$$
D(x)=\sum_{d\ge1}\mu(d)\left[C(x/d)-\frac{2x\log2}{d}\right].
$$
Only the $1/d$ tail beyond $2x$ needs conditional convergence. On $[X,2X]$, the contribution from $d\le\sqrt X/\log(2X)$ to this *centered* sum is $O(\sqrt X)$, by absolute values. It costs $O(1)$ in the normalized forcing energy per block. This is an estimate for that part of the convolution with its main term removed. The complementary large-divisor sum includes the compensating tail and has no such bound here. At the level of cumulative squared norms, the triangle inequality shows that the full forcing has a polynomial bound if and only if the normalized large-divisor part does, allowing an extra $O(J)$ from the small part. The signed correction in (1) still includes its mixed term with the original profile. [Unconditional Mertens input used in round 44](v22-chebyshev-low-frequency.md#what-the-möbius-and-prime-power-identities-cancel)

## Exact cancellation across multiple scales

The quantitative prime number theorem in round 43 gives $R(x)=o(x)$. Iterating (1) and dividing by the growing multiplier therefore gives an exact backward representation in $L^2([1,2],dt/t^2)$:
$$
F_j=-\sum_{r=0}^{\infty}2^{-(r+1)/2}G_{j+r}.                 \tag{2}
$$
Indeed the finite remainder $2^{-m/2}F_{j+m}$ tends to zero by the prime number theorem, uniformly for $1\le t\le2$ at fixed $j$. The quantitative bound makes the series absolutely convergent in this norm. The identity has a future boundary condition, which comes from $R(x)/x\to0$. It is an exact cross-scale relation and supplies no sign for an individual adjacent-scale mixed term.

There is a signed energy cancellation as well:
$$
\sum_{j=m}^{\infty}2^{-(j+1)}
  [2\sqrt2\langle F_j,G_j\rangle+\|G_j\|^2]
=-2^{-m}E_m .
$$
This is the telescoping sum of $2^{-(j+1)}(E_{j+1}-2E_j)$, with boundary value zero by the prime number theorem. Its weights decay geometrically. An upper bound on unweighted cumulative energy requires substantially more control.

For any fixed $k\ge0$, a bound $\sum_{j\le J}\|G_j\|^2=O((J+1)^k)$ is equivalent to $\sum_{j\le J}E_j=O((J+1)^k)$. One direction follows from $G_j=F_{j+1}-\sqrt2F_j$. In the other, Cauchy–Schwarz in (2) gives $\|F_j\|^2\ll\sum_{r\ge0}2^{-r/2}\|G_{j+r}\|^2$. On summing over $j\le J$, use the forcing bound through $J+r$ and sum the geometric kernel. Thus a polylogarithmic bound for the *whole* forcing does not provide a weaker hypothesis. By rounds 42 and 44 a polylogarithmic full energy bound is equivalent to RH. Even the more flexible forward recurrence $E_{j+1}\le(1+A/(j+1))E_j+O((j+1)^k)$ for fixed $A\ge0$ would suffice. Iterating it gives at most a factor $O(((J+1)/(j+1))^A)$ from a step at scale $j$. In (1) it would require the signed correction to absorb $E_j$ up to $A E_j/(j+1)$ and the polynomial error. None of these diagnostics assumes that bound.

## Perturbation test and unconditional size

Use the round 45 perturbation $\widetilde\Lambda(p^k)=\Lambda(p^k)(1+w(p))$ with $w(y)=e^{-aV(y)}$ on the tail, $V(y)=v(\log y)$, $v(u)=u^{3/5}(\log u)^{-1/5}$. Choose $a>0$ below a common unconditional prime number theorem constant $d$ for $R(x)$ and $\vartheta(x)-x$, with error scale $xe^{-dV(x)}$. Partial summation using the same quantitative bound for $\vartheta(x)-x$ gives
$$
\widetilde R(x)=\int_{x_0}^x w(t)\,dt+O(xe^{-d'V(x)}),
\qquad d'>a.
$$
To see this, the prime weights contribute the Stieltjes integral of $w$ against $d\vartheta$. Its difference from the displayed integral is bounded by the endpoint error and $\int_{x_0}^x |\vartheta(t)-t|\,|w'(t)|\,dt$. Since $tw'(t)=-av'(\log t)w(t)$ and $v'\to0$, the latter is $O(xe^{-(a+d)V(x)})$ for a suitable constant $d> a$ also valid for $\vartheta$. The proper powers cost $O(\sqrt x(\log x)^2)$, and the original residual is exponentially smaller than $xw(x)$. This proves the error claim after decreasing $d'$ if necessary.

Doubling the integral gives $2\int_{x_0}^x[w(2t)-w(t)]\,dt+O(1)$. The weight difference is asymptotic to $-a\log2\,w(t)v'(\log t)$, and the integral of $w(t)v'(\log t)$ is asymptotic to $xw(x)v'(\log x)$. Dividing the derivative of the latter by $w(x)v'(\log x)$ gives $1-av'(\log x)+v''(\log x)/v'(\log x)\to1$. Thus
$$
\widetilde D(x)\sim -2a\log2\,xw(x)v'(\log x),\qquad
\frac{\|\widetilde G_j\|}{\|\widetilde F_j\|}\longrightarrow0,\qquad
\frac{\widetilde E_{j+1}}{\widetilde E_j}\longrightarrow2.
$$
A relatively small adjacent-scale forcing can coexist with essentially geometric energy growth. Here the mixed term is eventually negative, because $\widetilde F_j>0$ and $\widetilde G_j<0$ across the block. Its size is $o(\widetilde E_j)$, so even the cancellation sign does not supply the magnitude required by (1). Even the signed backward formula and the unconditional short-interval inputs used in round 44 hold for this perturbation. It changes the exact identity $\mathbf1*\Lambda=\log$ by adding $\sum_p v_p(n)(\log p)w(p)$ at each integer $n$. The factorial representation above exploits the unperturbed identity. Its large-divisor part still needs a quantitative bound. [Round 45 perturbation](v22-affine-chebyshev.md#counterexample-at-the-scale-of-the-known-estimates)

For the actual weights, let $\Phi$ and $D_0>0$ denote the exponent function and constant in the round 43 quantitative prime number theorem. On each block
$$
E_j,\ \|G_j\|^2,\ |\langle F_j,G_j\rangle|
  \ \ll\ X e^{-2D_0\Phi(\log X)} .
$$
This follows by bounding $R(x)$ and $R(2x)$ on $[X,4X]$. The exponent changes by $o(1)$ over a fixed multiplicative neighborhood, and the mixed bound follows by Cauchy–Schwarz. Summing the blocks gives the same order of unconditional whole-energy bound as round 43. The controlled small-divisor and power-of-two pieces, and the signed weighted telescoping relation, do not control the remaining weighted correlations with their true signs. This is the missing step toward polynomial cumulative growth. [Round 43 unconditional bound](v22-chebyshev-energy.md#unconditional-bound-for-the-whole-energy)
