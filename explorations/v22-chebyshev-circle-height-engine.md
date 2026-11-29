# Round 65 — From Chebyshev to the Zero Circle: Arithmetic Multiplicity without Proportional Height Growth

**Outcome C, with explicit height obstructions for the tested positive Laurent products and shifted Hankel family.** The Chebyshev auxiliary integer is exactly a Haar constant term. Frobenius gives an all-level congruence for those constant terms. An unshifted Hankel determinant genuinely compresses the height, while its prime-bearing shifted analogue retains the leading Chebyshev height at the relevant multiplicity. The report reconstructs Rubinstein v2's all-degree height-two inverse-logarithm integrality proposition and distinguishes it from B4 for an actual theta kernel. It also gives the conditional dyadic-to-zero-circle transfer, with the sign and window qualifications separate. No new independent zero cutoff was obtained. [v22 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 60 signed arithmetic absorption](v22-arithmetic-energy-absorption.md) · [Proof dependencies](v22-proof-audit.md)

## 1. The same integer on the prime interval and on the circle

Set $A_n=\binom{2n}{n}$. For $n<p\le2n$, the factorial $(2n)!$ contains exactly one $p$ and $n!$ contains none, including all higher powers since $p^2>2n$. Hence
$$
\prod_{n<p\le2n}p\mid A_n,\qquad
\prod_{n<p\le2n}p\le A_n\le4^n.
$$
The strict endpoint matters: $3\nmid\binom63$. The upper bound is the sum of all binomial coefficients. Subtracting the two factorial valuations in Legendre's formula gives
$$
v_p(A_n)=\sum_{j\ge1}\left(\left\lfloor\frac{2n}{p^j}\right\rfloor-2\left\lfloor\frac n{p^j}\right\rfloor\right).
$$
Each summand is either zero or one, and is one precisely when $2(n\bmod p^j)\ge p^j$, the carry across the $j$th base-$p$ digit. This is the central-binomial instance of Kummer's theorem. Stirling gives
$$
A_n=\frac{4^n}{\sqrt{\pi n}}(1+O(n^{-1})),\qquad
\log A_n=n\log4-\tfrac12\log(\pi n)+O(n^{-1}).
$$
Thus even an exact leading height for this integer leaves $\log4$ in place of the prime-interval main coefficient $1$. These are classical Chebyshev bounds. In Lean the local divisibility and exact exponent reuse Mathlib's prime binomial lemmas and the existing Chebyshev primorial infrastructure, which also proves `primorial_le_4_pow`. Kummer and Legendre already occur in the pinned library. [Lean source](../lean/RiemannResearch.lean)

The central coefficient of $(1+z)^{2n}$ is the constant coefficient of $P(z)^n$ for $P(z)=z^{-1}(1+z)^2=2+z+z^{-1}$. Orthogonality over Haar measure gives exactly
$$
A_n=\operatorname{CT}P^n=\frac1{2\pi}\int_0^{2\pi}(2+2\cos\phi)^n\,d\phi .
$$
This is the **same** integer with the **same** prime valuations. The integral improves the crude maximum $4^n$ by a polynomial factor: near the peak $\log((2+2\cos\phi)/4)=-\phi^2/4+O(\phi^4)$, yielding the Gaussian factor already seen in Stirling. It does not lower the leading exponential rate. For a multivariate integer Laurent polynomial the torus integral equals its integral constant term by independent Fourier orthogonality. On the prime torus this uses finitely many coordinates, not a map from the integral to the zero divisor. If a Laurent polynomial has scalar exponents with absolute value at most $D$, averaging over all $M$th roots of unity recovers the constant term for $M>D$. Otherwise it selects all exponents congruent to zero modulo $M$ and can have alias contributions. The same filter works coordinatewise for a multivariate support. Integrality comes from the exact coefficient selection and does not license dividing by an arbitrary order in an unrelated number field.

## 2. Turning the circle and height limits of positive constructions

For $r\ge1$, the map $z\mapsto z^r$ preserves normalized Haar measure (split the integral into $r$ intervals and change variables). In Laurent coefficients its only effect is relabeling $j$ as $rj$, so $\operatorname{CT}P(z^r)=\operatorname{CT}P(z)$, and the Haar $L^q$ norms of the symbol are unchanged. This reindexing preserves the arithmetic object and supplies no new valuation. Taking a power of its **value** instead gives $v_p(A_n^m)=m v_p(A_n)$ and $\log A_n^m=m\log A_n$ exactly. The same accounting applies to products of binomial coefficients and common Vandermonde scalings. [Round 62 determinant height](v22-e8-arithmetic-multiplicity.md)

A mixed-scale product of positive Chebyshev kernels satisfies the following obstruction:
$$
\operatorname{CT}\prod_{j=1}^m P(z^{r_j})^n\ \ge\ A_n^m\ >0,\qquad
\operatorname{CT}\prod_{j=1}^m P(z^{r_j})^n\le4^{mn}.
$$
The lower bound is the contribution where every factor supplies its own constant coefficient. All other resonant terms are nonnegative. The upper bound uses the sum of all coefficients. It holds also for monomial directions in a higher-dimensional torus. If the scale of each successive factor exceeds $n$ times the sum of the preceding scales, only the all-zero term contributes: the largest nonzero exponent cannot be canceled by the lower ones. Resonant mixing can add terms but cannot reduce this height. For $m\asymp\sqrt n$, the lower bound is $mn\log4-O(m\log n)$ and contradicts the proposed budget $mn+C(n+m^2)$ for this family with any fixed $C$, regardless of whether the desired divisibility holds. For complete resonance $r_j=1$ the output is $A_{mn}$; even the desired $p^m$ factors usually disappear. In the regime $m\asymp\sqrt n$, $2mn<p^2$ for all $p>n$ at large $n$, so the valuation of $A_{mn}$ is at most one. This obstruction leaves signed kernels open. Their cancellation must be paired with a separate proof of nonzero constant term and simultaneous divisibility.

The multinomial $(Mn)!/(n!)^M$ is integral by counting ordered groups of size $n$, equivalently by multiplying successive binomial coefficients. For $n<p\le2n$ and $Mn<p^2$ it has valuation $\lfloor Mn/p\rfloor$, across the interval between $\lfloor M/2\rfloor$ and $M-1$. Choosing $M=2m$ suffices for the multiplicity $m$ in the tested range $m\asymp\sqrt n$, but Stirling gives
$$
\log\frac{(Mn)!}{(n!)^M}
=Mn\log M-\frac M2\log(2\pi n)+\frac12\log(2\pi Mn)+O(M/n).
$$
The cost per requested multiplicity is of order $n\log m$. For other factorial ratios one needs the nonnegative Legendre sum at **every** prime before treating the ratio as an integer, and any passage to rational auxiliary objects must charge the denominators.

### A determinant with genuine height compression and the effect of shifting it

There is an exact non-proportional cost example. Put $H_h=(A_{i+j})_{0\le i,j<h}$, the moment Gram matrix of the pushforward of Haar by $x=2+2\cos\phi$. In the monic integral basis $q_0=1$, $q_j=2T_j((x-2)/2)$ for $j\ge1$, the Gram matrix is $\operatorname{diag}(1,2,\ldots,2)$. This follows from cosine orthogonality and the integer recurrence $q_{j+1}=(x-2)q_j-q_{j-1}$ for $j\ge2$, with $q_1=x-2$ and $q_2=(x-2)^2-2$. The change of basis is integral triangular with diagonal one. Thus
$$
\det H_h=2^{h-1},\qquad \operatorname{Smith}(H_h)=(1,2,\ldots,2).
$$
This really compresses an $O(h^2)$ entrywise log-height to $O(h)$, with full rank and no denominator. It also leaves exactly the prime $2$ as a contributor, and supplies no growing interval of primes.

One can restore interval divisibility by taking the shifted Gram $H_{n,h}=(A_{n+i+j})_{0\le i,j<h}$. Every entry is divisible by each $p$ with $n+2h-2<p\le2n$, so each such $p^h$ divides its determinant. The determinant is nonzero because its measure $x^n\,d\mu(x)$, where $\mu$ is the above Haar pushforward, is positive on an interval. The Gram integral identity, obtained by expanding determinants and integrating each variable, gives
$$
\det H_{n,h}=\frac1{h!}\int_{[0,4]^h}\prod_i x_i^n
                      \prod_{i<j}(x_i-x_j)^2\,d\mu^{\otimes h}.
$$
It gives the upper bound $4^{nh+h(h-1)}$. For the lower bound put $\epsilon=n^{-1/2}$ and restrict the variables to $h$ successively disjoint intervals in $[4-\epsilon,4]$ of width $\epsilon/(4h)$ separated by at least $\epsilon/(2h)$. The density $1/(\pi\sqrt{x(4-x)})$ is bounded below by $1/(2\pi)$. Taking logarithms gives $nh\log(4-\epsilon)-O(h^2\log n+h\log h)$ when $h\log n=o(n)$. In particular
$$
\log\det H_{n,h}=(\log4+o(1))nh\qquad(h\asymp\sqrt n).
$$
The restored prime factors coexist with full rank, but the leading Chebyshev height returns and exceeds the proposed budget at multiplicity $h$. This result concerns a specified full-rank family, not all Hankel or signed constant-term constructions.

## 3. All-level Frobenius congruence and its measured cost

Let $P$ be any integer Laurent polynomial in finitely many variables, and put $b_N=\operatorname{CT}P^N$. In characteristic $p$, Frobenius sends $P(z)^p$ to $P(z^p)$ because the coefficients reduce to $\mathbb F_p$. In a commutative ring, if $X-Y\in p^j R$ with $j\ge1$, the binomial expansion gives $X^p-Y^p\in p^{j+1}R$: the middle coefficients are multiples of $p$ and the final term has depth at least $jp\ge j+1$. Iterating from $P^p-P(z^p)\in pR$ gives
$$
P(z)^{p^k}\equiv P(z^p)^{p^{k-1}}\pmod{p^k},\qquad
b_{Np^k}\equiv b_{Np^{k-1}}\pmod{p^k}\quad(k\ge1).
$$
One can first replace $P$ by $P^N$ and then use constant-term invariance. This is a genuine high-order divisibility of a difference when it is nonzero. It applies to one prime's own scale sequence. It does not by itself put a whole dyadic interval of primes into one nonzero object. Lean checks the Laurent exponent map, constant-term invariance, its characteristic-$p$ Frobenius identity and the general prime-power lift.

The universal exponent is sharp. For an odd $p$, take $P(z)=c+z$ with $c=1+p$. The nonzero difference is $c^{p^k}-c^{p^{k-1}}>0$, has $v_p=k$ by the binomial lifting identity for units (the initial $c^{p-1}-1$ has valuation one), and has log-height $p^k\log c+O(1)$. For the central-binomial $P$ the differences are strictly positive and have log-height $p^k\log4+O(k\log p)$ at fixed $p$, by Stirling. This calculation gives the size associated to the guaranteed congruence; it does not assume that $k$ is the exact valuation in the binomial example. A constant sequence shows why a congruence alone never proves nonzero difference.

In the one-variable Chebyshev case a Lucas congruence follows by writing $N=\sum d_jp^j$ and expanding $P^N\equiv\prod_jP(z^{p^j})^{d_j}$. Since each lower digit contributes absolute exponent at most $p^j-1$, a highest nonzero exponent cannot cancel: the constant coefficient is the product of the individual digit constants modulo $p$. More generally the unique-interior-lattice-point hypothesis in the Dwork constant-term results controls allowable Cartier return terms. Those are stronger relations among coefficients across runs of digits; they do not assert an all-prime height budget. Formal groups of toric periods require additional geometric hypotheses and are not supplied just by an integer Laurent polynomial or Haar invariance. [Mellit–Vlasenko, Dwork congruences for Laurent constant terms](https://arxiv.org/abs/1306.5811)

## 4. What the lemniscate supplies, and an all-degree local proof

The source comparison concerns Rubinstein's v2 mathematical guide, not a replacement for the Alpöge–Claude formal archive. The guide's §III.5 treats the local jet estimate with input (B), and §III.12 proves an all-degree instance for its own lemniscate example. That example is Proposition Le22, over the unramified quadratic field $\mathbb Q_\ell(i)$ at $\ell\equiv3\bmod4$, with the twist parameter $c\in\mathbb Z[i]$ satisfying $c^{(\ell^2-1)/4}\equiv-1\bmod\ell$. In particular it is not a theorem about every CM curve, about every inert prime of a general CM field, or about the actual kernels of all stages of the external proof. The published verification of ordinary RH in that archive does not establish an identification of these toy kernels with our circle constant terms. [Alpöge's note](https://alpo.ge/remark.pdf) · [Rubinstein v2, §§III.5 and III.12](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf) · [Lean FRO and Mathlib verification](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/)

A geometric baseline illustrates the height-two distinction. For $Y^2=X^3-X$ and an odd $p\equiv3\bmod4$, the two terms $\chi(x^3-x)$ and $\chi((-x)^3+x)$ cancel in the point count, since $\chi(-1)=-1$. The Frobenius trace is zero. The elliptic Frobenius relation then gives $\mathrm{Fr}_p^2=[-p]$ over the residue field, so the odd formal parameter $T=-X/Y$ has $[p](T)\equiv -T^{p^2}\bmod p$. Here $\mathrm{Fr}_p$ acts by raising both coordinates to $p$; negation sends $T$ to $-T$. The first nonzero reduction has degree $p^2$, rather than the degree $p$ of $[p](T)=(1+T)^p-1$ for the ordinary multiplicative group. The formal logarithm of the lemniscatic parameter associated to $\operatorname{sl}$ satisfies
$$
\operatorname{arcsl}(T)=\int_0^T(1-u^4)^{-1/2}\,du
=\sum_{n\ge0}\frac{\binom{2n}{n}}{4^n(4n+1)}T^{4n+1}.
$$
This is a precise meeting of the Chebyshev coefficients with a CM local model. It uses the elliptic differential and division by the integration degree; it is not a consequence of Haar invariance. For $p=4m+3$, the degree-$p$ coefficient is absent, whereas at degree $p^2$ the index is $n=(p^2-1)/4=mp+3m+2$. Doubling this index causes exactly one carry, so the coefficient there has valuation $1-2=-1$ and is nonzero. Its real size is $\asymp p^{-3}$ by Stirling. This is a local **denominator** before normalizing and composing jets, not a global gain. The example with trace zero does not imply the twisted B4 statement.

### Reconstruction of Proposition Le15

For any prime $p$ put $q=p^2$, choose $\varepsilon\in\{1,-1\}$ and set
$$
L_\varepsilon(T)=\sum_{e\ge0}\varepsilon^e T^{q^e}/p^e,\qquad
g(X)=L_\varepsilon^{-1}(X)=\sum_{n\ge1}g_n X^n .
$$
The inverse exists formally over $\mathbb Q$ because the linear term is one. From $g=X-\sum_{e\ge1}\varepsilon^e g^{q^e}/p^e$, coefficient induction shows that its support is $n\equiv1\bmod(q-1)$. Indeed when all previously available degrees are $1$ modulo $q-1$, every contribution from $g^{q^e}$ has the same property. For such $n=1+j(q-1)$, the proposition states
$$
p^{-pj} n!g_n\in\mathbb Z.
$$
Use the real scaling $r=p^{p/(q-1)}$ and form $H(X)=r\,g(X/r)$; by support its coefficients are rational. The inverse equation becomes
$$
H=X-\sum_{e\ge1}\varepsilon^e w_e\frac{H^{q^e}}{(q^e)!},
\quad j_e=\frac{q^e-1}{q-1},\quad
w_e=\frac{(q^e)!}{p^{e+pj_e}}.
$$
Now Legendre gives $v_p((q^e)!)=(p+1)j_e$ and $j_e\ge e$, so $w_e$ is an ordinary integer. If $H_0=\sum_i a_i X^i/i!$ is zero at the origin with all $a_i$ integral, the coefficient of $X^n/n!$ in $H_0^d/d!$ is an integer. To see the denominator cancellation explicitly, each choice of multiplicities $e_i$ of blocks of size $i$ contributes $\big(n!/\prod_i(i!)^{e_i}e_i!\big)\prod_i a_i^{e_i}$ with $\sum e_i=d$ and $\sum i e_i=n$. The fraction counts partitions of $n$ labelled elements into these unordered blocks. The degree-$n$ terms on the right of the inverse equation involve only lower degrees of $H$, since $q^e\ge2$. Induction therefore puts $H$ in the integral divided-power series. Undoing the scale at degree $n$ gives exactly $p^{-pj}n!g_n\in\mathbb Z$, for each sign and all degrees. In particular $v_p(n!g_n)\ge pj$ when the coefficient is nonzero; also $v_p(g_n)\ge-j$ by $v_p(n!)\le(n-1)/(p-1)$.

The first nonlinear coefficient is $g_q=-\varepsilon/p\ne0$, with $v_p(q!g_q)=p$. The normalized integer at that degree has absolute size $q!/p^{p+1}$ and is a $p$-unit. For a uniform analytic upper bound on general nonzero coefficients, on $|T|=1/2$ the tail of $L_\varepsilon$ is at most $\sum_{e\ge1}2^{-q^e}/p^e\le1/16$. For $|X|<3/8$, Rouché gives a unique simple root $|T|<1/2$ of $L_\varepsilon(T)-X$, hence an analytic inverse there; Cauchy gives $|g_n|\le\tfrac12(8/3)^n$. Thus the normalized integer has size at most $\tfrac12 n!(8/3)^n p^{-pj}$. Nothing in the local estimate controls all other primes or subtracts the full factorial height globally. The normalization does not assert nonzero coefficients beyond the ones explicitly identified. This reconstructs a genuine denominator cancellation used in the guide's local jet estimates, with the factorial lifting mechanism spelled out. It does not assert B4 for a new kernel. [Rubinstein v2, Proposition Le15, (III.413)–(III.416)](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=239)

### The exact B4 premise and why it improves the jet weight

In the even orbit of length $d$ in §III.5, write the variables in even and odd groups $x_e,x_o$. The differences of the kernel exponent are
$$
\Delta_1\beta=\beta(x_e+y_e,x_o)-\beta(x_e,x_o)-\beta(y_e,x_o),\qquad
\Delta_2\beta=\beta(x_e,x_o+y_o)-\beta(x_e,x_o)-\beta(x_e,y_o).
$$
The premise (B4) is coefficientwise integrality of $\exp(\Delta_i\beta)\circ L$ for **both** differences, with $L_s(T)=\sum_{e\ge0}\ell^{-e}T_{\pi^e(s)}^{\ell^{2e}}$ and $\pi$ shifting the site by $-2$ on the doubled variable set. The other parts of (B) include an integer value group for the coefficient field, the specified torus action with weights $(-1)^s\ell^s$, and the two-sided minimum degrees. Le22 uses the lemniscatic addition kernel, integral formal coordinate changes, and the stated twist congruence to verify (B) for its example. A Laurent exponent substitution alone supplies none of these kernel identities.

One can also reconstruct the weight improvement of §III.5, Lemma 3, **under** (B). Put $\varpi_0=1/(\ell^2-1)$ and use the coordinate inverse $g=L^{-1}$. The inverse recurrence gives valuation at least $-(D-1)\varpi_0$ for each coefficient of degree $D$: for a term $\ell^{-e}g_{\pi^e(s)}^{\ell^{2e}}$ the coefficient has bound $-e-(D-\ell^{2e})\varpi_0$, which is at least $-(D-1)\varpi_0$ since $(\ell^{2e}-1)\varpi_0\ge e$. By B4, composing the integral positive-degree part of $\exp(\Delta_i\beta)\circ L$ with $g$ gives coefficient valuations at least $\varpi_0-D\varpi_0$ for $\exp(\Delta_i\beta)-1$. The torus symmetry survives splitting the variables, and all the site weights are $1$ modulo $\ell+1$; moreover $\ell+1\mid\ell^d-1$. Thus nonzero coefficients have $D=(\ell+1)j$. If $k$ is their integer valuation, $(\ell-1)k+j\ge1/(\ell+1)>0$, hence $(\ell-1)k+j\ge1$. This sharpens the coefficient bound to $1/(\ell-1)-D\varpi_0$. Taking the logarithm preserves it: in degree-$r$ powers of the positive-degree part the weight adds $r/(\ell-1)$, while division by $r$ loses at most $(r-1)/(\ell-1)$. This gives the claimed weight for $\Delta_i\beta$ and the corresponding Gauss size bound on the formal polydisc. The proof is conditional on the nontrivial integral-kernel premise and integer valuation group; it cannot be applied to our Chebyshev symbol merely because its constant term is integral. [Rubinstein v2, (III.85)–(III.88) and Lemmas 1–3](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=89)

### Comparison of the three tested mechanisms

| Route | Measured local gain and archimedean cost | Denominator or rank accounting |
|---|---|---|
| Chebyshev and ordinary Vandermonde | Chebyshev gives one per strict dyadic prime at cost $n\log4+O(\log n)$. A common Vandermonde scaling adds the same valuation and log-height. | Integer auxiliaries. A genuinely nonzero Vandermonde needs distinct nodes, and its rank prevents interpreting zero determinants as gains. |
| Laurent constant term and Frobenius | Each prime's own power ladder gives depth $k$, with an example of exact depth $k$ and size exponential in $p^k$. The Hankel example compresses global height while losing all odd primes; shifting restores interval valuations and the leading Chebyshev cost. | No denominators in these examples. The Gram ranks and the unipotent change are computed on the same determinants. Haar orthogonality alone is a coefficient identity. |
| Height-two CM and inverse log | At degree $1+j(p^2-1)$ the factorial-normalized inverse log pays the entire explicit $p^{pj}$ and remains integral. The factorial and analytic upper cost are retained above. | The normalization is meaningful because of the height-two degrees and the divided-power coefficient structure. A theta application additionally needs B4, the correct local place models, denominator accounting and rank on a common global lattice. |

Local congruences of torus periods can be an entry point to a geometric formal logarithm. The calculation here singles out what would have to be added: a height-two integral formal coordinate and a compatible lift of a particular **nonzero** arithmetic object at many primes, rather than an isolated Frobenius congruence in the group ring.

## 5. Source audit of the four costs and simultaneous feasibility

Write the scale variables of Rubinstein v2 as $a=xb$, $B=|T|mb\delta/2$, $\delta=|T_2|/n$. In (III.357)–(III.359) the controlling quantities before division by $B$ are $|T|a(1+m^2/k)$, $mB_0$ with $B_0=2nmbx^\epsilon$, and $mN_c$ with $N_c=\delta kb x^{2\epsilon}/n$. Direct division yields
$$
\frac{2}{\delta}\left(\frac{x}{m}+\frac{xm}{k}\right)
 +\frac{4n}{|T|\delta}m x^\epsilon
 +\frac{2n}{|T|}x^{2\epsilon}\frac{k}{n^2}.
$$
Hypothesis (H0)(h) supplies $\delta^{-1}\le x^\epsilon$ and $n/|T|\le2x^{\epsilon/8}$. The aggregate factor in Corollary M9 is $8x^{(C_{\rm abs}+e_L+3+17/8)\epsilon}$ times the four unweighted terms. The terms have different origins. The $x/m$ contribution includes chain-wide pairing size and first-lattice, count and spread costs. It is divided by $m$ because the leading local contribution to $B$ grows with the chain length. The $xm/k$ term comes from the $m^2/k$ counting defect and the corresponding glued-lattice width loss, under (H4) and (H6). The guide's final assembly does not rederive that defect from the original operators. The $m$ term includes $mB_0$ and thus grows with the number of iterations after normalization. The $k/n^2$ term is the $mN_c$ analytic size correction. Rank and projections enter the slope comparison and the ability to choose words; there is no separate independently usable rank gain equal to one of the four terms.

The word-count threshold after Corollary T2 is $k\ge8C_Gm^5 f x^\epsilon$ with $f=2n$, stronger than just a comparison with $m^5n$. The size bound on the fourth term imposes $k\le n^2 x^{1/2-\epsilon}$ in the final parameter check. At leading exponents, $m=x^\alpha$, $k=x^\beta$, $n=x^\gamma$ require $\beta\ge5\alpha+\gamma$; for cost exponent $1/2$ they also require $\alpha=1/2$ and $\beta\le2\gamma+1/2$, so $\gamma\ge2$. The guide uses the slightly slack family $m\asymp x^{1/2-\epsilon/16}$, $k\asymp x^{9/2+10\epsilon}$ and $n\asymp x^{2+8\epsilon}$, plus integer rounding, level choices and all (H0)–(H11) assumptions. The raw exponents are $1/2+\epsilon/16,-3-161\epsilon/16,1/2-\epsilon/16,1/2-6\epsilon$. No constant-term model here supplies a counterpart of the normalized arithmetic lattice comparison. [Rubinstein v2, Corollary T2, (III.357)–(III.361) and (H12)](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=211) · [Round 61 parameter comparison](v22-e8-arithmetic-height-engine.md#four-cost-optimization-and-its-limits)

The guide's dependency is local input (B) and jet estimate, then place-by-place inclusion and measured loss, then the glued lattice and word-wise height/rank estimate, then the mean-slope assembly at one $x$. More precisely (H1) is pairing size, (H2) local level correction, (H3) word comparison, (H4) counts, (H5) initial lattice, (H6) gluing, (H7) accumulated losses, (H8) mean slope, (H9) reference height, (H10) projection and (H11) rank. The guide derives some from named statements and quotes or assumes others. (H12) is the separate supply of those data at every scale in the selected late windows. The reconstruction of Le15 does not remove any of those source dependencies.

## 6. The proposed dyadic height certificate and the actual zero test

Assume a nonzero integer $A_{n,m}$ divisible by $\prod_{n<p\le2n}p^m$ and with log-height at most $mn+C(n+m^2)$, for all sufficiently large $n$ and an admissible $m\asymp\sqrt n$. Finite-prime height comparison gives
$$
\vartheta(2n)-\vartheta(n)\le n+C(n/m+m)\le n+O(\sqrt n),
\qquad \vartheta(x)=\sum_{p\le x}\log p.
$$
That numerical consequence is checked in Lean. It is still conditional on the existence of the objects. Indeed choosing the prime product itself to the power $m$ would merely encode the desired inequality. A proposed general cost $n^a m^b+n^c m^d$ gives, at $m\asymp n^\lambda$, error exponent $\max\{a+(b-1)\lambda,c+(d-1)\lambda\}$ after division by $m$. If the first line decreases and the second increases, they balance at $(a-c)/(d-b)$ only when it belongs to the proven admissible scale range. A scale inequality that lacks an admissible arithmetic family is only a design target.

For the actual prime function the dyadic implication requires two more steps. For odd integers $x$ use $n=\lfloor x/2\rfloor$ and charge at most $\log x$ for the last integer. Iterate $\vartheta(x)\le \vartheta(\lfloor x/2\rfloor)+\lfloor x/2\rfloor+O(\sqrt x+\log x)$. The main contributions sum to at most $x$ and the errors are $O(\sqrt x)$ by geometric summation. For real $x$ use its integer part. The additional prime powers satisfy
$$
\psi(x)-\vartheta(x)=\sum_{j\ge2}\vartheta(x^{1/j})=O(\sqrt x)
$$
from the elementary primorial bound, since the terms with $j\ge3$ are $O(x^{1/3}\log x)$. Thus the **uniform** ideal bound would give $\psi(x)-x\le O(\sqrt x)$, with an upper sign. The same argument for a uniform error $O_\epsilon(n^{\theta+\epsilon})$, $1/2\le\theta<1$, gives the corresponding one-sided $\psi$ exponent. This is not the old one-sided lower prime-error bound with reversed sign; the appropriate Landau test is described below. It is crucial that the dyadic hypothesis covers every sufficiently large integer, not just a selected scale.

### The smoothed function and its global sign test

For
$$
G(x)=\sum_{n\le x}\Lambda(n)(x/n-1)-x\log x+(1+\gamma_E)x
$$
the Mellin transform over $x\ge1$ on $\Re s>1$ is
$$
\int_1^\infty G(x)x^{-s-1}\,dx
=\frac{-\zeta'(s)/\zeta(s)}{s(s-1)}
-\frac1{(s-1)^2}+\frac{1+\gamma_E}{s-1}.
$$
The atom at $n$ gives $n^{-s}/(s(s-1))$ by integration over $x\ge n$, and absolute convergence permits the interchange. At $s=1$, $-\zeta'/\zeta(s)=1/(s-1)-\gamma_E+O(s-1)$; the displayed corrections cancel both pole terms. A nontrivial zero $\rho$ of order $r$ has a simple pole of residue $-r/(\rho(\rho-1))\ne0$, including higher zero orders. On the real interval $0<s<1$ there is no zeta zero: the convergent alternating eta series is positive, while its factor $1-2^{1-s}$ is nonzero. On the rest of the positive real axis the Euler product and the cancellation at $1$ establish regularity of the smoothed transform. A real zero of a different $L$-function could invalidate this real-axis step.

Suppose $G(x)\le C_\epsilon x^{\theta+\epsilon}$ eventually and uniformly in $x$, for every sufficiently small $\epsilon>0$. If there were a zero with $\Re\rho>\theta$, choose $\sigma_0=\theta+\epsilon<\Re\rho$ and subtract $G$ from $C' x^{\sigma_0}$, choosing $C'$ large enough to make the difference nonnegative on all $[1,\infty)$. Its Mellin transform is meromorphic with the same nonzero zero-poles to the right of $\sigma_0$ and is regular at every real point there. The convergence abscissa is finite by the elementary polynomial bound and at least $\Re\rho$. Landau's elementary argument is that a nonnegative Mellin integrand must have a singularity at a finite real abscissa: expand about a nearby real $s_0$ from the right. The signed derivatives $(-1)^k$ are nonnegative logarithmic moments. A Taylor disk crossing the abscissa gives a convergent sum of nonnegative terms at some real point to the left, which by Tonelli is the Mellin integral there, impossible. This excludes the putative zero. The same proof works for an eventual lower bound $G(x)\ge-C_\epsilon x^{\theta+\epsilon}$ by reversing the sign of $G$ in the auxiliary integrand. The analogous unsmoothed transform for $R(x)=\psi(x)-x$ is $-\zeta'/\zeta(s)/s-1/(s-1)$, whose residue is $-r/\rho$ and which is likewise regular on the real axis to the right of $0$. This proves directly that the uniform dyadic certificate, with its upper sign, would imply RH.

The sign comparison with the **smoothed** upper target is important. Partial summation gives $G(x)=x\int_1^x R(y)y^{-2}\,dy+(1+\gamma_E)x$. The classical integrable PNT error, or the absolute integral via the classical zero-free region, justifies taking $s\downarrow1$ in the unsmoothed Mellin formula, giving $\int_1^\infty R(y)y^{-2}dy=-(1+\gamma_E)$. Hence
$$
G(x)=-x\int_x^\infty R(y)y^{-2}\,dy .
$$
An upper bound on $R$ directly produces a **lower** bound on $G$, with the same exponent below $1$. It does not directly establish the upper smoothed estimate used by the guide.

### What late windows suffice

The uniform eventual proof above does not follow from a single interval. Rubinstein v2 states a separate localized lemma and presents a high-derivative argument in Part II, §1. Its Part I also gives an alternative using Kaczorowski–Pintz's sign-change theorem for meromorphic transforms. In the latter, suppose a zero lies to the right of $\sigma_0$ and let $\Theta$ be the supremum of the zero real parts. The transform of $G(x)-2C x^{\sigma_0}$ for $x\ge1$ (extended by zero below $1$) has rightmost pole abscissa $\Theta>\sigma_0$, is meromorphic to its left, and is regular at the real point $\Theta$, even when the supremum is not attained. Corollary 1 of the original paper is the meromorphic case of Theorem 1. As the guide notes, the statement omits the real-axis regularity condition needed for its proof: the stable case uses a positive least boundary ordinate, also allowing no pole on the boundary. Here that condition follows from the regularity at the real point just checked. The guide applies the sign-change theorem in this real-axis regular case to obtain a positive value in every sufficiently large $[T^{1-\alpha},T]$ for fixed $\alpha>0$. For $T=Y^{3/2}$ and $\alpha=1/4$ this fits inside $[Y,Y^{3/2}]$. An upper bound $G(x)\le C x^{\sigma_0}$ throughout arbitrarily late such windows with one fixed $C$ at each $\sigma_0$ therefore suffices. This uses the localized theorem through its hypotheses on the meromorphic transform. [Kaczorowski–Pintz, Theorem 1 and Corollary 1](https://doi.org/10.1007/BF01949062)

The source audit keeps the window quantifiers: (H12) fixes the main constants, and for every sufficiently small fixed $\epsilon$ fixes the further comparison constants. For each lower cutoff $y$ it then supplies $Z\ge y$ and the required arithmetic data **for every real** $x\in[Z,Z^{3/2}]$. The auxiliary $Y$ and the primes may vary with $x$ subject to $x^{1/J}\le Y\le x$ and the specified twisted estimates. The compatibility conditions of the lattice and weight construction are also required. Corollary M11 produces a single exponent $1/2+C_*\epsilon$ with $C_*=C_{\rm abs}+e_L+8$ uniform across each of these windows. Allowing $\epsilon$ to tend to zero at the theorem level excludes any fixed right-hand zero. The window supply, not a dense covering of all sufficiently large $x$, is what this route requires. [Rubinstein v2, Part I §1, Part II §1, and (H12)–(III.363)](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf)

## 7. Transfer verdict for the original circle

Any independent cutoff $\theta\ge1/2$ supplies the exact annulus $b^{-(\theta-1/2)}\le|w_b(\rho)|\le b^{\theta-1/2}$ by reflection, and the round 63 trace exponent at most $\theta-1/2$. The round 61 transfer then gives the Chebyshev energy exponent $g\le 2\theta-1$. This round did not improve a cutoff, so no actual annulus is contracted. A geometric contraction in a repeatedly applicable cutoff theorem would need a uniform new arithmetic proof at every step. The round 64 finite-scale readout bound also needs the complete evaluation, output, error and nonzero-signal costs on the same object. None of the tested constant terms supplies those data. [Round 63 trace and circle](v22-circle-arithmetic-dynamics.md) · [Round 64 comparison criterion](v22-e8-spectral-norm-transfer.md#1-the-weakest-useful-spectral-and-trace-transfer)

The substantive development of Zeta's idea is the exact same-object circle representation of the Chebyshev integer, the all-level Frobenius constant-term relation, and the Hankel comparison isolating precisely where height compression loses the target primes. Claude's lemniscate suggestion as relayed by Zeta led to the separate reconstruction of Rubinstein v2's Le15 and to the precise distinction between its factorial integrality and B4 for the theta kernels. ChatGPT/Selene carried out the mathematical derivations in this session and Codex carried out the repository work and Lean verification. The external Alpöge–Claude proof, the Rubinstein-led explanation and the classical theorems retain their original attribution. The unresolved step is to retain increasing prime-interval multiplicity on one nonzero auxiliary object while reducing the leading archimedean coefficient below $\log4$ to the required dyadic budget, or to find another global signed statistic with the same zero sensitivity and a proved improvement.

Lean verifies the strict dyadic divisibility and exact exponent, the elementary height bounds and their power balance, the Laurent constant-term and characteristic-$p$ identities, the algebraic congruence lift, and the conditional dyadic height budget. The Hankel estimates, Le15 and the conditional B4 weight improvement, the smoothed Mellin test and the window application are written mathematical arguments. The formal v22 manuscript is unchanged, and the Li orientation correction remains tracked for its next revision. [Lean source](../lean/RiemannResearch.lean) · [Proof dependencies and Li correction](v22-proof-audit.md)
