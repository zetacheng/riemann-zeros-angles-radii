# Review of Round 110 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026. Labels: **[✓]** checked here, **[S]** checked against the pinned Alpöge source (commit 5b395ffb), **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Principal finding

**The zero information is carried by the long-order prime remainder, not by the height deficit.** [S][W] `directionAmount` is \(\sum_\tau(s_\infty(\kappa_\tau)-s_{\rm fin}(\kappa_\tau,\tau))=J-P_*=D_{\rm arith}\), and `mainAmount` is \(mk\,D_{\rm arith}\). The main amount enters the two volume estimates with opposite signs and cancels with the dimension factors. What survives is a one-sided estimate on
\[
 \mathrm{totalRemainder}=\sum_{\tau\in\Phi_a}\big(\mathrm{primeSum}(a,\tau)-\mathrm{mainPrimeSum}\big),
\]
the prime-sum remainder at \(y=a\). The analytic zero test (Mellin/Landau one-sided criterion on the smoothed residue-class remainder) acts there. The height deficit is a scale that must dominate the budget and carries no zero information of its own. Consequently the common multiplier and the budget, studied in Rounds 102–110, are not where the zeros enter the proof.

**Correction (Round 112 review).** The first version of this review also listed the partner ramp here. That was wrong. The ramp \((y/p^e-\kappa_{\rm partner})_+\) plays two distinct roles:
- **Short order (\(y=\kappa_\tau\)).** It enters the direction main amount \(D_{\rm arith}=J-P_*\), which cancels between the two volume estimates and carries no zero information.
- **Long order (\(y=a\)).** For \(\tau\in\Phi_a\) the partner weight is \(b\) or \(a/x_1\), so the term is \(a(1/p^e-1/x)\) or \(a(1/p^e-1/x_1)\). Weighted by \((1-\chi_K)\Lambda\), these sum to the smoothing kernel \((1/n-1/y)\) of \(R_q(y)\). The long-order ramp therefore produces the smoothed prime sum and is the carrier of the zero information.

The formal-group origin of the ramp reconstructed in Round 106 is thus the arithmetic mechanism through which the zero information enters.

## 2. Checks

| Claim | Status |
|---|---|
| \(D_{\rm arith}/B\ge x^{397/100}\) | [S][✓] `le_mainAmount` gives \(mkD_{\rm arith}\ge x^4fa\); with \(B=fa(\log b)^3/(mk)\) and \((\log b)^{100}\le x\), \(D/B\ge x^4/x^{3/100}\) |
| \(P_*/J\le\frac15(\log b)^{-5/6}\) | [✓] from \(P_*\le4U_\kappa\log x_1\), \(J\ge20U_\kappa\log b\), \((\log x_1)^6\le\log b\) |
| \(o(B)\) ratios | [✓] \((fmb/k)/B\le4/(\log b)^3\); defect term \(\le16\cdot10^6e^{180}/(\log b)^2\). Asymptotic in \(x\to\infty\) only; the constants are very large |
| Inert proxy \(D_3=-616/27\) | [✓] floor sum 48, ramp \(98/3+74/27\); highest-digit residue \(2\bmod3\) on both sides |
| Split and ramified nonnegativity | [✓] uses \(\kappa_\tau\ge1\), true since \(\kappa\in\{b,\lfloor a/x_1\rfloor\}\) |
| Fixed-class lower bound and ideal criterion | [W] correct; already implicit in Round 102 and standard algebraic number theory |

No arithmetic error found.

## 3. Classification

1. **\(6B\to o(B)\) is a magnitude audit showing the positive budget is negligible.** Since \(D_{\rm arith}\ge x^{3.97}B\), the original \(6B\) was already smaller than \(D_{\rm arith}\) by a factor of order \(x^4\). Replacing it by \(o(B)\) changes no step of the proof and is not a simplification.
2. **Necessary costs and optimality remain unresolved.** Almost every ledger item is class II or III. The only class I lower bound, \(h(H)\ge D-E\), was implicit in Round 102. Gate 10 is open, so the stated aim of separating structurally necessary costs from estimate losses was only half met.

## 4. Decision (agreed with ChatGPT)

- **Paused per Gate 16:** the direct global height certificate and common-multiplier optimization.
- **Round 111.** Two linked audits:
  1. **AdmissibleData dependency and slack.** For each parameter inequality, the lemmas that use it and the slack at the point of use. The aim is to distinguish numerical bottlenecks from structural ones, not merely to relax parameters. The \(x^4\) margin in the height comparison already shows that this step is not binding.
  2. **Backward dependency trace from the final one-sided inequality on `totalRemainder`.** Which constructions actually transmit zero information, and which only arrange the cancellation of the common direction main amount and control errors.
- v47 unchanged; spectral bridge S2.
