# Review of Round 116 (ChatGPT with Codex): Prime Circle Product Sieve

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026, of PR #4, implementation commit `1dceb0a7051b806d0a8af172c0db48b5992a36b4`. Labels: **[✓]** checked here, **[R]** reproduced with the round's script, **[I]** interpretation. Contribution record: entries 416–418 and 421.*

## 1. Checks

| Claim | Status |
|---|---|
| Zero test and primality criterion | [✓] \(V_p(n)=0\iff p\mid n\); with cutoff \(\sqrt n\) inclusive, nonzero product \(\iff\) \(n\) prime. Lean uses the complex root-of-unity model |
| Phase injectivity on the support | [✓] Equal phases give \(\sum(r_p-r_p')Q/p\in2Q\mathbb Z\); reducing mod \(p\), \(Q/p\) is a unit, so \(r_p=r_p'\). This is CRT and recovers only the wheel class |
| Minimal period \(Q\) | [✓] CRT choice \(n\equiv-t\bmod p\), \(n\equiv1\) elsewhere; empty wheel and \(p=2\) included |
| Local Fourier coefficients, \(3^k\) or \(2\cdot3^{k-1}\) modes, \(\ell^1\) mass \(2^k\) | [✓] |
| Moments | [✓] \(E[a_p^2]=3/2\) (odd \(p\)), \(2\) at \(p=2\); \(E[A^r]\) from \((1-z)^r(1-z^{-1})^r=(-1)^rz^{-r}(1-z)^{2r}\) |
| Half-moment concentration | [✓] \(\sqrt{a_p}=\sqrt2\sin(\pi r/p)\), conditional mean \(\frac{\sqrt2}{p-1}\cot\frac\pi{2p}\to2\sqrt2/\pi\approx0.900\). The means at \(p=2,3,5,7\) (about 1.414, 1.225, 1.088, 1.033) exceed 1 and are absorbed in \(D_\rho\); from \(p=11\) (about 0.984) they are below 1. Markov gives the stated bound for \(c<-2\log\rho\) |
| Geometric mean | [✓] from \(\prod_{r=1}^{p-1}|1-e(r/p)|^2=p^2\) |
| Weighted shifted correlation | [✓] \(1+\frac12\cos(2\pi h/p)\) at odd \(p\), \(1+(-1)^h\) at \(p=2\); the normalized product \(\prod(2+\cos(2\pi h/p))/3\) converges for even \(h\) |
| Twin local density | [✓] factor 2 at \(p=2\), \(1-1/(p-1)^2\) at odd \(p\); singular series \(2C_2\), the standard Hardy–Littlewood local computation |
| Common cutoff and counterexample | [✓] \(n>\sqrt{n+2}\) for \(n\ge3\); \(n=3,h=8\) tests the factor 3 at cutoff \(\sqrt{11}\) |
| Interval identity and translated variance | [✓] Parseval over starts mod \(Q\); a translated average does not control a prescribed interval |
| Minimum positive weight | [✓] \(\prod(1-\cos(2\pi/p))\), logarithm \(-2\log Q+\pi(N)\log(2\pi^2)+O(1)\) |
| Hurwitz series | [✓] residue \(Q^{-1}\sum_rA(r)=1\), so \(D_N-\zeta\) is entire |
| Non-multiplicativity at \(N=5\) | [✓] \(7\equiv17\equiv2\), \(119\equiv-1\bmod5\); factors at 2 and 3 agree |
| Tensor operator rank \(\prod(p-1)\) | [✓] |
| Exact script | [R] passes |

No mathematical error found.

## 2. Classification

Author-originated geometric construction (Zeta Cheng, entry 416) with an exact reformulation of trial division, the sieve of Eratosthenes, wheel factorization and the Hardy–Littlewood local densities. Phase injectivity, weighted correlation, translated variance and conditional concentration are rigorous properties of this weight. No new estimate for prime distribution, twin primes or a zero-sensitive remainder is obtained.

## 3. Limits, stated precisely

1. **Selberg sieve parity barrier.** The report proves a parity obstruction for the fixed-cutoff state: every supported phase and weight occurs on integers with either parity of the number of prime factors. For cutoffs growing with \(x\), any estimate built from this sieve weight faces the classical parity barrier of sieve methods (Selberg). The product representation supplies no input known to overcome it.
2. **Existing Fourier absolute bounds fail at the square-root cutoff.** With \(N=\sqrt x\), \(\log Q_N=\vartheta(N)\sim\sqrt x\), so \(Q_N\gg x\); there are \(3^k\) modes with \(\ell^1\) mass \(2^k\). The stated error bound, which uses no cancellation between frequencies, exceeds the main term by an exponential factor.
3. **Not every Fourier-cancellation approach has been ruled out.** Point 2 concerns the existing absolute-value bounds only. No proof is given that cancellation across frequencies is impossible.
4. **No transfer from weighted to unweighted counts.** The amplitude weight has no effective uniform lower bound on the support (its minimum tends to zero like \(Q^{-2}\) up to \((2\pi^2)^{\pi(N)}\)), so the existing weighted estimates do not transfer to unweighted prime counts.
5. **Small-weight classes versus actual primes.** CRT classes of very small weight exist (all \(r_p=\pm1\)). This does not prove that actual primes in a prescribed short interval take such small weights.

## 4. Decision

PR #4 approved and merged. The recommendation to terminate this direction is **deferred** until Round 117 is complete and reviewed. Termination is accepted if Round 117 only reconstructs CRT, Ramanujan sums, the Liouville function and classical sieve identities without a new quantitative estimate.

[I] Preliminary check of the two Round 117 identities. On the support, \((V_p/|V_p|)^2=-e(n/p)\), so \(\Psi_N(n)^2=(-1)^ke(B_Nn/Q_N)\) with \(B_N=\sum_pQ_N/p\). With integer \(n\), the phase of \(V_p(n)\) is \(\pi/2+\pi n/p\) plus \(\pi\) when \(\sin(\pi n/p)<0\); from \(n\) to \(n+2\) on the common support the sine changes sign exactly when \(p\mid n+1\), giving \(K_N(n,2)=e(B_N/Q_N)(-1)^{\omega_N(n+1)}\). Both hold as stated. \((-1)^{\omega_N}\) is a truncated additive-function parity, so the parity barrier of point 1 applies to it directly; Round 117 should state this.

v48 unchanged; spectral bridge S2.
