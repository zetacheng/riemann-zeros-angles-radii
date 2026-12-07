# Round 143 · Verification

Authorized starting main: c90b753d19c5a7a1edd10a63f5a977d368fb0f3e, the verified merge of PR #53. PRs #55 and #56 were open at the start and no content from those research branches is used. Contribution 599 leaves their entries 597 and 598 reserved.

## Research build and regressions

Clean research build input: 13a38ed27d77372f1d72eb54174240791fe69df4. Detached regression input: 3ee13022f1707d9f35e4483d7ad201b74a941a08. The whole submitted proof tree under lean/ matches the clean-build input. Only external pinned dependency artifacts were linked into the clean worktree. No project build outputs were reused.

    cd lean
    test ! -e .lake/build
    PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build > ../logs/lean.log 2>&1
    cd ..
    python scripts/audit_lean_axioms.py logs/lean.log

The research toolchain is Lean 4.19.0 (6caaee842e94) with Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. RiemannCrossTooth checks the scaled witness box, mixed cancellation, squared character identity and ramp identity; the arithmetic application and exact local torus argument are written proofs.

    export PYTHONPATH=/tmp/round123-python
    printf '%s\n' scripts/round*.py scripts/claude_cm_coupling_mechanism.py scripts/claude_review_round142_check.py scripts/nonmaximal_cm_theta_note.py scripts/test_audit_lean_axioms.py scripts/prime_circle_product_sieve.py scripts/prime_gearbox_collision_gear.py > logs/regressions.list
    xargs -P 8 -I SCRIPT bash -c 'name=$(basename "$1"); if python "$1" > "logs/$name.log" 2>&1; then printf "PASS %s\n" "$name"; else printf "FAIL %s\n" "$name"; exit 1; fi' _ SCRIPT < logs/regressions.list > logs/regressions.log
    python scripts/claude_hermitian_frobenius_bridge.py > logs/claude_hermitian_frobenius_bridge.py.log

The additional accepted PR #52 study script is run separately in the same isolated regression checkout. The Round 143 script passed 45 single-edge and 99 mixed exponential controls, including 45 shared-vertex cases, and 495 integral character-difference controls. It certified the three pinned local parameter and orbit profiles. No actual translated theta coefficient, global IsExceptional witness or common ColengthDvd datum was computed.

## Pinned and protected inputs

The pinned source is 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The upstream checkout is clean. The exact tracked pinned proof, toolchain and workflow inputs match 660ee49f0c2d3ece95e03e11e4471ec5b95557a1, the [accepted cold run](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47611606004/job/145962323254). No new upstream-dependent Lean module or workflow input requires a fresh pinned cold build. The earlier cold run and its independently recounted 16,852 source jobs and 39 standard-only reports are reused evidence. [Accepted raw-log review](review-round141.md#final-review-at-5c5561b-claude)

    git diff --exit-code 660ee49f0c2d3ece95e03e11e4471ec5b95557a1 HEAD -- lean-upstream .github/workflows/lean-upstream-probe.yml
    git diff --check c90b753d19c5a7a1edd10a63f5a977d368fb0f3e..HEAD

The protected comparison uses SHA-256 over all tracked blobs under paper/, notes/, validation/ and data/, against the starting main and v50 merge 97dbb26645e1efc9b0e21d93f0eafce30d9b5e22.

## Completed checks

- The full clean research build succeeded with 6,784 jobs. The axiom audit passed all 790 reports, including 768 with standard axioms and 22 axiom-free declarations. No sorryAx or unauthorized axioms were found. The four new declarations are generic, with no new pinned source theorem or admissibility axiom.
- All 74 scripts in the isolated regression list passed. The separately run accepted PR #52 script also passed in the same checkout, making 75 total. No scripts changed after the detached regression commit.
- All 75 SHA-256 digests matched both the authorized starting main and v50. The pinned upstream and workflow-input diffs are empty. GitHub Lean CI passed at 8fedd733c2a9c5a3e1baf697e905f25c731c458c. Later edits record the checks and clarify scope. [Verified CI run](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47672285849/job/146153950108) · [Submitted PR checks](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/57/checks)

## Synchronization for final Tier 2 review

The mathematical review concerns 844505b81041fde7ef1b7e9fd7a00ff4e56289fb. The independent Claude review commit c5bb2c9c0adbdb77925d785ba24b39bbf4b96b0a adds the PASS record, the independent script and its recorded output. The PR synchronizes with main at 95d066bddb6f97c3a90c3914265349d9aab34138.

The only merge conflict was in CONTRIBUTIONS_LOG.md. The resolution retains main's 597 and 598 entries and the Round 143 entries 599 and 603. The historical notice in the review is retained as written. Entries 600, 601, 602, 604 and 605 belong to the separately maintained PRs #58–#62. The synchronization carries the merged Schur note, small-matrix study, script and recorded output from main without using them as new Round 143 proof dependencies.

The Round 143 proof documents, Lean sources and original regression script match the mathematical review head. Claude's review document, check script and output match the review commit. The mathematical scope is the same: \(N+M\) low-threshold directions relative to the scalar projection box, every unordered pair available with \(M=\binom N2\) when all are used, full fraction-field rank \(1+2N+M\), and determinant gap bounded below by \(N(1+3\epsilon)+2M\epsilon\) and above by \(4N+2M\). The upper bound is supplied by the particular rational Weil witnesses. No transfer to the actual Schur rows, compositeLift or a common source lattice has been proved. Lean checks the generic algebraic lemmas only. The pinned theta extraction and the arithmetic witness construction are written proofs.

The clean build and full axiom audit use the commands above at the synchronized head in a fresh detached worktree. The combined isolated regression selection also runs scripts/claude_review_round143_check.py and scripts/claude_t1_small_kmatrix.py, and compares the former output to its recorded independent transcript. Run IDs, exact head and verification results are recorded in the final-review section of PR #57.
