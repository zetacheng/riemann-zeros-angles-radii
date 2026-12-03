# Round 135 verification log

Authorized baseline a61a30a8c2149d5e6552b890a85ffb97a0ddd52a and upstream pin 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The finalized v50 manuscript, standalone note, validation outputs and archives have an empty diff.

## Exact controls

State sets are Z/p^k for p=2,3,5,7 and k=1,2,3. Linear calculations use F_p. The affine walks visit the whole finite monoid and the matrix ranks use elimination over the residue field for sizes at most nine. Larger levels use the exact power-basis and invariant-subspace identities. The successful isolated run emitted these counts.

```text
F_2 depth 1 exact affine matrix-span rank: 3
F_2 depth 2 exact affine matrix-span rank: 8
F_2 depth 3 exact affine matrix-span rank: 24
F_3 depth 1 exact affine matrix-span rank: 6
F_3 depth 2 exact affine matrix-span rank: 33
F_5 depth 1 exact affine matrix-span rank: 15
F_7 depth 1 exact affine matrix-span rank: 28
affine monoid elements visited: 137277
assertions: 14640
depth basis reductions: 2307
filtration basis visits: 607
matrix rank generators: 248
scalar state visits: 607
tame basis actions: 3106
wild basis actions: 1093
Exact finite models only. No admitted arithmetic data tested.
```

## Full Lean 4.19.0 build and standard-axiom audit

```text
info: ././././RiemannIntrinsicGearbox.lean:58:0: 'RiemannIntrinsicGearbox.rotation_scale' does not depend on any axioms
info: ././././RiemannIntrinsicGearbox.lean:59:0: 'RiemannIntrinsicGearbox.affine_from_factors' does not depend on any axioms
info: ././././RiemannIntrinsicGearbox.lean:60:0: 'RiemannIntrinsicGearbox.unit_conjugates_rotation' depends on axioms: [propext]
info: ././././RiemannIntrinsicGearbox.lean:61:0: 'RiemannIntrinsicGearbox.homogeneous_rotation_difference' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannIntrinsicGearbox.lean:62:0: 'RiemannIntrinsicGearbox.homogeneous_scale_difference' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannIntrinsicGearbox.lean:63:0: 'RiemannIntrinsicGearbox.augmentation_mapDomain' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannIntrinsicGearbox.lean:64:0: 'RiemannIntrinsicGearbox.depth_intertwining' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannIntrinsicGearbox.lean:65:0: 'RiemannIntrinsicGearbox.rotation_difference_nilpotent' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannIntrinsicGearbox.lean:66:0: 'RiemannIntrinsicGearbox.scale_rotation_difference' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannIntrinsicGearbox.lean:67:0: 'RiemannIntrinsicGearbox.scale_filtration_powers' depends on axioms: [propext]
Build completed successfully.
738 axiom reports passed (standard axioms only)
```

The Lean module checks abstract semiconjugacy, multiplier factorization, homogeneous differences, augmentation and reduction, and characteristic-p power identities. Sharp synthesis, matrix-span completeness and the reverse and unit formulas use the written proofs. None of these tests identifies an actual theta carrier.
