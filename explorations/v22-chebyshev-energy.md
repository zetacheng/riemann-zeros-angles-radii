# The arithmetic of the v22 Chebyshev energy

Round 43 works with the actual von Mangoldt weights, including prime powers. Put
$R(x)=\psi(x)-x$ and
$\mathcal E(Y)=\int_2^Y R(x)^2\,dx/x^2$, for $Y\ge2$. Under $u=\log x$ this is the cumulative squared norm of the density wave in §25. The calculations below use no hypothesis on the real parts of the zeta zeros. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex)

## Exact finite expansion

Let $K_Y(m,n)=1/\max(2,m,n)-1/Y$ for $m,n\le Y$. Define
$$
\begin{aligned}
D(Y)&=\sum_{n\le Y}\Lambda(n)^2 K_Y(n,n),\\
C(Y)&=2\sum_{1\le h<Y}\ \,\sum_{n+h\le Y}
          \Lambda(n)\Lambda(n+h)K_Y(n+h,n+h),\\
M(Y)&=2\sum_{n\le Y}\Lambda(n)\log\frac{Y}{\max(2,n)} .
\end{aligned}
$$
Then
$$
\mathcal E(Y)=D(Y)+C(Y)-M(Y)+Y-2.
$$
Indeed, $\psi(x)$ is the finite weighted sum of indicators $\mathbf 1_{x\ge n}$ on $[2,Y]$. The product of the two indicators has lower endpoint $\max(2,m,n)$, and its integral against $dx/x^2$ is $K_Y(m,n)$. The product with the continuous main term instead has weight $dx/x$, giving the logarithm in $M(Y)$. The square of the main term contributes $Y-2$. The Lean theorem `chebyshevEnergy_arithmetic_expansion` verifies the double sum before regrouping it by the gap $h$. [Lean source](../lean/RiemannResearch.lean)

The diagonal satisfies $D(Y)\sim\tfrac12(\log Y)^2$. In fact, the prime number theorem and partial summation give $\sum_{n\le z}\Lambda(n)^2\sim z\log z$. For primes the sum is $\sum_{p\le z}\log p\cdot\log p$, and proper powers contribute $O(\sqrt z(\log z)^2)$ since their bases are at most $\sqrt z$, with total weight at most $(\log z)^2$ per base. Another partial summation gives
$\sum_{n\le Y}\Lambda(n)^2/n\sim\tfrac12(\log Y)^2$, and the $Y^{-1}$ correction is $O(\log Y)$.
The prime number theorem also gives $D(Y)+C(Y)=\int_2^Y (\psi(x)/x)^2\,dx\sim Y$ and $M(Y)=2\int_2^Y \psi(x)/x\,dx\sim 2Y$. Thus $C(Y)\sim Y$. A polynomial energy bound asks for cancellation among terms of order $Y$, with the diagonal already of logarithmic size.

Centering the integer coefficients first shows exactly which signed correlations are needed. Put $b_n=\Lambda(n)-1$ for $n\ge1$ and $B(x)=\sum_{n\le x}b_n=R(x)+\{x\}$. For $\mathcal E_B(Y)=\int_2^Y B(x)^2\,dx/x^2$, the triangle inequality gives
$$
|\sqrt{\mathcal E_B(Y)}-\sqrt{\mathcal E(Y)}|
\le \left(\int_2^\infty \frac{1}{x^2}\,dx\right)^{1/2}
=2^{-1/2}.
$$
Now $\mathcal E_B(Y)$ is exactly $\sum_{m,n\le Y}b_m b_n K_Y(m,n)$. Its diagonal is $O((\log Y)^2)$, by the same second-moment bound and $b_n^2\le2\Lambda(n)^2+2$. Its off-diagonal is the weighted sum of centered additive correlations,
$$
2\sum_{1\le h<Y}\ \sum_{n+h\le Y}
b_n b_{n+h}\left(\frac{1}{\max(2,n+h)}-\frac1Y\right).
$$
This rearrangement absorbs the continuous main term up to the bounded norm error. Taking absolute values of the individual off-diagonal summands costs $\gg Y$. To see this, take distinct $m,n$ divisible by $6$ and at most $Y/2$. Then $b_m=b_n=-1$ because neither integer is a prime power. There are $\gg Y^2$ such pairs and $K_Y(m,n)\ge 1/Y$ for $Y\ge4$. A method that discards the signs at this stage cannot yield logarithmic energy.

## Finite phase averages and a high-frequency estimate

The exact phase selection of v22 §§24 and 26 is an infinite-time average at fixed cutoff. Unique factorization selects equal integer products under that average. The energy above uses a different kernel, namely the overlap of cumulative indicators. The overlap survives for distinct integers and has size at least $1/Y$ throughout the square $2\le m,n\le Y/2$.

A taper lets us use phase averaging on part of the actual energy. Write $\chi(v)=1$ for $0\le v\le1$, $\chi(v)=2-v$ on $[1,2]$, and $\chi(v)=0$ for $v\ge2$. On the real $u$ axis put
$$
f_Y(u)=\chi(e^u/Y)e^{-u/2}R(e^u).
$$
The value for $u<\log 2$ uses $\psi(e^u)=0$. Changing variables gives
$\mathcal E(Y)+2\le \|f_Y\|_2^2\le \mathcal E(2Y)+2$. The norm is finite for each finite cutoff.

For $\widehat f(t)=\int_{\mathbb R} f(u)e^{-itu}\,du$, the finite identity is
$$
(1/2+it)\widehat f_Y(t)= A_Y(t)+\widehat g_Y(t),\qquad
A_Y(t)=\sum_{n\le2Y}a_n e^{-it\log n},\quad
a_n=\chi(n/Y)\Lambda(n)n^{-1/2},
$$
where
$$
g_Y(u)=-e^{u/2}\chi(e^u/Y)
       + e^{-u/2}R(e^u)\frac{e^u}{Y}\chi'(e^u/Y).
$$
For the proof, differentiate $f_Y$ on the intervals between jumps. The density from $R'= -1$ in the $x$ variable gives the first term of $g_Y$. The derivative of the taper gives its second term. A jump of $\psi$ at $n$ adds mass $a_n$ to $f_Y'$ at $\log n$, and the derivative of $e^{-u/2}$ cancels with $f_Y/2$. The taper is continuous, and the lower endpoint decays to zero as $u\to-\infty$. Integration by parts on each interval gives the stated Fourier identity. The taper avoids a sharp endpoint term $Y^{-1/2-it} R(Y)$.

The classical bound $\psi(x)\ll x$ gives $\|g_Y\|_2^2\ll Y$. For the first term integrate $e^u$ up to $\log(2Y)$. For the second, $|(e^u/Y)\chi'(e^u/Y)|\le2$ on $[\log Y,\log(2Y)]$ and vanishes off this interval. The second moment of $\Lambda$ gives
$$
\sum_n|a_n|^2\ll(\log(2Y))^2,qquad
\sum_n n|a_n|^2\ll Y\log(2Y).
$$
On any frequency interval $[U,2U]$ of length $U$, the Montgomery–Vaughan mean-value inequality gives
$$
\int_U^{2U}|A_Y(t)|^2\,dt
\ll U\sum_n|a_n|^2+\sum_n n|a_n|^2 .
$$
The $n$ factor comes from inverse frequency spacing for $\log n$. This is finite-window control with an explicit loss, using a classical tool. [Montgomery and Vaughan, *Hilbert's inequality*](https://doi.org/10.1112/jlms/s2-8.1.73)

Dividing the mean-square bound by $U^2$ and summing dyadically from $U=T\ge1$ controls the prime polynomial in the Fourier identity. The negative half follows by conjugation. Plancherel bounds the contribution of $\widehat g_Y$ on $|t|\ge T$ by $O(\|g_Y\|_2^2/T^2)$. Hence, **unconditionally**,
$$
\int_{|t|>T}|\widehat f_Y(t)|^2\,dt
\ll \frac{(\log(2Y))^2}{T}+\frac{Y\log(2Y)}{T^2}.
$$
In particular, frequencies above $T_0(Y)=\sqrt{Y\log(2Y)}$ contribute $O(1)$. This estimate controls part of the actual energy. The remaining quantity, by Plancherel and the inequalities relating $\|f_Y\|_2^2$ to $\mathcal E$, is
$$
\int_{|t|\le T_0(Y)}
\frac{|A_Y(t)+\widehat g_Y(t)|^2}{1/4+t^2}\,dt .
$$
A uniform polynomial-in-$\log Y$ upper bound for this quantity for any fixed power is equivalent to such a bound for $\mathcal E(Y)$. The implication in each direction uses the high-frequency estimate and $\log(2Y)\asymp\log Y$. A triangle bound on the two low-frequency terms loses the cancellation between the prime weights and the reference density, and the contribution of the taper derivative is also included in the residual.

The same compensated transform can be specified without an unknown boundary value. For $s=1/2+it$, changing variables and exchanging a finite sum and integral gives
$$
\widehat f_Y(t)=
\sum_{n\le 2Y}\Lambda(n)\int_n^{2Y}\chi(x/Y)x^{-s-1}\,dx
-\int_0^{2Y}\chi(x/Y)x^{-s}\,dx.
$$
The two kernels here specify which arithmetic sums must be estimated together on each low-frequency band. In particular, one sufficient quantitative target is a bound $O(U^2(\log Y)^k)$ for the unweighted integral of $|A_Y+\widehat g_Y|^2$ on $[U,2U]$, uniformly for $1\le U\le T_0(Y)$, with an $O((\log Y)^k)$ bound on $[0,1]$. The $1/(1/4+t^2)$ factor then gives $O((\log Y)^{k+1})$ for the full low band. These estimates concern the compensated expression after the reference subtraction.


## Local variation and the global means

There is also a real-variable separation whose error costs only $O(\log Y)$ in the original energy. Split $[2,Y]$ at dyadic points. In a dyadic block $[Z,\min(2Z,Y)]$, form consecutive cells of length at most $H_Z=\max(1,\sqrt Z/\log(2Z))$. For each cell $I$ write $w_I=\int_I dx/x^2$ and let $\overline R_I=w_I^{-1}\int_I R(x)\,dx/x^2$ for $w_I>0$. The variance identity gives the exact decomposition
$$
\mathcal E(Y)=\sum_I w_I|\overline R_I|^2+
        \sum_I\int_I |R(x)-\overline R_I|^2\,\frac{dx}{x^2}.
$$
The second sum is $O(\log Y)$. Within one cell the variation of $R$ is at most $(H_Z+1)\log(2Z)+H_Z=O(\sqrt Z)$, using $\Lambda(n)\le\log n$ and counting the integers between two points. The weighted variance in the entire block is therefore bounded by $O(Z)\int_Z^{2Z}dx/x^2=O(1)$. This controls local variation directly from the weights. The cell means still contain the deviation accumulated before each cell and need a global arithmetic estimate.

## What the two-channel model preserves

The operator $Q$ in §§40–41 acts on $|m,n\rangle$ with eigenvalue $\log(m/n)$. Its zero eigenspace consists of $m=n$. Applying the projection onto that space to the coefficient array $b_m b_n K_Y(m,n)$ retains only its diagonal. The cumulative-indicator calculation identifies exactly the arithmetic terms that projection discards. Even for uncentered positive weights those terms have total size $\sim Y$. A paired shift preserves the ratio $m/n$, and therefore cannot convert a sector with $m\ne n$ into the zero sector. This gives a concrete obstruction to identifying the model's zero variance of $Q$ with the energy of the Chebyshev residual.

An exact representation can keep all the sectors. In $L^2([2,Y],dx)$ take $v_n(x)=\mathbf 1_{x\ge n}/x$ and the reference vector $\mathbf1(x)=1$. Then $K_Y(m,n)=\langle v_m,v_n\rangle$ and $\mathcal E(Y)=\|\sum_{n\le Y}\Lambda(n)v_n-\mathbf1\|_2^2$. The distance to the reference vector is the estimate to prove. The Gram representation supplies positivity and no orthogonality between distinct $v_n$ with $\max(m,n)<Y$. In particular, a self-adjoint logarithmic-scale operator on this space cannot have all these $v_n$ as eigenvectors of the distinct eigenvalues $\log n$. Eigenvectors for distinct eigenvalues would be orthogonal, whereas $K_Y(m,n)>0$ for $m\ne n$ strictly below the cutoff. So the map $|n\rangle\mapsto v_n$ does not intertwine the diagonal scale operator in §39 with a self-adjoint operator for the actual cumulative energy.

A test for arguments using only phase labels is to replace $\Lambda(n)$ for $n\ge2$ by $\Lambda(n)(1+1/\log n)$. The support, the exact multiplicative resonance rules, and the qualitative prime number theorem all survive. The perturbation adds $\pi(x)+O(\sqrt x\log x)$ to the prefix sum, because a prime adds $1$ and a proper power $p^j$ adds $1/j$. The classical quantitative prime number theorem gives $R(x)=o(x/\log x)$, so the perturbed residual is asymptotic to $x/\log x$ and its energy to $Y/(\log Y)^2$. This tests what the phase-selection mechanism alone can imply. It leaves the actual coefficients and their cancellation problem in the preceding sections.

## Unconditional bound for the whole energy

The Vinogradov–Korobov prime number theorem gives
$|R(x)|\ll x\exp(-c(\log x)^{3/5}(\log\log x)^{-1/5})$
for a fixed $c>0$. More precisely, write
$$
F(u)=\left(1+\frac{\log\log u}{15\log u}\right)
u^{3/5}(\log u)^{-1/5}.
$$
Theorem 1.1 of Fiori and Jaskari gives $|R(x)|\ll x e^{-D F(\log x)}$ with $D=0.1982767\ldots$ from their classical density and zero-free-region inputs. For large $x$, $F'(\log x)\to0$, so
$$
\frac{d}{dx}\big[x e^{-2D F(\log x)}\big]
=e^{-2D F(\log x)}(1-2D F'(\log x))
\ge \tfrac12 e^{-2D F(\log x)}.
$$
Integrating the squared pointwise bound and absorbing the fixed initial interval proves
$$
\mathcal E(Y)\ll Y e^{-2D F(\log Y)}.
$$
This is the strongest bound for the whole energy derived here. Its right-hand side grows faster than every fixed power of $\log Y$. The prime number theorem estimate is a literature input. [Fiori and Jaskari, Theorem 1.1](https://arxiv.org/html/2609.23222v1)

A specific route to improve the estimate is to bound the signed low-frequency sum after subtracting the reference density, retaining the taper derivative in the cancellation. In real variables, the corresponding test is whether a proposed arithmetic argument controls the signed, kernel-weighted average over all additive gaps. Exact multiplicative resonances and projection onto $\ker Q$ leave both of these estimates open. The finite expansion is verified in Lean. The asymptotic and Fourier estimates above are mathematical derivations from the cited classical results.
