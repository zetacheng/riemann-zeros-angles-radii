# Round 111 — Structural bottlenecks and long-order remainder extraction

Baseline is Claude's Round 110 review dd1fbe6 on main, following implementation commit 956895db58af54578fb60477ebec47bee7f13580. Upstream pins are Alpöge 5b395ffb49b628e2f373f664a8160f4fbfb7e88c and TauCeti 2a9233e5be32675476ae438bef6f6dd4ba93eb64. V47 remains unchanged. [Round 110 review](review-round110.md)

## Findings

- **The first signed bridge is upstream's mainAmount_sub_add_two_mul_sum_gain.** Local gains already contain the long order \(a\); after prime-power grouping, the signed long remainder enters a size estimate, and is realized in the spanning integral short-vector family. Exact place counting produces \(a[\#\Phi_b(R_{q_0}(x)-R_{q_0}(x_1))+\#\Phi_aR_1(x_1)]\). The short-order contribution alone has disjoint missing support. [Extraction](long-order-prime-remainder-extraction.md) · [Prime-to-volume interfaces](prime-volume-interface-audit.md)
- **Rank loss is favorable in the direction main term and costly in the completion.** Use \(M=M_{\rm dir}\), \(T=m\mathcal R\), \(\delta=1-n/d_T\), \(S=fa(\log b)^4\), \(I=10\log(1+2b^2)fa(\log b)^3\), and \(C=2x_1^2b^2+b\). The explicit source completion theorem gives the sharper retained inequality \((1-\delta)T\le(2-\delta)S+b+2I+\delta(C-M)\). With the same forward index and size inputs, the weaker local condition \(\delta\le1/(3x_1^2b)\) is sufficient for the source's completion absorption. This does not weaken the upstream existence theorem or supply another rank construction. [Derivation](direction-cancellation-and-rank-defect.md)
- **The analytic conversion tolerates any fixed extra power of \(\log b\).** Given the actual scale existence for all sufficiently large integer \(x\) at each small fixed \(\epsilon\), an arithmetic bound \(m\mathcal R\le fa\,O((\log b)^L)\) for fixed \(L\) gives the same zero exclusion. The Mellin poles use the difference of multiplicities. The pinned quadratic-twist nonvanishing in the target box and the real-axis sign condition are essential to the one-sided argument. This is a conditional precision result about the input to the analytic proof, not another proof of that input. [Analytic tolerance](minimal-analytic-zero-detection.md)
- **The structural candidates are narrower than the numerical constraints.** Selmer selection gives simultaneous control on rank-one and high-rank projections at compatible twists. Near-spanning must come together with the translate-count bound for the carrying index. The two-sided prime level \(N\)-window is the next concrete target: its lower end cancels the long expected size, while its upper end feeds the spanning/filling theorem at that same level. [Selector and rank](selector-projection-rank-bottlenecks.md) · [Admissibility ledger](admissible-parameter-dependency-ledger.md)
- **Formal graph and mathematical graph have different meanings.** The former walks the pinned theorem proofs and definitions. The latter names the signed rearrangement, actual short-vector realization, and final comparison as separate joins. Type paths can survive when the corresponding theorem is removed in a graph counterfactual. [Extraction workflow](automated-dependency-extraction.md) · [Backward audit](backward-theorem-dependency-graph.md)

## Decision gates

| Gate | Outcome |
| --- | --- |
| 1. Terminal inequality | Source-level reconstruction of New.star_inequality with all intermediate budgets and dimension factors. |
| 2. Backward graph | Explicit functional map with source and proof-expression checks. |
| 3. First long remainder | Long local gain, explicit signed algebraic identity, and realized short span distinguished. |
| 4. Cancellation | Exact rearrangement of the explicit-cost source estimate, with both rank terms retained. |
| 5. Rank precision | Favorable \(-\delta M_{\rm dir}\), positive \(\delta C\), and factor \(1-\delta\) on the remainder. |
| 6. Admissibility | All record fields listed with derived and choice-dependent variables. |
| 7. Consumers | Major actual consumers traced. Minimal numerical constants across all uses remain unresolved. |
| 8. Slack classification | Numerical precision separated from labelled sparsity, rank parity, level and conductor compatibility. |
| 9. Selector | Exact simultaneous outputs identified, including same-twist compatibility. |
| 10. Projections | Good-range clearing and main-line paired bound are distinct arithmetic outputs. |
| 11. Rank | Near-full span and translate-count budget both enter; completion supplies full dimension. |
| 12. Relaxation | Proved downstream rank-defect relaxation, conditional on the original index and short witnesses. |
| 13. Analytic criterion | Exact smoothing, transform, pole multiplicity, eventual upper-bound quantifier and twist-box conditions. |
| 14. Weaker arithmetic bound | Fixed polylogarithmic and quantified subpower losses suffice under the pinned scale selections. |
| 15. Independent replacement | Unresolved. Rescaling the existing comparisons only recombines the same input. |
| 16. Next bottleneck | Examine the existence and separate necessity of the two sides of the common \(N\)-window. |
| 17. Complete raw graph | Pinned Lean ConstantInfo closure exported with type, proof, definition and kernel-metadata edges. |
| 18. Two graph meanings | Raw anchor reachability and theorem-function paths separated. |
| 19. First prime/volume join | Signed grouping identity, then actual short family. No universal minimal cut theorem. |
| 20. Structure/remainder join | Terminal star_inequality joins the short, rank/carrying and reverse-volume branches. |
| 21. Reproducibility | Two independent traversals on exact pinned oleans, compared byte-for-byte, plus deterministic post-processing. |

**Review handoff.** Check the signs in the normalized cancellation, both roles of the level window, and the \(\epsilon\)-dependent eventual quantifiers in the polylogarithmic tolerance result. Verify the four graph classes of edge and compare representative paths against the source theorem statements. No independent comparison or new global zero restriction is established. Spectral bridge remains S2. [Direct comparison assessment](direct-remainder-comparison-assessment.md) · [Tutorial](tutorial-prime-remainder-to-zero-exclusion.md)
