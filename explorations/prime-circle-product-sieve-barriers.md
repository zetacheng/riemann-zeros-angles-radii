# What the product does and does not control

## Incomplete intervals

Let \(I=(a,a+H]\cap\mathbb Z\) for integral \(a,H\) and \(\widehat A(t)\) denote the normalized coefficient of \(e(tn/Q)\). For \(H\ge0\) the geometric sum gives the exact expression
\[
 \sum_{n\in I} A_N(n)-H=
 \sum_{t\ne0}\widehat A(t)e(ta/Q)\sum_{j=1}^H e(tj/Q).
\]
If \(\|y\|\) denotes distance to the nearest integer, the absolute error is at most
\[
 \sum_{t\ne0}|\widehat A(t)|\min\{H,(2\|t/Q\|)^{-1}\}.
\]
This uses the sine bound for each geometric sum, so it spends no cancellations across different frequencies. Full periods can also be removed. The remainder has length \(r<Q\), its weight lies between 0 and \(Q\) by positivity and the mean, and the error is at most \(\max(r,Q-r)\), or zero if \(r=0\). In particular the relative error tends to zero when \(Q=o(H)\).

There is also an exact **translated-interval variance** over all starts mod \(Q\):
\[
 E_{a\bmod Q}\left|\sum_{j=1}^H A_N(a+j)-H\right|^2
 =\sum_{t\ne0}|\widehat A(t)|^2
          \left|\sum_{j=1}^H e(tj/Q)\right|^2 .
\]
Orthogonality eliminates distinct frequencies under this average. For \(H=1\) this is the weight variance. Averaging over all starts modulo the wheel does not control a prescribed interval starting near zero, nor give correlation of primality indicators. For shifts the same Fourier argument applied to the periodic pair weight has constant coefficient \(C_N(h)\), with the same issue of scale.

When \(N=\sqrt x\), \(\log Q_N=\vartheta(N)\sim N\) by the prime number theorem, and \(Q_N/x\to\infty\). The complete-period law and the elementary error bounds offer no usable prime asymptotic at this cutoff. In the interval \(1\le n\le x\) the **unweighted** support at \(N=\sqrt x\) counts \(1+\pi(x)-\pi(\sqrt x)\) (for \(x\ge2\)), because every remaining integer except 1 is a prime larger than the cutoff. This is an exact counting identity. The weighted sum counts those same positions with different weights, and its known full-period mean does not determine their magnitudes.

## Parity and amplitude

At a fixed nonempty cutoff the entire tuple, magnitude, phase and spectrum are periodic mod \(Q\). Any supported class \(r\) contains arbitrarily large primes by Dirichlet's theorem on primes in arithmetic progressions. It also contains arbitrarily large semiprimes: choose a prime in class 1 and an independently large distinct prime in class \(r\), then multiply. By adjoining any number of distinct primes in class 1 one can prescribe the positive number of prime factors. Thus every supported phase and weight occurs for both parities of the number of prime factors. This is a precise obstruction for the fixed finite state. It does not assert a universal impossibility for every growing-cutoff estimate. The adaptive cutoff distinguishes primes through the classical least-factor threshold, without a new method for estimating sieve correlations at that threshold.

On a fixed support there is a positive minimum, but there is no uniform lower bound as \(N\) grows. CRT and the local sine minimum give the exact value
\[
 \min_{A_N(n)>0}A_N(n)=\prod_{p\le N}(1-\cos(2\pi/p)).
\]
It is attained at 1 and at all CRT choices of \(r_p=\pm1\). From \(1-\cos(2\pi/p)=2\pi^2p^{-2}(1+O(p^{-2}))\) and summability, its logarithm is \(-2\log Q_N+\pi(N)\log(2\pi^2)+O(1)\), so it tends rapidly to \(-\infty\). Here \(\pi(N)\) means the prime count. A floating-point threshold for the product can confuse such values with exact zeros. [Support concentration](prime-circle-product-fourier-analysis.md)

## Dirichlet series and zero sensitivity

For fixed \(N\), the Dirichlet series of \(A_N\) converges absolutely on \(\Re s>1\) and can be grouped by residue:
\[
 D_N(s)=Q_N^{-s}\sum_{r=1}^{Q_N} A_N(r)\,\zeta(s,r/Q_N).
\]
The classical continuation of Hurwitz zeta shows that the only pole is at 1, of residue 1. Hence \(D_N(s)-\zeta(s)\) is entire. The Mellin transform \(\int_1^\infty(\sum_{n\le y}A_N(n))y^{-s-1}\,dy\) equals \(D_N(s)/s\) in the same half-plane, by integrating each step. These identities expose no poles at zeta zeros of the kind carried by a zeta logarithmic derivative. For comparison, the fixed wheel *indicator* has the finite-prime deletion series \(\zeta(s)\prod_{p\le N}(1-p^{-s})\). The chord weight does not generally have multiplicative coefficients, even after normalizing by \(A_N(1)\). At \(N=5\), take the coprime integers 7 and 17. Each contributes the local ratio \(a_5(2)/a_5(1)>1\), while their product is \(-1\bmod5\) and has ratio 1, with the factors at 2 and 3 unchanged.

These are fixed-cutoff continuations. No uniform analytic limit or zero-sensitive remainder is obtained at growing cutoff. No relation has been proved between this finite Fourier spectrum and the zeros of \(\zeta\). [Research decision](prime-circle-product-research-decision.md)
