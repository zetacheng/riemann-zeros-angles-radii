# Round 136 verification log

Authorized baseline 1530bcfd7e231f2797dbdc52b27f0fe4465c964c and upstream pin 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The finalized v50 manuscript, standalone note, validation outputs and archive trees have an empty diff.

## Exact arithmetic controls

The isolated script uses the reviewed CM(-7) one-curve calculation and coefficient extraction from exact cyclotomic trace-frame sums in the pinned field for d=230999. The trace data are IsResolution controls over the actual place set. They are not certified as factorization witnesses for a particular admitted input. The defects are reported modulo p², and each displayed nonzero defect has exact valuation one.

```text
p=2: abstract nonreduced coefficient control passed; no pinned inert case
p=3: CM(-7) leading unit residue 2, log depths [1, 2]
p=3 splits for d=230999; one-curve control only
p=5: CM(-7) leading unit residue 3, log depths [1, 2]
p=5 splits for d=230999; one-curve control only
p=13: CM(-7) leading unit residue 1, log depths [1, 2]
p=13, d=230999, q1=8981280: matched labels pass; unmatched coefficient 2; defects mod p² [104, 117]
p=17: CM(-7) leading unit residue 14, log depths [2, 4]
p=17, d=230999, q1=8981280: matched labels pass; unmatched coefficient 2; defects mod p² [68, 85]
p=19: CM(-7) leading unit residue 11, log depths [1, 2]
p=19, d=230999, q1=8981280: matched labels pass; unmatched coefficient 17; defects mod p² [38, 57]
Trace frames satisfy the full source resolution equation by root orthogonality.
No admitted datum, charged chart, or d=230999 normalized theta coefficients computed.
```

## Full Lean 4.19.0 build and standard-axiom audit

```text
ℹ [6765/6766] Built RiemannThetaMomentIntertwiner
info: ././././RiemannThetaMomentIntertwiner.lean:72:0: 'RiemannThetaMomentIntertwiner.moment_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannThetaMomentIntertwiner.lean:73:0: 'RiemannThetaMomentIntertwiner.moment_pow_squared' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannThetaMomentIntertwiner.lean:74:0: 'RiemannThetaMomentIntertwiner.moment_coefficient_twist' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannThetaMomentIntertwiner.lean:75:0: 'RiemannThetaMomentIntertwiner.substitution_observes_moment' depends on axioms: [propext, Quot.sound]
info: ././././RiemannThetaMomentIntertwiner.lean:76:0: 'RiemannThetaMomentIntertwiner.independent_cutoff' depends on axioms: [propext]
info: ././././RiemannThetaMomentIntertwiner.lean:77:0: 'RiemannThetaMomentIntertwiner.normalized_generator' depends on axioms: [propext, Quot.sound]
info: ././././RiemannThetaMomentIntertwiner.lean:78:0: 'RiemannThetaMomentIntertwiner.unit_coordinate_faithful' depends on axioms: [propext]
Build completed successfully.
745 axiom reports passed (standard axioms only)
```

Lean checks the characteristic-p and height-two moment identities, coefficient twist, substitution, cutoff, scalar-normalization and unit-coefficient lemmas. The source-specific intertwining, exact degree kernel characterization and integral sharpness use the written proofs and the pinned declarations.
