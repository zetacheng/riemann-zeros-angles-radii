# Round 60 — Signed Arithmetic Energy Absorption Assessment

Zeta's irreversible-observation proposal led to the physical energy identity in round 59. Claude's independent review, as reported by Zeta, identified two limitations: the whole-energy exponent had not moved, and $Q_j$ largely restates the original energy question. This round uses the actual signed forcing and its arithmetic coefficients. It introduces no additional damping, buffering, or surrogate model. The result is **D** on the requested scale: a specific centered Type II estimate with controlled Type I and high-frequency errors, with no improvement to the original energy upper bound. [Round 59 balance](v22-arithmetic-critical-damping.md#the-actual-arithmetic-energy-balance) · [Round 58 benchmark](v22-quantitative-buffering-gap.md#remaining-powers-and-sufficiency-verdict)

## Exact signed expansion and independent local estimates

Let $Y=e^j$, $W=eY$, $I=(Y,W]$ in the physical variable, and $d\omega=d\psi-dx$ restricted to $I$. Its prefix is $f(x)=\omega((Y,x])=R(x)-R(Y)$ for $Y\le x\le W$. The endpoint $Y$ is excluded in the forcing and included in the carried state. Fixed-ratio $e$-blocks and dyadic blocks cover one another by a bounded number of neighboring intervals, so their exponent and subpower comparisons agree. Define $K(s,t)=1/\max(s,t)$ and $J_Y=\sum_{Y<n\le W}\Lambda(n)^2/n$. The earlier quantities in physical coordinates are
$$
\begin{aligned}
\tfrac12G_j
&=\sum_{Y<n\le W}\sum_{m<n}\frac{\Lambda(n)\Lambda(m)}{n}
  -\sum_{Y<n\le W}\Lambda(n)-\int_Y^W\frac{\psi(x)-x}{x}dx,\\
D_Y&=\sum_{Y<n\le W}\frac{\Lambda(n)}n-\log(W/Y),\\
Q_Y&=\iint_{I^2}K(s,t)d\omega(s)d\omega(t),\\
G_j&=2R(Y)D_Y+Q_Y-J_Y.
\end{aligned}
$$
Indeed $G_j/2=\int_I \frac{R(x^-)}{x}\,d\omega(x)$, and $R(x^-)=R(Y)+\omega((Y,x))$. The strict ordered pairs of the last integral account for half the symmetric kernel off its diagonal. The diagonal has only atomic mass $J_Y$. The classical pointwise benchmark gives $D_Y=O(e^{-D F(\log Y)})$ by partial summation on the block, so $R(Y)D_Y$ is still allowed to have order $Y e^{-2D F(\log Y)}$. This gives an exact separation of the earlier blocks' influence from the current two-variable correlation. It does not use the energy endpoint identity to estimate either term.

The current-block components of $Q_Y$ are
$$
\begin{aligned}
Q^{\rm pp}&=J_Y+2\sum_{Y<m<n\le W}\Lambda(m)\Lambda(n)/n,\\
Q^{\rm pb}&=\sum_{Y<n\le W}\Lambda(n)[1-Y/n+\log(W/n)],\\
Q^{\rm bb}&=2(W-Y)-2Y\log(W/Y),\quad
Q_Y=Q^{\rm pp}-2Q^{\rm pb}+Q^{\rm bb}.
\end{aligned}
$$
The displayed mixed weight is $\int_Y^W K(n,t)dt$. The leading mass model $d\psi=dx$ makes the three terms equal and hence cancels them exactly. For the actual measure all three have main term $Q^{\rm bb}$ with error $O(Y e^{-D F(\log Y)})$: integrating a kernel slice against $d\omega$ costs $O(\sup|R(x)-R(Y)|/Y)$ by integration by parts, and the total prime or background mass is $O(Y)$. This first-order estimate is weaker than the available quadratic benchmark. The diagonal alone is $O(\log Y)$ since $\Lambda(n)^2\le\Lambda(n)\log n$ and $\psi(x)\ll x$.

Two pieces can be controlled directly without replacing the full signed sum by absolute values. First, for $1\le H\le Y$ the part of the kernel on $|s-t|\le H$ has absolute integral $O((1+H)\log Y)$ against each of the prime–prime, mixed and continuous channels. For positive integer lag $h\le H$, Cauchy–Schwarz bounds the unweighted pair sum by $O(Y\log Y)$ via $\sum_{n\le 2W}\Lambda(n)^2\ll Y\log Y$. Multiply by $1/Y$ and sum over the lags, retaining the diagonal separately. The mixed and continuous strips each cost $O(H)$ by integrating a section of length at most $2H$. Thus the whole close-pair strip costs only polylogarithmic energy for polylogarithmic $H$, or $Y^{\eta+o(1)}$ for $H=Y^\eta<Y$. This bound uses positivity only on the strip; the full far-pair subtraction is still signed. Second, all proper powers in a block have total mass $O(\sqrt Y)$: the squares cost $\vartheta(\sqrt W)\ll\sqrt Y$, and the higher powers cost $O(Y^{1/3}\log Y)$. Their norm in the $K$ kernel is $O(1)$ by $K\le1/Y$. They can be removed at an $O(1)$ cost in the square root of $Q_Y$, with cross terms controlled in that norm. The weighted sums retain the exact background.

## Kernel norm and two-way control

For any finite signed real measure $\eta$ on $I$, write $F_\eta(x)=\eta((Y,x])$ and
$$
\|\eta\|_K^2=\iint K\,d\eta\,d\eta
=\int_Y^W |F_\eta(x)|^2\frac{dx}{x^2}+\frac{|F_\eta(W)|^2}{W}.
\tag{1}
$$
This follows from $K(s,t)=1/W+\int_{\max(s,t)}^W x^{-2}dx$. In particular a uniform $H_0$ error in a prefix costs at most $H_0/\sqrt Y$ in this norm. The norm triangle inequality follows by viewing (1) in $L^2$ plus the endpoint coordinate. Also $|\int_I t^{-1}d\eta(t)|\le\|\eta\|_K/\sqrt Y$ by partial summation and Cauchy–Schwarz with $1/W+\int_Y^W x^{-2}dx=1/Y$. Positivity supplies useful error and functional bounds, without bounding the signed far-pair remainder itself.

For $\eta=\omega$, (1) is exactly the fresh-response energy of round 59. The recurrence in that round bounds cumulative $X$ energy by $O(|X(0)|^2+\sum Q_Y)$ on the lattice $Y=e^j$. The converse pointwise-in-block relation is
$$
Q_Y\ll E(Y)+|X(\log Y)|^2+|X(\log W)|^2,
\qquad E(Y)=\int_Y^W|R(x)|^2\frac{dx}{x^2}.
$$
The endpoint terms matter, and an arbitrary $L^2$ profile has no fixed-lattice trace bound. At the level of the arithmetic RH threshold the equivalence holds: a subpower lattice bound for $Q_Y$ implies RH by the recurrence, and the existing RH-conditional Chebyshev estimate $R(x)=O_\varepsilon(x^{1/2+\varepsilon})$ gives the reverse bound including endpoints. It is also possible to remove the trace issue by averaging the same anchored $Q(e^v)$ over all start times $v$. By Fubini and the squared triangle inequality $\int_0^L Q(e^v)dv\ll\int_0^{L+1}|X(u)|^2du$. In the other direction the endpoint component of $Q(e^v)$ dominates $|X(v+1)-e^{-1/2}X(v)|^2$. The weighted causal right shift of length one has norm $e^{-\delta/2}$ on $L^2(e^{-\delta u}du)$. The geometric series with multiplier $e^{-1/2}$ recovers $X$ from this difference and its first unit interval, since the series is pointwise finite on each causal horizon. Thus all exponentially damped averaged $Q$ integrals are finite exactly when the damped $X$ integrals are. These equivalences are diagnostics, with no claimed decrease in proof difficulty. [Round 42 criterion](v22-proof-audit.md) · [Round 59 fresh-response bound](v22-arithmetic-critical-damping.md#the-actual-arithmetic-energy-balance)

## Centering the Type I ranges and retaining a balanced Type II kernel

Use $L(n)=\log n$, $\mathbf1(n)=1$, and divisor truncation by subscript. The elementary identities are $\Lambda=\mu*L$ and $\Lambda*\mathbf1=L$. The Möbius truncation $d\le U$ contributes over $(Y,x]$
$$
\sum_{d\le U}\mu(d)\sum_{Y<dv\le x}\log v
=\int_Y^x [A_U\log t-B_U]dt+O(U\log W),
\quad
A_U=\sum_{d\le U}\frac{\mu(d)}d,\quad
B_U=\sum_{d\le U}\frac{\mu(d)\log d}{d}.
$$
For each $d$ compare the sum with the integral of the monotone $\log(t/d)$ on unit cells in the inner variable. This leaves an actual large divisor sum $d>U,\ v\ge2$, plus the exact complementary continuous density. This version controls a Type I boundary but allows $v$ very small.

For a balanced remaining range, use the finite Vaughan identity
$$
\Lambda=\Lambda_{\le H}+\mu_{\le U}*L
 -\mu_{\le U}*\mathbf1*\Lambda_{\le H}
 +\mu_{>U}*\mathbf1*\Lambda_{>H}.
$$
It follows by writing $L=\mathbf1*\Lambda$, splitting both truncations, and using $\mu*\mathbf1=\delta_1$. On $(Y,W]$ with $H<Y$ the first term is zero. In the third, the outer coefficient is
$$
b_d=\sum_{lk=d,\ l\le U,\ k\le H}\mu(l)\Lambda(k),\qquad |b_d|\le\log d,\qquad d\le UH .
$$
Counting multiples costs at most a constant for each $d$, so over every prefix in this block the two Type I terms are replaced by their continuous integral with error $O(U\log W+UH\log(2UH))$. The density of that integral and the complementary density are
$$
\begin{aligned}
\ell_I(t)&=A_U\log t-B_U-\sum_{d\le UH} b_d/d,\\
\beta(t)&=1-\ell_I(t).
\end{aligned}
$$
The last sum in $\ell_I$ equals $A_U\sum_{k\le H}\Lambda(k)/k$. In particular the known signed Möbius moments $A_U=O(e^{-c\Phi(U)})$ and $B_U=-1+O(e^{-c\Phi(U)})$, with $\Phi(t)=(\log t)^{3/5}(\log\log t)^{-1/5}$ for large $t$, give $\beta=O(e^{-c'\Phi(Y)})$ for $U$ a fixed power of $Y$. The logarithms of $t$ and $H$ in the coefficient are absorbed by decreasing $c'>0$. It enters the centered subtraction even though its coefficient is small. The logarithmic prefactor of the unconditional Korobov–Vinogradov Mertens bound is absorbed by decreasing the positive exponent constant before partial summation. [Lee and Leong, Mertens function bound](https://arxiv.org/html/2208.06141) · [Round 44 signed moments](v22-chebyshev-low-frequency.md#what-the-möbius-and-prime-power-identities-cancel)

Let
$$
\Theta=\sum_{\substack{d>U,\ v>H\\Y<dv\le W}}
 \mu(d)b(v)\delta_{dv}-\mathbf1_I(t)\beta(t)dt,
\qquad b(v)=\sum_{k\mid v,\ k>H}\Lambda(k).
$$
The exact factor ranges are $d\le W/H$ and $v\le W/U$. Here $\mu$ is signed, $0\le b(v)\le\log v$, and the kernel pairs $(d,v)$ with $(e,w)$ through $K(dv,ew)$. With $U=H=Y^{1/4-\epsilon}$ and $0<\epsilon<1/4$, both variables are bounded below by a power of $Y$ and
$$
\|\omega-\Theta\|_K\ll Y^{-2\epsilon}\log Y.
\tag{2}
$$
This is an unconditional summable error along the geometric blocks, established from the Type I prefix comparison alone. It keeps the background and the initial state correct. For $G_j$, replacing the fresh charge in its formula changes its two terms involving $Q_Y$ and $D_Y$ by at most
$$
O\bigl(\|\omega-\Theta\|_K[\sqrt{Q_Y}+|X(j)|]+\|\omega-\Theta\|_K^2\bigr).
$$
This follows from (1) and the functional bound for $D_Y$, leaving $J_Y$ exact. Thus the small Type I error can be accounted for by Cauchy–Schwarz in a cumulative estimate.

The atomic portion of $\|\Theta\|_K^2$ is the signed four-variable sum with coefficient $\mu(d)\mu(e)b(v)b(w)$ and weight $1/\max(dv,ew)$; it is accompanied by its exact two mixed terms and the $\beta\beta$ term. On a fixed difference $h=dv-ew$, $\gcd(d,e)\mid h$ is necessary and sufficient for integral solutions without the range cuts; the progressions have steps $e/\gcd(d,e)$ and $d/\gcd(d,e)$. The clipped ranges, $b(v)b(w)$ and the paired signs remain after this congruence. In particular divisibility supplies no sign or power saving for the full quadratic form. Keeping the round 56–58 finite orbit grouping simply partitions these $\mu(d)$ sums, leaving the signed cross-orbit terms. The independent elementary bound on this balanced remainder is only $\|\Theta\|_K^2\ll Y(1+\log Y)^4$. Indeed $\sum_{d\le W/H}\sum_{v\le W/d}|\mu(d)b(v)|\ll Y(1+\log Y)^2$ and $K\le1/Y$. The retained original PNT bound implies a stronger upper estimate for $\Theta$ via (2), but that uses the previously known physical estimate. The positive coefficient test replacing $\mu(d)$ by $\mu(d)^2$ and $b$ by $1$ on a rectangle with $d\asymp\sqrt Y$, $v\asymp\sqrt Y$ and products strictly inside $I$ has $\asymp Y$ contributing tuples by the elementary squarefree count. Its kernel energy has order at least $Y$, even subtracting the actual Mertens-small $\beta$ density. Hence generic bounds on coefficient magnitude, squarefree support and balanced factor ranges cannot imply exponent reduction.

For comparison Heath-Brown's identity with fixed $k\ge2$ and $Z=W^{1/k}$ is, on $n\le W$,
$$
\Lambda(n)=\sum_{r=1}^k(-1)^{r-1}\binom{k}{r}
  (\mu_{\le Z}^{*r}*\mathbf1^{*(r-1)}*L)(n).
$$
To derive it put $A=\delta_1-\mu_{\le Z}*\mathbf1$. It is supported on $n>Z$, so $A^{*k}$ vanishes on $n\le W$. Apply the finite geometric identity for $\delta_1-A$ and then expand the binomial. Each of the $r$ signed variables is at most $Z$, the $r-1$ unit-weight variables and the logarithmic variable have only the total product restriction $Y<n\le W$. Crossing two such sums gives the same kernel on the products, with twice as many prime-factor routes and the same centered background. After fixing factors of product at most $Y^{1/2-\epsilon}$, any remaining single unit or logarithmic variable can again be integrated with an error at most its fixed outer coefficient times $O(1+\log W)$. For fixed $k$, summing divisor-bounded outer coefficients costs at most $Y^{1/2-\epsilon+o(1)}$ before the $Y^{-1/2}$ kernel scaling. This Type I treatment is restricted to those ranges. When no such variable can be isolated, trivial coefficient estimates in the grouped sums give no better energy exponent than one up to subpower factors. The original Vaughan result imposes an additive phase and a rational-approximation condition, and Heath-Brown's short-interval applications use interval or mean-value inputs; their bounds have not been applied to this centered reciprocal-maximum kernel. The convolution identities and the Type I comparisons above are derived directly. [Vaughan's original paper, identity and theorem hypotheses](https://personal.science.psu.edu/rcv4/personal/Publications/on_the_distribution_of_p_modulo_1.pdf) · [Heath-Brown's original generalized identity paper](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/prime-numbers-in-short-intervals-and-a-generalized-vaughan-identity/D6C21FF61C1489E5856AA5ED276CB0A9)

## A restricted signed spectral estimate that remains open

With the Fourier convention $e^{-i\xi\log x}$, for any such measure $\eta$ put $\mathcal F_\eta(\xi)=\int t^{-1/2-i\xi}d\eta(t)$. Since the Fourier transform of $e^{-|u|/2}$ is $1/(1/4+\xi^2)$, one has
$$
\|\eta\|_K^2=\frac1{2\pi}\int_{\mathbb R}
 \frac{|\mathcal F_\eta(\xi)|^2}{1/4+\xi^2}d\xi.
$$
The kernel's high-frequency part for the true charge can be bounded directly. For $T\ge1$, integrate the prime Dirichlet polynomial over a band $[T,2T]$. Integrating pairs of exponentials costs $T$ on the diagonal and $2/|\log m-\log n|\ll Y/|m-n|$ off it. The row sum of $1/|m-n|$ is $O(\log Y)$, and $2|a_m a_n|\le |a_m|^2+|a_n|^2$ for $a_n=\Lambda(n)/\sqrt n$. The band integral is therefore $O((T+Y\log Y)\log Y)$. The background transform is $O(\sqrt Y/(1+|\xi|))$ from an explicit power integral. Summing dyadic bands with the kernel weight gives
$$
\int_{|\xi|>T}\frac{|\mathcal F_\omega(\xi)|^2}{1/4+\xi^2}d\xi
 \ll \frac{\log Y}{T}+\frac{Y(\log Y)^2}{T^2}.
$$
For $T_Y=\sqrt Y(1+\log Y)^2$ this is $O((1+\log Y)^{-2})$ and hence summable for $Y=e^j$. The high band for $\Theta$ satisfies the same summability by (2) and contraction under restriction of the Fourier integral. This elementary argument uses only the square-sum of the actual prime weights and the gap between distinct integer logarithms. It applies on the high bands and supplies no low-frequency orthogonality.

An explicit remaining estimate is therefore
$$
\int_{|\xi|\le T_Y}
\frac{\left|
 \sum_{d>U,\ v>H,\ Y<dv\le W}\mu(d)b(v)(dv)^{-1/2-i\xi}
  -\int_Y^W \beta(t)t^{-1/2-i\xi}dt
 \right|^2}{1/4+\xi^2}d\xi .
\tag{3}
$$
A bound $O(Y^{1-\eta})$ for any fixed $0<\eta<1$, uniformly over the blocks, would give outcome B by (1), (2), the high band and the recurrence. A bound $O_\varepsilon(Y^\varepsilon)$ for every $\varepsilon>0$ would give the exact RH criterion. These same implications allow a weighted sum over the geometric blocks in place of a uniform bound. The zero or near-zero band of (3) has no useful product-phase separation, and exact common-divisor constraints do not supply cancellation there. The novelty here is isolating a balanced signed coefficient range, tiny Type I error, and a restricted spectral target. The desired square bound for that target remains essentially the hard part of the original problem.

## Cumulative absorption and the quantitative verdict

Let $V=X^2$ in log time, with $d\nu$ as in round 59. Multiplying the exact measure identity by $e^{-\delta u}$ on $(0,L]$ gives
$$
e^{-\delta L}V(L)-V(0)+(1+\delta)\int_0^L e^{-\delta u}V(u)du
=\sum_{\log n\le L}e^{-\delta\log n}a_n^2+
 2\int_{(0,L]}e^{-\delta u}X(u^-)d\nu(u).
$$
For each fixed $\delta>0$ the diagonal sum is bounded independently of $L$ by the block estimate $J_Y\ll1+\log Y$. An independently established upper bound for the remaining exchange by $(1+\delta-\kappa_\delta)\int_0^L e^{-\delta u}V(u)du+O_\delta(1)$ with $\kappa_\delta>0$ would give the exact damped criterion. At $\delta=0$ an analogous accumulated bound with polynomial remainder gives the stronger polynomial criterion. These are sufficient absorption inequalities. Using the endpoint equation to produce them would be circular; there is no independent proof of either absorption here.

The original available bound remains $E(Y)\ll Y e^{-2D F(\log Y)}$ with $D=0.1982767\ldots$ and $F$ as in round 43, and the established upper bound on $g$ remains $1$. The underlying classical-input estimate is Fiori–Jaskari v1, Theorem 1.1. Their v2 also records a power-saving result conditional on the announced $7/8$ zero-free half-plane. With that extra input one would get $g\le3/4$, but this round has not independently verified that premise and does not use it. No square-root Möbius estimate, unproved prime-pair conjecture or artificial spectral attenuation enters (1)–(3). The earlier common-mode perturbations demonstrate the limitations of geometric or positivity arguments rather than a counterexample to the exact Mangoldt identities. [Fiori–Jaskari v1](https://arxiv.org/html/2609.23222v1) · [Additional premise in v2](https://arxiv.org/html/2609.23222v2) · [Earlier perturbations](v22-hierarchical-cell-energy.md#testing-the-common-mode)

| Question | Result |
|---|---|
| Independent estimate for the exchange | The diagonal, near-gap strip, proper powers in the response norm, and the Type I replacement error are bounded directly. The complete signed exchange still lacks absorption. |
| Useful decomposition | The centered Vaughan Type II form has both factors bounded below by a power of the scale, with a summable Type I norm error. The Heath-Brown expansion supplies other groupings, without a new bound for their signed remainder here. |
| Proven absorption | The cumulative and exponentially weighted identities give sufficient conditions. The required independent inequality is open. |
| Change to the exponent gap | None. The certified gap between the original upper rate and the exact threshold is one. |
| Most precise obstruction | The background-centered low-frequency Type II integral (3), including signs across different factorizations and the far-pair region. |
| Equivalent reformulations | Subpower control of fresh energy at the RH threshold and its sliding damped variant, and the exact damped growth criterion. |
| Next direct arithmetic estimate | A power saving for (3), or a genuinely signed cumulative estimate that retains possible cancellation with the carried-state exchange. |

The Lean chain uses the actual anchored fresh-energy definition, its recurrence, the finite cumulative inequality, and the exact equivalence of zero logarithmic growth with Mathlib's `RiemannHypothesis`. The proof uses the limit of the nonnegative cumulative logarithmic ratio, which equals the zero-limsup condition. A finite set of exceptional injection bounds can be absorbed by enlarging the constant for each exponent. The analytic kernel comparison, divisor decompositions and finite-frequency estimates in this note are mathematical proofs, outside the Lean formalization. [Lean definitions and bridge](../lean/RiemannResearch.lean)
