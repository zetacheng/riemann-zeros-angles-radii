# Round 140 · Verification record

## Baselines

Main `43d534b806d60061ce32a2a2d018250e8d40b29c` and upstream `5b395ffb49b628e2f373f664a8160f4fbfb7e88c` were checked by Git. GitHub reports the following merged PRs. Their merge commits are ancestors of the worktree base.

| PR | Merge | Accepted dependency |
|---|---|---|
| #36 | `2fafdbd88bc33aa5a301e89cff294311da68e2a6` | Joint image, written ideal decomposition with the accepted tensor input |
| #42 | `f5e485fba2cae53c6c9b7fff833aaeb28acf9caa` | Inert joint units |
| #44 | `a940933e1d7afe685619d6a16e0e9081a313da1c` | Exact signed-generator tensor law and charged adapter |
| #45 | `1076b03427eac113684afeebec84086eda6174be` | Collision and proof dependency map |
| #46 | `a540469b6a1163beb4ffc970fe18326ad8c16a9e` | Source collision equivalence |
| #47 | `43d534b806d60061ce32a2a2d018250e8d40b29c` | Galois conventions |

## Reproduction

Tests run from a detached, isolated worktree. The only addition to the test tree is the new Round 140 script. The Lean project starts with no `.lake/build` and uses linked external dependency artifacts.

    cd lean
    test ! -e .lake/build
    PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build > ../logs/lean.log 2>&1
    cd ..
    python scripts/audit_lean_axioms.py logs/lean.log

Toolchain Lean 4.19.0 at `6caaee842e94` and Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`. The clean build exited zero. The complete audit passed 776 expected reports, including 754 using standard axioms and 22 axiom-free, with no `sorryAx` or unauthorized axioms.

    export PYTHONPATH=/tmp/round123-python
    printf '%s\n' scripts/round*.py scripts/nonmaximal_cm_theta_note.py scripts/test_audit_lean_axioms.py scripts/prime_circle_product_sieve.py scripts/prime_gearbox_collision_gear.py > logs/regressions.list
    xargs -P 8 -I SCRIPT bash -c 'name=$(basename "$1"); if python "$1" > "logs/$name.log" 2>&1; then printf "PASS %s\n" "$name"; else printf "FAIL %s\n" "$name"; exit 1; fi' _ SCRIPT < logs/regressions.list > logs/regressions.log

All **69** tests passed (67 from the original Round 139 manifest, the accepted collision test and the new Round 140 test). The isolated tracked tree remained clean. The new script verified 13 parameter rows, a complete scan of the required discriminant progression through the first admissible inert \(10559\) case, and the exact finite-field tests over 81 pairs and nine fixed graph points, plus a 243-pair finite-ring parity projection test. The finite-field tests are generic falsification controls. They compute no theta coefficient.

The upstream Lean toolchain is `v4.37.0-rc1`. It uses the original manifest at the pin, including Mathlib `31ce06eaadf4a200c0e1407c5f10953cf606b8f8` and Tau Ceti `2a9233e5be32675476ae438bef6f6dd4ba93eb64`. The two new source theorems are `LeanUpstream.GearResidue.weightedCoeff_mul_scale` and `LeanUpstream.GearResidue.weightedCoeff_rat_finite`. They derive the fixed-scale coefficient from `IsJetConjugate` and the effect of a real Fock eigenvalue from pinned rational theta invariance. The explicit character specialization and integral ideal consequences are written arguments. The unchanged closure covers the direct imports. The audit script now checks each of the TensorLaw and GearResidue report sets and retains the same standard-axiom allow-list. Exact test inputs covered expected, missing, duplicate and nonstandard reports in both namespaces. [Development run](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47564138877/job/145811948525) passed both new theorem reports. The initial [cold run](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47562748947) was canceled after the rational Weil theorem was added. The replacement [fresh source run](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47564592110) is bound to `34c853d51aed80f774fa880b4eec7b8ae4879724`. Subsequent documentation changes leave its source, workflow and toolchain inputs identical. The [source job](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47564592110/job/145813371708) passed. The source closure took 2 h 33 min 24 s. The no-cache, ordered formal compilation, axiom and tracked-upstream checks all passed. The workflow matched 19 TensorLaw reports and both GearResidue reports against the exact standard-axiom allow-list. The formal compilation step also scanned the complete output for sorry. The artifact (GitHub ID 15956939710) was produced, though this workspace could not download the raw log, so no independent recount of all modules' reports or closure job count is asserted. The [PR development check](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47564664162/job/145813590556) passed on the pre-record documentation head. [Final PR and checks](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/49/checks)

## Change scope

SHA-256 blob comparisons against current main matched all 142 files in `paper/`, `notes/`, `data/`, `validation/` and `lean/`. Against the v50 merge `97dbb26`, all 75 protected artifacts matched. The five previously accepted upstream formal modules and toolchain matched authorized main. The pinned upstream checkout had no tracked edits. Round 140 adds six reports, the exact script and one Lean module, updates the three research registers, and extends the existing probe workflow and audit script. No historical output generated by tests is staged.

### Independent recount and review revision

Both independent reviewers retrieved the raw logs and counted 16,852 build jobs and 37 standard-only axiom reports. The cold-tested source commit is 34c853d51aed80f774fa880b4eec7b8ae4879724. The command `git diff --exit-code 34c853d51aed80f774fa880b4eec7b8ae4879724 HEAD -- lean-upstream .github` is empty on this review revision. Lean checks the two coefficient identities. The character specialization, witness selection and ideal argument are written proofs. [ChatGPT review](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/49#pullrequestreview-6206774108) · [Claude review](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/49#pullrequestreview-6206798966)
