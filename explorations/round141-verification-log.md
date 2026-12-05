# Round 141 · Verification log

Authorized main was 43d534b806d60061ce32a2a2d018250e8d40b29c. PR #49 remains open at review revision 68e34a5f824cfe6ea660488e8570c4d4d99395de, the explicitly identified stacked base. No unreviewed work from another branch enters the stack. Upstream is leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c.

The Round 140 review corrections are documentation-only. The upstream files and workflow match cold-tested commit 34c853d51aed80f774fa880b4eec7b8ae4879724 on PR #49. Both independent reviews recounted 37 standard-only reports. The Round 141 workflow adds a separate source module and audits its exact report list. The new source lemma is a specialization of the pinned commutator and integral-vacuum action. The three Lean 4.19.0 lemmas treat generic linear maps. The full character and density results are written mathematics.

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

The new script checks six local parameter settings, two local character phenomena at each, nine finite-field linearized coefficient systems and 6,561 ordered minor controls modulo 9. It computes no pinned theta values. New published verification results and their exact head binding are recorded in the PR. Protected outputs and previously accepted Lean declarations are outside the change set.
