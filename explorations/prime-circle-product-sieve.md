# Prime Circle Product Sieve

**Author-originated insight.** Zeta Cheng proposed placing prime circles at a common origin and multiplying the vectors from that origin to the positions of an integer. ChatGPT developed the complex product and its arithmetic, Fourier, spectral and shifted formulations. This study verifies the identities and tests their quantitative scope. [Contribution record, entries 416–418](../CONTRIBUTIONS_LOG.md)

## Geometry and primality

Write \(e(t)=e^{2\pi it}\). On the circle of radius 1, the complex number \(1\) is the common starting point and \(e(n/p)\) has angular coordinate \(2\pi n/p\bmod 2\pi\). Translating the start to zero gives
\[
 V_p(n)=e(n/p)-1=2i e^{\pi i n/p}\sin(\pi n/p),\qquad
 |V_p(n)|=2|\sin(\pi n/p)|.
\]
The vector vanishes precisely when \(p\mid n\), since \(e(t)=1\) precisely for \(t\in\mathbb Z\). The circle radius is fixed, whereas the chord length varies. If \(r=n\bmod p\) is chosen in \(1,\ldots,p-1\), the sine is positive and the chord phase is \(\pi/2+\pi r/p\); at zero the phase is undefined. We use complex multiplication, which multiplies magnitudes and adds phases. The real vector inner and exterior products are different operations.

Let \(S=\{p:p\le N\}\), \(Q=Q_N=\prod_{p\in S}p\), and \(\mathcal P_N(n)=\prod_{p\in S}V_p(n)\). As \(\mathbb C\) has no zero divisors, for every integer \(n\)
\[
 \mathcal P_N(n)\ne0\quad\Longleftrightarrow\quad \gcd(n,Q)=1.
\]
For \(n\ge2\), a composite integer has a prime factor at most \(\sqrt n\): if \(n=ab\) with \(1<a\le b\), take a prime factor of \(a\). A prime \(n\) itself has no factor in this range. Consequently \(n\) is prime exactly when \(\mathcal P_{\sqrt n}(n)\ne0\). At 2 and 3 the empty product is 1. The cutoff includes equality, so squares are rejected, and any prime power of exponent at least two is rejected by its prime base. For arbitrary fixed \(N\), the test only excludes the listed factors and can also exclude a tested prime itself.

Starting with **all** primes up through \(p_k\), the least \(n>p_k\) with nonzero product is the next prime. It exists by infinitude of primes. The next prime passes. Any composite strictly between \(p_k\) and that prime has some prime factor smaller than itself, hence at most \(p_k\), and fails. Skipping a prime in the input can break the argument. Evaluating this criterion by residues is trial division, enumerating forbidden progressions is the sieve of Eratosthenes, and tabulating the surviving residue classes of \(Q\) is wheel factorization. The geometric representation does not supply a new running-time guarantee.

## Positive function, period and phase

Put \(W_N=|\mathcal P_N|^2=\prod_{p\in S}(2-2\cos(2\pi n/p))\) and \(A_N=2^{-|S|}W_N=\prod_{p\in S}(1-\cos(2\pi n/p))\). All factors are nonnegative. Both functions have positive support exactly on the units modulo \(Q\). They are even, whereas \(\mathcal P_N(-n)=\overline{\mathcal P_N(n)}\).

The minimum positive period of all three functions is \(Q\), including \(Q=1\) for the empty product. Certainly \(Q\) is a period. If a candidate positive period \(t\) has some \(p\in S\) with \(p\nmid t\), select \(n\equiv -t\bmod p\) and \(n\equiv1\bmod\ell\) for all other \(\ell\in S\). CRT makes \(n\) a unit and \(n+t\) a nonunit. The zero set alone therefore forces \(p\mid t\) for every \(p\).

On the units, the phase of \(\mathcal P_N\) is \(|S|\pi/2+\pi\sum_{p\in S}r_p/p\bmod2\pi\), using \(1\le r_p<p\). It is injective on these residues: equality gives \(\sum (r_p-r'_p)Q/p\in 2Q\mathbb Z\); reducing modulo each \(p\) forces \(r_p=r'_p\). Thus the phase is uniformly distributed over its *finite set of distinct supported values* under conditional uniform residue sampling. The possible phases lie on a shifted grid of step \(\pi/Q\), not generally at all grid points. Reflection conjugates them. The injectivity recovers exactly the wheel class on the support and gives no information beyond that class about primality at a fixed cutoff. [Fourier and moments](prime-circle-product-fourier-analysis.md) · [Exact small tests](../scripts/prime_circle_product_sieve.py)
