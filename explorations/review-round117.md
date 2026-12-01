# Review of Round 117 (ChatGPT with Codex): Prime Circle Phase Geometry and Short-Interval Correlations

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026, of PR #5, implementation commit `e85ee1262559232a00f0b52779c4d8c278bc1a27`. Labels: **[✓]** checked here, **[R]** reproduced, **[I]** interpretation. Contribution record: entries 412, 416, 422–424.*

## 1. Phase square, CRT decoding, spacing, floor signs

[✓] On the support \(F(n)=i^ke(\ell(n)/2Q)\) with \(\ell=\sum_pq_pr_p\). Since \(q_p(r_p-n)\in Q\mathbb Z\), \(F^2=(-1)^ke(Bn/Q)\). \(B\equiv q_p\not\equiv0\bmod p\), so \(B\) is a unit and \(n\equiv B^{-1}b\bmod Q\) decodes the class; \(r_p\equiv q_p^{-1}b\). From \(r_p=n-p\lfloor n/p\rfloor\), \(F=1_{(n,Q)=1}i^ke(Bn/2Q)(-1)^{L(n)}\). If \(2\in S\), \(q_2r_2=Q/2\) is odd and the other terms are even, so labels are odd and distinct phases are at least \(2\pi/Q\) apart; at \(Q=6\) the labels are 5 and 7. The squared-phase minimum \(4\pi/Q\) for even \(Q>2\) (pair \(\pm1\)) is correct.

## 2. Relative phase and factor parity

[✓] \(r_p(n+h)-r_p(n)=h-pw_p(n,h)\), so the local ratio is \(e(h/2p)(-1)^{w_p}\) for every integer \(h\). This covers several wraps when \(h>p\) and negative \(h\), where \(w_p\) is minus the count in \((n+h,n]\) by the floor convention. Zero endpoints are handled by \(U_h\). \(J_N=\sum_{j=1}^h\omega_N(n+j)\) by interchanging sums. The cocycle and reversal \(K_N(n+h,-h)=\overline{K_N(n,h)}\) hold on the support. The sign is truncated distinct-factor parity (\(m=4\): sign \(-1\), \(\mu=0\), \(\lambda=1\)).

## 3. Midpoint identity and correlation decay

[✓] On common support the endpoint term vanishes, giving \(K_N(n,2)=e(B/Q)(-1)^{\omega_N(n+1)}\). The example \(137,139\) (midpoint \(138=2\cdot3\cdot23\), cutoff \(\sqrt{139}\)) correctly loses 23. Local correlation: of the \(p-2\) supported residues, \(p-d-1\) do not wrap and contribute \(e(d/2p)\), \(d-1\) wrap and contribute its negative, so \(c_p=(p-2d)e(d/2p)/p\). For \(p>2h\), \(|c_p|=1-2h/p\); Mertens gives \(|\mathscr C_N(h)|\sim C_h(\log N)^{-2h}\) and the conditional ratio \((\log N)^{-(2h-2)}\), i.e. exponents 4 and 2 at \(h=2\). [I] The conditional correlation tends to zero: on full periods the midpoint sign is asymptotically unbiased, as expected.

## 4. Fourier coefficients and Parseval

[✓] With \(z=e((1-2t)/2p)\), \(z^p=-1\), \(\sum_{r=1}^{p-1}z^r=(1+z)/(1-z)=i\cot(\pi(1-2t)/2p)\), so \(\widehat\psi_p(t)=-\frac1p\cot\frac{\pi(1-2t)}{2p}\); at \(p=2\), \((-1/2,1/2)\). \(\mu_N=\prod_p[-\cot(\pi/2p)/p]\). \(\widehat G(t)=(-1)^kQ^{-1}c_Q(B-t)\) with the CRT product formula for \(c_Q\). Spectral \(\ell^1\)-norm \(\prod_p2(p-1)/p=2^k\varphi(Q)/Q\). \(\sum_t|\widehat F(t)|^2=\varphi(Q)/Q\).

## 5. Sparse weighted inclusion-exclusion

All steps checked [✓]:
- **Ordered truncation remainder.** Expanding \(\prod_p(1+g_p)\) in increasing prime order and stopping at the \((R+1)\)-th chosen \(g\) gives \(\sum_{|J|\le R}\prod_Jg_p+\sum_{|J|=R+1}\prod_Jg_p\prod_{p>\max J}f_p\) exactly.
- **Local weight \(-2\).** Only \(|f_p|\le1\) is used for the tail factors, and \(|g_p|\) enters through \(\beta_p=\sum_r|g_p(r)|=2+2(d-1)=2d\) (\(d>0\)), or 1 at \(d=0\).
- **CRT pattern discrepancy.** \(\prod_Jg_p\) is periodic mod \(\prod_Jp\); each pattern is one residue, whose count in \(I\) differs from \(H/\prod_Jp\) by at most 1. The discrepancy is therefore at most \(\prod_J\beta_p\).
- **Bound.** Write the error as the truncated part (at most \(\sum_{j\le R}e_j(\beta)\le\sum_jM_0^j/j!\)) plus \(\sum_I\mathrm{Rem}-H\,E[\mathrm{Rem}]\). By CRT independence \(E\,e_{R+1}(|g|)=e_{R+1}(\beta_p/p)\le M_1^{R+1}/(R+1)!\). This gives the stated \(2HM_1^{R+1}/(R+1)!\) plus \(M_0^{R+1}/(R+1)!\).
- **Parameters.** \(M_0\le2h\pi(N)\le(\log H)^{A+1}\) eventually; \(M_1=O_h(1+\log\log N)\). With \(R=\lfloor\log H/(4(A+1)\log\log H)\rfloor\), the first sum is \(H^{1/4+o(1)}\le H^{1/3}\). From \((J/e)^J\le J!\) and \(\log(J/eM_1)\ge\frac12\log\log H\), \(M_1^J/J!\le H^{-1/(8(A+1))}\).
- **Exponent.** The argument gives \(1/(8(A+1))\); the stated \(\eta_A=1/(12(A+1))\) is weaker and holds.
- **Uniformity.** No constant depends on \(a\), or on \(N\) within \(2\le N\le(\log H)^A\).
- **Relative error at fixed even \(h\).** \(|\mathscr C_N(h)|\gg(\log N)^{-2h}\ge(A\log\log H)^{-2h}\), so \(H^{1-\eta_A}=o(H|\mathscr C_N(h)|)\); likewise for \(\Delta_N(h)\).

**Classification.** This is **Brun's pure sieve** applied to a CRT product of bounded local periodic functions with \(\sum_p\beta_p/p\) bounded. The sign plays no role in the method. It is a correct quantitative estimate for this signed wheel statistic and is **not a new theorem on the distribution of primes**. The same argument reaches the classical Brun range \(N\le H^{c/(h\log\log H)}\); the proposition states only \(N\le(\log H)^A\).

## 6. Counterexample

[✓] \(N=7,h=2,H=13\). In \((16,29]\) the starts on common support are 17 and 29; the midpoints 18 and 30 have 2 and 3 distinct tested factors, so \(D=0\), \(U=2\). In \((41,54]\) there is no common support, so \(D=U=0\).

## 7. Prime-power circles and Liouville parity

[✓] \(v_p(n)=\sum_j1_{p^j\mid n}\); interior return counts through \(Y\ge n+1\) give \(\Omega(n+1)\), hence \(\lambda(n+1)\). The text correctly separates this from endpoint support: an all-prime-power chord product through \(Y\ge n+h\) vanishes at every endpoint \(\ge2\), so endpoint support must come from the original wheel. The Dirichlet factors \((1-2x)/(1-x)\) and \(1/(1+x)\) are correct, and the remark on \(\zeta(2s)/\zeta(s)\) at off-line zeros is classical.

## 8. Benchmark and scope

The estimate does not exceed the classical inclusion-exclusion benchmark. The report states that it gives no signed asymptotic at power-scale cutoffs and none at \(\sqrt H\). No polylogarithmic result is extended to those scales.

## 9. Is there a phase-cancellation mechanism worth pursuing?

[I] No new mechanism has been identified. The phase square is an additive character on the units; the relative phase is truncated distinct-factor parity \((-1)^{\omega_N}\), which is exactly the kind of statistic the Selberg parity barrier addresses; and the only quantitative estimate is Brun's pure sieve. The termination criterion set in the Round 116 review is met in substance: Round 117 reconstructs CRT, Ramanujan sums, Liouville parity and classical sieve identities, and its quantitative estimate is an instance of a classical method, with no progress at the square-root scale.

**Recommendation: pause the Prime Circles phase and sieve branch (Rounds 116–117).** Record it as an author-originated geometric formulation with an exact reformulation of classical sieve conditions. Reopen only with a concrete mechanism beyond the Brun range or one that bypasses the parity barrier.

## 10. Attribution

Entries 412 and 416 are preserved verbatim. Entries 422 (ChatGPT, research formulation) and 423 (Codex, proofs, Lean and computation) are correctly attributed. Entry 423's "review pending" is updated by entry 424.

## Verification

- **Exact tests.** [R] `scripts/round117_prime_circle_phase.py` and `--benchmark` reproduce the reported table. The script imports a sibling module, so it fails under `python3 -I` and must be run from `scripts/`.
- **Lean build and axiom audit.** A local build was not possible (the Lean release server is outside this session's network allowlist). The Lean workflow was re-dispatched by the reviewer on the PR head `e85ee12` ([run 46761479617](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46761479617)): build completed successfully. The log contains 637 axiom reports (630 "depends on", 7 "does not depend on any axioms"), all within `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`. The eight new theorems in `RiemannPrimeCirclePhase` each depend on exactly these three standard axioms.

## Decision

No mathematical error found. Approved for merge. The signed-wheel estimate is classified as an instance of Brun's pure sieve, not as a new prime-distribution theorem. v48 unchanged; spectral bridge S2.
