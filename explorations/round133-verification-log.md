# Round 133 verification log

Baseline 4a6a1b7dd3d33d13d99c0e3099c5024efb634fa9 and pinned upstream 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The protected v50, note, validation and data trees have an empty diff. Exact controls use an isolated export of the authorized baseline with the staged changes.

## Exact controls

```text
Weighted block characters, exterior and factorial pairing controls passed.
Nilpotent Frobenius, central paths, row obstruction and scalar precision controls passed.
These are exact control models. No admitted M3 input or d=230999 computation.
```

## Lean 4.19.0 full build and audit

```text
ℹ [6759/6760] Built RiemannAdmissibleDeterminantSymmetry
info: ././././RiemannAdmissibleDeterminantSymmetry.lean:66:0: 'RiemannAdmissibleDeterminantSymmetry.blockChar_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannAdmissibleDeterminantSymmetry.lean:67:0: 'RiemannAdmissibleDeterminantSymmetry.elementary_det_one' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannAdmissibleDeterminantSymmetry.lean:68:0: 'RiemannAdmissibleDeterminantSymmetry.character_kernel_invariance' does not depend on any axioms
info: ././././RiemannAdmissibleDeterminantSymmetry.lean:69:0: 'RiemannAdmissibleDeterminantSymmetry.determinant_line_comp' does not depend on any axioms
info: ././././RiemannAdmissibleDeterminantSymmetry.lean:70:0: 'RiemannAdmissibleDeterminantSymmetry.dual_scalar' depends on axioms: [propext, Quot.sound]
info: ././././RiemannAdmissibleDeterminantSymmetry.lean:71:0: 'RiemannAdmissibleDeterminantSymmetry.selection_error' depends on axioms: [propext, Quot.sound]
info: ././././RiemannAdmissibleDeterminantSymmetry.lean:72:0: 'RiemannAdmissibleDeterminantSymmetry.selection_ideal' depends on axioms: [propext, Quot.sound]
info: ././././RiemannAdmissibleDeterminantSymmetry.lean:73:0: 'RiemannAdmissibleDeterminantSymmetry.selection_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannAdmissibleDeterminantSymmetry.lean:74:0: 'RiemannAdmissibleDeterminantSymmetry.reverse_factorization' does not depend on any axioms
Build completed successfully.
717 axiom reports passed (standard axioms only)
```

The abstract Lean results include the finite block determinant character, transvection determinant, kernel invariance, scalar and exact/ideal character selection, and conditional factorization. The local-ring kernel classification and pinned source comparisons are written arguments. The exact experiments are controls and do not certify an admitted Hecke relation.
