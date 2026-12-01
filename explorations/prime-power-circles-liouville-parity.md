# Prime-power circles and Liouville parity

The circle at modulus \(p^j\) returns to the start at \(n\) exactly when \(p^j\mid n\). For positive integers \(n\) this gives \(v_p(n)=\sum_{j\ge1}1_{p^j\mid n}\), a finite sum of nonzero terms. For a finite modulus set \(M_Y=\{p^j\le Y:j\ge1\}\) use its product of local phases, extended by zero at excluded endpoints. The period divides \(\operatorname{lcm}(M_Y)\), and the local jump proof works for each modulus without a coprimality requirement. On shared support the product of ratios, after removing \(e((h/2)\sum_{d\in M_Y}1/d)\), is
\[
 (-1)^{\sum_{j=1}^h\,\sum_{d\in M_Y}1_{d\mid n+j}} \qquad (h\ge0).
\]
A power circle adds no endpoint exclusion once the base prime is already tested. It adds a counted wrap at multiples of its modulus. These nested factors are dependent within each prime, so one cannot apply CRT across all prime powers as if they were distinct primes.

For positive \(n+j\le Y\), the inner sum equals \(\Omega(n+j)=\sum_p v_p(n+j)\). This reconstructs the interval Liouville sign by counting returns. A crucial support distinction is that **an all-prime-power chord product through \(Y\ge n+h\) vanishes at every endpoint \(n+h\ge2\)**, because it includes a prime dividing it. Full Liouville signs on actual twin endpoints are instead obtained by keeping the original wheel for endpoint support and independently counting all power-circle returns on the *interior*. For twins take the count at \(n+1\) with \(Y\ge n+1\), giving \(\lambda(n+1)\). This can also be read from the separately defined demodulated integer floor sign using all interior incidence counters, even where the all-power chord phase is undefined. This is a measured parity character, with no asymptotic at twin midpoints proved. Truncating only at \(Y=\sqrt{n+2}\) can miss powers as well as large primes.

Define \(f_N(n)=(-1)^{\omega_N(n)}\) and \(\Omega_N(n)=\sum_{p\le N}v_p(n)\), where the latter uses all valuations at the listed primes. For \(\Re s>1\) each is multiplicative and factors locally. With \(x=p^{-s}\), at tested primes the \(f_N\) factor is \(1-\sum_{j\ge1}x^j=(1-2x)/(1-x)\); the multiplicity sign factor is \(\sum_{j\ge0}(-x)^j=(1+x)^{-1}\). At untested primes both are \((1-x)^{-1}\). Thus
\[
 \sum_{n\ge1}\frac{f_N(n)}{n^s}=\zeta(s)\prod_{p\le N}(1-2p^{-s}),\qquad
 \sum_{n\ge1}\frac{(-1)^{\Omega_N(n)}}{n^s}
  =\zeta(s)\prod_{p\le N}\frac{1-p^{-s}}{1+p^{-s}} .
\]
A modulus cutoff \(p^j\le Y\) instead truncates each local exponent sign at \(j\le\lfloor\log_pY\rfloor\); the local factor sums \( (-1)^{\min(j,\lfloor\log_pY\rfloor)} x^j\). By absolute convergence on \(\Re s>1\), passing to all primes and powers gives the classical \(\sum\lambda(n)n^{-s}=\zeta(2s)/\zeta(s)\). This passage uses Dirichlet coefficients and Euler products.

[Factor incidence proof](prime-circle-phase-jump-arithmetic.md) · [Analytic limitations](round117-parity-and-spectral-barriers.md)
