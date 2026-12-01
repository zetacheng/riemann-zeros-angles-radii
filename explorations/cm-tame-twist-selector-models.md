# Exact CM tame twist models and a local selector

## Fixed curves and normalization

Use (K=mathbb Q(i)) or (mathbb Q(sqrt{-7})), with unit count (w=4,2) respectively. Both have class number one (the imaginary-quadratic Minkowski bound is (2sqrt{|D_K|}/pi<2)). Fix the curves (y^2=x^3+Ax+B) with ((A,B)=(-1,0),(-35/16,-49/32)), the invariant differential (dx/(2y)), and the period lattice (omegamathcal O_K) in one embedding. Write (c_K=2,1) respectively. The first choice thus uses the classical (2arpi) convention for (H_n), and the second uses the invariant-differential period. Let (wmid n), (nge4).

For a split rational prime (q) take one prime ((lambda)mid q), with (N(lambda)=q). The ray group is (G=mathbb F_q^	imes/mathcal O_K^	imes) of order (D=(q-1)/w). The split moduli are squarefree and have support disjoint from their conjugates. Take (q) prime to 14 and the comparison prime (p). Every nontrivial character of (G) has conductor ((lambda)) as a finite-order twist. Order (>m) ensures nontriviality of each of the powers (1,ldots,m), with (m=2) in the computations. The conductor assertion concerns the twist itself. Euler factors or finite types of an additional underlying Hecke character must be treated separately.

For (psi_n((a))=overline a^n) away from ((lambda)), with (eta) pulled back from the ray group, use the imprimitive-by-definition series over ideals coprime to ((lambda)). Its summand at (s=n) is (eta(a)/a^n). For a generator (g) of (G) and (eta(g)=zeta_D^r),
[
 H_{lambda,n}(eta)=rac{w n!}{(c_Komega)^n}L^{(lambda)}(n,psi_neta)
 =rac{w n}{c_K^nlambda^n}
 sum_{j=0}^{D-1}zeta_D^{rj}wp^{(n-2)}(omega g^j/lambda).
]
Indeed each unit orbit of nonzero elements prime to ((lambda)) meets exactly one selected residue class (g^j+(lambda)). In that class the lattice series is the derivative of (wp) times ((omega/lambda)^n/(n-1)!), by absolute convergence and even (n). Thus the trivial Fourier row at this modulus is imprimitive. Division by (n) gives the (Gamma(n)) normalization. There is no (|G|^{-1}) in this forward transform. The dilation is (lambda^{-n}), a unit at (p
e q), of absolute modulus (q^{-n/2}). There is no Gauss sum in this convention. A conversion using a primitive local Gauss sum adds an archimedean factor of modulus (sqrt q) and a (p)-unit, by (	au(eta)	au(eta^{-1})=eta(-1)q) and integrality. Any further comparisons must account for omitted Euler factors.

The derivative is an explicit polynomial (P_n(u)) with (u=x^{w/2}). It is obtained from (x=wp) by applying ( (4x^3+4Ax+4B)partial_x^2+(6x^2+2A)partial_x) exactly ((n-2)/2) times. Invariance under units follows from (wmid n). The degree in (u) is (n/w), with leading coefficient ((n-1)!).

## A restricted selector theorem for these coefficients

At odd good (p
e q), the prime-to-(p) torsion specializes injectively and the nonzero kernel points have integral affine coordinates. The reductions of the (D) coordinates (u_j) are distinct: equal (x) coordinates mean equality up to (pm1), and for the Gaussian curve equal (x^2) means equality up to (pm1,pm i). In the Gaussian case the only possible (x=0) has order two and is absent. Define
[
 t_{p,n}=min_{age1} v_p([u^a]P_n),qquad
 Q(u)=p^{-t_{p,n}}(P_n(u)-P_n(0)),qquad d=degoverline Q.
]
Here (1le dle n/w). The constant cancels for every nontrivial (eta). Every such (eta) therefore satisfies (v_p(H_{lambda,n}(eta))ge v_p(n)+t_{p,n}), including when (pmid D).

Assume (p
mid D). Let (L=operatorname{lcm}{a:amid D, ale m}). If (D>dL), **at each fixed local embedding** there exists a character of order (>m) attaining equality. Otherwise the residue Fourier support of ((overline Q(overline u_j))_j) would have orders dividing (L), so inversion would give periodicity (jmapsto j+L). Each orbit of that translation has size (D/L>d). The nonconstant polynomial (overline Q) cannot take a single value at more than (d) distinct inputs. This uses actual CM torsion coordinates and an algebraic obstruction to restricted Fourier vanishing. It also gives a unit selector if (t_{p,n}+v_p(n)=0), for example at good (p>n). The polynomial fibre bound is Lean-verified. The CM/Fourier application is a written proof.

There is an actual kernel obstruction at the *raw* content. For (K=mathbb Q(i)), (n=4), (p=3), (P_4(u)=6u-2). Every integral torsion class coefficient reduces to the same nonzero constant, so the full family sees a unit when (3
mid D), while **every nontrivial twist at every prime-to-3 ray modulus** has valuation at least one. In the latter claim the residue formula extends to a composite modulus by summing over its unit residue classes, with every evaluated torsion point prime to 3. No conductor enlargement recovers raw depth zero within the nontrivial subfamily. The nonconstant-content theorem addresses the corrected depth, which is one.

## Effective conductor for the one-value model

For fixed (m,n,p,K) let (T) be a power of 4 or 7, respectively, large enough that (T>wdoperatorname{lcm}(1,ldots,m)+1) and larger than the primes in the prescribed fixed level. Here (p) is odd and good, so (p
mid T). The reduced residue class (qequiv1mod T, qequiv-1mod p) gives split primes with (q-1ge T), (p
mid D), and (D>dL). Dirichlet gives existence. Linnik's theorem gives (qll(pT)^{L_0}) with absolute effective constants and an absolute exponent (L_0). This is a bound for one weight and one gauge at a time, for the CM edge models only. It does not bound the conductor of a common selector. [Xylouris, On Linnik's constant](https://arxiv.org/abs/0906.2749)

## Certified computations

Run `python3 scripts/round104_prime_circle_selector.py --json results.json` with SymPy and python-flint available. Gaussian moduli have norms (13,17,29); the (-7) model uses (11,23). The Gaussian brackets are ([a]-[b][i]); the second-model brackets are ([a]+[b][(1+sqrt{-7})/2]). The script constructs their full kernels via exact division maps and checks distinctness and cyclic generation. The degree-two CM endomorphism in the (-7) model uses (r=(-7+sqrt{-7})/8, alpha=(1+sqrt{-7})/2, s=3r^2+A). Its coordinates are (x'=(x+s/(x-r))/alpha^2, y'=y(1-s/(x-r)^2)/alpha^3). Substitution verifies the curve equation, and the map fixes the origin and pulls the differential back by (alpha). The lattice is consequently an (mathcal O_K)-lattice, and class number one gives the stated form. The Gaussian endomorphism is ((x,y)mapsto(-x,iy)).

The local number model uses algebraic lifts of all kernel roots and prime-to-(p) roots of unity in the unramified coefficient extension. It certifies valuations by exact modular arithmetic in an integral polynomial basis. When (pmid D) in the sampled cases, the remaining factor is one (p), and (zeta_p-1) has Eisenstein minimal polynomial. Distinct fractional parts in its power basis exclude cancellation across basis positions. Precision zero means unresolved, not proved zero. Conjugating the algebraic cyclotomic and CM data sends the exponent (r) to (-r) and switches the kernel. Changing the starting torsion generator by an orbit shift only multiplies a row by a unit. The results include split primes as controls, orders of all admissible characters, and valuation minima, maxima, medians, and minimum-attainment fractions at both embeddings. The search reports the first *tested* conductor, with no exhaustive minimality claim. Group order divisible by (p) is marked separately from wild ramification of the twist conductor, which is excluded at the comparison prime.

These are genuine CM ray twists at edge values in fixed imaginary quadratic fields. The growing upstream CM extension, multiple critical pairs, separate local selector and level restrictions, and upstream period normalization are extra inputs. The (Gamma(n)) result is (v_p(H_{lambda,n})-v_p(n)); the optional shifted baseline reported by the script additionally subtracts (lfloorgamma_p(n-2)floor) at inert primes. That baseline is a comparison statistic, not an assertion that the untwisted Katz–Chellali congruence holds for every twist.
