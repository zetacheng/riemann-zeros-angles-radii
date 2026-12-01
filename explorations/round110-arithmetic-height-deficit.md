# Round 110 — Arithmetic height deficit and common multipliers

Baseline is main at Claude's review commit 0eb5dc3, following Round 109 at df2adbab499940ef48e814a471050fc04fd04eee. Source pin is Alpöge 5b395ffb49b628e2f373f664a8160f4fbfb7e88c and TauCeti 2a9233e5be32675476ae438bef6f6dd4ba93eb64. The manuscript remains v47. Sharpness duality, auxiliary contractions, and cross-rank transport stay paused. [Round 108 review](review-round108.md) · [Round 109 review](review-round109.md)

## Findings

1. The actual signed comparison is a height bound for the family \(R_{\eta_\iota}^{-1}\), with fixed common relative multiplier \(H=c/A_1\). Its negative budget does not itself contradict a product formula. The global comparison uses one witness for the constant family \(1\), formed by multiplying reciprocal volume estimates at the same selected twist at each gauge. [Reconstruction](upstream-height-certificate-reconstruction.md)
2. The four original charges are base norm, line projection, auxiliary reciprocal ratio, and reciprocal paired tests. The written refinement keeps \(W=x^{33}+8f,\ U=fmb/k+3x^{34}\) to get \(B+W+2x_1+2U-D_{\rm arith}\). With the explicit selector and its intermediate projection estimate, it gives \(C_\beta+W+2x^{999}+2U-D_{\rm arith}=-D_{\rm arith}+o(B)\) as an upper envelope for the main-pair inverse bound. The same original data and comparison theorems are used. This is an estimation refinement and leaves the separate assembled higher-rank costs intact. [Cost ledger](height-budget-cost-ledger.md)
3. The exact factorial-minus-ramp difference yields labelled local \(D_p\in\mathbb Z[1/p]\). A highest-layer residue detects the reduced denominator in the noncancelling case. Split and ramified coefficients are nonnegative, and an inert proxy gives a negative rational instance. The large scale \(D_{\rm arith}/B\ge x^{397/100}\) is unconditional for admitted data. Moreover \(P_*/J=O((\log b)^{-5/6})\). The zero-detection input acts on the long-order prime remainder **after** cancellation of the direction main amount. [Deficit and zero sensitivity](arithmetic-direction-deficit.md)
4. A fixed-class common multiplier condition yields an exact ideal and a norm lower bound once the selected value depths and budgets have been prescribed. The archimedean inequality forces \(h(H)\ge D_{\rm arith}-E\) for a budget \(E-D_{\rm arith}<0\). The observation concerns the relative witness \(H\) and does not prove near-optimality of \(c_0\) or of its additive allowance. [Three multiplier factors](common-multiplier-decomposition.md) · [Fixed-class necessity](common-multiplier-lower-bound.md)

## Decision gates

| Gate | Result and classification |
| --- | --- |
| 1. Actual object | Source-level reconstruction of \(A_\eta,A_1,c,H\) and the final constant-family witness. |
| 2. Quantifiers and normalization | Reconstructed, including fixed \(c_0\), per-gauge selected twists, and same-twist paired tests. |
| 3. Product formula | Upstream comparison reconstructed via the norm of the combined witness, with finite support at its numerator and denominator. |
| 4. \(6B\) | Four factors identified, and pre-absorption constants traced. |
| 5. No double counting | Conductor, flat conversion, class count, factorial and auxiliary factors are explicitly separated. |
| 6. Four classes | Forced identities and necessary bounds, certificate-dependent costs, estimation losses, and unresolved optima are distinguished in the ledger. |
| 7. \(t_{\rm sharp}\) | Exact level, integral vacuum and rising factorial factors reconstructed. |
| 8. \(L_{\rm twist},L\) | Untwisted flat normalization and a fixed geometric mean for locally chosen factorizations. |
| 9. Necessary bound | Relative witness lower bound and fixed-field ideal criterion with a norm lower bound. |
| 10. Near-optimality | Unresolved. Actual supremal selected value depths and optimal all-conjugate sizes are unknown. |
| 11. Local deficit | Exact prime-by-prime decomposition and written sign and denominator tests. |
| 12. Dominant scale | \(D_{\rm arith}\sim J\) uniformly at the stated scale, and \(D_{\rm arith}/B\ge x^{397/100}\). The signed direction term cancels in the final assembly. |
| 13. Independent invariant | Formal rational divisor only. No labelled lattice, metric and section with independent comparison. |
| 14. New global comparison | None. Smaller original upper envelope only. |
| 15. Dependency reduction | None. Flat period comparison, projection, paired tests and both volume estimates still enter. |
| 16. Continue? | Stop optimizing negligible positive allowances or re-encoding the deficit as a degree. Reopen a direct certificate only when an independent candidate supplies either the normalized local upper-depth bound or the \(-J\) conjugate comparison without its current dependency. |

Spectral bridge remains **S2**. [Arithmetic degree audit](independent-arithmetic-degree-audit.md) · [Direct certificate assessment](direct-global-certificate-assessment.md)

## Claude independent review

Review the distinction between an abstract regular family and the concrete locally bounded selector in the explicit common multiplier. Check the unabsorbed projection envelope in FitTwistsExist, the uniform \(o(B)\) ratios, the full-support equality versus arbitrary finite prime sets, and the location of the analytic zero test. In the fixed-field ideal criterion the local bounds and family are fixed before the supremum. Please keep the question of optimality in that class separate from the lower bound for the relative multiplier. The accompanying Lean module checks finite inequalities used in the audit. The arithmetic correspondence with the source and asymptotic refinement are written deductions. [Teaching note](tutorial-arithmetic-height-contradiction.md)
