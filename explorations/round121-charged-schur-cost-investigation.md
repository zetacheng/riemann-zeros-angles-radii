# Round 121 — Intrinsic isogeny costs and the charged Schur filtration

Baseline `d1efd3f`, reviewed [Round 120](review-round120.md). Primary pin `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. T3, S2 and v48 are preserved. The decision is **D, structural obstruction**.

The forward proof uses constrained matrix and directional variables and fixed homogeneous column profiles. The local colength statement is an existence theorem for a common submodule of automorphic source forms. There is a well-defined ordinary theta pullback in both directions, but its fixed-coordinate extension to independent copies fails naturality through universal linear relations. No simultaneous quotient map for the pinned test families with both endpoint degree profiles has been established.

| Question | Proof or audit |
| --- | --- |
| What are the charged objects? | [Pinned carrier](pinned-charged-schur-carrier-audit.md), [multiplicities](charged-derivative-order-multiplicities.md), [factorials](charged-factorial-normalization.md) |
| Where does the candidate transport stop? | [Filtered compatibility](filtered-theta-transport-compatibility.md), [quotient defect](theta-quotient-saturation-defects.md) |
| What costs are justified on other carriers? | [Graded and ordinary jet costs](graded-isogeny-determinant-costs.md), [reserve bounds](reserve-truncated-colength-analysis.md) |
| What budget can actually be used? | [Pinned allocations](actual-arithmetic-loss-allocation.md), [conditional feasibility](isogeny-cost-feasibility.md) |
| What is preserved for specialist use? | [Independent results register](independent-mathematical-results-register.md), [publication audit](publication-audit-round119-120.md), [tutorial](tutorial-charged-schur-and-isogeny-costs.md) |
| What remains? | [Gate table, decision and review handoff](round121-research-decision.md) |

The exact computations concern ordinary substitution matrices and finite coefficient-lattice examples. The monomial count checks the ambient edge combinatorics. No test compares a proxy matrix with an actual charged theta or Hecke operator. The new Lean module verifies the diagonal weighted determinant identity, weighted finite-sum identity and reserve sum bounds. The actual geometric comparisons and obstructions are written proofs.

From the repository root in the existing Lean 4.19.0 environment:

```sh
python3 scripts/round121_charged_schur_costs.py
(cd lean && lake build) > /tmp/round121-build.log 2>&1
python3 scripts/audit_lean_axioms.py /tmp/round121-build.log
```

The full build passed with 657 axiom reports, four more than the baseline. Only `propext`, `Classical.choice` and `Quot.sound` occurred. The audit does not extend Lean certification to the written geometric proofs.
