# Round 66 — Radial Momentum, Impulse and the Closed Arithmetic Ledger

**Outcome C.** The rational product formula gives an exact stepwise and cumulative impulse balance. Rubinstein v2's B4 proof is reconstructed in all degrees for the twisted lemniscatic example. A two-endpoint Hankel family lowers the leading archimedean height but loses prime multiplicity. Exact local valuations show that restoring it leaves a strictly too large leading cost. A uniform arithmetic capacity estimate with the correct one-sided zero sensitivity remains open in this route. There is no new zero cutoff. The baseline is the formal v23 manuscript at commit 6b5e1f2. [v23, Part XI](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 65](v22-chebyshev-circle-height-engine.md) · [Proof dependencies](v22-proof-audit.md)

## 1. Radial coordinate and two different uses of impulse

For a nontrivial zero $\rho$, write $z_\rho=\rho-\tfrac12$ and $\delta_\rho=\Re z_\rho$. At $b>1$ the signed radial coordinate is
$$
P_b(\rho)=\log|w_b(\rho)|=\delta_\rho\log b.
$$
Where $w=e^{q+i\varphi}$, $q$ is a radial position in logarithmic coordinates. Multiplication of nonzero complex numbers adds $q$, so signed log radius has the same additivity as a log absolute value at an arithmetic place. Its absolute value measures radial distance and its square measures a quadratic deviation, while neither is an additive homomorphism. At fixed $b$, $P_b$ is linear in the displacement. The real part of the scale generator on a zero mode is $\delta_\rho$, and the imaginary part generates rotation. This is a natural logarithmic scale rate. A mass, symplectic pairing and Hamiltonian would be additional inputs needed to identify a physical or canonical momentum.

Indeed $w_\rho(t)=e^{t z_\rho}$ has $q_\rho(t)=t\delta_\rho$. Its logarithmic velocity is constant and its acceleration is zero. A change $q_\rho(t_2)-q_\rho(t_1)$ is the accumulated rate over that interval. Calling the constant velocity a momentum would give zero momentum change. The time parameter comes from scale and no external force follows from the power flow. Lean verifies the derivative and the reflected log sum directly from the round 63 circle coordinate.

For the arithmetic version let $A_0,\ldots,A_m\in\mathbb Q^\times$, $a_j=A_{j+1}/A_j$. Define $P_v(A)=\log|A|_v$ and $I_{v,j}=\log|a_j|_v$, with $|p|_p=p^{-1}$. Multiplicativity and unique factorization give the two exact balances
$$
 \sum_{j<m}I_{v,j}=P_v(A_m)-P_v(A_0),\qquad
 I_{\infty,j}+\sum_p I_{p,j}=0.
$$
The union of the prime supports of all the reduced ratios is finite, so the order of summation can be exchanged and the total impulse is zero. This is a closed system for a specified nonzero arithmetic object. The arithmetic ratios are defined without a zero hypothesis. To make this balance constrain the $\rho$-coordinate one must still construct a comparison on that same arithmetic object.

For the Chebyshev sequence $A_j=\binom{2j}{j}$ the actual step ratio is $2(2j+1)/(j+1)$. Its $p$-impulse is
$$
 I_{p,j}=-\big(v_p(2)+v_p(2j+1)-v_p(j+1)\big)\log p,
 \qquad I_{\infty,j}=\log\left(\frac{2(2j+1)}{j+1}\right).
$$
Even though every $A_j$ is integral, the steps can have negative valuation. The denominator $j+1$ is in the same account. A local increment earned and later removed cannot be charged twice to the endpoint.

## 2. Full arithmetic budget, including changing lattices

For $A=N/D$ in lowest terms with $D>0$, set
$$
 D^+(A)=\sum_p\max(v_p(A),0)\log p=\log|N|,\qquad
 D^-(A)=\sum_p\max(-v_p(A),0)\log p=\log D.
$$
Then $D^+=P_\infty+D^-$. This is a natural one-sided arithmetic mass. For an integer, every certified local divisor contributes with a nonnegative sign to $D^+$. For a rational number, comparing only $D^+$ to $P_\infty$ would discard the denominator. For example $2^k/3^{\lfloor k\log 2/\log 3\rfloor}$ lies in $[1,3)$ with $D^+=k\log2$. The amount removed from a rational object's archimedean budget can be as large as its entire numerator gain. A common rescaling $p^k A$ changes the signed valuation and $\log|A|$ by the same $k\log p$.

In a number field $K$ use unnormalized weights. For one representative of each complex embedding and every real embedding, take $n_\sigma=2$ or $1$ respectively. At $\mathfrak p$ let $\operatorname{ord}_{\mathfrak p}$ be uniformizer-normalized. Then
$$
 \sum_\sigma n_\sigma\log|\sigma A|
   = \sum_{\mathfrak p}\operatorname{ord}_{\mathfrak p}(A)\log N\mathfrak p .
$$
This follows by taking the absolute norm of the numerator and denominator ideals and of $A$. If using the valuation with $v_{\mathfrak p}(p)=1$, the corresponding term is $[K_{\mathfrak p}:\mathbb Q_p]v_{\mathfrak p}(A)\log p$, since the local degree is $e_{\mathfrak p}f_{\mathfrak p}$. Divide both sides by $[K:\mathbb Q]$ for normalized absolute heights. For $A\in\mathcal O_K\setminus\{0\}$, partial finite sums are bounded by the **sum** of the embedding sizes. An estimate at one embedding does not control the other embeddings.

Here is the lattice version over $\mathbb Z$. For a rank $r>0$ map $T:E\to F$ of Euclidean lattices, let $E'=E/(E\cap\ker T)$ use the quotient metric, and let $F'=(T(E)\otimes\mathbb Q)\cap F$ use the subspace metric. Write $B$ for the matrix $E'\to F'$ in integral bases. It is square and $\det B\ne0$. Then
$$
 \log[F':T(E)]
   =\sum_p\Big(\sum_{i=1}^r v_p(d_i)\Big)\log p
   =\log\|\wedge^r T\|+\log\operatorname{covol}(E')-\log\operatorname{covol}(F'),
$$
where $d_i$ are the nonzero Smith factors. The first equality is the index formula, and the second follows by measuring the image of a basis parallelepiped in the inherited metric. The lattice index is the gcd of the nonzero maximal minors in the original bases. Over $\mathcal O_K$ the index is the ideal norm of the torsion cokernel of the induced injective map into the saturation. On determinant lines, the ideal index is summed over all finite places, and the archimedean formula uses the determinant-line metrics at every embedding as above. This formulation uses local bases when the projective modules have no global free basis.

In a chain, logarithms of determinants add on a common compatible fixed-rank chain of determinant lines. Replacing any of those lines by a finite-index sublattice changes the adjacent terms by the index with opposite signs. Rational coordinate changes contribute signed determinant valuations at every place. A nontrivial projection requires its own exterior determinant norm and any resulting change in rank. If rank drops, the old exterior comparison vanishes and a new comparison has to be made on the surviving quotient, using its quotient metric and its codomain's saturation. No rank loss is an independent scalar credit. With $\deg E=-\log\operatorname{covol}(E)$ and slope $\mu(E)=\deg E/\operatorname{rank}(E)$, an integral injective $T$ gives $\mu(E)\le\mu_{\max}(F)+\log\|T\|$ in the Euclidean normalization: the index is at least one and the exterior norm at most $\|T\|^r$. Applying the same argument to each saturated sublattice of the source gives the corresponding maximal-slope inequality. For a rational map one must include its finite operator norms, in the same local-degree normalization as the archimedean norms. This elementary slope comparison illustrates why a height estimate for a map with large kernel must state which quotient or subspace retains its rank, and which metric the estimate controls. The guide's word-wise slope comparison adds global distribution and rank hypotheses to this accounting. [Bost, slope inequality](https://www.numdam.org/item/?id=PMIHES_2001__93__161_0) · [Round 62 normalized lattices](v22-e8-arithmetic-multiplicity.md#3-normalized-lattice-comparison) · [Rubinstein v2, §§III.7–III.9](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf)

## 3. Why a closed balance permits growth, and what can exclude it

The reflection $\rho\mapsto1-\bar\rho$ exchanges the two signs of $P_b$ with equal multiplicities. In a finite conjugate-reflection invariant truncation the signed sum therefore vanishes identically. Positive and negative parts agree after summing the reflected pairs. This provides no estimate of their common value. In dimension two, $U_t=\operatorname{diag}(e^{\delta t},e^{-\delta t})$ has determinant one and preserves both the standard symplectic form and the symmetric form with off-diagonal entries one and diagonal entries zero. The first mode expands and the second contracts. The same arithmetic obstruction already occurs for $T_m=\operatorname{diag}(p^m,p^{-m})$ over $\mathbb Q$. Its determinant has zero impulse at every place and its expanding line has the full nonzero impulse balanced by its own finite valuation. This tests determinant, symplectic and indefinite-form arguments even when the global product formula holds at each time. Lean checks unit determinant together with an expanding mode.

A single nonzero integer and a finite set of prime places $P$ give the following conditional contradiction. Suppose on the same object $A_x$ the arithmetic input proves
$$
 \sum_{p\in P}e_p(x)\log p\ge B(x)+J_\delta(x),\qquad
 p^{e_p(x)}\mid A_x,\qquad e_p(x)\ge0.
$$
If an independent all-cost capacity bound gives $\log|A_x|\le B(x)+E(x)$, then $J_\delta(x)\le E(x)$. A strictly positive excess $J_\delta-E$ forces failure of at least one premise. For rational objects use the numerator inequality of §2. For determinant objects use the nonzero induced determinant and that object's complete index and embedding budget. The baseline $B$ must be common to both estimates. An implementation that sets $e_p$ after selecting the desired prime excess, or counts powers of the same local divisibility at several stages, gives no new bound.

The direct route would derive the extra valuation on a specified nonzero object from the zero or its detected prime anomaly. The indirect route can construct a uniform arithmetic one-sided upper bound without naming a zero, then use the one-sided Mellin test in §6. Either route needs a nonnegative arithmetic readout and a proved transfer. Taking $P_b^+$, $|P_b|$, or $P_b^2$ on the zero side bypasses neither requirement. Positive-weight prime sums and integral divisibility provide arithmetic one-sided quantities, but a positive weight does not alone prove that the centered sum detects every right-side zero.

## 4. Mixed Hankel determinants: exact local deficits and full height

Let $\mu$ be the distribution of $x=2+z+z^{-1}$ for Haar $z$ on the unit circle. For integers $a,b\ge0$, put
$$
 M_{a,b,h}(i,j)=\int_0^4 x^{a+i+j}(4-x)^b\,d\mu(x),\quad
 0\le i,j<h,\qquad D_{a,b,h}=\det M_{a,b,h}.
$$
Each entry is an integral Laurent constant term, and the measure is positive on the open interval, so the Gram determinant is strictly positive. This includes the unshifted and the shifted Hankel examples of round 65. In the determinant identity with squared Vandermonde, substitute $x_i=4t_i$ and use $\mu(4\,dt)=dt/(\pi\sqrt{t(1-t)})$. Selberg's integral with parameters $(a+\tfrac12,b+\tfrac12,1)$, all in its absolute convergence domain, supplies
$$
 D_{a,b,h}
 =\prod_{j=0}^{h-1}\frac{j!\,(2a+2j)!\,(2b+2j)!}
 {(a+j)!\,(b+j)!\,(a+b+h+j-1)!}.
$$
Indeed the integral has factor $4^{h(a+b)+h(h-1)}\pi^{-h}/h!$; the Selberg numerator $\prod (j+1)!$ divided by $h!$ equals $\prod j!$. The half-integer Gamma factors cancel the remaining powers of $4$ and $\pi$. The factorial ratio is evaluated only after positivity and integrality have been independently established by the Gram and constant-term formulas. [Selberg's Gamma product, (1.1) in Forrester–Warnaar](https://arxiv.org/abs/0710.3981)

Take $a=n$, $0\le b\le n/2$, $h\asymp\sqrt n$. For a prime $n+2h<p\le2n$ the only factorial numerators or denominators that can contain $p$ are $(2n+2j)!$ and $(n+b+h+j-1)!$. The former has one copy and the latter has one precisely if $p\le n+b+h+j-1$. The arguments are all less than $2p$ for large $n$ in this range. Consequently
$$
 v_p(D_{n,b,h})=\#\{0\le j<h:\ p>n+b+h+j-1\}.
$$
Below the transition the determinant is a $p$-unit, so an unobserved modular rank loss cannot supply the missing local multiplicity. Above the transition it carries the full $p^h$. Within the transition the formula gives the exact intermediate depth. The $O(h)$ endpoints not controlled by this valuation calculation are included in the cost below.

Let $r=b/n$ and set $f(r)=(1+r)\log4+r\log r-(1+r)\log(1+r)$, with $0\log0=0$. Comparing each factorial index with the moment $M_{a,b,h}(0,0)=(2a)!(2b)!/[a!b!(a+b)!]$ costs $O(h^2\log n)$ in the total log-height, uniformly for $0\le b\le n/2$. Stirling gives
$$
 \log D_{n,b,h}=nh f(r)+O(h^2\log n).
$$
The coefficient $f(r)$ has minimum $\log3$ at $r=1/3$. This is a genuine constant improvement in raw archimedean size. At that choice all primes strictly within the lower third of the dyadic interval, away from the transition and endpoint bands, have valuation zero on the determinant.

For any integer multiple of this determinant to restore $p^h$ for every $n<p\le2n$, the smallest positive multiplier is exactly
$$
 R_{n,b,h}=\prod_{n<p\le2n}p^{\max(0,h-v_p(D_{n,b,h}))}.
$$
The missing multiplicities cost $h(\vartheta(n+b)-\vartheta(n))+O(h^2\log n)$. By the prime number theorem this is $nh(r+o(1))$, uniformly for the whole range of $b$. Thus even minimal restoration by integer multiplication costs $nh(f(r)+r+o(1))$. Its minimum coefficient is $\log(4-e^{-1})>1$, at $r=(4e-1)^{-1}$. The excess above the ideal leading coefficient is at least $\log(4-e^{-1})-1>0$, while the proposed lower-order budget $O(n+h^2)$ is $o(nh)$. This rules out the claimed budget for this full-rank family and its integer multiples, including the optimally restored family. It leaves open transformations that change the arithmetic object by cancelling certified extra prime factors or by selecting genuinely different minors.

An integral unimodular basis change of this whole space preserves $|D|$ and the determinantal divisors. A square integral change $C$ gives $C^{\mathsf T}MC$ with determinant $(\det C)^2D$; a decrease obtained with rational $C$ must be booked with the denominator and restored lattice index. A Schur complement has determinant $D/\det B$ if $B$ is the eliminated invertible block. The removed pivot's prime valuations and its height are the same account, so a small rational complement by itself carries no certificate. A proper sublattice or a true rank reduction may have different valuations; the full-rank calculation above makes no claim about its surviving minors. Symmetric Laurent Toeplitz coefficients with the same weight are another Gram problem; passing between its even polynomial part and the moment Gram is a change of basis on that part. This proof does not bound the odd part or arbitrary Toeplitz, mixed-block or signed-weight sequences.

## 5. B4 for a specific CM kernel, and the exact role of the constant terms

This section reconstructs the two integral-kernel statements of Rubinstein v2's Le22 for the concrete twisted lemniscatic example. Put $p\equiv3\bmod4$, $q=p^2$, $\mathcal O=\mathbb Z[i]_{(p)}$, and take $c\in\mathbb Z[i]$ with $c^{(q-1)/4}\equiv-1\bmod p$. The residue field is $\mathbb F_q$. Use $Y^2=X^3-cX$, its formal parameter $t=-X/Y$, and the additive elliptic parameter $z$ at the origin. For its sigma function let $m(z)=\log(\sigma_c(z)/t(z))$, $\widetilde\beta(z,w)=m(z+w)-m(z)-m(w)$. Let $\beta$ retain the monomials $z^a w^b$ with $a-pb=0\bmod(q-1)$. B4 asks that the two exponentiated additivity defects, after substituting $L_+(U)=\sum_{e\ge0}U^{q^e}/p^e$ for each variable, have coefficients in $\mathcal O$. Here $\Delta_1\beta(x,y;w)=\beta(x+y,w)-\beta(x,w)-\beta(y,w)$, with $\Delta_2$ splitting the other variable.

**The height-two coordinate.** For $s(u)=\operatorname{sl}(u)$, $s'^2=1-s^4$, scaling $u=c^{1/4}z$ gives $c^{1/4}t=s(u)/s'(u)$. Differentiating gives $dz/dt=(1+4ct^4)^{-1/2}$. Thus the exact formal logarithm is
$$
 l_c(T)=\sum_{k\ge0}\frac{(-c)^k A_k}{4k+1}T^{4k+1},\qquad
 A_k=\operatorname{CT}(2+z+z^{-1})^k.
$$
The integer constant term really is the coefficient source for this CM differential. The fourth-power substitution and the invariant differential supply the elliptic structure. The ordinary generating function integrated without this change gives
$$
 \sum_{k\ge0}\frac{A_k}{k+1}T^{k+1}=\frac{1-\sqrt{1-4T}}2.
$$
It has integral Catalan coefficients and inverse $X-X^2$, so it gives a strict integral coordinate on the **additive** formal group. Its reduction has $[p]=0$, whereas the lemniscatic reduction has nonzero degree $p^2$ in $[p]$. This identifies exactly which further geometry the ordinary circle construction lacks.

Here is the denominator calculation for $l_c$. Use the prime-power coefficient congruence proved in the guide's Le12 for $\kappa_k=A_k/4^k$. If $p\mid4k+1$, then $p\mid\kappa_k$, which for the first power follows by a carry. If $v_p(4k+1)=a\ge2$ and $4k+1=q(4k'+1)$, Le12 gives $\kappa_k\equiv-p\kappa_{k'}\bmod p^a$. In degree $4k+1$, the residual $l_c(T)-p^{-1}l_c(T^q)$ has numerator
$$
 (-4c)^{k'}\big(\kappa_k(-4c)^{k-k'}-p\kappa_{k'}\big)
$$
over $4k+1$. Here $k-k'=(q-1)(4k'+1)/4$, and $\omega=(-4c)^{(q-1)/4}\equiv-1\bmod p$. The power $4k'+1$ is odd and divisible by $p^{a-2}$, so binomial lifting gives $\omega^{4k'+1}\equiv-1\bmod p^{a-1}$. The displayed numerator is divisible by $p^a$. The coefficient is integral also for $a\le1$. This is the exact use of the twist. Ordinary constant-term Frobenius does not have the required sign and relation between these degree indices.

For clarity the coordinate change from this residual can be proved coefficientwise. If $f=l_c$ and $g=L_+$, both have integral residuals $f_0=f-p^{-1}f(T^q)$, $g_0=g-p^{-1}g(T^q)$. If $A$ is integral with zero constant term, then $A(X)^q\equiv A(X^q)\bmod p$ over $\mathbb F_q$. For inputs $U,V$ congruent modulo $p$, the identity $f(T)=\sum_{e\ge0}p^{-e}f_0(T^{q^e})$ shows $f(U)\equiv f(V)\bmod p$ coefficientwise: the $q^e$-powers have congruence depth at least $1+2e$. Thus $D(X)=g(X)-f(A(X))$ has integral residual $D-p^{-1}D(X^q)$, by subtracting $g_0-f_0(A)$ and applying this congruence to $A(X)^q,A(X^q)$. Take $A$ to be the integral truncation of $f^{-1}\circ g$ already constructed below degree $n$. The residual and $D$ agree in degree $n$ because $D$ vanishes in lower degrees. The coefficient $[X^n]D$ is exactly the unknown next coordinate coefficient. Induction proves $h_c=l_c^{-1}\circ L_+$ integral. This step belongs to the functional equation lemma Le14. Round 65's Le15 instead gave a factorial bound on $L_\pm^{-1}$ and is not a substitute for the coordinate or the multiplicative kernel identity. Its valuation consequence does identify the reduction of the multiplication series: $g_+(pT)\in p\mathcal O[[T]]$ for $g_+=L_+^{-1}$, since the degree-$n$ coefficient has valuation at least $n-(n-1)/(q-1)$. In the transported group with logarithm $L_+$, addition of $g_+(pT)$ and $T^q$ gives $[p](T)$ by $pL_+(T)=pT+L_+(T^q)$. Reduction therefore gives $[p](T)=T^q$ modulo $p$. The degree $q$ survives the strict coordinate change, and depends on the height-two logarithm, not on ordinary multiplication of Fourier frequencies.

**The integral addition kernel before projection.** In the untwisted parameter, set $M=\log(\sigma/s)$ and $J=M'$. The identity $\zeta_{\mathrm W}=s'/s+J$ for Weierstrass zeta uses $\wp=s^{-2}$, and $J'=s^2$ follows by differentiation. The integral addition law
$$
 s(x+y)=\frac{s(x)s'(y)+s(y)s'(x)}{1+s(x)^2s(y)^2}
$$
gives $J(x+y)-J(x)-J(y)=s(x)s(y)s(x+y)$: the difference of the two expressions is killed by $\partial_x-\partial_y$ and vanishes at $y=0$. Let $v=x+y+w$ and $s_j=s(j)$. The classical sigma identity gives $\zeta_{\mathrm W}(x)+\zeta_{\mathrm W}(y)+\zeta_{\mathrm W}(w)-\zeta_{\mathrm W}(v)$ as $\sigma(x+y)\sigma(x+w)\sigma(y+w)/[\sigma(x)\sigma(y)\sigma(w)\sigma(v)]$. One verifies it for generic $x,y$ as an elliptic function of $w$: the simple poles, residues and zeros at $-x,-y$ match, and comparison at $w=0$ fixes the constant. Holomorphic identities at the origin follow by continuation. If $K$ is the exponential of the third additive difference of $M$, write its reciprocal as $s_v s_x s_y s_w$ times the ratio of
$$
 s'_x/s_x+s'_y/s_y+s'_w/s_w-s'_v/s_v-s_xs_y s_{x+y}-s_{x+y}s_w s_v
$$
to $s_{x+y}s_{x+w}s_{y+w}$. The prefactor cancels the displayed single-coordinate denominators. Each pair sum $s_{x+y}$ equals $s_x+s_y$ times an integral unit because $s'$ is the integral square root and the formal addition formula vanishes on $s_y=-s_x$. For a series with rational coefficients, divisibility by a linear factor $s_x+s_y$ can be cancelled over $\mathbb Z[1/2]$ whenever the product is integral: make the integral linear change $s_y=V-s_x$ and divide by the monomial $V$. Successive cancellation applies to all three factors. It follows that $K^{-1}$, and hence $K$, is an integral unit in these coordinates away from $2$.

The exponential of the third additive difference of $\log s'$ is a product and quotient solely of units $s'(j)$. These are integral using the addition formula and square root. Since $m(z)=M(c^{1/4}z)+\log s'(c^{1/4}z)$, the corresponding third difference exponential for $m$ is integral in the scaled parameter $\tau=c^{1/4}t=s/s'$, whose inverse coordinate has integral coefficients over $\mathbb Z[1/2]$. Simultaneous multiplication of the three arguments by $i$ sends each $\tau$ to $i\tau$, and fixes both kernels by the automorphism $s(iu)=i s(u)$, $s'(iu)=s'(u)$ and $M(iu)=M(u)$. Only total degrees divisible by four remain, so descent to $t$ introduces powers of $c$ and no fourth-root denominator. Write $E$ for this integral unit after substituting $h_c$ into the three coordinates. Its logarithm is the composed $\Delta_1\widetilde\beta$. The unprojected kernel for $\Delta_2$ is the same third difference after permuting variables.

**The projection on the kernel, rather than on its exponential.** Let $d=q-1$ and choose a primitive $d$-th root $\xi$ in the completion at $p$, obtained by Hensel lifting from $\mathbb F_q^\times$. Root-of-unity averaging selects the stated congruence classes on $\Delta_1\widetilde\beta$, using $(X,Y,W)\mapsto(\xi^j X,\xi^j Y,\xi^{-pj} W)$. Since $q\equiv1\bmod d$ these substitutions commute with $L_+$. Averaging occurs **inside** the exponential, so the result is the uniquely normalized $d$-th root of
$$
 \prod_{j=0}^{d-1}E(\xi^j X,\xi^j Y,\xi^{-pj}W).
$$
This product is an integral unit. In increasing total degree the coefficient of its root is obtained by dividing the residual coefficient by $d$, a $p$-adic unit. This gives integrality in the completion in every degree. The coefficients are already in $\mathbb Q(i)$, so nonnegative valuation puts them back in $\mathcal O$. Interchanging the two original variables gives the identical integral-root argument for $\Delta_2$. This completes B4 for the specified kernel. The coefficient field has value group $\mathbb Z$, the projection enforces the torus character, and the mixed positive degrees and minimum total degree four follow directly from the defining difference of the even $m$. These account for the other three conditions of Le22.

For an explicit check, at $p=3,c=i$, $l_c(T)=T-2iT^5/5-2T^9/3+\cdots$ and $[T^9]h_c=1/5$. The untwisted $c=1$ with the same plus logarithm gives $[T^9]h_1=7/15$, which is nonintegral at $3$. The coefficient of $X^2 Y W$ in the projected first exponential is $-5i$ at $c=i$: the leading term $m(z)=-5cz^4/12+\cdots$ follows from $M(z)=z^4/12+\cdots$ and $\log s'(z)=-z^4/2+\cdots$ before twisting, and the residue-class filter keeps bidegrees $(3,1)$ and $(1,3)$. Thus the integral result includes a nonzero mixed coefficient. All calculations are local. They neither bound the heights of a common global family nor identify this kernel with the actual theta kernels of the external proof. The source uses separate place-by-place inclusions, glued lattices, and rank estimates in its global comparison. [Rubinstein v2, §III.12, Le12, Le14, Le21 and Le22](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=245) · [Alpöge original note](https://alpo.ge/remark.pdf)

## 6. One-sided detection and the missing comparison

With $R(x)=\psi(x)-x$, the round 65 tail formula is $G(x)=-x\int_x^\infty R(y)y^{-2}\,dy$. A uniform upper bound on $R$ with exponent $\sigma<1$ gives a **lower** bound for $G$ with that exponent. The Mellin transform of $G$, with measure $x^{-s-1}dx$ on $x\ge1$, is
$$
 \frac{-\zeta'(s)/\zeta(s)}{s(s-1)}
       -\frac1{(s-1)^2}+\frac{1+\gamma_E}{s-1}.
$$
Its main poles cancel at $s=1$. A nontrivial zero $\rho$ of multiplicity $m_\rho$ gives the nonzero residue $-m_\rho/[\rho(\rho-1)]$. These complex residues have no common positive sign. For the Riemann zeta function the real interval $0<s<1$ has no zero by the alternating eta series, so the smoothed transform is regular on the positive real axis. A general setting allowing a real exceptional zero needs a separate check. For the displayed smoothed transform a real $\beta\in(0,1)$ would give a positive residue. An upper estimate gives the nonnegative comparison $Cx^\sigma-G(x)$, whose pole would have negative residue if the rightmost real zero is the real convergence abscissa. This is impossible for a nonnegative Mellin integral approached from its convergence half-plane. This explains the orientation used by the guide and is distinct from the tail transformation of a Chebyshev bound.

For zeta, if a pole with $\Re\rho>\sigma\ge1/2$ exists, eventual bounds of **either** sign for $R$, using $-\zeta'/[s\zeta]-1/(s-1)$, or $G$, using the transform above, contradict Landau's theorem. In each case subtract the signed function from $Cx^\sigma$ with $C$ enlarged on a bounded initial interval. The nonnegative resulting function has a finite convergence abscissa at least $\Re\rho$, and its Mellin transform must be singular at that real abscissa. This is impossible because it is regular on the real axis there. In particular for any fixed $C>0$, each sign exceeds $Cx^\sigma$ along arbitrarily late arguments. This is an oscillation statement, not a uniform positive contribution from one zero at every scale. For $G$, the Kaczorowski–Pintz sign-change test in round 65 applied to $\pm G-2Cx^\sigma$ gives the corresponding one-sided violation in every sufficiently late $[Y,Y^{3/2}]$. It uses meromorphic continuation past the rightmost pole abscissa and regularity at the real boundary point. A single finite interval cannot exclude a zero. The window upper bound in Rubinstein's guide has a common constant for each exponent and must hold throughout arbitrarily late windows. [Round 65 Landau and window audit](v22-chebyshev-circle-height-engine.md#what-late-windows-suffice) · [Kaczorowski–Pintz, Theorem 1 and Corollary 1](https://doi.org/10.1007/BF01949062)

There is an exact link to a *partial* arithmetic ledger. The $n<p\le2n$ part of $\log\binom{2n}{n}$ is $\vartheta(2n)-\vartheta(n)$. By contrapositive of dyadic summation and the prime-power allowance, the upper anomalies of $\psi(x)-x$ force $\vartheta(2n)-\vartheta(n)-n>Cn^\sigma$ at arbitrarily late integers $n$, for each fixed $C$ and $1/2<\sigma<\Re\rho$. Otherwise the uniform dyadic bound would give the forbidden $\psi$-bound. This is one-sided detection on actual prime factors, with no per-zero phase assumption. At $n$ those factors occur to exponent one on the same binomial integer, but its log-height remains $n\log4+O(\log n)$. Its unused capacity over the baseline $n$ is of order $n$, greater than the detected $n^\sigma$ scale. This does not turn the fluctuation into a contradiction. The mixed Hankel family gives the more refined but still excessive budget in §4. The positive weights used in the Stepanov–Alpöge route are a different arithmetic family whose global comparison includes local vanishing, small image height, and retained rank.

The Gaussian reverse trace in round 63 has $\limsup_{u\to\infty}u^{-1}\log(1+|F(u)|)=\theta_*-1/2$. Its Laplace poles are individually nonzero and phase mixing cannot lower this continuous exponent. The explicit prime formula has a pole/background contribution to subtract from the prime term. The trace exponent is a one-sided logarithmic growth observable, but there is no comparison here from that signed prime residual to the height or divisibility of a nonzero auxiliary object. An independent capacity estimate with a certified nonzero readout could use the round 64 residual inequality; sharing a logarithm does not supply that estimate. A new cutoff $\theta$ would imply $b^{-(\theta-1/2)}\le |w_b|\le b^{\theta-1/2}$ by reflection. No such cutoff or annulus improvement follows from the results above. [Round 63 exact exponent](v22-circle-arithmetic-dynamics.md#2-an-exact-amplitude-theorem-and-the-discrete-sampling-limit) · [Round 64 comparison](v22-e8-spectral-norm-transfer.md#1-the-weakest-useful-spectral-and-trace-transfer)

## 7. Candidate v24 chapter — Radial Momentum, Impulse and the Closed Arithmetic System

The circle suggests starting with a signed logarithmic displacement rather than a squared radial energy. At fixed $b$ this is $(\beta-\tfrac12)\log b$. Under logarithmic scaling its velocity is $\beta-\tfrac12$ and is constant. Its name describes the author's first-order interpretation. A physical force or restoring law does not follow from the coordinate.

On an arithmetic object $A\ne0$, the product formula supplies an exact closed ledger. Under $A\mapsto A'$ each place contributes $\log|A'/A|_v$; accumulated contributions telescope. The identity permits a positive contribution at one place to be balanced at another. Likewise reflection pairs opposite radial coordinates of zeta zeros. A determinant-one model with reciprocal eigenvalues makes explicit why total balance alone does not impose a radial bound.

A nonzero integer gives an additional one-sided inequality: selected local multiplicities cost at least their logarithmic prime mass in the global size. The argument can exclude a right-side zero only when that zero forces excess weighted multiplicity on the **same** nonzero object, beyond a separately proved upper capacity after accounting for denominators, embeddings, projections and rank. An alternative is to construct the arithmetic bound first and apply a one-sided zero-detection theorem. The conclusion would be a contradiction to the hypothesized zero. A scope for all sufficiently large scales or an applicable arbitrarily-late-window theorem is part of the assertion.

For the Chebyshev comparison, a dyadic upper prime bound yields an upper bound for the unsmoothed remainder and a lower bound for its tail smoothing $G$. The limit from the *upper* smoothed bound in the Stepanov–Alpöge guide is a separate assertion for the arithmetic family constructed there. Complex residues are nonzero; their signs are not uniform. Right-side zeros force oscillation and detectable anomalies under the precise Mellin hypotheses, with no assertion of a fixed positive excess at each scale. The ledger's sensitivity to radius is a proposed interpretation of one-sided zero detection, since the prime estimates and their oscillatory phases still require a comparison. The previously demonstrated obstructions concern the specified quadratic-energy constructions, not all quadratic methods.

The local B4 reconstruction illustrates one way a height-two formal group supplies integral additions and projected kernel differences that plain Fourier reindexing lacks. The global Stepanov-type comparison also needs these local conditions on compatible arithmetic data and enough surviving rank. The missing step here is a nonzero prime-sensitive family with the appropriate simultaneous weighted local conditions and a proved complete capacity improvement. The independent local and global identities in this chapter place requirements on that construction, while leaving its existence undecided.

## 8. Scope and attribution

Lean checks the circle derivative and reflection, the rational product formula over the finite support of the numerator and denominator, both impulse telescopes and their total balance, the denominator-correct numerator comparison, and the reciprocal determinant example. The number-field and lattice discussion, mixed Hankel cost, all-degree Le22 reconstruction, and prime-to-zero arguments are written proofs or source reconstructions, with their analytic inputs stated. None assumes RH. The v23 manuscript remains the research baseline, and the candidate chapter is confined to this report.

Zeta proposed the distinction between radial momentum and radial energy, the impulse formulation, and the closed-system contradiction for an assumed outer zero. Claude developed the v23 Ledger interpretation of the Chebyshev inequality and suggested the CM local-integrality direction. ChatGPT/Selene developed the logarithmic-coordinate and one-sided comparison model. Codex worked through the local kernel, the Hankel calculations, the formalization, and repository verification. The original product formula, Selberg integral, elliptic identities, Rubinstein guide, and the external Alpöge proof retain their respective attribution. [Contribution record](../CONTRIBUTIONS_LOG.md)
