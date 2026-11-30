# Round 103 — Hurwitz numbers and supersingular sharpness

**Result.** The proposed bounded residual for the odd-layer count is false, even at a fixed inert prime. For the Gaussian model at every odd \(p\equiv3\bmod4\),
\[
 v_p(H_{(p^2)^h-1})-O_p((p^2)^h-1)=h-2\qquad(h\ge1).
\]
At \(p=3\) there is an exact formula for every Gaussian weight and the second sequence \(v_3(H_{4\cdot3^h})-O_3(4\cdot3^h)=h-1\). These deductions use the classical Katz–Chellali congruences. They also distinguish the derivative-index shift, the factorial, and the digit-dependent difference between the floor sum and the smooth slope. The Hurwitz model supplies no partner-truncated certificate for Theorem C.

Baseline is 3875ed6, which contains [Claude's b6 experiment and brief](b6-hurwitz-inert-valuations.md), [review of Round 102](review-round102.md) and v45 at 2ef2236. Upstream arithmetic declarations below are from [Alpöge 5b395ffb](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src). The v45 paper was used as context and is not edited.

## 1. Independent recurrence and period normalization

Put \(\wp(z)=z^{-2}+\sum_{n\ge4}A_nz^{n-2}\), with odd \(A_n=0\). From \((\wp')^2=4\wp^3-g_2\wp-g_3\) obtain \(\wp''=6\wp^2-g_2/2\). The constant coefficient gives \(A_4=g_2/20\). The \(z^2\) coefficient has zero coefficient of \(A_6\) after subtraction; the constant term in the first-order equation gives \(A_6=g_3/28\). For each even \(n\ge8\), subtract the terms from the pole on the right:
\[
 ((n-2)(n-3)-12)A_n
 =(n-6)(n+1)A_n
 =6\sum_{\substack{i+j=n\\i,j\ge4}} A_iA_j .
\]
Thus \(g_3=0\) leaves only weights divisible by 4. In the Laurent expansion of the lattice function, \(A_n=(n-1)G_n(\Lambda)\) with \(G_n(\Lambda)=\sum_{\lambda\ne0}\lambda^{-n}\), obtained by expanding each regular summand of \(\wp\).

Use \(B_n=n!G_n(\Lambda)=n(n-2)!A_n\), the Bernoulli–Hurwitz normalization in Bannai–Kobayashi §5. For the Gaussian model \(Y^2=4X^3-4X,\ dz=dX/Y\), the real half-period is
\(\int_1^\infty dx/\sqrt{4x^3-4x}=\int_0^1 dt/\sqrt{1-t^4}\).
Consequently \(\Lambda=\varpi\mathbb Z[i]\) for Claude's \(\varpi=2\int_0^1 dt/\sqrt{1-t^4}\), and the classical \(H_n=B_n/2^n\) satisfies
\[
 G_n(\mathbb Z[i])=(2\varpi)^n H_n/n!.
\]
The recurrence gives \(H_4=1/10,\ H_8=3/10,\ H_{12}=567/130\) exactly. At odd primes \(B_n\) and \(H_n\) have equal valuations. Katz's 1975 normalizations and the invariant-differential convention can be compared through the common Laurent coefficient \(A_n\). [Katz, The Congruences of Clausen–von Staudt and Kummer for Bernoulli–Hurwitz numbers, definitions (3)–(10)](https://web.math.princeton.edu/~nmk/old/congKlvS.pdf) · [Bannai–Kobayashi §5](https://arxiv.org/html/0804.4338v3#S5)

### Reproduction and larger search

Claude's original script was rerun. The independently derived weight-indexed recurrence agrees at all 150 Gaussian rational values and all ten valuation rows, including the three split diagnostics. The complete inert distributions through weight 600 are as follows.

| \(p\) | Counts by residual, \(n=4,8,\ldots,600\) |
| --- | --- |
| 3 | \(-1:46,\ 0:78,\ 1:20,\ 2:5,\ 3:1\) |
| 7 | \(-1:14,\ 0:85,\ 1:48,\ 2:3\) |
| 11 | \(-1:6,\ 0:120,\ 1:22,\ 2:2\) |
| 19 | \(-1:2,\ 0:139,\ 1:8,\ 2:1\) |
| 23 | \(-1:2,\ 0:144,\ 1:4\) |
| 31 | \(-1:1,\ 0:143,\ 1:5,\ 2:1\) |
| 43 | \(-1:1,\ 0:147,\ 1:2\) |

Through weight 2400 and odd primes at most 499, filtering by the exact quadratic character gives Gaussian residuals from \(-1\) to \(4\). The only two outside the old interval are \((p,n,v_p,O_p)=(3,972,368,364)\) and \((3,1620,610,606)\). The \(-7\) model has range \([-1,6]\), with 41 exceptions to the upper cutoff 3. Its maximum at \((3,1458)\) is \(552-546=6\). These are exact rational computations. The Gaussian range through 2400 is a finite check. The all-weight falsification below is separate. [Reproduction and optional CSV diagnostics](../scripts/round103_hurwitz_sharpness.py)

## 2. Classical congruence and an all-prime lower bound

Use an odd good inert \(p\), \(q=p^2\), \(\gamma_p=p/(q-1)\), \(u=n-2>0\). Take \(b\in\mathcal O_K\) prime to \(p\). The Katz–Chellali quantity in the conventions of Bannai–Kobayashi §5 is
\[
 \mathcal L_b(u)=
 \frac{(1-b^{u+2})(1-p^u)}{\gamma^u p^{\lfloor\gamma_p u\rfloor}}
 \frac{B_{u+2}}{u+2}.
\]
Here \(\gamma\) is a Witt-ring unit related to the \(p^2\)-Frobenius \([-\epsilon p]\) by
\(\gamma^{q-1}=-\epsilon^{-1}q!/[p^{p+1}(q-1)]\). This \(\gamma\) is distinct from \(\gamma_p\) and Euler's constant. Katz's theorem gives integrality of \(\mathcal L_b\). Chellali gives congruence modulo \(p^{j+1}\) for increments \(p^j(q-1)\) when \(u\not\equiv0\bmod(q-1)\), and for \(\mathcal L_b(u)/u\) when \(u\equiv0\bmod(q-1)\) and \(u\ne0\). In particular those progressions may be checked for a unit from one seed when \(j=0\). Both curves have CM by the full maximal order over \(K\). Their indicated models are integral at odd \(p\), with discriminants 64 and \(-343\). For the global integral-coefficient hypothesis in the cited short-model statement, replace \(X,Y\) of the \(-7\) model by \(4X,8Y\), giving \((g_2,g_3)=(140,392)\) and differential one half of the original. This replaces \(B_n\) by \(2^nB_n\), preserving every odd-prime valuation and the unit seed tests. At the primes in question the scaling is by a unit. [Katz, Divisibilities, Congruences and Cartier Duality, Thm. 3.11](https://web.math.princeton.edu/~nmk/old/divcongCartier.pdf) · [Chellali, JNT 36 (1990), Thm. 1.1](https://www.sciencedirect.com/science/article/pii/0022314X9090110D) · [Bannai–Kobayashi Thms. 5.1, 5.2, 5.8](https://arxiv.org/html/0804.4338v3#S5)

Pick \(b\) lifting a generator of \(\mathbb F_q^\times\) with \(v_p(1-b^{q-1})=1\). One can change a lift by \(p\) because the derivative of \(b^{q-1}\) is a unit modulo \(p\). If \(q-1\nmid n\), \(1-b^n\) is a unit. Otherwise \(v_p(1-b^n)=1+v_p(n)\) by the binomial expansion in this unramified local field at odd \(p\). Since \(1-p^u\) is a unit, the residual has the exact decomposition
\[
 \begin{split}
 v_p(B_n)-O_p(n)
   &=\lfloor\gamma_p(n-2)\rfloor-O_p(n)+v_p(\mathcal L_b(n-2))+e_p(n),\\
 e_p(n)&=\begin{cases}v_p(n),&q-1\nmid n,\\-1,&q-1\mid n.\end{cases}
 \end{split}
\]
The valuation of zero can be read as infinity here. The residual in the question \(v_p(U_{p,n})\) is the left side for Gaussian \(H_n\).

This proves a **uniform one-unit lower bound** for these models. In the first case \(O_p(n)\le\gamma_p n\), and \(0<2\gamma_p<1\), so the floor contributes at worst \(-1\). In the second case \(\gamma_p n\) is an integer and \(O_p(n)<\gamma_p n\), by the positive infinite tail of the geometric series. Thus \(\lfloor\gamma_p(n-2)\rfloor\ge O_p(n)\), and the Euler loss is at most 1. Therefore \(v_p(B_n)-O_p(n)\ge-1\). This argument gives a lower bound even without evaluating a residual unit.

The odd-layer floor has an exact digit description. For base-\(q\) digits \(d_j\) of \(n\),
\[
 O_p(n)=\gamma_p\big(n-\sum_jd_j\big)+\sum_j\lfloor d_j/p\rfloor .
\]
Sum \(\lfloor n/(p q^j)\rfloor=p\sum_{k>j}d_k q^{k-j-1}+\lfloor d_j/p\rfloor\) to prove it. Hence \(\gamma_p n-O_p(n)\) depends on the full base-\(q\) digit string. It need not be bounded, even for \(p\nmid n\).

## 3. Exact sharpness on residue classes and unbounded deviation

**Gaussian seed at every odd inert \(p\).** Write \(T=1/\sqrt{\wp(z)}\) with leading term \(z\), so the differential equation gives
\[
 z=\ell(T)=\sum_{k\ge0}\frac{\binom{2k}{k}}{4^k(4k+1)}T^{4k+1}.
\]
For \(p\equiv3\bmod4\) and \(a=v_p(4k+1)\), Legendre's carry formula for \(\binom{2k}{k}\) shows that every odd \(j\le a\) contributes one carry. Indeed \(k\bmod p^j=(3p^j-1)/4>p^j/2\) in that case, and for even \(j\le a\) the residue is \((p^j-1)/4\). Thus the \(T^{4k+1}\) coefficient has valuation at least \(-\lfloor a/2\rfloor\). Since \(4k+1\ge q^{\lfloor a/2\rfloor}\), rescaling by a root \(\pi\) of \(X^{q-1}-p\) gives an integral series \(\ell(\pi T)/\pi\), reducing to \(T+cT^q\) with \(c\ne0\). For a term above degree 1, equality in the estimate occurs only at \(4k+1=q\), where the carry count is exactly one. In the inverse scaled series the \(Z^q\) term reduces to \(-cZ^q\). Consequently the coefficient of \(Z^{q-3}\) in the scaled Laurent series \(\pi^2\wp(\pi Z)\) reduces to \(2c\ne0\). This means \(v_p(A_{q-1})=-1\), so \(v_p(B_{q-1})=v_p((q-1)!)-1=p-2\).

For the seed \(n=q-1\), \(u=q-3\) and \(\lfloor\gamma_p u\rfloor=p-1\). The Euler loss at \(n=q-1\) is 1, so \(\mathcal L_b(q-3)\) is a unit. Since \(u\equiv-2\bmod(q-1)\) is nonzero, Chellali propagates this unit to every positive Gaussian weight divisible by \(q-1\). Therefore
\[
 v_p(H_n)=\lfloor\gamma_p(n-2)\rfloor-1=\gamma_p n-2
       \qquad ((q-1)\mid n,\ n>0).
\]
Set \(n=q^h-1\). Its \(h\) digits are all \(q-1\), and the digit formula gives \(O_p(n)=\gamma_p n-h\). Thus the residual is exactly \(h-2\). Every weight in this counterexample is a \(p\)-adic unit. It disproves fixed-\(p\) boundedness even after deleting the explicit factor \(v_p(n)\). For example \((p,n)=(3,9^6-1)\) has residual 4 outside the finite scan.

**All Gaussian weights at \(p=3\).** The class \(n\equiv0\bmod8\) is covered by the previous result. For \(n\equiv4\bmod8\), take \(b=1+i\), primitive modulo 3 with \(b^8=16\). The seed \(H_4=1/10\) gives \(\mathcal L_b(2)\) a unit. Chellali propagates it along \(u\equiv2\bmod8\), giving
\[
 v_3(H_n)=v_3(n)+\lfloor3(n-2)/8\rfloor\quad(n\equiv4\bmod8).
\]
For \(n=4\cdot3^h\) the odd-layer sum is \((3^{h+1}-1)/2\), by summing the odd geometric floors for even and odd \(h\). The displayed floor is that integer minus one. This proves residual \(h-1\) and exactly predicts the point \(n=972\).

**What is established.** This is a new deduction in this research series from the cited classical congruences and a direct Laurent seed calculation. No priority claim is made for the closed formulas themselves. The literature gives the smooth lower slope with Euler-factor corrections and congruences on the resulting residual. The proposed *two-sided floor-based* \(O(1)\) is false. In general the upper bound for \(v_p(\mathcal L_b)\) on classes lacking a unit seed has not been determined here. Neither fixed-\(p\) growth nor the uniform lower bound controls the weighted sum of residuals over the growing set of comparison places. For the explicit Gaussian counterexample sequences the single-prime weighted discrepancy grows logarithmically in the weight. It does not by itself rule out the original global \(O(B)\) budget for a different certificate.

## 4. Model extensions with fixed differentials

**Discriminant \(-7\).** Take \(y^2+xy=x^3-x^2-2x-1\) with invariant differential \(dx/(2y+x)\). Substituting \(Y=2y+x,\ X=x-1/4\) gives \(g_2=35/4,\ g_3=49/8\), \(g_2^3-27g_3^2=-343\) and \(j=-3375\), the maximal-order CM invariant for \(\mathbb Q(\sqrt{-7})\). Use \(B_n=n!G_n(\Lambda_7)\), with no Gaussian \(2^{-n}\) factor. The exact recurrence gives \(B_4=7/2,\ B_6=63/2,\ B_8=735/2,\ B_{18}=179189931375/2\). At 3, \(b=(1+\sqrt{-7})/2\) satisfies \(b^2=b-2\), has order 8 modulo 3 and \(1-b^8=3(5+b)\). Thus \(B_8\) seeds a unit on \(n\equiv0\bmod8\), giving \(v_3(B_{9^h-1})-O_3(9^h-1)=h-2\) here as well. For \(n=2\cdot3^h\), use \(B_6\) for odd \(h\) and \(B_{18}\) for even \(h\ge2\). The first gives a unit at \(u\equiv4\bmod8\). The second gives a unit for \(\mathcal L_b(u)/u\) at \(u\equiv0\bmod8\), and \(v_3(u)=0\) on the tested sequence. Both give \(v_3(B_n)=h+\lfloor3(n-2)/8\rfloor\). Here \(O_3(n)=\lfloor3n/8\rfloor\), so the residual is \(h-1\) for odd \(h\) and \(h\) for even \(h\). The low-weight model is substantially smaller than any upstream admissible datum. [Curve 49.a4 with the same minimal Weierstrass model](https://www.lmfdb.org/EllipticCurve/Q/49/a/4) · [Katz–Chellali congruences](https://arxiv.org/html/0804.4338v3#S5)

**An interior critical point.** In the two class-number-one fields write \(\Lambda=\omega_K\mathcal O_K\) with real \(\omega_K>0\) attached to the model differential. Let \(w=|\mathcal O_K^\times|\) and, for \(w\mid n\), let \(\psi_n((a))=\bar a^n\). This character has finite conductor one. Its absolute weight is \(n\), so \(s=1,\ldots,n\) are the critical integers and \(L(s,\psi_n)=L(s-n/2,\psi_n N^{-n/2})\) in the unitary convention. The edge \(s=n\) gives
\[
 B_n=w n!\,\omega_K^{-n}L(n,\psi_n).
\]
For \(a=n-s\), \(A=\operatorname{area}(\Lambda)/\pi\), the exact interior normalization is
\[
 \Gamma(s)(2\pi/\sqrt{|D_K|})^a\,\omega_K^{-n} L(s,\psi_n)
 =\frac{\Gamma(s)}w\,A^{-a}\,e^*_{a,s}(0,0;\Lambda).
\]
This follows by scaling the Eisenstein–Kronecker series \(e^*_{a,s}=\sum_{\lambda\ne0}\bar\lambda^{a+s}|\lambda|^{-2s}\) in its absolutely convergent region \(2s-n>2\), and by analytic continuation at other critical points. For example \(n=8,s=7\) is interior, absolutely convergent, and normalized algebraic by Corollary 2.10. Its gamma factor is \(6!\), and there is one area correction from \(a=1\). At the edge the gamma factor is \((n-1)!\), while \(B_n\) includes an extra \(n\). That extra factor is visible in the local valuation decomposition. No transfer of the one-variable Katz–Chellali congruences to this interior quantity was found. [Bannai–Kobayashi, Cor. 2.10–2.11](https://arxiv.org/pdf/math/0610163)

**An exact tame twist with fixed period.** For the Gaussian curve fix the primitive quadratic ray character \(\eta\) of conductor \((3)\) induced by the quadratic character of \(\mathbb F_9^\times\). It is trivial on the four Gaussian units. At comparison primes \(7,11,19\) the conductor is tame and prime to the prime. For \(4\mid n\), group the lattice sum by residues and differentiate the shifted \(\wp\) series \(n-2\) times. The normalized edge value with the same period as \(H_n\) is
\[
 H_n(\eta)=\frac{w n!}{(2\varpi)^n}L^{(3)}(n,\psi_n\eta)
 =\frac{n}{(2\cdot3)^n}
   \sum_{r\in(\mathbb Z[i]/3)^\times}
        \eta(r)\wp^{(n-2)}(\varpi r/3).
\]
The factors shown are the same complex period, the factorial, and the conductor dilation \(3^{-n}\). No Gauss division is involved in the residue expression. In a Fourier re-expression with additive character \(r\mapsto e^{2\pi i\operatorname{Tr}(r)/3}\) the quadratic Gauss sum is \(3\): its trace buckets have signed counts \(2,-1,-1\). Thus that correction is a unit at the tested primes.

At \(n=4\) the two unit orbits are represented by 1 and \(1+i\); their \(x^2\) coordinates are \(1+2\sqrt3/3,\ 1-2\sqrt3/3\), by the 3-division polynomial \(3x^4-6x^2-1\). The positive real point has \(x>1\) and fixes the sign. Their characters are \(+1,-1\). Using \(\wp''=6x^2-2\) gives \(H_4(\eta)=8\sqrt3/81\). In general the derivative can be computed by iterating \((4x^3-4x)\partial_x^2+(6x^2-2)\partial_x\). The script checks 15 weights through 60. The three residual ranges are \([0,2]\), \([0,1]\), \([0,0]\), respectively. These are exact finite examples only. The fixed inert modulus and order-two character violate the original disjoint-conjugate support and \(m\)-fold power conditions. Neither these values nor the interior normalization compare conjugates of an actual common multiplier. [Original tame definition, LevelAndTwists](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/LevelAndTwists.lean#L279-L317) · [Exact residue-orbit tests](../scripts/round103_hurwitz_sharpness.py)

**Scope of the classical literature.** Katz's 1975 paper identifies the Bernoulli–Hurwitz normalization and the congruences controlling the classical denominators. The specific supersingular slope used here is the later Cartier-duality theorem, with Chellali's improvement used for the exact unit propagation. Honda's formal-group theory explains the degree-\(p^2\) term and Lubin–Tate description. The direct Laurent seed above computes one specific unit that the height statement alone would not give. Coates–Wiles relate elliptic units and logarithmic derivatives, with their interpolation (3) and Theorem 18 at one prime above a split rational prime, excluding 2, 3 and bad reduction in their setup. Those results supply neither a paired supersingular upper bound at off-edge weights nor a tame common-multiplier estimate. In Bannai–Kobayashi's Eisenstein–Kronecker theory, the algebraicity statement applies to the interior and torsion expressions above. Their ordinary integrality and interpolation hypotheses in Cor. 2.17 and Thm. 3.11 are separate from the supersingular coefficient examples. No general upper bound for the residual in the interior or twisted family was verified. [Honda, Formal groups and zeta-functions, Thms. 2, 3 and 5](https://ir.library.osaka-u.ac.jp/repo/ouka/all/8997/ojm05_02_05.pdf) · [Coates–Wiles, On p-adic L-functions and elliptic units, §1](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/4469043119AAC5B6C5D298A18D059696/S1446788700011459a.pdf/on_padic_lfunctions_and_elliptic_units.pdf) · [Bannai–Kobayashi, §§2–4](https://arxiv.org/pdf/math/0610163)

## 5. Chowla–Selberg and the jet scale

For a class-number-one model let \(y=\sqrt{|D_K|}/2\) be the imaginary part of a basis ratio \(\tau\), and \(\Delta_{\Lambda}=g_2^3-27g_3^2\) in the given differential. The first Kronecker limit formula applied to
\(\sum' y^s/|m+n\tau|^{2s}=w y^s\zeta(s)L(s,\chi_K)\) yields
\[
 e^{\gamma_{\rm Eul}-L'/L(1,\chi_K)}
 =4 y^2|\eta_{\rm Ded}(\tau)|^4
 =\frac{y^2\omega_K^2}{\pi^2}|\Delta_{\Lambda}|^{1/6}.
\]
Indeed the Laurent constants divided by the common residue \(\pi\) are \(2(\gamma_{\rm Eul}-\log2-\log(\sqrt y|\eta_{\rm Ded}|^2))\) and \(\log y+\gamma_{\rm Eul}+L'/L\). The second equality uses the modular discriminant \(\Delta_{\Lambda}=(2\pi)^{12}\eta_{\rm Ded}(\tau)^{24}/\omega_K^{12}\). In the Gaussian case this gives \(e^{\gamma_{\rm Eul}-\beta'/\beta(1)}=2\varpi^2/\pi^2\), so the *analogue* of the upstream \(\Omega\) for an extension \(E\) of this field is
\[
 \Omega_{\rm G}(E)=\frac{(2\varpi)^2}{\pi\,\mathrm{rd}_E}.
\]
In the \(-7\) model the corresponding analogue is \(7\sqrt7\,\omega_7^2/(2\pi\,\mathrm{rd}_E)\). These equalities compare the square of a period with the normalized area. Neither model's field is one of the original admissible data for the original prescribed congruences. [Kronecker limit input and its use in the pinned Chowla–Selberg proof](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/CM/ChowlaSelberg.lean#L584-L632)

In the actual admissible field, put \(c_{\rm CS}=\gamma_{\rm Eul}-\operatorname{Re}L'/L(1,\chi_K)\). The pinned formula gives \(\operatorname{area}(\mathcal C^\sigma)|\sigma u|^2=\pi e^{c_{\rm CS}}(2\pi/\sqrt d)\) for the specified lattice and its conjugates over \(K\). Hence
\[
 \Omega_E=\frac{\sqrt d}{\pi\,\mathrm{rd}_E}\operatorname{area}(\mathcal C^\sigma)|\sigma u|^2 .
\]
Its place-uniform period correction \(u\), the rank-dependent vacuum root, and the finite level \(M\) are separate pieces. In the pinned jetScale the factor \(\mathrm{periodFactor}\sqrt{2\pi/\sqrt d}/\mathrm{cmPeriod}\) uses the differential and the integral vacuum, whereas the size bound packages
\(\log\Gamma(j+1)+j\log(M/\Omega_E)\). For the Gaussian Hurwitz model the exact size identity is
\[
 \log|H_n|=\log\Gamma(n+1)-n\log(2\varpi)+\log|G_n(\mathbb Z[i])|.
\]
The last term tends to \(\log4\) by dominated convergence on the \(4\)-divisible weights, with error \(O(2^{-n/2})\) from the remaining lattice shells. This dictionary explains the shared factorial and the different period powers. The original multi-embedding coefficient, auxiliary scale and all-conjugate inequality do not follow from the fixed-period size calculation. [CMLattice.chowla_selberg](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/CM/ChowlaSelberg.lean#L696-L743) · [FieldsAndPlaces.bigOmega](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/FieldsAndPlaces.lean#L178-L192) · [TightFrames.jetScale](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/TightFrames.lean#L127-L138) · [AdmissibleData.jetSize](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/AdmissibleData.lean#L269-L283)

**Gamma indices in the actual rank-one pair.** In the [Round 101 character conventions](theorem-c-arithmetic-budget-decomposition.md#character-inventory), moving \(L(z,\chi_\eta)\) to \(L(0,\chi_\eta|\cdot|^z)\) gives \(k=2z\) and \(\kappa_\tau=c_\tau-z\) in the critical CM normalization. At \(\tau\) its gamma factor is \(\Gamma(k+\kappa_\tau)=\Gamma(c_\tau+z)\) and its CM period exponent is \(k+2\kappa_\tau=2c_\tau\), with the accompanying \(\pi^{\kappa_\tau}\) convention. The jet factorial at order \(u=c_\tau-z\) is \(\Gamma(u+1)\). The exact gamma quotient is \(\prod_{j=1}^{2z-1}(u+j)\). The CM period exponent at this embedding is \(2u+2z\). Neither of those discrepancies should be dropped when making local or height comparisons. The displayed dictionary concerns the complex normalization. The ordinary Katz interpolation uses additional Euler, Gauss and \(p\)-adic period factors and is unavailable at the pinned inert comparison primes. [Round 101 normalization and scope of interpolation](cm-special-value-applicability-matrix.md)

## 6. Partner truncation and the zero test

The pinned local contribution for a derivative order \(y\) and place \(\sigma\) is
\[
 s_p(y,\sigma)=\sum_{e\ge1}\frac{1-\chi_K(p^e)}2
  \big(y/p^e-\kappa(\mathrm{placeOfInt}(-p^e)\sigma)\big)_+,\qquad
 S_p=\sum_{\sigma}s_p(\kappa(\sigma),\sigma).
\]
At an inert prime the odd exponents have coefficient 1; at a split prime all vanish; at the ramified prime all positive exponents have coefficient \(1/2\). The partner is moved by \(-p^e\) modulo \(q_1\), with the identity convention when not prime to \(q_1\). The weights depend on the actual places, \(b\) at the sparse \(b\)-places and \(a/x_1\) elsewhere. For \(y\le a\) the term is zero past the prescribed cutoff \(x_1\). Grouping by primes gives \(P_*=\sum_\sigma\mathrm{primeSum}(\kappa(\sigma),\sigma)=2\sum_p S_p\log p\), with the source's finite supporting range. This step includes the ramified and partner-place terms that the Gaussian odd layers omit. [ShortColumns.localPrimeSum and localPrimeSumTotal](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L79-L97) · [Estimates.localPrimeSum_eq_tsum, primeSum_eq_sum_localPrimeSum and sum_localPrimeSumTotal_mul_log_le](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/Estimates.lean#L65-L169)

For the partner-free floor sum, let \(G(n)=\sum_{p,e}w(p^e)\log p\lfloor n/p^e\rfloor\) with \(w(p^e)=(1-\chi_K(p^e))/2\), allowing the ramified term for this analytic calculation. The Dirichlet series of \(G(n)-G(n-1)\) for \(\operatorname{Re}s>1\) is exactly
\[
 \frac{1}{2}\zeta(s)
 \left(-\frac{\zeta'(s)}{\zeta(s)}+\frac{L'(s,\chi_K)}{L(s,\chi_K)}\right).
\]
The divisibility indicator \(p^e\mid n\) introduces the extra \(\zeta(s)\). At any zero of \(\zeta\), even a shared one, it removes a possible simple logarithmic-derivative pole. Omitting the ramified prime adds a controlled Euler correction and leaves this conclusion at nontrivial zeta zeros intact. Thus this floor statistic does not implement the original Mellin pole test. By comparison the Mellin integral of an individual partner ramp is \(q^{-s}\kappa^{1-s}/(s(s-1))\) for \(q,\kappa>0,\ \operatorname{Re}s>1\), from integrating above \(y=q\kappa\). The labelled partner weights remain inside the sum. This transform of one ramp does not prove pole survival for a general weight or for a single fixed finite cutoff. The actual proof uses a separate family of weighted prime-remainder estimates and detection. No natural rank-one Hurwitz construction generating that labelled ramp was found.

The local theorem and explicit valuations above use no pinned Theta Sharpness input. Their scope remains a **Chebyshev-level rank-one model**. The bridge to Theorem C would additionally require the multi-variable allocation and partner couplings, the prescribed tame selector, the same common multiplier at all relevant gauges, and the all-conjugate bound that realizes \(6B-J+P_*<0\). None of these follows from the valuations proved here. In particular the pinned katz_divisibility_limit is an existence statement for a derivative of an allowed integral function, not a uniform upper bound on the coefficient of this one special value. [OneCurve.katz_divisibility_limit](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/OneCurve.lean#L271-L298) · [Round 102 negative-budget audit](round102-paired-nonvanishing-compression.md)

## 7. Scope and Claude handoff

The main new result of this round is the all-weight falsification of the bounded **floor** residual, together with the explicit closed valuation progressions and uniform one-unit lower bound. The experiments and the cited theorems are stated separately. The Lean module verifies the floor-budget implications and unboundedness from the stated affine lower estimate. It does not formalize the Katz–Chellali or Kronecker-limit inputs, or the Laurent inversion argument. The unresolved direction is a sharp valuation theorem using a smooth, shifted or digit-corrected baseline for actual interior and tame values, with an independent mechanism for the partner ramp. No replacement factor for the original height proof is claimed.

Suggested independent checks for Claude are the gamma index \(n-2\) in the Katz–Chellali theorem, the Gaussian scaled Laurent unit at \(n=q-1\), the exact \(p\)-unit counterexample \(n=q^h-1\), and the area versus differential normalization in §5. The report, experiments and Lean bookkeeping are intended for review. Formal paper integration remains with Claude.
