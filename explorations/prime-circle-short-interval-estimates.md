# Prescribed intervals for relative phase

Let \(I=(a,a+H]\cap\mathbb Z\) for integer \(a\) and positive integer \(H\). For any \(Q\)-periodic \(f\) with normalized Fourier coefficients, put \(D_H(t)=\sum_{j=1}^H e(tj/Q)\). For \(S_N=\sum_I F\) and \(T_N=\sum_I K_N(\cdot,h)\), use respectively \(f=F,K_N(\cdot,h)\) in
\[
 \sum_I f-H\widehat f(0)=\sum_{t\ne0}\widehat f(t)e(ta/Q)D_H(t),\qquad
 E_{a\bmod Q}\left|\sum_I f-H\widehat f(0)\right|^2
   =\sum_{t\ne0}|\widehat f(t)|^2|D_H(t)|^2.
\]
These follow by Fourier inversion and finite orthogonality. The means are \(\mu_N,\mathscr C_N(h)\). The same identities apply to \(G=F^2\), \(U_0=|F|^2\), \(U_h=|K_N|^2\), and the Round 116 amplitude weight. Their squared norms in this order are \(\delta_N,\delta_N,\Delta_N(h)\) and \(2^{1_{2\in S}}(3/2)^{k-1_{2\in S}}\); those for \(F,K_N\) are \(\delta_N,\Delta_N(h)\). Since \(|D_H(t)|\le r\) at nonzero frequencies with \(r=H\bmod Q\), the corresponding mean-square bounds are at most \(r^2\) times these norms, and can subtract the squared mean. This improves the crude norm-based envelope for pure phase versus amplitude, with no ordering of the actual variances at every length. For \(F\) an additional bound is \(Qr\max_t|\widehat F(t)|^2\), by Parseval on the indicator of \(\{1,\ldots,r\}\). These are translated averages.

For a prescribed start the triangle bound is
\[
 \sum_{t\ne0}|\widehat f(t)|\min\{r,(2\|t/Q\|)^{-1}\}.
\]
For \(F,G,K_N,U_h\) there is also \(2r\le2Q\) from periodicity. At \(N\le c\log H\) with fixed \(c<1\), \(Q\le H^{c+o(1)}\) by the prime number theorem. This gives absolute power saving for \(S_N-H\mu_N\) but need not give the right relative error for its exponentially small mean. For any \(N\le C\log H\), Fourier triangle bounds using \(Q\) and the bound \(O(\log p)\) on the local pure-phase norm need not save a power of \(H\). For \(G\) classical inclusion-exclusion also gives the exact prescribed-interval formula
\[
 \sum_I G(n)=(-1)^k\sum_{d\mid Q}\mu(d)\!\!\sum_{a/d<j\le(a+H)/d}\!\! e(Bdj/Q),
\]
with each inner sum a geometric sum (the \(d=Q\) ratio is 1). This is the twisted wheel expansion; near-resonant frequencies may remain.

## A sparse weighted inclusion-exclusion bound

**Proposition (independently proved quantitative estimate for a signed wheel).** Fix a positive integer \(h\), a real \(A>0\), and let \(2\le N\le(\log H)^A\). Uniformly in the integer start \(a\), for sufficiently large \(H\),
\[
 T_N(a,H;h)=H\mathscr C_N(h)+O_{h,A}(H^{1-\eta_A}),
 \qquad \eta_A=\frac{1}{12(A+1)} .
\]
The same estimate, with \(\Delta_N(h)\) as the mean, holds for the unsigned pair count \(\sum_I U_h(n)\). For the one-point support use \(h=0\). With \(h\) fixed even and \(N\to\infty\) in this range, the error is little-oh of both full-period main terms in modulus. This is a prescribed-interval estimate for the signed pair statistic, including wheels whose periods far exceed \(H\).

**Proof.** Write \(h=pq+d\) locally with \(0\le d<p\). The local ratio equals \(e(d/(2p)) f_p(n)\), where \(f_p=0\) at the excluded endpoints, \(f_p=-1\) at the \(d-1\) permitted wraps for \(d>0\), and \(f_p=1\) elsewhere. At \(d=0\) it is the one-point support. Put \(g_p=f_p-1\), \(\beta_p=\sum_{r\bmod p}|g_p(r)|\), so \(\beta_p=2d\) for \(d>0\) and 1 for \(d=0\). In the unsigned case take \(f_p\) to be the pair indicator, with \(\beta_p=\nu_p(h)\). The global prefactor in the signed case has modulus 1.

For a set \(J\) of primes, averaging \(\prod_{p\in J}g_p(n)\) over a wheel gives the product of local means. On \(I\) the discrepancy from \(H\) times this product is at most \(\prod_{p\in J}\beta_p\): each local CRT pattern is a single residue mod \(\prod_{p\in J}p\), and its count differs from the interval length divided by that modulus by at most 1. Full expansion yields the exact error bound \(\prod_p(1+\beta_p)-1\), improving upon a period-sized bound at \(N\ll_h\log H\), and still saving a power at \(N\le c_h\log H\log\log H\) for sufficiently small \(c_h>0\), by the prime number theorem.

For larger \(N\) truncate after \(R\) chosen primes. Taylor expansion by successive ordered choices gives the exact remainder
\[
 \sum_{\substack{J\subseteq S\\|J|=R+1}}
       \Bigl(\prod_{p\in J}g_p(n)\Bigr)\prod_{p>\max J} f_p(n).
\]
Indeed expand \(1+g_p\) in increasing prime order and stop when the \((R+1)\)-th \(g\) is chosen; smaller unused factors have contributed 1. Because \(|f_p|\le1\), the absolute remainder is bounded by the elementary symmetric sum in the \(|g_p|\). This step also works when a local wrap has \(g_p=-2\). CRT bounds the average of that sum over the full wheel by \(M_1^{R+1}/(R+1)!\), with \(M_1=\sum_p\beta_p/p\); its sum on \(I\) is at most \(H\) times this bound plus \(M_0^{R+1}/(R+1)!\), with \(M_0=\sum_p\beta_p\). The triangle inequality therefore gives
\[
 \left|\sum_I\prod_p f_p-H\prod_p E f_p\right|
 \le
 \sum_{j=1}^{R+1}\frac{M_0^j}{j!}
       +2H\frac{M_1^{R+1}}{(R+1)!}.
\]
Empty sums or truncations beyond the number of primes pose no problem. Here \(M_0\le(\log H)^{A+1}\) eventually, and \(M_1=O_{h,A}(1+\log\log N)\) by Mertens (the harmonic-sum bound \(O_h(1+\log N)\) also suffices). Choose \(R=\lfloor\log H/(4(A+1)\log\log H)\rfloor\). The first sum is \(O(H^{1/3})\), from bounding all powers by the maximal power. For \(J=R+1\), \(J!\ge(J/e)^J\) by integration of \(\log t\). Eventually \(\log(J/(eM_1))\ge\frac12\log\log H\), giving \(M_1^J/J!\le H^{-1/(8(A+1))}\). This proves the stated estimate and the corresponding bounds for \(U_h\). All constants are independent of \(a,N\) in the displayed range.

## Benchmarks and transfer

The weighted proof uses classical CRT inclusion-exclusion with a sparse local modification, and does not improve that method's benchmark. It gives power savings for any fixed polylogarithmic cutoff for relative phase; the cotangent spectrum of the *one-point* pure phase is not needed here. It does not yield the same polylogarithmic-cutoff asymptotic for \(S_N\). For \(N=H^\alpha\) with fixed \(\alpha>0\), the term \(M_0^R\) prevents increasing truncation depth with this argument. It gives no useful signed asymptotic at \(N=\sqrt H\). The classical upper-bound sieve controls the unsigned count at power-scale cutoffs (apply it at \(z=\min(N,H^\eta)\) for a sufficiently small fixed \(\eta>0\)); that upper bound also bounds the signed sum in absolute value and does not resolve the sign cancellation. The relative-phase formula alone provides no improvement on this unsigned benchmark.

Knowing a signed scalar sum alone cannot recover the count. After demodulation, let \(D=\sum_I e(-hB/(2Q)) K_N(n,h)\) and \(U=\sum_I U_h(n)\). The two sign counts are \((U+D)/2,(U-D)/2\). The proposition estimates both because the unsigned estimate is proved separately. For an exact failure of transfer at equal lengths, take \(N=7,h=2,H=13\). The interval \((16,29]\) has starts 17 and 29 on common support, with midpoint counts 2 and 3, so \(D=0,U=2\). The interval \((41,54]\) has \(D=U=0\). Both have the same signed sum and the same length.

There is a full-frequency identity for intervals of length \(H\le Q\):
\[
 \sum_I |f(n)|^2 = Q^{-1}\sum_{t\bmod Q}\left|\sum_I f(n)e(-tn/Q)\right|^2 .
\]
It follows by orthogonality since the interval residues are distinct. For \(F,K_N\) it recovers the respective support count from *all* twisted energies. It gives no estimate of this energy from cancellation at \(t=0\). For positive intervals, identifying actual primes by a shared cutoff also needs all arguments to exceed the cutoff and to be at most its square (with the small boundary cases handled separately). This does not occur in the full polylogarithmic range at arguments of size \(H\).

[Exact bench tests](../scripts/round117_prime_circle_phase.py) · [Research decision](round117-research-decision.md)


## Reproducible finite benchmark

Run `python3 scripts/round117_prime_circle_phase.py --benchmark` for \(a=0,\ h=2\). The pair and support errors below compare with the CRT full-period means. The complex one-point error and its translated variance are displayed numerically; all support and sign counts are exact. Relative errors are divided by the modulus of the corresponding main term.

| \(N,H,Q\) | Wheel single / pair | Signed pair | Actual primes / twins | Absolute errors \((F,K,U_0)\) | Relative errors \((F,K,U_0)\) | Translated variance of \(F\) |
| --- | --- | --- | --- | --- | --- | --- |
| 5, 18, 30 | 5 / 2 | 2 | 7 / 4 | 2.190, 1.400, 0.200 | .685, 2.333, .042 | 2.797 |
| 5, 70, 30 | 18 / 6 | 2 | 19 / 7 | 2.006, .333, .667 | .161, .143, .036 | 2.332 |
| 7, 200, 210 | 47 / 14 | 2 | 46 / 15 | 2.032, .857, 1.286 | .091, .300, .028 | 2.352 |
| 13, 200, 30030 | 41 / 12 | 0 | 46 / 15 | 9.470, 1.259, 2.638 | 1.063, 1.000, .069 | 72.763 |

The direct benchmark uses \(O(k(Q+H))\) modular work (apart from prime/primorial setup) and \(O(Q)\) storage. Variance uses a sliding window over the period; the comparison prime counts use \(O(H\sqrt H)\) trial divisions. The exact tests use cyclotomic reduction on much smaller wheels. These small experiments illustrate the difference between support, signed cancellation, and actual primes. The asymptotic estimate has a separate proof above.
