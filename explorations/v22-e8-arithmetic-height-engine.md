# Round 61 — E8 Arithmetic Height Engine and Power-Saving Assessment

This assessment uses v22 and the round 60 verification chain. Zeta proposed the pivot to $E_8$, an arithmetic height comparison and an iterated theta lift. The result is **D**, with a concrete obstruction for a restricted single-moment construction. The new $E_8$ estimates and divisibility calculations yield no new zero-free half-plane. The external proofs are tracked independently of what this repository verifies. [Round 60 signed correlations](v22-arithmetic-energy-absorption.md) · [Proof dependencies](v22-proof-audit.md)

## 1. External results and the scope of verification

| Source | Mathematical result | Verification status for this assessment |
|---|---|---|
| OpenAI, September 30, 2026, Theorems 1.1 and 3.1 | Two stages exclude zeros in $\Re s>11/12$, then in $\Re s>7/8$, for finite-order Hecke $L$-functions over $\mathbb Q(\sqrt{-3})$ and via base change for Dirichlet $L$-functions including $\zeta$. A principal pole at $1$ is allowed. | Checked the original PDF, proof overview, continuation proposition and scope declarations. The authors' Lean scope includes all three families and excludes later applications. A publicly reported independent pinned replay checks the $\zeta$ endpoint of the September result. This repository does not import that development. |
| Baiying Liu, arXiv:2610.12234, v1 October 8 and v2 October 12, 2026 | The rational cutoff $34999/40000$ and the algebraic cutoff $(1507-2\sqrt{921})/1653=0.874957069799\ldots$; v2 adds iteration of the uniform family bound to $0.874957019420\ldots$ in the specified exponent framework. | Checked the versioned article and inspected the author's Lean archive at $\texttt{7d10420de90e}$. Its endpoints include rational and algebraic family nonvanishing and v2 endpoints for Hecke, Dirichlet and $\zeta$, starting from actual source analytic estimates. The repository's own source inspection is distinct from a kernel rebuild or independent end-to-end verification of Liu's extension. |
| Alpöge, author's remark, and the Alpöge–Claude formal proof | The author's note sketches a Stepanov-type argument based on theta lifts, arithmetic multiplicity and Arakelov slopes. The joint Lean FRO and Mathlib statement of November 21 certifies the Lean proof of ordinary RH, including independent statement comparison and kernel checking. | Checked the author note, the independent joint certification and the public community source. The certification cited here is for the ordinary RH proposition. This assessment neither executes the independent certification again nor imports the result into the v22 toolchain. |
| Rubinstein's working explanation, v2, November 22, 2026, 265 pages | Parts I–II and III.11 explain how a family of signed height inequalities implies RH for $\zeta$; Parts III.4–III.10 unpack the arithmetic inputs. | Checked v2 against the author's sketch, including Theorem III.7.1 and Corollaries M9/M11. The guide explicitly takes the scale-uniform hypothesis (H12) from its source and does not independently verify all thirteen numbered hypotheses. Its authors are Claude Fable 5.2, Codex Astra 6.2 and Gemini Carbon, working at Rubinstein's request. |

[OpenAI paper](https://github.com/openai/math/blob/main/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/paper.pdf) · [Lean scope](https://github.com/openai/math/blob/main/lean/docs/003.md) · [Independent $\zeta$ replay report](https://github.com/tomoto0/quasi-riemann-hypothesis-7-8-verification) · [Liu v1](https://arxiv.org/html/2610.12234v1) · [Liu v2](https://arxiv.org/html/2610.12234v2) · [Liu's Lean archive](https://github.com/liubaiying101/Slightly-improved-zero-free-half-planes-for-the-quasi-Riemann-hypothesis/tree/7d10420de90efa2f082a06a342fc7accbd57ab37) · [Alpöge's remark](https://alpo.ge/remark.pdf) · [Joint certification](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) · [Community source](https://github.com/leanprover-community/riemann-hypothesis) · [Rubinstein v2 and version history](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/)

### The two mechanisms

**OpenAI and Liu.** The input is a uniform family of finite-order Hecke characters and a smoothed completed cubic-theta sum over Eisenstein integers. In the original paper's first part the coefficients retain the whole support $c n^3$, including common prime factors of squarefree $c$ and $n$, and the ray-class character acts on the whole index. Cubic reflection separates a mean square of theta rows from an additive large-sieve estimate. Poisson applied to the same sum produces rows $u a^6$, with $u$ sixth-power-free. A local Euler calculation and principal-row residues isolate a Mellin integral containing $1/L_F(s,\eta)$ times a nonzero holomorphic factor. For the other rows, a selected zero in a bounded rectangle yields large finite Dirichlet polynomials at a common character and height. Part I counts rows with the Möbius polynomial; Part II combines its moment with the plain polynomial's moment, changes the two scale lengths, and inserts selected-prime compensation. Two Poisson steps in a moment induction shorten the row range; exact support and the terminal estimate are needed at each use.

The saving occurs when the direct estimate and the error in this Mellin comparison both leave a positive exponent margin in Proposition 2.1. The affine exponents of the principal integral change from $s-2/3$ to $s-11/16$. Mellin inversion then continues the reciprocal to a common distance left of the putative family supremum, which contradicts a pole there. This is a reciprocal detector with moment estimates, rather than a proof by integer divisibility. Liu optimizes the reflection and Poisson parameters, including lengths inside the high estimate, and repeats the continuation argument on the **whole** family, since the other rows introduce Hecke twists. [OpenAI paper, §§1–2, 5–11, 15–20](https://github.com/openai/math/blob/main/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/paper.pdf) · [Liu v2](https://arxiv.org/html/2610.12234v2)

**Alpöge–Claude.** The guide starts from the smoothed von Mangoldt residual
$$
G(x)=\sum_{n\le x}\Lambda(n)(x/n-1)-x\log x+(1+\gamma_{\!E})x.
$$
Its Mellin formula detects nontrivial zeros by residues. Under a putative right-hand excess, the analytic part constructs a signed pair of input lists from estimates for this signal, using auxiliary primes with the required conditions. The arithmetic steps compare the two lists inside common integral lattices, across a chain of lifts:

| Step | Input or quantitative control |
|---|---|
| Auxiliary objects and coordinates | Word-indexed theta chains with specified Hecke and level data, integral and period lines over number fields, and functionals on a restricted space. Moving to arbitrary Fourier coefficients would change these coordinates. |
| Finite-prime gain | At the selected primes the CM formal-group calculation and local vanishing of jets supply congruences in the local minor/determinant argument. The local estimate is for the correct lattice and normalizing factors. One adds valid local valuations only after the primewise lattice comparisons. |
| Archimedean and denominator control | At each embedding the period pairing is estimated through Hilbert norms. The positive Hecke block comparison uses $TT^*=\lambda I$ on the specified block and a quotient bound for the other map. The mass, Euler factors, hook products and formal degrees enter $\lambda$. Matched archimedean periods cancel under the actual pairing normalization. A common denominator and the summed height loss enter the global estimate. |
| Rank and nonzero information | The restricted pairings are coupled to a rank estimate using orthogonality, lower norm bounds and projection onto the specified subspaces. The rank/filtration inequality controls the slopes that survive in the common quotient. Neither nonvanishing of one coefficient nor summing all local jets supplies this estimate. |
| Translation to the analytic signal | The signed comparison, after subtracting the losses and dividing by $B$, gives the error terms below. The analytic argument uses bounds uniform on long scale intervals. It turns continued excess from a zero with $\Re\rho>1/2$ into a contradiction. |

The arithmetic multiplicity can be seen in a simpler local model from §III.5. For integral local coordinates $u_i$, the determinant of the matrix $(u_i^j)_{1\le i\le h,\,0\le j<h}$ is a signed product of the differences. If the distinct $u_i$ lie in one residue class modulo a uniformizer power $\pi^a$, its valuation is at least $a\binom h2$. Divisibility grows because the argument forces many coordinate differences to vanish to a specified local order. The guide's chain uses its own local kernels, rows, and reductions to obtain the required multiplicity. The one-variable determinant alone supplies neither that chain estimate nor the rank of the global map.

A representative block bound in §III.4 is
$$
\log\lambda\ge \sum_i\log H(A_i^+)-8f\varrho^2 L
$$
under the stated height, block and positivity conditions. Here $r=k+m-1$, $\varrho=r+t$, $f=2n$, and the displayed bound requires $f\le\varrho$, $r\le\varrho/2$, $t\ge r+5$, $\varrho\ge8$, $L\ge5.5$, and $\log\varrho\le L$, in addition to the block inputs. On such a block with orthogonal projection $\Pi$, the identity gives $\|T^*w\|=\sqrt\lambda\,\|w\|$ for $w$ in the block and $\|\Pi Tv\|\le\sqrt\lambda\,\|v\|$. The scalar may be small. Using this estimate to compare two maps requires the same block, target inner product, and quotient norm. In §III.7, the summed comparison is of the form $h(\Phi)\le h_A+\sum_j h_{B,j}-\sum_j h_{X,j}-\langle\log\kappa\rangle$, with the quotient/comparison terms subtracted. This is the norm and normalization control behind iteration. There is no assertion of a uniformly contractive scalar map $f_{r+1}=\mathcal T_r f_r$. The guide reconstructs the assembly from eleven named inputs and records source identifications that it has not completed, including the comparison of three pairings used in the slope stage. [Alpöge's remark](https://alpo.ge/remark.pdf) · [Rubinstein v2, §§II, III.4–III.11](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf)

### Four-cost optimization and its limits

Corollary M9 in the guide uses $B=|T|mb\delta/2$. Framed by its scale and arithmetic hypotheses, its normalized error is bounded by
$$
8x^{(C_{\rm abs}+e_L+3+17/8)\epsilon}
\left(\frac{x}{m}+\frac{xm}{k}+m+\frac{k}{n^2}\right).
$$
Before the common prefactor the respective multipliers are bounded by $2/\delta,\,2/\delta,\,4n x^\epsilon/(|T|\delta),\,2n x^{2\epsilon}/|T|$, using $\delta^{-1}\le x^\epsilon$ and $n/|T|\le2x^{\epsilon/8}$. The input error terms include log factors (notably $\log(1+x^{C_H})$), and the assembly absorbs them at sufficiently large $x$ with fixed constants. The guide reports $e_L=0$ on the final route and leaves the value of $C_{\rm abs}$ used there unspecified. The four terms correspond to losses in the pairing/prime-power budgets, the auxiliary width correction, volume and stage-loss terms, and the second archimedean size error, respectively. They are jointly bounded, with overlap in the inputs.

For $m=x^\alpha,k=x^\beta,n=x^\gamma$, the limiting minimax is
$$
\min\max\{1-\alpha,\,1+\alpha-\beta,\,\alpha,\,\beta-2\gamma\}.
$$
Include the word lower bound $k\ge 8C_G m^5(2n)x^\epsilon$, giving $\beta\ge 5\alpha+\gamma$ after neglecting $O(\epsilon)$. The value is at least $1/2$ from the first and third terms. To attain it in the limiting linear program one needs $\alpha=1/2$, $\beta\ge1$, and $5/2+\gamma\le\beta\le2\gamma+1/2$, hence $\gamma\ge2$. The point $(1/2,9/2,2)$ satisfies these conditions. With all the constraints of the guide, its displayed **conditional** admissible family is $m\asymp x^{1/2-\epsilon/16}$, $k\asymp x^{9/2+10\epsilon}$, $n\asymp x^{2+8\epsilon}$, $|T|\asymp nx^{-\epsilon/8}$, $\delta\asymp x^{-\epsilon}$. The four raw exponents are $1/2+\epsilon/16,-3-161\epsilon/16,1/2-\epsilon/16,1/2-6\epsilon$. In particular $k/(m^5(2n)x^\epsilon)$ has positive slack $21\epsilon/16$. The explicit scalar restrictions in (H0) include $m,n\ge1$ integral, $x\ge1$, $0<\epsilon\le1$, $b\ge1$, $a=xb$, $\log x\le x^\epsilon$, $m\le x^{1/2+\epsilon/2}$, $xm\le k$, $3\le k\le a$, $k\le x^{e_K}$, $0\le a_t\le2a$, $0\le L_a\le2x^\epsilon$, $b'\ge0$, $kb'\le a$, $0\le X''\le a$, $\lvert T_2\rvert\ge x^{-\epsilon}n$, and $\lvert T\rvert\ge x^{-\epsilon/8}n/2$. It also requires positive cell and lift weights and $r_{d,E}>0$, $1\le\lvert W_u\rvert\le2^{k-3}$ for each translate, and the normalizations $B_0=2nmbx^\epsilon$, $N_c=\lvert T_2\rvert kbx^{2\epsilon}/n^2$. The data must also obey the rounding, level-prime and tuple conditions for the constructed family, pairing bound (H1), level correction (H2), word height comparison (H3), level and count (H4), finite gain (H5), glued lattice slopes (H6), accumulated loss (H7), mean slope (H8), reference height (H9), projections (H10) and rank (H11). In (H12), the family must exist at every scale in $[Z,Z^{3/2}]$ for arbitrarily large $Z$, with uniform constants and with the analytic prime inputs. The scale threshold (III.348) is used before absorbing the leading $8$ by $x^{7\epsilon/8}$. Thus the displayed limiting value gives a lower bound for these four costs and a matching leading scale **when the conditional family is supplied**, rather than an independent proof of feasibility for the arithmetic data. [Rubinstein v2, §III.10 and §III.11, (III.358)–(III.360)](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf)

## 2. Height budget and strict-inequality test

For $A\in\mathbb Z\setminus\{0\}$ and $p^{e_p}\mid |A|$, distinct primes contribute
$$
\sum_{p\in P}e_p\log p\le\log|A|
$$
by the prime factorization or product divisibility. For a number field $K$, take an algebraic integer $A\ne0$ and sum over all embeddings into $\mathbb C$, counting both members of each complex conjugate pair. Then
$$
\sum_\sigma\log|\sigma(A)|=\log|N_{K/\mathbb Q}(A)|
=\sum_{\mathfrak p} v_{\mathfrak p}(A)\log N\mathfrak p.
$$
The finite valuations are normalized to give value $1$ on a local uniformizer. On a selected finite set the sum is bounded above by the archimedean sum because integrality gives nonnegative valuations at the other places. For a general $A\in K^\times$, keep the negative finite valuations as costs or clear a specified denominator and account for it on both sides. Multiplying by a rational integer $B$ adds $[K:\mathbb Q]\log|B|$ to the total height and the same total to the finite sum. Local divisibility must be proved for the same nonzero object and normalization as the upper bound. Determinants or exterior powers require their own rank certificate. In a chain, a lower bound $D_m\ge D_0+\sum_{r<m}d_r$ needs an actual local filtration statement: after subtracting denominators, the image of the previously certified valuation step must land in the deeper step for the same local lattice. A new divisibility assertion on an unnormalized stage can count a jet already used at an earlier stage. The nonzero certificate must apply to the final comparison object. The integer bound and its strict-inequality consequence are checked in Lean. [Lean development](../lean/RiemannResearch.lean)

## 3. Uniform Gaussian and derivative costs

Use $E_8=D_8\cup(D_8+(\tfrac12,\ldots,\tfrac12))$, with $D_8=\{a\in\mathbb Z^8:\sum a_i\in2\mathbb Z\}$. For $z=x+iy$ and $t>0$, complete the square:
$$
|\Theta_{E_8}(it,z)|\le e^{\pi\|y\|^2/t}
 \sum_{\lambda\in E_8} e^{-\pi t\|\lambda+y/t\|^2}.
$$
By Poisson summation the last sum is $t^{-4}\sum_{\mu\in E_8^*} e^{-\pi\|\mu\|^2/t}e^{2\pi i\langle\mu,y/t\rangle}$. Its Fourier coefficients are nonnegative, so its maximum is at the untranslated lattice. With $C_t=\Theta_{E_8}(it,0)$, self-duality gives $C_t=t^{-4}C_{1/t}$ and $C_t\le C_1\max(1,t^{-4})$. Monotone Gaussian summation justifies the bound for all $t$; on compact sets of $z$, the series and its derivatives converge normally.

For $n\ge1$, a nonzero real direction $v$ and a Cauchy circle of radius $R$, set $a=\pi\|v\|^2/t$, $R^2=n/(2a)$. Then
$$
|D_v^n\Theta(it,0)|\le C_t n!\left(\frac{2ae}{n}\right)^{n/2}
 \le K C_t \left(\frac{2\pi\|v\|^2}{t}\right)^{n/2}n^{1/4}\sqrt{n!}.
$$
The constant $K$ is absolute. This uses Stirling with a uniform remainder; $n=0$ uses $C_t$ directly and the positive-order derivatives vanish for $v=0$. The same norm bound holds for $\Theta(s+it,z)$ with real $s$. Extracting the $m$th Fourier coefficient and dividing by $(2\pi)^n$ gives a coefficient bound by the same right side times $e^{2\pi tm}(2\pi)^{-n}$. In the $t\le1$ regime the $t$-dependent factor is $t^{-4-n/2}e^{2\pi tm}$, minimized at $t=(4+n/2)/(2\pi m)$ when that value is at most $1$. A direct shell bound, valid for all $m\ge1$ and $n$, is
$$
|c_{n,v}(m)|\le240\zeta(3)m^3\,(2m)^{n/2}\|v\|^n.
$$
It follows from the shell cardinality $240\sigma_3(m)$ and Cauchy–Schwarz on each lattice pairing. For the first three even orders the $m$ exponent in this direct shell bound is sharp by the exact formulas below.

For several real directions write $Vw=\sum w_i v_i$ and $B=\|V^\top V\|_{\mathrm{op}}$. Restrict inactive coordinates to zero and use Cauchy's formula on the polydisc with $R_i^2=\alpha_i t/(2\pi B)$ for $\alpha_i>0$. If $B>0$ the resulting bound is
$$
C_t K^{d_+}\left(\frac{2\pi B}{t}\right)^{|\alpha|/2}
 \prod_{\alpha_i>0}\alpha_i^{1/4}\sqrt{\alpha_i!},
$$
where $d_+$ counts active directions. This retains the cost of correlated directions through $B$ and the number of directions through $d_+$.

With $t_r$, $B_r$, and derivative orders changing, a Cauchy bound for each evaluation alone gives no bound for a chain of lifts. If compatible input and output norms with stage operator bound $C_r'$ are separately proved, the log bound for a chain of $m$ maps is $\log\|f_0\|+\sum_{r<m}\log C_r'$, with $\log\|f_m\|$ interpreted only for a nonzero output. In any use of the derivative estimate the costs include $\log C_{t_r}$, $d_{+,r}\log K$, $(|\alpha_r|/2)\log(2\pi B_r/t_r)$, and the sum of the log factorial and quarter-log terms. Fixed-$t$ Gaussian control omits these varying costs if used as a stage estimate. In particular a scalar derivative on a fixed theta series is not a norm comparison between successive Hecke blocks. Poisson and Cauchy give analogous bounds for any full-rank lattice; self-duality supplies the explicit two-regime bound for $C_t$.

## 4. Exact weighted $E_8$ theta series

Let $q=e^{2\pi i\tau}$, write $D=q\,d/dq$, and use normalized Eisenstein series $E_2,E_4,E_6$ and discriminant $\Delta$. Pairing two lattice vectors is integral: write $d=2a+e\mathbf1$, $d'=2b+f\mathbf1$ in doubled coordinates, where $e,f\in\{0,1\}$ and both integer sums are even. Then $d\cdot d'=4a\cdot b+2f\sum a_i+2e\sum b_i+8ef$ is divisible by $4$. Hence each finite shell sum $c_{n,v}(m)$ is integral for $v\in E_8$. Odd moments vanish by $\lambda\mapsto-\lambda$; moments are invariant under the Weyl action on $v$ by reindexing shells. A finite shell is all that is used for integrality. A value of the analytic theta function, or the value of a derivative multiplied by a period, has no such consequence.

For a homogeneous polynomial of degree $2r$, decompose it into $\sum_{j=0}^r\|\lambda\|^{2(r-j)}H_{2j}(\lambda)$ with harmonic $H_{2j}$. Harmonic Poisson transformation gives the weighted theta of $H_{2j}$ weight $4+2j$ on $\mathrm{SL}_2(\mathbb Z)$, with zero constant term for $j>0$. This follows from the Gaussian Fourier transform multiplied by the factor $i^{-2j}t^{-2j}$ on a harmonic homogeneous polynomial, the $T$-invariance from evenness, and $E_8^*=E_8$. The cusp spaces of degrees $2,4,6$ vanish, so nonempty shells are spherical $7$-designs. For degrees $8,10,12$ the respective cusp spaces are $\mathbb C\Delta,0,\mathbb C E_4\Delta$. Each radial factor $2m$ on shell $m$ applies $2D$. The scalar radial coefficient follows from the spherical moment
$$
\operatorname{mean}_{S^7}\langle w,v\rangle^{2r}
=\frac{(2r-1)!!\,\|v\|^{2r}}{8\cdot10\cdots(8+2r-2)}.
$$
Consequently, for every direction $v$, through order 12 the quasimodular series is in the span of $D^rE_4,\ D^{r-4}\Delta,\ E_4\Delta$, including the second term only for $r\ge4$ and the third only for $r=6$; the cusp coefficients are fixed from the first one or two shell values. All entries below use a root $v=e_1-e_2$; Weyl symmetry gives the same values for every root.

| $n$ | $M_{n,v}$ | $c(1)$ | $c(2)$ | $c(3)$ | $c(4)$ |
|---:|---|---:|---:|---:|---:|
| 2 | $DE_4/2$ | 120 | 2160 | 10080 | 35040 |
| 4 | $3D^2E_4/5$ | 144 | 5184 | 36288 | 168192 |
| 6 | $D^3E_4$ | 240 | 17280 | 181440 | 1121280 |
| 8 | $2D^4E_4+144\Delta$ | 624 | 65664 | 1124928 | 8758272 |
| 10 | $9D^5E_4/2+1080D\Delta$ | 2160 | 259200 | 8164800 | 74373120 |
| 12 | $11D^6E_4+(71280D^2\Delta+2352E_4\Delta)/13$ | 8304 | 1033344 | 65717568 | 662756352 |

The table uses $\Theta_{E_8}(\tau,0)=E_4$, since the normalized weight-four modular form is unique. Its first shell has $112$ vectors with $|\langle\lambda,v\rangle|=1$, $2$ with absolute value $2$, and $126$ with zero pairing. For the higher shells, sum over integer $d$ with all coordinates of the same parity, $\sum d_i\equiv0\bmod4$, $\sum d_i^2=8m$; each contributes $((d_1-d_2)/2)^n$. The first two columns of shell values determine all cusp coefficients once the radial part is fixed. The last two independently check the identities. To express the table without $D$, repeatedly use $DE_2=(E_2^2-E_4)/12$, $DE_4=(E_2E_4-E_6)/3$, $DE_6=(E_2E_6-E_4^2)/2$, $D\Delta=E_2\Delta$. The fractions in the derivative basis coexist with integral Fourier coefficients. One can also see the cancellation at order twelve directly: $12D^2\Delta=(13E_2^2-E_4)\Delta$, hence $D^2\Delta\equiv E_4\Delta\bmod13$ coefficientwise. The fractional term in the last row equals $(5940E_2^2-276E_4)\Delta$. This removes the denominator exactly but gives no valuation growing with the shell index.

## 5. Growing valuations and quantitative obstructions

There are two independent ways to vary the integer here. They have different behavior.

- **Increase the shell at fixed order.** For $r=1,2,3$ and the root direction, $c_{2r,v}(m)=K_r m^r\sigma_3(m)$ with $K_1=120,K_2=144,K_3=240$. For $m=p^a$, $\sigma_3(p^a)\equiv1\bmod p$, and the exact gain is $v_p(K_r)+ra$. The remainder of the size is explicit:
  $$
  \log c_{2r,v}(p^a)-v_p(c_{2r,v}(p^a))\log p
  =3a\log p+O(1).
  $$
  Here the $O(1)$ is uniform in $p,a$ at each of the three fixed orders: $K_r/p^{v_p(K_r)}$ is between $1$ and $240$, and $\sigma_3(p^a)/p^{3a}$ is between $1$ and $8/7$. The known local share of the leading size is $r/(r+3)$. For distinct primes dividing a general $m$, $m^r$ contributes $r\log m$ in total and $\sigma_3(m)\ge m^3$ already costs at least $3\log m$. These gains come directly from the radial derivative and do not supply an excess under a zero hypothesis.
- **Increase the order at fixed shell.** On the first shell and even $n\ge4$, $c_{n,v}(1)=16(2^{n-3}+7)>0$. Hence $v_2=4$ for every such $n$, a sharp example against any general linear gain in $n$ at $p=2$. There is a different phenomenon at $p=3$: $2$ has order $2\cdot3^{j-1}\bmod3^j$. Indeed $2^2=1+3$, and binomial expansion increases $v_3\bigl((1+3)^{3^k}-1\bigr)$ from $k+1$ to $k+2$ each time. Thus $2^{n-3}\equiv-7\bmod3^j$ has solutions, with $n-3$ odd by reducing modulo $3$. One can choose an even $n_j\asymp3^j$ with exact valuation $j$ by adding multiples of $2\cdot3^{j-1}$ and avoiding the unique lifted residue modulo the next period. This produces logarithmic gain along that sequence against $\log c_{n_j,v}(1)=(n_j+1)\log2+O(1)$. Even orders $n\equiv0\bmod6$ already give $v_3=1$, by checking modulo $9$. Uniform growth in the order therefore fails even at this prime.

More generally $u^{n_1}\equiv u^{n_2}\bmod p^j$ for integer $u$ when $n_1,n_2\ge j$ and $n_1\equiv n_2\bmod\varphi(p^j)$, by separating units and nonunits. This transfers to shell sums as a **congruence between orders**. It gives divisibility only if a reference order vanishes modulo the same power. Weyl reindexing gives orbit relations, and every term paired with its opposite has even total at a positive even order on a positive shell. Any gain inferred just from the order of the fixed Weyl group is bounded independently of the growing parameters. Changing $v$ to $b v$ multiplies the moment by $b^n$ and charges its full cost on the Archimedean side.

The weight-12 cusp component illustrates a further restriction. The normalized eigenform $\Delta$ has
$$
\tau(p^a)=\tau(p)\tau(p^{a-1})-p^{11}\tau(p^{a-2})\quad(a\ge2).
$$
Whenever $\tau(p)$ is a $p$-adic unit, so is $\tau(p^a)$. In the eighth root moment, $c_{8,v}(11^a)\equiv144\tau(11)^a\bmod 11$ for $a\ge1$. The finite expansion $q\prod_{h\ge1}(1-q^h)^{24}\bmod q^{12}$ gives $\tau(11)=534612\equiv1\bmod11$. Thus every $c_{8,v}(11^a)$ is a unit at $11$. This rules out a uniform analogue of the low radial $p^{ra}$ gain for the eighth moment at its own shell prime. It leaves open congruences between a correlated array of distinct weighted moments or a more structured arithmetic lift. A zero coefficient has no usable height; the examples here explicitly use nonzero moments.

The even unimodular lattice provides level-one modularity and exceptionally many low weighted cusp coefficients that vanish. Those are real structural advantages over a general integral lattice. The basic Gaussian growth and lattice pairing integrality occur in lower dimensions too. The $m^r$ factors in low $E_8$ moments result from radial weighting, and the shell-prime unit example shows that cusp terms can obstruct that mechanism. No comparison of the available growing local gains yields an advantage over the Archimedean cost of the required nonzero object.

## 6. Mellin detector, improvement maps and the remaining task

For $\Re s>4$, normal convergence and termwise integration give
$$
\int_0^\infty(\Theta_{E_8}(it,0)-1)t^{s-1}\,dt
=240(2\pi)^{-s}\Gamma(s)\zeta(s)\zeta(s-3).
$$
The product follows by writing $\sigma_3(m)=\sum_{d\mid m}d^3$. Put $f(t)=\Theta_{E_8}(it,0)-1$. The completed left side extends as
$$
\int_1^\infty f(t)(t^{s-1}+t^{3-s})\,dt+\frac1{s-4}-\frac1s,
$$
by the inversion $t\mapsto1/t$ and decay at infinity. This representation is symmetric in $s,4-s$. On $0<\Re s<1$, $\zeta(s-3)$ is nonzero by the functional equation and the location of the trivial zeros, and $\Gamma(s)$ is regular and nonzero. Thus the completed theta detector has exactly the zeros of $\zeta$, with multiplicities, in that strip. The explicit identity transports the zeros to the theta side. It supplies no positivity or lower bound for this complex Mellin integral throughout the strip. A radial derivative shifts its Euler factors to $\zeta(s-r)\zeta(s-r-3)$ before applying the Mellin Gamma factor; the weighted cusp contributions have their own $L$-functions. No nonzero comparison of such a combination with the desired reciprocal or signed zero signal follows from the identities above.

Write $\theta_*=\sup\{\Re\rho:\zeta(\rho)=0,\ 0<\Re\rho<1\}$ for the zeta zero supremum. Liu's v2 shows that a **proved family continuation estimate** can be reapplied with a stronger input. Its input is the larger supremum for the Hecke family, since a bound just for $\theta_*$ would not control the other rows. In his restricted framework, with $\kappa=2\sigma-1$, the length parameter $\delta$ is the smaller root below. The one-step bound, written as a function of the input zero cutoff $\sigma$, is
$$
(216\kappa-18)\delta^2-(468\kappa-57)\delta+150\kappa-20=0,\qquad
F(\sigma)=\frac{18\delta+7}{18\delta+9}.
$$
At the limiting fixed point the relevant root of $1188\delta^3-2160\delta^2+171\delta+190=0$ lies in $(0.38858,0.38859)$ and gives $F(\sigma)=\sigma\approx0.8749570194201$. Here the smaller root is in $(19/50,39/100)$ on the stated exponent range $13/18\le\kappa\le1$. The feedback proof starts at $\kappa_0=3/4$ and stays above its fixed point. It gives the first-step cutoff $0.874957069799\ldots$ and an additional decrease of about $5.04\times10^{-8}$ to the limit. The optimization is subject to the reflection and moment bounds of v2. Via the Chebyshev exponent comparison, the external $7/8$ bound implies $g\le3/4$, and Liu's limiting cutoff gives $g\le0.7499140388402\ldots$ at the stated external verification scope. These are analytic consequences of the external cutoffs, independent of the $E_8$ calculations. The fixed point is a restriction of that parameter method. The limit argument keeps the family bound at every finite step and passes the real inequalities to the limit, which needs no uniformity of analytic constants across the steps. No universal barrier to other detectors follows. A uniform inequality $F(\theta)\le\frac12+r(\theta-\frac12)$ for $0\le r<1$ on every successive admissible bound would force $\theta_*\le1/2$ by induction and a geometric limit. Lean checks this conditional step. The $E_8$ Gaussian estimates and shell valuations provide no such $F$. Repeating an operation on a theta function and repeating a theorem improving a uniform bound on zeros require different inputs. [Liu v2, main theorems and feedback optimization](https://arxiv.org/html/2610.12234v2)

## 7. Round 61 verdict

| Question | Finding |
|---|---|
| Where did the existing saving come from? | The OpenAI and Liu proofs compare two uniformly bounded expressions that isolate a reciprocal $L$-function. The Alpöge–Claude proof uses local multiplicity, normalized arithmetic lattice comparisons, and a signed archimedean/finite-place height estimate. The guide reconstructs the conditional quantitative assembly. |
| Which condition controls the iterated lift? | A positive Hecke block with a quantified eigenvalue, quotient and projection compatibility, matched periods, denominator control, and a rank comparison in the glued lattice. $E_8$ alone supplies Gaussian evaluation control and low-shell design identities. |
| Does $E_8$ yield growing local divisibility? | Yes, in explicit restricted families: $ra+v_p(K_r)$ for the low root moments at $p^a$, and $j$ at $3$ along orders of size $3^j$ on shell one. The eighth root moment at $11^a$ is a unit throughout. |
| Does the gain pay the size cost? | In the low shell-prime family the positive remaining cost is $3a\log p+O(1)$. The first-shell order family has linear size cost with logarithmic gain. No proof constructs a nonzero comparison object with negative remaining cost from a right-hand zero. |
| What connects to zeros? | A completed Mellin detector preserves zeros in the critical strip. The missing step is a uniform nonvanishing estimate for that detector or a norm and divisibility comparison coupled to a signed or reciprocal analytic input. |
| Is there a new iterable improvement or new exponent? | No. The gain in the proved zero cutoff from the $E_8$ construction is zero. The minimax value $1/2$ belongs to the guide's conditional height-error budget and is not a new zero cutoff. |

The next missing theorem in a height route would need to construct, from the same input detecting a putative zero, a nonzero normalized minor or other arithmetic object with local vanishing of increasing order and a strict total height surplus **after** common denominators, all embeddings, and rank loss. The explicit root moments show why integrality, Gaussian growth, and ordinary Hecke recursion do not provide this theorem on their own.

Lean verifies the integer height inequality and strict-inequality test, doubled-coordinate pairing and shell integrality, the limiting four-cost optimization, conditional contraction, and the forward transfer from a weighted square to a right-hand zero-free region. The modular-moment identities, the analytic $E_8$ estimates and the external theta-chain inputs are accounted for in the written assessment. [Lean source](../lean/RiemannResearch.lean) · [Chebyshev route closeout](v22-chebyshev-energy-obstructions.md)
