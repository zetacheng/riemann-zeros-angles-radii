# Round 141 · Verification log

Authorized main was 43d534b806d60061ce32a2a2d018250e8d40b29c. PR #49 remains open at review revision 68e34a5f824cfe6ea660488e8570c4d4d99395de, the explicitly identified stacked base. No unreviewed work from another branch enters the stack. Upstream is leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c.

The Round 140 review corrections are documentation-only. The upstream files and workflow match cold-tested commit 34c853d51aed80f774fa880b4eec7b8ae4879724 on PR #49. Both independent reviews recounted 37 standard-only reports. The Round 141 workflow adds a separate source module and audits its exact report list. The two new source lemmas check the signed-vacuum eigenvalue and actual constant evaluation. The three Lean 4.19.0 lemmas treat generic linear maps. The full character, density and weighted-normal-form strictness results are written mathematics.

## Commands

The complete clean research build runs in an isolated detached checkout, using linked external Mathlib artifacts and starting without any project build outputs.

    cd lean
    test ! -e .lake/build
    PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build > ../logs/lean.log 2>&1
    cd ..
    python scripts/audit_lean_axioms.py logs/lean.log

The Lean 4.19.0 toolchain is 6caaee842e94, with Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. For the separate source check, Lean is v4.37.0-rc1 as required by the upstream pin. The authorizations and evidence for the two upstream builds are tracked separately in the PRs.

    export PYTHONPATH=/tmp/round123-python
    printf '%s
' scripts/round*.py scripts/nonmaximal_cm_theta_note.py scripts/test_audit_lean_axioms.py scripts/prime_circle_product_sieve.py scripts/prime_gearbox_collision_gear.py > logs/regressions.list
    xargs -P 8 -I SCRIPT bash -c 'name=$(basename "$1"); if python "$1" > "logs/$name.log" 2>&1; then printf "PASS %s
" "$name"; else printf "FAIL %s
" "$name"; exit 1; fi' _ SCRIPT < logs/regressions.list > logs/regressions.log

The new script checks six local parameter settings, two local character phenomena at each, nine finite-field linearized coefficient systems and 6,561 ordered minor controls modulo 9. It computes no pinned theta values. All 70 scripts passed, with the final exact script rerun after adding the displayed gap interval. The clean project build at db5dcfc17a1aa6e4e4a5c2b5fb9a6faff4a9c894 passed with 779 reports, 757 standard-axiom-dependent and 22 axiom-free, and no sorryAx. All subsequent Round 141 commits preserve that Lean 4.19.0 input tree. SHA-256 checks matched 75 protected files against authorized main and v50, and seven accepted upstream formalization and toolchain files against the stacked base. The pinned upstream checkout has no tracked edits.

The [upstream development probe](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47584126340/job/145875085658) passed with both new GearHeisenberg declarations. The fresh upstream run [47584545018](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47584545018/job/145876412986) is bound to d3887d09503fb149c0fec3bae801a937e6d5cbcd. Subsequent documentation commits preserve its workflow, source and toolchain. The cold job completed successfully on 2026-12-06 at 02:27:31 UTC after 2 h 37 min. The runner passed the fresh-environment and cache-blocking checks, built the pinned import closure from source, compiled all seven formal modules to `.olean` in order, checked for sorryAx and unauthorized axioms on the configured audit lists, and verified that tracked upstream files were unchanged. The exact report lists cover 19 TensorLaw, two GearResidue and two GearHeisenberg declarations. GitHub published the source-build artifact with SHA-256 `b0b2e5a2abab1579d1b82e87a6009b7f7fb8f9dfe788c12e32407951519cc894`. The job API confirms all steps passed. This environment could not download the raw GitHub artifact or job log, so there is no separate recount of the cold transcript or source build jobs here. The [research CI](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47584816448) and [upstream cache CI](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47584816438) both passed at the previous documentation head. [PR #50](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/50)
