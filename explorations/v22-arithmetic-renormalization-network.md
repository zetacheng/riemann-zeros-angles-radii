# Arithmetic renormalization neural network

Round 55 develops Zeta's proposal to process the weighted arithmetic tree as a network. The construction is deterministic and uses the actual weights $\Lambda$ and $\mu$ where arithmetic enters. Write $R(x)=\psi(x)-x$, $d\nu=dx/x^2$, $v(x)=\int_2^x dt/\log t$, and $X(u)=e^{-u/2}R(e^u)$. The input is the vector of weighted means of $R$ on a regular density-cell partition of $[Y,2Y)$. The fine residuals and their summable bounds from rounds 53 and 54 remain part of the representation. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 54 hierarchy](v22-hierarchical-cell-energy.md)

## An invertible node and a stable network

For two children of masses $w_0,w_1>0$ and means $a_0,a_1$, use coordinates $x_i=\sqrt{w_i}a_i$. With $w=w_0+w_1$, set $p=\sqrt{w_0/w}$ and $q=\sqrt{w_1/w}$. The node acts by
$$
U_{p,q}\begin{pmatrix}x_0\\x_1\end{pmatrix}
  =\begin{pmatrix}p&q\\q&-p\end{pmatrix}\begin{pmatrix}x_0\\x_1\end{pmatrix}
  =\begin{pmatrix}\sqrt{w}\,a_Q\\ \sqrt{w_0w_1/w}(a_0-a_1)\end{pmatrix}.
$$
Both outputs are carried, including the sign of the detail. Since $p^2+q^2=1$, the node is orthogonal and self-inverse. In particular the forward and inverse Jacobians have both singular values equal to one. Squared detail coordinates may be accumulated at each node to report the local energy, and prime counts, weights per unit density length, and signed divisor responses can be transported as separate data. Energy summaries alone would lose the signs needed for inversion. The same rule at all nodes gives weighted Haar analysis when used without horizontal messages. The hierarchy expands the receptive field with depth while retaining all contrasts. Lean verifies the explicit inverse and constant transmission of a normalized message row. [Lean identities](../lean/RiemannResearch.lean) · [Round 54 energy conservation](v22-hierarchical-cell-energy.md#nested-cell-means-and-exact-energy-transfer)

For fixed finite-range convolution windows on a regular density level, or for arithmetic windows below, use the round 54 incidence operator $A$ from cells to window means and its adjoint $A^*$. A horizontal block sends $a$ to the updated cell vector $Ta=A^*Aa$ along with the two signed arrays $a_i-(Aa)_W$ and $(Aa)_W-(Ta)_i$, each on its weighted window–cell incidences. Equation (2) of round 54 makes this full analysis map an isometry from the cell space. Its adjoint is exact on its range and has norm one on the full output space. Vertical and horizontal steps may therefore be composed while preserving isometric reconstruction; only the active channel continues at a given stage. This is a wavelet and residual network with finite-range convolution or graph steps, without training or an activation on the fluctuation. For fixed arithmetic data the complete analysis Jacobian has all input singular values one, even when the active channel alone has small singular values. Its full energy is an exact invariant. Decay of the active energy accounts for energy transferred to the two residual channels at every step. [Round 54 overlapping transfer](v22-hierarchical-cell-energy.md#finite-range-averaging-of-overlapping-cell-means)

## Arithmetic horizontal edges and a sparsity bound

On a density mesh, one graph has symmetric nonloop weights
$$
G_{ij}=\sum_{\substack{n\in Q_i,\ m\in Q_j\\0<|m-n|\le B}}
                  \Lambda(n)\Lambda(m),\qquad i\ne j .
$$
The weight uses actual prime powers and their amplitudes. The lag cutoff $B$ specifies which additive relation is observed. The continuous reference remains in $R$ and in the exact signed source channel below. A nonnegative adjacency does not remove that reference or assert a bound for the signed covariance. Given $w_i=\nu(Q_i)$, put $D_*=\max_i\sum_{j\ne i}G_{ij}/w_i$. If it is positive, set $g_{ij}=G_{ij}/(2D_*)$ off the diagonal and $g_{ii}=w_i-\sum_{j\ne i}g_{ij}$. The identity is used when $D_*=0$. The factor two is a deterministic normalization for reversibility and nonnegative spectrum. It has no arithmetic cancellation role. This normalized graph is realized by taking each edge $ij$ as a window with incidence mass $2g_{ij}$ at each endpoint and adding singleton windows for the unused mass. The induced $A^*A$ is exactly $T_{ij}=g_{ij}/w_i$.

There is an unconditional sparsity constraint on this graph which a choice of weights cannot cure. Let the physical cell width be comparable to $H$, with $1\le B\ll H\ll Y$ and $M\asymp Y/H$ cells. Randomly shift the regular density mesh by an offset uniform modulo its width, allowing two clipped end cells for this count. For $m=n+h$ and $1\le h\le B$, the probability that its two positions lie in different cells is at most $C h/H$, since $v(n+h)-v(n)\ll h/\log Y$. An edge can occur only if a contributing pair crosses a boundary. The upper-bound sieve counts pairs of distinct primes at even positive lag $h$ by $O(Y\mathfrak S(h)/\log^2Y)$, with $\sum_{h\le B}\mathfrak S(h)\ll B$, as in round 53. Odd lags contribute no pairs of two odd primes. The number of proper prime powers in the block is $O(\sqrt Y)$, so for each fixed lag at most $O(\sqrt Y)$ additional pairs involve a proper power. Consequently the number $N$ of active nonloop edges satisfies
$$
\frac{\mathbb E N}{M}
 \ll \frac{B^2}{\log^2Y}+\frac{B^2}{\sqrt Y}.
\tag{1}
$$
In particular if $B=o(\log Y)$ and $B\ll H$, the graph has $o(M)$ edges for a proportion $1-o(1)$ of offsets, by Markov's inequality. It then has $M-o(M)$ components, each with its own constant eigenvector. For odd lags alone the finiteness is especially direct: one endpoint of each contributing pair must be a power of two, and there is at most one such integer in the half-open block. The result is about the graph generated by near additive pairs, not all arithmetic relations. A hyperedge of any order consisting of actual prime-power atoms of span at most $B$ can join cells only already joined by these near-pair edges; its clique on the participating cells cannot repair this sparsity. This argument uses upper bounds on actual prime-pair support, and no prime-pair asymptotic. [Round 53 sieve input](v22-logarithmic-adaptive-convolution.md#weighted-cells-recover-the-actual-energy)

A convolution on the geometric neighboring cells has edges even where the actual near-pair graph has none. Congruence groups can generate long windows by grouping equal residues; those weights express incidences rather than the size of a compensated correlation. Pure integer dilation $n\mapsto dn$ with $d\ge2$ connects different dyadic blocks and has no such edge with both endpoints in one half-open block. Factored and shifted products can create edges on a level even when the observed positions are composite. With the genuine weights on those products, preserving the constraint $ek-dj=h$ requires retaining $\gcd(d,e)\mid h$ and the signed factors from Möbius inversion. The count in (1) does not apply to those composite-product or long congruence graphs. Connectivity of any of them would still leave a common zero mode for a mass-normalized Laplacian, since every edge difference annihilates a constant. For bounded-range graphs on comparable cell masses the general $O((B_{\mathrm{cell}}/M)^2)$ upper bound on a positive gap from round 54 applies even when the graph is connected. Here $B_{\mathrm{cell}}$ is range in cell indices, distinct from the physical atom lag cutoff $B$. [Mixed arithmetic constraint](v22-hierarchical-cell-energy.md#the-exact-arithmetic-of-a-retained-mean) · [Round 54 gap obstruction](v22-hierarchical-cell-energy.md#finite-range-averaging-of-overlapping-cell-means)

## A quantitative bound on graph residual energy

On the full regular hierarchy, assume each cell has physical width comparable to $H$, with $H$ an upper bound, and $g_{ij}=0$ if $|i-j|>q$ for integer $q\ge1$. Let $a_i$ be the actual weighted means of $R$, and let $J(Y,\delta)=\int_Y^{2Y}|R((1+\delta)x)-R(x)|^2dx$. Since $g_{ij}\le\min(w_i,w_j)$, Jensen's inequality gives
$$
\begin{split}
\langle a,(I-T)a\rangle_w
&=\frac12\sum_{i,j}g_{ij}|a_i-a_j|^2\\
&\le\frac12\sum_{i,j}\frac{g_{ij}}{w_iw_j}
       \int_{Q_i}\!\int_{Q_j}|R(x)-R(y)|^2d\nu(x)d\nu(y)\\
&\ll \frac1{HY}\int_0^{(q+1)H/Y}J(Y,\delta)\,d\delta .
\end{split}
$$
Indeed $w_i\asymp H/Y^2$, each pair region is disjoint up to null boundaries, and $y\ge x$ permits the same change of variables as in round 54, with $y-x\le(q+1)H$. For $(q+1)H\le Y$ its short-interval bounds yield
$$
\langle a,(I-T)a\rangle_w
  \ll (q+1)^3\frac{H^2}{Y}e^{-a_*S(Y)}+\frac{Y^{-1/4}}{H},
\qquad
S(Y)=(\log Y/\log\log Y)^{1/3},
\tag{2}
$$
where $a_*>0$ is an absolute constant from the established estimate. This result needs neither a lower conductance nor a spectral gap and applies to the actual arithmetic graph as well as any mass-normalized graph satisfying the support condition and $0\le T\le I$. On the latter range of eigenvalues,
$$
\|a\|_w^2-\|T^k a\|_w^2\le 2k\langle a,(I-T)a\rangle_w,
$$
by $1-\lambda^{2k}\le 2k(1-\lambda)$. The left-hand side is the sum of all squared horizontal residuals through $k$ steps. Thus at round 54 widths $H\asymp\sqrt Y e^{\eta S(Y)}$ and fixed $q$, their aggregate is summable over dyadic $Y$ even when $k(Y)\le \exp(\beta S(Y))$, for $2\eta+\beta<a_*$. Constants may depend on the fixed width comparisons and $q$. The same bound holds for the older perturbation by its upper short-interval estimates. This is an unconditional bound on a joint part of the network energy. The active means, including the invariant common component, have the remaining energy. [Round 54 short-interval integration](v22-hierarchical-cell-energy.md#unconditional-bounds-for-intermediate-levels) · [Saffari and Vaughan, §6](https://www.numdam.org/articles/10.5802/aif.649/)

## Signed Möbius routing and its sharp worst-case gain

The genuine signed weights are shared by the tree through the compensated factorial response
$$
B_0(t)=\log(\lfloor t\rfloor!)-t\sum_{n\le t}1/n
$$
for $t\ge1$ and zero for $t<1$. Round 54 gives $R(x)=\sum_{d\le x}\mu(d)B_0(x/d)$. Let $U_d f(x)=\sqrt d\, f(x/d)$, the isometric dilation from $[Y/d,2Y/d]$ to $[Y,2Y]$ in the weighted spaces. Each normalized parent and signed detail is a sum of its corresponding coefficients on the dilated cells with weights $\mu(d)/\sqrt d$. The normalization follows from $w_{Q/d}=d w_Q$. At the actual source $B_0$ the signed formula is exact; grouping $n=dj$, $n+h=ek$ supplies the CRT cut on shifted products. A source cell can always be routed on the pulled-back grid, whereas interpolation to a different fixed density grid is a separate operation. The source observation and the graph normalization therefore have distinct stability questions. [Round 54 signed dilation law](v22-hierarchical-cell-energy.md#the-exact-arithmetic-of-a-retained-mean)

In particular the exact signed sum is no contraction on arbitrary source profiles, in either of two natural senses.

- With independent channels $f_d$ endowed with the sum of their squared local norms, the map $(f_d)_{d\le D}\mapsto\sum_{d\le D}\mu(d)P U_df_d/\sqrt d$, with $P$ the target cell projection, has squared norm $\sum_{d\le D}\mu(d)^2/d$. The upper bound is Cauchy–Schwarz; equality uses $f_d=(\mu(d)/\sqrt d)U_d^{-1}g$ with $g$ any nonzero target vector in the range of $P$, including a constant. This gain grows as $\sqrt{(6/\pi^2)\log D}$.
- For one shared arbitrary profile $f$ on the full logarithmic line, use $L_Df(u)=\sum_{d\le D}\mu(d) f(u-\log d)/\sqrt d$. Its $L^2$ operator norm is the supremum of the modulus of its continuous Fourier multiplier. The triangle upper bound is $\sum_{d\le D}\mu(d)^2/\sqrt d$. It is sharp: rational independence of the finitely many prime logarithms, by unique factorization, gives a dense real flow on their torus. Take all phases $e^{-it\log p}$ arbitrarily close to $-1$ simultaneously. For each squarefree $d$ this aligns its phase with $\mu(d)$, approaching equality in the triangle bound. Consequently $\|L_D\|=(12/\pi^2)\sqrt D+O(1+\log D)$. In both estimates the squarefree count follows from $\mu(n)^2=\sum_{r^2\mid n}\mu(r)$ and is $(6/\pi^2)D+O(\sqrt D)$; partial summation gives the stated constants. The attaining supremum may require arbitrarily high frequencies. In particular this estimate does not assert an amplification of the common low-frequency component of $B_0$.

There is also a sharp forward and inverse estimate on a finite causal horizon. On $L^2([0,U])$ extend inputs by zero to the left, and let $S_d f(u)=\mathbf1_{u\ge\log d} f(u-\log d)$. Define
$$
M_U=\sum_{d\le e^U}\frac{\mu(d)}{\sqrt d}S_d,
\qquad N_U=\sum_{d\le e^U}\frac{1}{\sqrt d}S_d .
$$
Since $S_dS_e=S_{de}$ and shifts with $de>e^U$ vanish, grouping by $de$ and using $\sum_{d\mid n}\mu(d)=\mathbf1_{n=1}$ proves $N_UM_U=M_UN_U=I$. Both operator norms are $O(e^{U/2})$ by the triangle inequality. Both have matching lower bounds. Take the unit input $f_t(u)=e^{itu}\mathbf1_{[0,1]}(u)$. For $u\in[U-1,U]$, the summation is over $e^{u-1}\le d\le e^u$. Use $t=0$ for $N_U$. For $M_U$, choose the prime phases so that $\operatorname{Re}(\mu(d)e^{-it\log d})\ge1/2$ simultaneously for all squarefree $d\le e^U$, by the same density argument as above. After factoring out $e^{itu}$ the real part of the sum in either case is bounded below by a constant times $e^{u/2}$, using the squarefree count on that interval. The measure of $[U-1,U]$ is one. Hence both forward and reverse gains are of order $e^{U/2}$ and the condition number is of order $e^U$ as $U\to\infty$. This concerns the exact causal map on arbitrary source signals, without any assumption about the frequency content of the arithmetic input. Energy preservation of the subsequent Haar and residual stages leaves those source gains in place.

The signed factorization across scales uses the same known source and may allow cancellation beyond these worst cases. That would require a bound on the weighted signed pairings for $B_0$, including the common component, rather than a norm estimate obtained by treating the routes as independent or invoking only prime phase orthogonality. Arbitrarily shrinking the signed weights to remove these gains would change the arithmetic identity and charge the inverse reconstruction. [Prime-phase density from unique factorization](v22-compact-arithmetic-state.md)

## Stable reconstruction and the common-mode test

Every mass-normalized message sends $a+c\mathbf1$ to $Ta+c\mathbf1$, so its difference residuals are invariant under $a\mapsto a+c\mathbf1$. Vertical aggregation has the same property, with the common mode passing to the parent and cancelling in sibling details. Long edges, larger depth, or even a gap near one on the mean-zero space leave this mode unchanged. Nonlinear messages which use only differences retain the same invariance, even if the weights also depend on fixed residue or density data. On a finite block, if the encoder dropped all common-mode information, vectors differing by $c\mathbf1$ would have identical outputs. More generally, if a representation keeps only a channel $g(c)$ for that varying component and admits an inverse with Lipschitz constant $K$, it must satisfy $\|g(c)-g(c')\|\ge |c-c'|\sqrt{\sum_i w_i}/K$. Saturating or damping the common signal without recording the difference has no uniform reverse guarantee. With the isometric channels above its full energy and all reconstructible Mellin information persist.

The round 45–54 perturbation has $\widetilde R(x)\sim xw(x)$, $w(x)=\exp[-b(\log x)^{3/5}(\log\log x)^{-1/5}]$. Its rebuilt additive graph has the same support, and even though its actual edge weights change, mass-normalized messages preserve the common mode of that graph as well. It obeys the short-interval bounds in (2). Yet the whole-block constant component retains asymptotically a fraction $2(\log2)^2$ of the energy, which has order $Yw(Y)^2$ on $[Y,2Y)$ and grows faster than any fixed logarithmic power. The signed source $B_0$ does distinguish true from perturbed weights through $\Lambda*\mathbf1=\log$. Neither (1) nor (2) uses this exact signed law to obtain a bound on the root. [Round 54 perturbation](v22-hierarchical-cell-energy.md#testing-the-common-mode)

The full network supplies a stable representation and a summably controlled family of local residuals. Its vertical part is weighted Haar analysis, and normalized graph steps redistribute energy around the invariant mean. The arithmetic graph and the signed routing give independent quantitative tests, including disconnectedness of typical tiny-lag graphs and noncontractive arithmetic gain on arbitrary shared inputs. They give no improvement on the unconditional upper bound for the actual cumulative Chebyshev energy. The missing estimate is still the signed retained arithmetic channel with the common low-frequency component included. Increasing depth alone does not give that estimate or meet the round 42 threshold. [Whole-energy benchmark](v22-chebyshev-energy.md#unconditional-bound-for-the-whole-energy) · [Round 42 criterion](v22-proof-audit.md)
