# T2.2 — Verification and review handoff

| Item | Pin |
|---|---|
| RH baseline | `f96c9cd9df5c1dac8f31b5a71869cad17ae9c02a` |
| Upstream proof source | `5b395ffb49b628e2f373f664a8160f4fbfb7e88c` |
| PGA Phase I | `38ff5eaaaea1d01705323da30e4b266217ef3965` |
| Lean 4.19.0 | `6caaee842e94` |
| Mathlib | `c44e0c8ee63ca166450922a373c7409c5d26b00b` |

- Ran `python scripts/t2_2_action_controls.py`. Exact field enumeration for $n=2$ gave mirabolic normalizer orders $12,80,252$ for $\mathbf F_3,\mathbf F_5,\mathbf F_7$, respectively. The normalizer is the line stabilizer in all three cases, with all quotient cosets represented by scalar matrices. The written dual-fixed-line argument in the report proves the general-rank normalizer statement. Checked the last-row support calculation under the bordered diagonal. The precision example gives $6,20,42$ forward failures at depth two, respectively, although it is invariant at depth one. The $\mathbf F_9$ quaternion-corner check passes.
- Verified 43 pinned file citations (41 upstream and two PGA) directly from Git objects. This step checks existence and bounds of citations. The mathematical uses of the cited declarations are detailed in the report.
- Compiled the four new generic set-level threshold-descent lemmas with Lean 4.19.0. Their `#print axioms` reports each list only `propext` and `Quot.sound`.
- Clean project build and axiom audit in an isolated copy using the pinned cached dependency builds. The full `lake build` passed with fresh project build artifacts. `python scripts/audit_lean_axioms.py` accepted all 794 reports, including 22 axiom-free declarations. The two axiom-audit parser regressions passed. [GitHub Lean CI for the reviewed head](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/49149215527) passed. The correction changes documentation only, with the Lean and control inputs byte-identical to those of the reviewed head.
- The diff passes `git diff --check`. Protected paper, note, historical validation, data, `lean-upstream/` and workflow trees were compared with the baseline. Existing Lean source modules retain their original blobs. The only Lean changes are the new module and its build registration.

The actual auxiliary subgroup, admissible-tensor comparison, source witness and terminal compact obstruction are written proofs from the pin. The new Lean module proves the set-level threshold statements under explicit transport hypotheses. The finite controls use small exact models of the algebra and do not evaluate pinned automorphic forms.

Claude’s [independent Tier 2 review](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/86#pullrequestreview-6321590553) passed the written argument with three documentation findings. It also records ChatGPT’s independent distinction between the two interfaces of the colength theorem. The correction addresses all three findings and is submitted for final verification. The report identifies an actual non-scalar source witness, with nontrivial detection on a fixed composite image still unresolved. [Research report](t2-2-noncentral-action.md)
