# Round 141 · Decisions and review handoff

This is a stacked submission. PR #49 remains unmerged at its corrected revision and awaits final review and author authorization. Round 141 uses its cold-verified coefficient identities and the revised written specialization. The authorized main baseline remains `43d534b806d60061ce32a2a2d018250e8d40b29c`, with the upstream pin `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`.

| Task | Decision | Result |
|---|---|---|
| 0. Round 140 reviews | C | Both reviews addressed on PR #49. Its source is byte-identical to the cold-tested source. Final review and authorization remain external. |
| A. Full residual classification | C | Necessary and sufficient local orbit exponent congruences. Global norm-one units realize the complete independent product of local residue factors. |
| B. Heisenberg separation | D | Pinned phase and conjugation give an integral eigenvalue action on signed orbit vectors. Interpolation on inputs does not give two eigenvalues on fixed coefficient rows. |
| C. Integral operator algebra | C | Actual free signed orbit, integral finite-input density and residual simplicity. The implication to fixed-output rank fails. |
| D. Character gap | C | Exact character-difference ideal \(R\) or \(p^{1+\min v_p(\beta_\tau-\alpha_\tau)}R\) for distinct indices, with the claimed cut bound and no assumption of attained projections. |
| E. Actual degenerate pairs | A | For the explicit constant and first-partner indices, both projection ideals are equal and nonzero, the signed-generator minor ideal is nonzero, and its cut is strictly higher. Numerical values and the original fixed pair remain open. |
| F. Genuine strictness | A | The retained Fourier weights in the constant projection ideal and the common first-partner term give a positive valuation gap between the minor and projection product. This works at inert collision and noncollision controls. [Proof](round141-first-partner-strictness.md) |
| G. Lean | C | Generic linear-map and valuation-ring lemmas check the character-gap identity, projection comparison, common attained minimum, minor bound and strictness implication. The pinned signed-vacuum eigenvalue and constant evaluation are checked. The actual refined normal form and first-partner coefficient extraction remain written. |

The research tier is 2. Both reviewers should independently check the conjugate representative rule \(\tau\mapsto-p\tau\), global realization via Hilbert 90 and weak approximation, the trace-zero Frobenius calculation, and the distinction between integral input density and prescribed output rank. For strictness, specifically check the come-from-constant-evaluations property of the actual Fourier weights, the application of the universal normal form to each auxiliary translate, and the degree-\((p+1)\) coefficient extraction with its relative ideal bound. The parity construction and rational character specialization in Round 140 remain written dependencies. The Count bound, M3, Level IV and v50 stay at their established scope.

[Final review response](round141-final-review-response.md) records the source checks and remaining formalization boundaries. The exact first-partner gap, pinned numerical coefficients, higher partners, multi-row accumulation and the global Count bridge remain open.
