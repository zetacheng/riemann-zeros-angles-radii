# Fourier coefficients of pure phase

Use normalized coefficients with negative exponent. Set \(z=e((1-2t)/(2p))\), so \(z^p=-1\) and \(z\ne1\) for integral \(t\). Summing the geometric progression from \(r=1\) to \(p-1\) gives
\[
 \widehat\psi_p(t)=\frac{i}{p}\frac{1+z}{1-z}
 =-\frac1p\cot\frac{\pi(1-2t)}{2p}.
\]
The coefficient is real, consistent with conjugate reflection. At odd \(p\) it vanishes only at \(t=(p+1)/2\bmod p\). At 2 the coefficients are \((-1/2,1/2)\). They are algebraic, as seen from the root-of-unity formula. If \(a\) is the distance of \(1-2t\) from \(2p\mathbb Z\), the magnitude is at most \(2/(\pi a)\), by \(\cot x\le1/x\) for \(0<x\le\pi/2\). For \(a\le p/2\) it is also \(\gg1/a\), using the sine upper bound and cosine lower bound on \([0,\pi/4]\). Summing over the odd distances shows local Fourier \(\ell^1\)-norm \(\Theta(\log p)\) for growing primes. The largest coefficients occur at \(t=0,1\) and are asymptotic to \(2/\pi\); fixed offsets yield reciprocal odd-integer decay when expressed by distance.

Locally indexed tuples \((t_p)_p\) map bijectively to \(t=\sum_p q_p t_p\bmod Q\) by CRT. Thus \(\widehat F(t)=\prod_p\widehat\psi_p(t_p)\), with no frequency collisions. Its support has \(\prod_{p>2}(p-1)\) frequencies times 2 if 2 is present. Its \(\ell^1\)-norm is the product of the local \(\ell^1\)-norms. For the amplitude weight from Round 116 the support instead uses at most three frequencies per prime, and its global \(\ell^1\)-norm is \(2^k\). The CRT factorization alone gives no exclusion of close-to-zero global frequencies at large \(Q\). Pure phase reduces the normalized second moment to
\[
 \sum_{t\bmod Q}|\widehat F(t)|^2=\varphi(Q)/Q,
\]
by Parseval and \(|F|^2=1_{(n,Q)=1}\), whereas the amplitude second moment grows exponentially in \(k\). The mean of pure phase is \(\mu_N=\prod_p[-\cot(\pi/(2p))/p]\). In particular it is nonzero at fixed cutoff and exponentially small in \(k\).

For the squared phase \(G=F^2\) the full spectrum is
\[
 \widehat G(t)=(-1)^k Q^{-1} c_Q(B-t),\qquad
 c_Q(u)=\sum_{r\bmod Q,\ (r,Q)=1}e(ur/Q).
\]
This follows by the character shift of the wheel indicator. Squarefree \(Q\) gives \(c_Q(u)=\prod_{p\mid Q}(p-1\ \text{if }p\mid u,\ -1\ \text{otherwise})\) by CRT with adjusted unit frequencies. For \(G\), the dominant frequency is \(B\bmod Q\) and the mean is \(1/Q\); for the indicator the same spectrum is centred at 0 and the mean is \(\varphi(Q)/Q\). The Fourier \(\ell^1\)-norm of each is \(2^k\varphi(Q)/Q\), from the local factors. This is an exact classical reduction.

[Interval Fourier estimates](prime-circle-short-interval-estimates.md) · [Exact verification](../scripts/round117_prime_circle_phase.py)
