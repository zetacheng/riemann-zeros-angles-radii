# Round 141 · Verification log

Authorized main was 43d534b806d60061ce32a2a2d018250e8d40b29c. PR #49 remains open at review revision 68e34a5f824cfe6ea660488e8570c4d4d99395de, the explicitly identified stacked base. No unreviewed work from another branch enters the stack. Upstream is leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c.

The Round 140 review corrections are documentation-only. The upstream files and workflow match cold-tested commit 34c853d51aed80f774fa880b4eec7b8ae4879724 on PR #49. Both independent reviews recounted 37 standard-only reports. The Round 141 workflow adds a separate source module and audits its exact report list. The two new source lemmas check the signed-vacuum eigenvalue and actual constant evaluation. The original three Lean 4.19.0 lemmas treat generic linear maps. The final revision adds four generic valuation-ring lemmas. The full character and density arguments, the actual ideal-valued theta normal form and first-partner extraction remain written mathematics.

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


## Final review revision

The source build reviewed by Claude and ChatGPT was run 47584545018, job 145876412986, commit d3887d09503fb149c0fec3bae801a937e6d5cbcd. Both independently obtained the raw transcript and counted 16,852 source jobs and 39 standard-only axiom reports, with no nonstandard axiom or sorryAx. The explicit audit lists were TensorLaw 19, GearResidue 2 and GearHeisenberg 2. Run conclusion and the reviewer recounts are separate evidence. [Claude's report](review-round141.md) · [Original cold job](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47584545018/job/145876412986)

    git diff --exit-code d3887d09503fb149c0fec3bae801a937e6d5cbcd HEAD -- lean-upstream .github
    git diff --name-only d3887d09503fb149c0fec3bae801a937e6d5cbcd HEAD -- lean scripts
    git diff --exit-code 660ee49f0c2d3ece95e03e11e4471ec5b95557a1 HEAD -- lean-upstream .github lean scripts

The first and third diffs are empty. The second lists only lean/RiemannResidualWeil.lean, which adds the generic valuation-ring layer. Thus no pinned Lean or workflow input changed since d3887d0. The generic research change was built separately, and a fresh isolated upstream source build was dispatched on the new source commit 660ee49f0c2d3ece95e03e11e4471ec5b95557a1 using the same workflow. [Fresh run](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47611606004/job/145962323254)

    gh workflow run lean-upstream-probe.yml --ref research/round141-residual-weil -f source_build=true

The clean-project Lean build and the isolated regression commands above were repeated in a fresh detached worktree at 660ee49, with only the pinned external dependencies linked. For protected files, SHA-256 was calculated on each tracked blob in paper/, notes/, validation/ and data/. The same 75 paths and digests occur at the revised head, the authorized main at 29bcfd2954ef86b9bc4cd401b628cef9c7945254 and the authorized v50 merge at 97dbb26. The pinned upstream working tree at 5b395ffb49b628e2f373f664a8160f4fbfb7e88c has no tracked changes. Claude's review document and contribution 588 match 23e1fe66636024cfde208efc949d11d72c66fa1f. PR #49 stays open at 68e34a5f824cfe6ea660488e8570c4d4d99395de.

The clean research build completed successfully (6,780 jobs). The auditor counted 783 reports, of which 761 cite standard axioms and 22 are axiom-free, with four new standard-only reports and no sorryAx. All 70 isolated regression scripts passed. The GitHub research and upstream cache checks also passed at the first final-review documentation head e9431ee8fa07e63241a6ea8ac5683cbe21f7ee1a. [Research CI](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47611918129/job/145963294689) · [Upstream cache CI](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47611918155/job/145963294733)

The fresh dispatched job 145962323254 completed successfully at 07:42:57 UTC on 2026-12-06, after 2 h 34 min. GitHub confirmed every step passed, including the no-cache source closure build, the seven ordered pinned modules, their configured axiom audits, and the tracked-upstream check. GitHub published artifact 15976847774 with SHA-256 `7443266d9b0e068895d3419a75656406f373dc86885fe61f75f94f7736c9442f`. This workspace could verify the job and artifact metadata but could not retrieve the fresh raw transcript. The totals of 16,852 jobs and 39 standard-only reports come from the two independent recounts of the earlier, byte-identical upstream proof and workflow inputs. [Fresh source job](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47611606004/job/145962323254) · [Artifact](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47611606004/artifacts/15976847774)
