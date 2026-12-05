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


## Round 139B integration verification

The original PR #36 head was `4117586b2d6bd21eb3bfaf5ebdec0bbfe6ba45b6`. Rebase replay head `efa69abc897d7afc176a43529104fe946d828c6f` is based on `a940933e1d7afe685619d6a16e0e9081a313da1c`. The verification worktree was created at `67ea91fcaa251db3ccfc28d02be262715b1b0dca` during the rebase. The rebased and integration trees have identical `lean/` and `scripts/` contents, verified by an empty scoped diff. All subsequent integration changes are documentation.

For the local clean build, a fresh detached worktree linked only the external Lean dependency directory, with no project `.lake/build`. Runtime Lean is 4.19.0 at `6caaee842e94`, and the checked-out Mathlib dependency is `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Commands from the isolated root:

    mkdir -p lean/.lake
    ln -s /workspace/riemann-zeros-angles-radii/lean/.lake/packages lean/.lake/packages
    (cd lean && test ! -e .lake/build && PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build) > logs/lean.log 2>&1
    python scripts/audit_lean_axioms.py logs/lean.log

The build exited zero with `Build completed successfully.` The audit matched every directive and accepted **776 reports**, of which 754 use standard axioms and 22 are axiom-free. No unauthorized axioms or `sorryAx` were found. The GitHub [PR build](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47518427064/job/145669086958) and [push build](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47518423474/job/145669075090) succeeded on integration commit `e842b71ab9eff988a38a0c8cc87a276e4e57dddd`. The subsequent verification record is documentation only.

The same regression manifest as Round 139 was enumerated and run in the isolated worktree with `PYTHONPATH=/tmp/round123-python` for python-flint. All **67 scripts passed** (66 historical and the Round 139 test). The tracked tree was clean after the executions.

    printf '%s\n' scripts/round*.py scripts/nonmaximal_cm_theta_note.py scripts/test_audit_lean_axioms.py scripts/prime_circle_product_sieve.py > logs/regressions.list
    xargs -P 8 -I SCRIPT bash -c 'name=$(basename "$1"); if python "$1" > "logs/$name.log" 2>&1; then printf "PASS %s\n" "$name"; else printf "FAIL %s\n" "$name"; exit 1; fi' _ SCRIPT < logs/regressions.list > logs/regressions.log

SHA-256 manifests from the committed Git blobs matched for **75** protected files in `paper/`, `notes/`, `validation/` and `data/` against both the authorized base and v50 merge `97dbb26`. The **10** files in `lean-upstream/` and the probe workflow matched the authorized base and the cold-tested tree. All **176** files in `lean/`, `scripts/` and Claude's Round 139 review matched the original PR head. The pinned upstream checkout had no tracked modifications. The [acceptance record](round139-final-acceptance-record.md#verification-and-review-boundary) explains reuse of the accepted [upstream cold build](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47492079209/job/145586866208).

The final diff against the authorized base comprises the following 15 files. The research and review inputs in the original PR are included in the inventory.

- Registers: `CONTRIBUTIONS_LOG.md`, `explorations/RESEARCH_MAP.md`, `explorations/unresolved-research-register.md`.
- Original review: `explorations/review-round139.md`.
- Round 139 reports: `explorations/round139-coefficient-minors.md`, `explorations/round139-count-normalization.md`, `explorations/round139-gearbox-coupling.md`, `explorations/round139-joint-arithmetic-report.md`, `explorations/round139-joint-image.md`, `explorations/round139-research-decision.md` and this log.
- Integration record: `explorations/round139-final-acceptance-record.md`.
- Original code: `lean/RiemannJointImage.lean`, `lean/lakefile.toml`, `scripts/round139_joint_image.py`.

GitHub's run and job metadata for the accepted cold build were rechecked against the reviewed commit. This workspace could not download the original artifact, so the raw log counts above use both independent reviews and the successful workflow checks. The submitted head and its CI are recorded on [PR #36](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/36).
