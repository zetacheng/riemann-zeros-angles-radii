# Round 142 · Verification

Authorized starting main is fd197e1ec996f213c9fb9efb9f802e20ce3bb519. GitHub confirmed PR #49 merged at 722f13d9b9ad5118a99a782464b5b3426d35a9a0, PR #50 at 196af74084fdef750ed9fec25ff3c0882fa92d20, and PR #51 at the starting main. The work is on a dedicated worktree and branch. Claude's separate PR #52 was outside this branch at the starting baseline. It has since merged with contribution 592, which is reserved here.

## Research build and regressions

The clean research verification source commit is 68f8b023655e0215583735434dc395d0b9283fb7. The Lean toolchain is 4.19.0 (6caaee842e94) and Mathlib is c44e0c8ee63ca166450922a373c7409c5d26b00b. In a fresh detached worktree, only the external pinned dependency directory is linked. No project build outputs are reused.

    cd lean
    test ! -e .lake/build
    PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build > ../logs/lean.log 2>&1
    cd ..
    python scripts/audit_lean_axioms.py logs/lean.log

The isolated regression selection includes the previous 70 scripts, the accepted PR #51 script and the new Round 142 script.

    export PYTHONPATH=/tmp/round123-python
    printf '%s\n' scripts/round*.py scripts/claude_cm_coupling_mechanism.py scripts/nonmaximal_cm_theta_note.py scripts/test_audit_lean_axioms.py scripts/prime_circle_product_sieve.py scripts/prime_gearbox_collision_gear.py > logs/regressions.list
    xargs -P 8 -I SCRIPT bash -c 'name=$(basename "$1"); if python "$1" > "logs/$name.log" 2>&1; then printf "PASS %s\n" "$name"; else printf "FAIL %s\n" "$name"; exit 1; fi' _ SCRIPT < logs/regressions.list > logs/regressions.log

The new script ran successfully on the branch. It tests 12 generating-identity cases (168 supported terms), 310 exponential partitions, 101 ratio valuations and nine shared-remainder cancellations in finite exact controls, plus the three actual local parameter sets and their support and gap costs. It includes twelve coordinate-cap controls for orders 3 through 6, including the third-partner self case, and the identity tests include order one and two. The controls evaluate no translated theta jet. The new Lean declarations are RiemannHigherPartner.frobenius_edge_sum, RiemannHigherPartner.det_row_bound and RiemannHigherPartner.shared_remainders_cancel. They checked with only the three standard axioms. They formalize generic parts of the proof. The pinned support, common normal form, normalization and specified actual image results are written mathematics.

## Pinned upstream and protected artifacts

The upstream checkout is clean at 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The accepted cold verification is [run 47611606004, job 145962323254](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47611606004/job/145962323254), bound to 660ee49f0c2d3ece95e03e11e4471ec5b95557a1. It passed in Lean v4.37.0-rc1 with pinned Mathlib 31ce06eaadf4a200c0e1407c5f10953cf606b8f8 and Tau Ceti 2a9233e5be32675476ae438bef6f6dd4ba93eb64. The accepted review reports 16,852 source jobs, 39 standard-only axiom reports and no sorryAx. The raw counts are reused from the accepted review. The job API confirmed success here. Round 142 adds only research-environment Lean theorems, and the pinned proof tree, audit, toolchain, pin and workflow are byte-identical to that cold build. There is no new pinned module or workflow input requiring a second upstream cold build.

    git diff --exit-code 660ee49f0c2d3ece95e03e11e4471ec5b95557a1 HEAD -- lean-upstream .github/workflows/lean-upstream-probe.yml
    git diff --check fd197e1ec996f213c9fb9efb9f802e20ce3bb519..HEAD

SHA-256 comparison of all tracked blobs under paper/, notes/, validation/ and data/ matched all 75 files against both the starting main and v50 merge 97dbb26. Logs of build, tests and CI are recorded below after completion. [Accepted Round 141 cold-log review](review-round141.md#final-review-at-5c5561b-claude)

## Completed results

- The clean build completed successfully with 6,782 jobs. The complete audit passed 786 reports, including 764 with standard axioms and 22 axiom-free declarations. No sorryAx or unauthorized axioms were found. The Lean and workflow inputs of all submitted commits match 68f8b023655e0215583735434dc395d0b9283fb7.
- All 72 isolated regressions passed at 1d7e28d1158a76651590eba930fc80710cd9379a. The only later script change adds the short-order coordinate-cap tests to the Round 142 script. The complete updated script passed again separately at f4790a20a07bdca7399d155f3efac4820a8ac0cc. It reported all 12 additional coordinate-cap tests and the same certified local settings and bounds.
- The authorized v50 SHA for the protected comparison is 97dbb26645e1efc9b0e21d93f0eafce30d9b5e22. No protected path or digest changed. The pinned inputs still match the accepted upstream cold run.
- GitHub Lean CI passed at the mathematical head f4790a20a07bdca7399d155f3efac4820a8ac0cc. Later edits record evidence and research-map status. [Mathematical-head CI](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47662968585/job/146124462177) · [PR checks](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/53/checks)

## Final Tier 2 review revisions

The review parent is f17ee255ba83dbc8fef785e930ebdaaf83442c32. Claude's independent PASS, review document, verification script and contribution 594 remain intact. Entry 595 was checked against the open PR #54 and reserved. The revision is recorded as 596 without modifying that PR or incorporating its branch. [ChatGPT Conditional PASS](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/53#pullrequestreview-6211527851) · [Claude PASS](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/53#pullrequestreview-6211595443)

- [Filtered rank](round142-independent-divisibility-rank.md#what-the-filtration-detects) now distinguishes the actual annihilator from the span of the known covectors and states the completeness hypothesis needed to identify them.
- [Decision A](round142-multirow-determinant.md#decision-a-on-the-stated-local-domain) covers the five rows attached to one selected tooth and its partners. Cross-tooth independence remains open. The [coefficient estimates](round142-independent-divisibility-rank.md#eliminate-shared-remainders-in-order) distinguish symbolic sharpness from attainment on the actual image.
- [Factorial and scale verification](round142-higher-partner-structure.md#isolated-supports-and-the-four-observations) proves the factorial identity for all nonnegative integers and specializes the leading-scale calculation to \(n=1,p,p^2\). The [colength note](round142-colength-interface.md) retains the absolute projection baselines and distinguishes them from the relative determinant gain.

The clean research build and complete audit were rerun in a new detached worktree at f17ee25 using the commands above. The isolated regression rerun added scripts/claude_review_round142_check.py to the previous list. All Lean, script and workflow inputs are unchanged from this review parent. SHA-256 comparisons matched all 75 protected files across the reviewed and revised heads, authorized starting main, current main 64fe567a836d348646ea0d8f55bc384aff48994f, and v50. The independent review file and script also match f17ee25 byte for byte. The upstream source, pin and workflow inputs still match the accepted cold verification recorded above.

The clean Lean rerun completed successfully with 6,782 jobs and 786 audited declarations, including 764 standard-axiom reports and 22 axiom-free declarations. No sorryAx or unauthorized axioms were found. All 73 regressions passed. Claude's script reproduced all six symbolic cases, with both Boolean checks true, multiplier valuation one, and minimum coefficient lower-estimate excess zero in each case. These calculations do not evaluate the admitted theta remainder or determine an optimal minor. A separate exact check gave 256 direct factorial comparisons, nine w-row source-profile checks and three distinct/self v-row checks, all passing. [First correction-head CI](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47669128999/job/146143883895) · [Submitted PR checks](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/53/checks)
