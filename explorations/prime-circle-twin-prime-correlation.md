# Shifted Prime Circle products and twin-prime densities

For \(h>0\) write \(\mathcal T_{N,h}(n)=\mathcal P_N(n)\mathcal P_N(n+h)\). Nonvanishing is equivalent to \(\gcd(n(n+h),Q_N)=1\). On each circle the angular separation is \(2\pi h/p\bmod2\pi\). Avoiding both zero vectors excludes precisely the residues \(0,-h\bmod p\), with one excluded if \(p\mid h\) and two otherwise.

For twins with \(n\ge3\), the common cutoff \(\sqrt{n+2}\) detects primality of both integers. It includes every possible least prime factor of a composite, and \(n>\sqrt{n+2}\), so it cannot reject the smaller prime merely for dividing itself. For general \(h\), the common cutoff is safe whenever \(n>\sqrt{n+h}\); even for pairs of primes it can otherwise reject the smaller one. For example \(n=3,h=8\) tests the factor 3 of the prime 3 at cutoff \(\sqrt{11}\). Using \(\sqrt n\) and \(\sqrt{n+h}\) separately gives the exact equivalence for all \(n\ge2\).

## Unit support and its singular series

By CRT the full-period pair density is
\[
 \Delta_N(h)=\prod_{p\le N}\left(1-\frac{\nu_p(h)}p\right),\qquad
 \nu_p(h)=\#\{0,-h\}\pmod p.
\]
Dividing by \(\delta_N^2=\prod_p(1-1/p)^2\) yields the finite singular product. At \(h=2\) the local factor for \(p=2\) is exactly 2. Each odd factor is
\[
 \frac{1-2/p}{(1-1/p)^2}=1-\frac1{(p-1)^2}.
\]
The product over odd primes converges to the positive constant \(C_2\), since \(\sum_{p>2}(p-1)^{-2}<\infty\). Thus the singular series is \(2C_2\), the usual local correction in the Hardy–Littlewood twin-prime conjecture. These are counts on a full wheel period. They do not imply an asymptotic for actual twin counts. For odd \(h\) and \(N\ge2\), the factor at 2 vanishes, consistent with the exclusion of pairs containing the tested prime 2 from the wheel.

## Exact weighted correlation

The squared-displacement weight is not uniform on the support. CRT and local Fourier orthogonality give
\[
 C_N(h)=E_{n\bmod Q_N}[A_N(n)A_N(n+h)]
 =\prod_{p\le N}\begin{cases}
  1+(-1)^h,&p=2,\\
  1+\tfrac12\cos(2\pi h/p),&p>2.
 \end{cases}
\]
Indeed the linear cosine terms have mean zero. Multiplying two cosines leaves a constant contribution \(\cos(2\pi h/p)/2\); the frequency 2 also survives at \(p=2\), contributing a second half. In particular \(C_N(0)=E[A_N^2]\). For fixed even \(h\), all factors are positive and \(1+\tfrac12\cos(2\pi h/p)=(3/2)(1+O_h(p^{-2}))\) at odd primes. Consequently
\[
 \frac{C_N(h)}{E[A_N^2]}
 =\prod_{2<p\le N}\frac{2+\cos(2\pi h/p)}3
\]
converges to a positive value, while \(C_N(h)\) itself grows exponentially in the number of primes. This normalized weighted product is different from the normalized support product \(2C_2\) for twins. It measures the wheel's chord weights, not the unweighted prime-pair count. [Exact Fourier and support computations](../scripts/prime_circle_product_sieve.py) · [Limits on analytic inference](prime-circle-product-sieve-barriers.md)
