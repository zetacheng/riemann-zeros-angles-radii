# Round 137 verification

Authorized baseline 9a3daee48c9e8b4c493a0ac93566392a20f25aea. PR #30 reviewed head 2b72305a81c5172439dfb99dd783fe063bb47568 and independent review 6164342832. Pinned upstream 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b (v4.19.0). The reviewed count was 762 declarations, 740 with standard axioms and 22 axiom-free.

## Lean

Local commands, from the repository root:

    (cd lean && PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build) > /tmp/round137-cached-build.log 2>&1
    python scripts/audit_lean_axioms.py /tmp/round137-cached-build.log

The full cache-assisted build completed successfully. The audit checked **767 declarations**, including **745 standard-axiom-dependent reports and 22 axiom-free declarations**, with no standard-axiom violations or sorryAx. The five new Lean statements verify homogeneous rescaling, the kernel test for a linear observation, fixed scalar and precision obstructions, and the translation-scale equation. The mathematical deductions that invoke the actual pinned Count, level-one, inertia and Weil data are written proofs.

For the separately started clean-project build, an isolated detached worktree at the authorized baseline received the new Lean file and Lake target. Its .lake/build directory was absent at launch, and only the existing Mathlib/dependency caches were linked. The invocation was:

    (cd "$work/lean" && test ! -e .lake/build && PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build) > /tmp/round137-build.log 2>&1

GitHub CI and the clean-project build outcome are tracked in the review PR.

## Exact regressions

Run from the isolated detached worktree with the final Round 137 script copied into scripts. The historical set is unchanged.

    export PYTHONPATH=/tmp/round123-python
    printf '%s\n' scripts/round*.py scripts/nonmaximal_cm_theta_note.py scripts/test_audit_lean_axioms.py scripts/prime_circle_product_sieve.py |
      xargs -P 8 -I SCRIPT bash -c 'name=$(basename "$1"); python "$1" > "/tmp/round137-regressions/$name.log" 2>&1' _ SCRIPT
    python scripts/round137_fixed_chart_descent.py

All **64 historical regressions** passed. The two long-running scripts round73_weight_certificate.py and round128_cm_residuals.py were also rerun separately in the same isolated worktree with exit code zero.

The new script passed after fixing its split-model modulus and rechecking the final file. Exact determinant controls have valuations \(1,5\) before and after shrinking, and verify block determinants with unit and nonunit matrices. Companion tests check positive wild depths \((2p-1)/(p^m(p-1))\) for \(m=1,2,3\) at \(p=3,5,13,17,19\), using the Eisenstein coefficients. The split norm and finite-value model checks the normalized unitary pair law. The pinned resolution-label check gives orders \(4860,810,1620\) at \(p=13,17,19\) and verifies invariance of the matched edge. No numerical vacuum jet is inferred from those controls.

## Protected content

Protected trees were compared by Git diff to both the authorized baseline and the v50 integration baseline. Final content hashes were checked against the authorized baseline for all protected tracked files.
