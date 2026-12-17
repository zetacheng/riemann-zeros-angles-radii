# T2.3 — Verification and Tier 2 handoff

| Item | Revision |
|---|---|
| RH base | 9068300d01f334ba72d7b1dd9281c25b59b5eef2 |
| Pinned proof | 5b395ffb49b628e2f373f664a8160f4fbfb7e88c |
| PGA Phase I, read-only | 38ff5eaaaea1d01705323da30e4b266217ef3965 |
| Lean 4.19.0 | 6caaee842e94 |
| Mathlib | c44e0c8ee63ca166450922a373c7409c5d26b00b |

- Replayed the new controls with `python3 scripts/t2_3_uniform_source_controls.py`. Seven finite tuple cases matched exhaustive \(2\times2\) witness determinants modulo \(9\) against the independently counted residue row kernels. The unstable candidate, conjugate and core cuts were \(1,1,2\). All nine projector products and reconstruction held over \((\mathbb Z/4)[\zeta_3]\). Prime-power averaging controls passed at \(2,3,5,7\). These controls use exact finite rings and do not evaluate pinned composite lifts.
- `python3 scripts/test_audit_lean_axioms.py` passed both parser regressions. Direct `lake env lean RiemannUniformSource.lean` compiled the four new theorems and reported only `propext`, `Classical.choice` and `Quot.sound` for each. The project-wide build and the source audit use the unchanged Lean toolchain and Mathlib manifest. The full-build verdict and exact totals are reported in the PR verification record.
- Checked the pinned Git blobs and line limits for 12 proof citations and the four Phase I citations in the report. Compared `paper/`, `notes/`, `validation/`, `data/`, `lean-upstream/`, workflows, the Lean toolchain/manifest and all preexisting tracked Lean modules with the authorized base. These checks found no differences. The only Lean changes are the separate module and its Lake registration.
- The four Lean statements are generic determinant-witness lemmas with the pinned row-sum predicate shape. The actual adelic action, threshold submodule, Fourier and ramification projectors, valuation-cut formula, endpoint test, and admissible eigen-datum argument are written proofs. No new upstream module was added, so the pinned upstream cold-probe inputs are unchanged. No actual coefficient or gauge computation on translated composite data was performed.

Independent Tier 2 verification by ChatGPT and Claude is requested. Check the quantifier order of GaugeLe and ColengthDvd, the \(p\nmid N-1\) condition on ramified reduction, the mixed-tuple and Laplace witness arguments, and the precise hypotheses for a character-weighted datum. The status of fixed-observation detection and sharper budgets is given in the report and register. [Report](t2-3-uniform-source-characters.md)
