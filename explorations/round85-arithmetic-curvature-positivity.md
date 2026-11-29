# Round 85 — Arithmetic Curvature, Phase Control and Laguerre Positivity

**Classification B and D.** The v12 numerical obstruction is now certified on both sides. The 30th derivative of the actual \(G_1\) is negative at some point in \((0.98,1.01)\), from a certified finite difference. The original spectral increase is reproduced, and its first derivative is certified positive on a nontrivial interval. Separately, a written tail argument rules out complete monotonicity of every \(G_n\). A finite-order counterexample retains positivity, strong log-concavity, Fourier positivity, and any prescribed finite number of generalized Laguerre inequalities while having nonreal Fourier zeros. No independently arithmetic global sign or phase-control theorem was found.

This is the missing Round 85, carried out after Round 87. Main was v35 at 90425e43e139f683e231d2eb66a82ecb51d5e809. Claude's Round 87 review in contribution 348 confirms the complex norm and Gram examples and the obstruction to coefficient transport. We use the two-component Fourier derivative jet, without extending the octonion model. The supplied v12 PDF (*Finite-Order Schoenberg Signs Across the Riemann Laguerre Kernel Hierarchy*, 8 September 2026, SHA-256 430f0212f0e75fc0c47203f1dd740a6e6697b7a541e4be869cc4d8949fe79555) fixes all normalizations below. The v35 manuscript is unchanged. [Contribution 348](../CONTRIBUTIONS_LOG.md) · [Round 82](round82-arithmetic-spinors-and-divisibility.md) · [Round 83](round83-quaternionic-e8-arithmetic-compatibility.md) · [Round 84](round84-cm-fock-correspondence.md) · [Round 87 and Lean](round87-complexified-octonions.md) · [Round 87 source](../lean/RiemannComplexOctonion.lean)

## A. Normalizations and the logical implications

For \(u\ge0\) set \(A_j(u)=\pi j^2 e^{2u}\). The kernel of v12 (4) is the smooth even extension of \(\Phi(u)=\sum_{j\ge1}e^{u/2}A_j(u)(2A_j(u)-3)e^{-A_j(u)}\). The transform convention here is v12 §11:
\[
 F(z)=\int_{\mathbb R}\Phi(t)e^{izt}\,dt=\Xi(z)/2,\qquad
 \Xi(z)=\xi(1/2+iz).
\]
Round 87 used the opposite Fourier sign. Evenness preserves the scalar transform and changes the stated sign of the odd derivative channel when switching conventions. Define
\[
 K_n(t)=\int_{\mathbb R}s^{2n}\Phi(s+t)\Phi(s-t)\,ds,\qquad G_n(r)=K_n(\sqrt r).
\]
The \(L_n[F](x)\) convention is \([y^{2n}]|F(x+iy)|^2\) at real \(x,y\). The expansion converges for all real \(y\) since \(F(x+iy)F(x-iy)\) is entire in \(y\). Applying the change of variables \(u=s+t,v=s-t\) with Jacobian 2 in the double transform gives
\[
 \widehat K_n(2x)=\frac{(2n)!}{2^{2n+1}}L_n[F](x)
                =\frac{(2n)!}{2^{2n+3}}L_n[\Xi](x).
\]
The rapid decay justifies Fubini and differentiation under the integral. In particular \(\widehat K_0(2x)=F(x)^2/2\).

| Condition | Implication under the indicated hypotheses | Limit |
|---|---|---|
| Pointwise positivity | Makes \(\log K\) defined when strict. | It gives neither log-concavity nor Fourier positivity. |
| Strong log-concavity | Implies log-concavity. For positive \(K\) on the line, log-concavity is equivalent to the order-two Pólya-frequency condition on \(K(x-y)\). | This condition controls \(2\times2\) ordered minors of a translation kernel, and does not imply nonnegative Fourier transform or total positivity of all orders. |
| Complete monotonicity of \(G\) | Bernstein–Widder gives a positive exponential mixture. Schoenberg gives positive definiteness of \(G(|x|^2)\) in every dimension (with continuity at zero). | This is an all-derivative condition on \(G\), not a consequence of finitely many signs. It is stronger than positive definiteness in dimension one. |
| Positive definiteness of \(K\) in dimension one | For continuous integrable \(K\), equivalent to nonnegative Fourier transform by Bochner. | It does not imply pointwise nonnegativity in general or real-rootedness of an entire Fourier transform. |
| Total positivity in the Pólya-frequency sense | Under Schoenberg's integrability hypotheses, the reciprocal of the bilateral Laplace transform on its convergence strip extends to an LP entire function. In particular no zeros of the Fourier transform occur on the axis in that strip. | This is not the claim that the Fourier transform itself is LP. The translation condition and ordinary PSD Gram conditions test different matrices. |
| Membership in Laguerre–Pólya (LP) | Implies real-rootedness for a nonzero entire function, and all generalized Laguerre inequalities. | Real-rootedness alone on arbitrary entire functions does not imply LP; the canonical factorization hypotheses matter. E.g. \(e^{z^4}\) is zero-free but is outside LP. |
| All \(L_n[F](x)\ge0\), all real \(x\) | Excludes nonreal zeros of a nonzero real entire function: a nonreal zero forces every nonnegative term of the expansion at that real part to vanish, implying the function is identically zero. Under the usual genus/LP hypotheses the converse holds. | Positivity for \(n\le m\), even for all \(x\), does not suffice. See §F. |
| The order-one real entire \(\Xi\) | RH is equivalent to real-rootedness and to LP by the canonical product. Through the exact coefficient formula it is equivalent to positive definiteness of every \(K_n\). | The index \(n\) here is a correlation-moment index, distinct from the radial derivative order of \(G_n\). |

For an elementary separation even from *strong* log-concavity, the positive even function \(f(x)=e^{-x^4-x^2}\) has \((\log f)''\le-2\). If it were positive definite, its normalized Bochner measure would give \(f(2h)-4f(h)+3f(0)\ge0\), by \(\cos(2u)-4\cos u+3=2(1-\cos u)^2\ge0\). The Taylor expansion gives \(-6h^4+O(h^6)<0\) instead. The v12 stronger curvature statement is \((\log K_n)''\le-36\) for every \(n\). Its pointwise sign mechanism proves \((-1)^jG_n^{(j)}>0\) up to order \(j=3\), uniformly in that range of orders. These results and the known \(n=0\) transform do not give global positivity for \(n=1\). [Csordas, Fourier transforms of positive definite kernels](https://arxiv.org/abs/1309.0055) · [Schoenberg, radial positive definiteness](https://pages.stat.wisc.edu/~wahba/stat860public/pdf1/schoenberg.1938.pdf) · [Schoenberg, Pólya frequency functions](https://www.dcce.ibilce.unesp.br/~dimitrov/ProfRusev/Schoenberg_paper.pdf)

V12 §12 uses the truncated complex-moment determinant, the projective flow on a truncated Fourier tail, and the exact exponential-model comparison at large cutoff. A large-cutoff result is not a uniform argument down to cutoff zero. Its §§13.1–13.2 translate \(L_1\) to monotonicity of outward log slope on each real lobe, and give a higher differential hierarchy. Neither removes a sign-sensitive transform. For the Jensen channel define \(g_x(y)=|F(x+iy)|^2\), an even function. Direct differentiation gives \(g_x''=2J_F\) with \(J_F=|F'|^2-\Re(\overline F F'')\). Uniform nonnegativity of \(J_F\) excludes a nonreal zero by evenness, convexity and analyticity. For the present order-one function, LP conversely gives \(J_F\ge0\) through all real Laguerre coefficients, then termwise differentiation. Thus the corrected Jensen kernel's log-concavity (v12 Proposition 14.1) gives order-two total positivity of the kernel, whereas Fourier nonnegativity of the corrected kernel for all \(y\) is an RH-level assertion.

For the heat family use the v12 normalization \(H_\lambda(z)=\int_0^\infty e^{\lambda t^2}\Phi(t)\cos(zt)\,dt\). Rodgers–Tao gives \(\Lambda\ge0\), with a positive rescaling of the flow parameter between the conventions; RH corresponds to \(\Lambda=0\). An automatic real-rootedness criterion that survived every multiplier \(e^{-a t^2}\) on this kernel would contradict that lower bound. This does not exclude sign criteria that are not invariant under those deformations. In particular v12's associated-kernel expansion for negative parameters combines distinct moment indices with alternating coefficients. [Rodgers–Tao](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/de-bruijnnewman-constant-is-nonnegative/D4B85BA067E2D5A71D87E4FFB0D21E46)

## B. Two rigorous certificates and a tail obstruction

**Spectral certificate.** In the script, polynomial ball arithmetic computes the degree-three Taylor jet of the completed analytic function
\[
 \Xi(x+u)=\tfrac12 s(s-1)\pi^{-s/2}\Gamma(s/2)\zeta(s),\qquad s=1/2+i(x+u).
\]
All centers and radii in the calls are enclosing balls, and the jet uses the factorials \(1,1,2,6\). The real projections enclose the derivatives since \(\Xi\) is real on the real axis. The calculation uses \(L_1=\Xi'^2-\Xi\Xi''\) and \(L_1'=\Xi'\Xi''-\Xi\Xi'''\). The python-flint 0.9.0 / Arb computation at 180 bits encloses the scaled endpoint values \(10^{126}L_1\) in \((1.122,1.123)\) and \((1.164,1.165)\) at 198 and 198.5, with ball radii less than \(10^{-49}\) after scaling. The scaled derivative on \([198,198.0001]\) lies strictly between \(0.1\) and \(0.4\). The zeta and gamma Taylor operations use their rigorous library enclosures, so there is no unbounded discarded oscillatory Fourier tail in this calculation. The recorded precision and checked ball bounds include rounding and the library's own evaluation errors. The rise contradicts the required first derivative sign of the spectral function \(r\mapsto \widehat K_1(2\sqrt r)\). A positive Gaussian mixture representing \(K_1\) would have non-increasing transform on the positive axis, since each component does. The integrability of \(K_1\) excludes a constant Gaussian component and allows the Fourier interchange by Tonelli applied to the total absolute Gaussian masses. Both endpoint Laguerre values remain positive. [FLINT ball-arithmetic documentation](https://flintlib.org/doc/acb.html) · [Taylor jets in python-flint](https://python-flint.readthedocs.io/en/latest/acb_series.html)

**Direct kernel certificate.** Put \(r_0=49/50\), \(d=1/1000\), and \(k=30\). Evaluate the 31 kernel values \(G_1(r_0+jd)\) using the first 16 shells and integration over \(0\le s\le3\), doubled by evenness. Split the integral at \(t=\sqrt r\), using the positive arguments \(s+t,t-s\) on the first piece and \(s+t,s-t\) on the second. Reparametrize each piece to \([0,1]\) with exact endpoints. The finite-shell integrands are entire in the quadrature variable; the real square root is a separately enclosed parameter. Arb analytic integration is performed at 360 bits. The tolerance is a goal; the returned radii are checked directly. The arithmetic and quadrature radius of the binomial combination is below \(10^{-92}\).

Here are the explicit analytic truncation bounds used in addition to the ball evaluations. For the shell with \(A=\pi j^2e^{2u}\) and real \(u\ge0\), \(e^{u/2}\le A^{1/4}\), so the shell is nonnegative and at most \(2A^3e^{-A}\). For \(A\ge18\), \(A^3\le e^{A/2}\) by the derivative of \(3\log A-A/2\) and \(18^3<(8/3)^9<e^9\). Hence for \(M\ge2\) the omitted shell total is at most \(\delta_M=4e^{-\frac32(M+1)^2}\), using \(\pi>3\) and geometric domination of the remaining ratios by \(1/2\). On all \(u\ge0\), \(\Phi(u)\le10\), by using the global maximum of \(2A^3e^{-A}\) for the first two shells and the preceding envelope for the rest. Over \(s\in[0,3]\) the product perturbation is at most \(20\delta_M\), giving an error \(360\delta_M<10^{-184}\) for \(M=16\). For \(s\ge3\) and \(t\ge0\), the first factor is bounded by \(4e^{-\frac32 e^{2s}}\), summing the same geometric envelope in \(j\). The second factor is at most 10. With \(e^{2s}\ge e^6(1+2(s-3))\), the doubled tail is at most
\[
 80e^{-\frac32e^6}\int_0^\infty(3+v)^2e^{-v}\,dv
   =1360e^{-\frac32e^6}<10^{-259}.
\]
Multiplying the two error allowances per entry by \(2^{30}\), the total analytic truncation contribution is less than \(10^{-174}\).

The certified combined interval is
\[
 -6.047\cdot10^{-64}<
 \sum_{j=0}^{30}(-1)^j\binom{30}{j}G_1(r_0+jd)
 <-6.045\cdot10^{-64}.
\]
This equals the 30th forward difference because the order is even. For \(C^{30}\) functions the iterated fundamental theorem of calculus gives \(\Delta_d^{30}G_1(r_0)=\int_{[0,d]^{30}}G_1^{(30)}(r_0+v_1+\cdots+v_{30})\,dv\). Thus \(G_1^{(30)}\) is negative somewhere in \((0.98,1.01)\). Orders \(0\) through \(29\) also pass their **signed difference tests on this particular starting stencil**. This is the first direct failing order certified on that stencil. It gives no global minimality claim, and only orders \(0\)–\(3\) have the global v12 sign proof. The direct order-30 certificate concerns derivative cancellation in a binomial combination of real kernel integrals. The sign has margins far larger than either omitted tail. It does not identify a single pointwise shell or a specific local curvature term as the cause. [Rigorous integration](https://flintlib.org/doc/acb_calc.html) · [Rerunnable certificate](../scripts/round85_curvature_tests.py)

**Independent written obstruction.** The same shell estimates imply \(\Phi(u)\le C e^{-c e^{2|u|}}\) on the whole line for fixed positive \(c,C\). Since \(\max(|s+t|,|s-t|)=|s|+t\) for \(t\ge0\), and \(e^{2(|s|+t)}\ge (e^{2|s|}+e^{2t})/2\), the integral for \(K_n\) gives \(0<G_n(r)\le C_n\exp(-c e^{2\sqrt r}/2)\). A nonzero positive Laplace mixture has positive mass on some bounded range of rates and is bounded below by a fixed exponential there for every sufficiently large \(r\). This is impossible for each \(G_n\). It is an all-\(n\) failure of complete monotonicity relying only on the real tail and positivity. It furnishes no derivative index for \(n\ne1\), and does not imply failure of one-dimensional positive definiteness.

## C. A genuine parity split of the Riemann seed and its first missing comparison

The positive-index Gaussian seed is \(\theta_*(u)=\sum_{j\ge1}e^{-\pi j^2u}\). For a fixed rational prime \(p\), define \(\theta_{*,\pm}\) by the parity of \(v_p(j)\). On \(t\ge0\), \(u=e^{2t}\), \(D=u\,\partial_u\), define the two components through the **same** differential operator as for the actual kernel,
\[
 \Phi_\pm(t)=u^{1/4}(2D^2+D)\theta_{*,\pm}(u).
\]
Then \(\Phi=\Phi_++\Phi_-\), including on the negative half-line by even extension. Both halves are positive, and dominated by \(\Phi\). Their Fourier compatibility is the exact linear sum of their transforms. Individual halves are not asserted to have the same smooth matching conditions at zero as \(\Phi\). The Mellin transform of the **seed** for \(\Re s>1/2\) has the common factor \(\pi^{-s}\Gamma(s)\zeta(2s)\) and multipliers
\[
 \frac1{1+p^{-2s}},\qquad\frac{p^{-2s}}{1+p^{-2s}}.
\]
Indeed \(\sum_{j:v_p(j)=e}j^{-2s}=(1-p^{-2s})p^{-2es}\zeta(2s)\). This is a precise rational-prime occupation interpretation. It does not give multiplicative factors on \(\widehat\Phi_\pm\): the Fourier transform uses the differential operator, restricts \(u\ge1\) and extends evenly in \(t\), rather than taking the full seed Mellin integral.

Poisson does not preserve either sector in isolation with the original self-dual normalization. For a fixed exact \(e\), its Gaussian sum is the difference \(\theta_*(p^{2e}u)-\theta_*(p^{2e+2}u)\). Poisson on the full theta series takes these terms to reciprocal dilates with weights \(p^{-e}u^{-1/2}\) and \(p^{-e-1}u^{-1/2}\). The odd sector has no constant term at infinity, but grows at least like \(u^{-1/2}\) as \(u\downarrow0\), by taking \(j\equiv p\bmod p^2\) up to \(u^{-1/2}\). It cannot obey the homogeneous self-dual relation. In \(K_n\) the split gives two same-sector products and two mixed products. They are nonnegative in the real integration variable. Their cosine transforms are signed, and no cancellation inequality controlling their sum follows from the arithmetic labels.

This is a sector decomposition of the actual coefficients indexed by the positive **integers** in the Gaussian sum. Prime-ideal occupations of an imaginary quadratic field change the inert norm step, and the pinned CM jets have coefficients indexed by formal Taylor degrees and partner places, with additional numbers such as \(v_p(\varpi)=1/(p^2-1)\). The exact Count trace of Round 84 uses those places, column numbers and deductions. No map from that coefficient/partner algebra into the integer-indexed Gaussian seed has been shown to preserve a comparison inequality or the pairings. That is the first missing arithmetic interface. The seed's Mellin multipliers and Poisson dilates do not give a Hecke action on \(\widehat K_n\) or a phase sign. [Round 84 sector distinction and weighted Count trace](round84-cm-fock-correspondence.md) · [Pinned Count](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L420)

## D. Derivative determinants and an actual local positivity window

For the finite jet \(J_m=(F,F',\ldots,F^{(m)})\), an ordinary outer-product Gram matrix is automatically PSD and rank at most one. For a Gram matrix obtained by integrating jet vectors against a positive measure, PSD follows by squaring a linear combination. There is also an actual Hankel PSD matrix at the origin: \(m_k=(-1)^k F^{(2k)}(0)=\int t^{2k}\Phi(t)\,dt\), so \((m_{i+j})\) is a Gram matrix for \(1,t^2,\ldots\) and is positive definite at each finite order by positivity on an interval. This is not the signed derivative Hankel matrix at a general frequency. The first nontrivial Laguerre determinant is the **negative** of the signed Wronskian/Hankel determinant of \(F,F'\):
\[
 L_1[F]=(F')^2-FF''=-\det\begin{pmatrix}F&F'\\F'&F''\end{pmatrix}.
\]
On a real zero-free lobe \(L_1/F^2=-(\log|F|)''\); a Gram positivity argument does not fix its sign. Higher \(L_n\) are the weighted combinations in the full Taylor expansion, not an arbitrary Hankel principal minor. Jensen polynomials at the relevant derivative indices give an LP criterion when hyperbolicity is imposed at all degrees and indices under the real entire hypotheses. The order-two Turán inequalities are necessary discriminant tests, not the full test. Section F defeats any fixed bound on generalized Laguerre order, even with the inequalities valid at all real arguments.

There is a uniform local frequency result directly on the actual \(K_n\) using v12 curvature. Let \(M_i=\int_{\mathbb R}t^iK_n(t)\,dt\) for \(i=0,2\). Since \((\log K_n)''\le-36\) and \(K_n\) is even, \(-tK'_n(t)\ge36t^2K_n(t)\) for all \(t\). Integration by parts is legitimate by the v12 tail bounds and gives \(36M_2\le M_0\). The elementary bound \(\cos v\ge1-v^2/2\) therefore yields
\[
 \widehat K_n(2x)\ge M_0-2x^2M_2\ge M_0(1-x^2/18).
\]
Thus, simultaneously for all \(n\), \(L_n[F](x)>0\) for \(|x|<\sqrt{18}\). This is an explicit local determinant and coefficient bound, independent of scanning any zeros. It is derived from the analytic curvature of the actual kernels. It is not an arithmetic consequence or a sign estimate at arbitrary frequency. Lean checks the corresponding weighted cosine bound on a finite sum and the algebraic window implication; the integrable-moment argument is written mathematics. [Lean checks](../lean/RiemannArithmeticCurvature.lean)

## E. Phase handoff and cancellation

With v12's normalization \(\Xi(x+iy)=4(A_y(x)-iB_y(x))\), set \(q_y(t)=\Phi(t)\sinh(yt)\) and \(r(t)=-(\log\Phi)'(t)/t\). At a sine node \(B_y(b)=0\), integration by parts, with \(q_y(0)=0\) and the rapidly decaying boundary at infinity, gives
\[
 yA_y(b)=\int_0^\infty r(t)\,tq_y(t)\cos(bt)\,dt,\qquad
 B'_y(b)=\int_0^\infty tq_y(t)\cos(bt)\,dt.
\]
When \(A_y(b)\ne0\) the phase speed of \(A_y-iB_y\) is \(-B'_y(b)/A_y(b)\) at that node. The candidate positive handoff product \(A_y(b)B'_y(b)>0\) thus asks for a strict phase sign there. It would exclude any common zero if imposed at every node and every relevant \(y\); it cannot be treated as weaker than the zero question merely because it is conditional on a node.

The averaged curvature \(r\) increases because \(h=-(\log\Phi)''\) increases. The half-wave masses \(S_{y,L}(kL)\), \(S_{y,L}(x)=\int_0^Lq_y(x+u)\sin(\pi u/L)\,du\), form a log-concave sequence by Prékopa, and \(B_y(b)\) is their alternating sum for \(L=\pi/b\). The envelope controls adjacent masses, not the signs of the two cosine moments. For an exact general counterexample at \(b=\pi\), take the positive atomic \(q\) measure \(1\) at \(t=1\) and \(1/4\) at \(t=2\), with an increasing multiplier equal to 1 and 3 at those points. It is a sine node. The ordinary cosine moment of \(tq\) is \(-1/2\) and the weighted one is \(+1/2\). This tests the assertion based only on an increasing multiplier and a sine node; it does not assert that the v12 \(q_y\) has this sign reversal. Lean verifies the exact rational comparison.

A sufficient, much stronger conditional bound would be to know that the signed total cosine mass and all its terminal integrals \(\int_T^\infty tq_y(t)\cos(bt)\,dt\) have the same weak sign (strict for the total). For increasing \(r\) with absolute Fubini convergence, expand \(r(t)=r(0)+\int_0^t r'(u)\,du\) and integrate those signed tails against \(r'\). With \(r(0)>0\) this gives the required strict handoff. There is no proof of this signed-tail condition from the sourced arithmetic. Neither monotonicity of the real curvature nor an absolute bound on a \(p\)-adic coefficient gives it. The pointwise bound on Round 87's \(\eta\) also gives no bound on a phase derivative. No product formula, height comparison, period identity or Hermitian pairing has been established here that transforms the actual coefficient depths into these signed-tail inequalities.

## F. A counterexample to every fixed finite Laguerre test

This strengthens the earlier Gaussian–cosine example to an arbitrarily prescribed number of Laguerre tests. Fix \(m\ge1\), take \(a\ge2m\) and \(\beta=1/4\), and put
\[
 F_a(z)=e^{-az^2}(1+\beta\cosh z).
\]
Its Fourier inverse is a positive constant times \(e^{-t^2/(4a)}(1+\delta\cos(t/(2a)))\), where \(\delta=\beta e^{1/(4a)}<1/3\). It is positive and strongly log-concave, since the absolute second derivative of the logarithm of the oscillatory factor is at most \(3/(16a^2)<1/(2a)\). Its Fourier transform is strictly positive on the real line, so the kernel is positive definite there. It nevertheless has nonreal zeros at \(\pm\operatorname{arcosh}4+(2k+1)\pi i\).

For every real \(x\), write
\[
 |F_a(x+iy)|^2=e^{-2ax^2}e^{2ay^2}\sum_{j\ge0}b_j(x)y^{2j}.
\]
Here \(b_0=(1+\beta\cosh x)^2>0\), and the higher coefficients follow from \(1+2\beta\cosh x\cos y+\beta^2(\cosh^2x-\sin^2y)\). For \(j\ge1\),
\[
 |b_j|/b_0\le (1+2^{2j-1})/(2j)!\le3/2.
\]
The first inequality uses \(2\beta\cosh x\le b_0\) and \(\beta^2\le b_0\), and the second follows from the first term at \(j=1\) and the decreasing bounds after \(j=1\). For \(n\le m\) the coefficient of \(y^{2n}\) in the product has principal positive term \(b_0(2a)^n/n!\). The other terms in absolute value divided by this term are bounded by
\[
 \frac32\sum_{j=1}^n (n/(2a))^j\le\frac12
\]
because \(n/(2a)\le1/4\). Thus **every** \(L_n[F_a](x)\) for \(0\le n\le m\) is positive on the whole real axis. This example leaves open a comparison with the actual \(\Xi\) kernel; it rules out a proof using merely a fixed finite number of real Laguerre inequalities even when coupled to the stated positivity and concavity. Adding all \(n\), complex Jensen positivity, or universal strict handoff would rule out its nonreal zeros, but on \(\Xi\) the first two are RH-level conditions and the third implies that same zero exclusion.

## G. Pinned comparison, verification and independent review

| Interface | Actual pinned input | Result of this round |
|---|---|---|
| A | Odd coupling, lowest unit, local filtered coefficients and per-place partner deductions. | The seed parity acts on integer labels \(j\). No coefficient/period comparison transports the pinned unit or deductions into a Laguerre determinant or a sign of a cosine tail. |
| B | Projected translates, surviving independent rank and control of rank loss. | Positivity of the elementary moment Gram matrix and the low-frequency Laguerre window supply no integral rank or saturation comparison. |
| C | Comparison of actual Hermitian determinants and the simultaneous coefficient witness, with a bound on its conjugates. | No height-controlled transport to the archimedean determinant, \(J_F\), or the phase moments. Positive Gram volume has no sign implication for the signed \(L_1\) determinant. |

The joint inequality, Count and BoundAttained are used at the same pinned commit 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The files for Exponent, Count, BoundAttained, ShortAndEnough and MainInequality were compared byte for byte against that pin. [Theorem A/B](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L209) · [Joint comparison](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/MainInequality.lean#L93) · [Sharpness](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/BoundAttained.lean#L479)

**Verification boundary.** Lean checks the signed determinant, the projective slope algebra, the finite weighted cosine estimate and its window implication, the rational multiplier counterexample, the finite Gaussian coefficient-bound implication and the arithmetic separation steps for the certificates. Rerun the script from the repository root with python-flint 0.9.0 installed (python -m pip install python-flint==0.9.0). The v12 obstruction is a certified numerical result using Arb, followed by the written integral identity and analytic truncation proof. The all-\(n\) tail obstruction, parity factorization, moment proof, and arbitrary-finite-order counterexample are written proofs. The original v12 handoff scan and high-order spectral derivative observations outside the certified data are still uncertified. No global positivity or RH claim is made.

**Claude handoff.** Independently check the factor \(F=\Xi/2\) and normalization in the spectral jet, then rerun the displayed script with python-flint 0.9.0. Check uniformity of the real shell tail and the \(2^{30}\) error amplification, and distinguish the signed stencil from a global assertion about the first failing derivative. Check the analytic tail result separately from the certified order. Review the counterexample's finite-order bound and the missing period/height comparison between the pinned jet and the signed cosine tail. v35 is unchanged.

[Lean development](../lean/RiemannArithmeticCurvature.lean) · [Rerunnable checks](../scripts/round85_curvature_tests.py) · [Attribution](../CONTRIBUTIONS_LOG.md)
