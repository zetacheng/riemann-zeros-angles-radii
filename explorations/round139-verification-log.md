# Round 139 verification

## Baseline and separate upstream probe

GitHub main was `a86c00ce2fa485778ea01fe670a2c2d7e168df58` at verification, the authorized PR #32 merge. PR #33 was open at `e7a0cf80ebcfa5c2eff51e413576111cd7b3e7b1` and PR #34 was open at `53c55feb87a3f36d70ec0986dd08de9db00b3d00`. Neither was merged into this branch. The exact upstream checkout resolves to `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. The separate probe in PR #35 uses upstream Lean 4.37.0-rc1. The earlier observed probe run [47282841185](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47282841185) failed at the probe compile step. [47283491522](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47283491522) passed the import and declaration probes with restored caches. Its source-build step was skipped. Local HTTPS requests to the Mathlib and Tau Ceti cache hosts returned CONNECT 403, so the local upstream toolchain could not use those dependencies. The successful cache probe supplies neither a clean upstream build nor a tensor-law formalization. The source-level tensor-law acceptance gate is explicitly recorded in the handoff.

## Lean 4.19.0

Lean 4.19.0 release commit `6caaee842e94`, Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`. In an isolated baseline worktree with the previous verified project cache and pinned external dependencies, the full command completed successfully.

    (cd lean && PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build) > /tmp/round139-cached.log 2>&1
    python scripts/audit_lean_axioms.py /tmp/round139-cached.log

The audit passed **776 declarations**, consisting of 754 standard-axiom-dependent and 22 axiom-free declarations. The four additions check the pivot formula, the two projector coordinates and the two directions of the split-ideal membership implication. No unauthorized axioms or sorryAx were found. The complete pinned tensor application is a written proof under review.

A second isolated worktree, containing the final Lean inputs at the same baseline and no project build outputs before launch, uses only the linked external dependencies.

    (cd "$tests/lean" && test ! -e .lake/build && PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build) > /tmp/round139-clean.log 2>&1

The dedicated PR tracks the final clean-build and GitHub CI status against the candidate commit.

## Exact regressions and protected files

All 66 historical regression scripts plus the Round 139 script exited zero in the separate test worktree. The historical generator and authored paper outputs were excluded from staging. Command from its root:

    export PYTHONPATH=/tmp/round123-python
    printf '%s\n' scripts/round*.py scripts/nonmaximal_cm_theta_note.py scripts/test_audit_lean_axioms.py scripts/prime_circle_product_sieve.py |
      xargs -P 8 -I SCRIPT bash -c 'name=$(basename "$1"); if python "$1" > "/tmp/round139-regressions/$name.log" 2>&1; then printf "PASS %s\n" "$name"; else printf "FAIL %s\n" "$name"; exit 1; fi' _ SCRIPT > /tmp/round139-suite.log

The new script exhausts six finite-ring generator examples modulo \(p^2\) at each of \(3,5,7\). It ran 755, 1251 and 1547 exact charge, pivot and carry checks at \(13,17,19\), respectively and verified the pinned inert Legendre tests and prime-to-\(q_1\) conditions. It recovered \(\varphi(q_1)=1866240\) by integer factorization. It computed no pinned vacuum coefficients or actual numerical minors.

Git protected-path comparisons were empty against the authorized merge and v50 merge `97dbb26`, and SHA-256 matched for all 75 tracked protected files against both baselines.

    git diff --exit-code a86c00ce2fa485778ea01fe670a2c2d7e168df58 -- data notes paper validation
    git diff --exit-code 97dbb26 -- data notes paper validation
