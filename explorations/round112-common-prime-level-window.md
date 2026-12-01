# Round 112 — Common prime level and long-order short vectors

**Prime-existence slack** for the common norm-prime window on the original eventual families. The qualified interval has log width at least \(W^2\) times the width needed in the pinned prime theorem. This also holds for the two separate end subintervals after fixing the pre-level data, with the same splitting and norm conditions. The root of the present construction's difficulty is the long-order arithmetic normalization and carrying of the realized forward maps. The source short span itself is constructed first through interpolation and ramification.

Baseline is Round 111 implementation f82b673ecd7022b19c1fe501b08d2e376e04c4b0 and Claude review 1f066de. Pinned upstream 5b395ffb49b628e2f373f664a8160f4fbfb7e88c and TauCeti 2a9233e5be32675476ae438bef6f6dd4ba93eb64. The prior rank and analytic slack remain audits of the existing numerical requirements. The dependency graph, v47 and S2 classification are unchanged.

- [Level object and endpoints](prime-level-window-reconstruction.md) · [Logarithmic scales and residual](prime-level-logarithmic-scale-audit.md)
- [Unconditional prime existence and compatibility](prime-level-existence-and-compatibility.md) · [Prime-existence slack checkpoint](prime-level-window-decision.md)
- [Theorem A and the short span](long-order-short-vector-existence.md) · [Arithmetic-to-vector mechanism](theorem-a-arithmetic-to-vector-mechanism.md)
- [Independent construction assessment and falsification](independent-short-vector-construction-assessment.md) · [Tutorial](tutorial-prime-level-and-short-vector-existence.md)

## Decision gates

| Gate | Status and classification |
| --- | --- |
| 1 | Complete, source-level reconstruction. \(N\) is a rational prime and the selected degree-one prime divisors of \((\pi_N)\) have norm \(N\). |
| 2 | Complete, source-level reconstruction. Long-order branching gives the actual \(-\sum_\tau n_\tau\log N\) scalar term. |
| 3 | Complete, source-level reconstruction. The two-sided filling second-moment bound and a separate coarse power bound feed spreading and rank. |
| 4 | Complete, compatibility. The congruence, norm element, principal-level separation, and twist coprimality are recorded. |
| 5 | Complete, upstream theorem. Uniform eventual prime existence for powers of fixed \(q_0d\) and the two-squares norm construction. |
| 6 | Complete, exact expansion with quantitative scale bounds. The leading coefficient varies with \(M\). |
| 7 | Complete, exact width and bounds for relative width and multiplicative span. |
| 8 | Complete, quantitative slack. The applicable short prime windows tile disjoint subintervals across the prescribed window. |
| 9 | Complete, conditional estimate. The explicit slopes and the destination of the extra \(n_a a\max(0,-\Delta)\) term are isolated; shifting outside the prescribed window assumes the other comparison witnesses and budgets. |
| 10 | Complete, prime-existence slack within the original eventual choices. |
| 11 | Complete as a source diagnostic. Both endpoints are sufficient; structural necessity is unresolved and further endpoint optimization was not triggered. |
| 12 | Not triggered. No new out-of-window construction is asserted. |
| 13 | Not triggered as an optimization. The weaker downstream rank inequality does not change the existing filling premises. |
| 14 | Complete as a source diagnostic, structural compatibility. The same stage spaces and normalized maps occur in A(a), A(b), and B. |
| 15 | Complete as a source diagnostic. The regular-family theorem applies after selecting \(D\), for every admissible \(D\). Two-level transport was not triggered. |
| 16 | Complete, source-level reconstruction. The long row enters size and carrying through the same gain normalization. |
| 17 | Complete, source-level reconstruction. Source integrality, shortness, span, and translate/conjugate uniformity have separate inputs. |
| 18 | Unresolved. No independent construction meets transport, colength, and uniform short-span requirements. |
| 19 | Complete for the pinned construction and conditional numerical change. For an independent construction this remains unverified. |
| 20 | Complete. Round 113 should study the long-row pullback colength on the actual forward lattices with the existing source span. |

## Analytic compatibility and review handoff

If the original witnesses are retained and the normalized output is \(m\mathcal R\le fa\,E(x)\), sufficient quantified tolerance is as follows. For each final \(\eta>0\) choose a fixed \(0<\epsilon<\min(1/100,\eta/2)\) and compatible eventual data for every sufficiently large integer \(x\), with \(E(x)\le C(P,\eta,\epsilon)x^{\eta/2}\). Then the same division by \(ma|\Phi_b|\) bounds the leading term in \(R_{q_0}(x)\) by \(\varphi(q_0)LE(x)/m=O_{P,\eta,\epsilon}(x^{-1/2+\eta})\). The original \(x_1\) estimates, interpolation, character decomposition, smoothing and Mellin/Landau continuation remain those of the pinned argument. In particular a fixed polylogarithmic error qualifies by choosing \(\epsilon\) small relative to \(\eta\) and the fixed logarithmic exponent. An arbitrary subsequence or an estimate that has dropped the \(R_{q_0}(x)\) coefficient does not meet this condition. No replacement certificate was propagated through that analytic step.

For the analytic interface, the kernel \(1/n-1/y\) integrates to \(n^{-s}/(s(s-1))\) for \(\Re s>1\). After subtracting the constant and the logarithmic main term the continued transform is \((G_q(s)/s-\Re G_q(1))/(s-1)\), with \(G_q\) the original average of differences of logarithmic derivatives. A pole away from \(0,1\) measures the difference of untwisted and twisted total multiplicities. Equal multiplicities can cancel. The one-sided argument therefore still needs the real-axis sign and the original quadratic-twist nonvanishing selection. The eventual bound is required for each permitted fixed \(d\) in its progression, with constants and thresholds allowed to depend on \(d\). The level audit preserves the full weighted remainder used for that step.
[Pinned analytic reduction](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/OneSidedBound.lean) · [Round 111 criterion audit](minimal-analytic-zero-detection.md)

For Claude's independent review, check the shifted admissible starts against the uniform interval for \(U\), the \(61L/2\) slack in the upper estimate of \(L_-\), the half-gap and \(p=N\) adjustments in the explicit slope, and the distinction between source integrality and target carrying on a local submodule. Run `python3 scripts/round112_prime_level_window.py` and the Lean 4.19.0 build. The Lean file verifies the scale and signed-budget identities; the prime theorem, automorphic constructions and analytic criterion remain pinned mathematical inputs.
