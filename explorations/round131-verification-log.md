# Round 131 validation log

Ran the exact controls and historical regressions from an isolated export of the authorized baseline with the staged Round 131 changes. The historical scripts did not write into the research checkout.

## Exact correspondence controls

```text
CRT, affine and reverse-branch controls, non-descent across depth, rank-two HNF chains
and rank-three residue geometry passed at 2, 3, 5, 7 and 13.
Local split lattice models only. No d=230999 or admitted M3 datum constructed.
```

## Lean 4.19.0 and standard-axiom audit

```text
ℹ [6755/6756] Built RiemannPrimeGearbox
info: ././././RiemannPrimeGearbox.lean:69:0: 'RiemannPrimeGearbox.affine_comp' depends on axioms: [propext]
info: ././././RiemannPrimeGearbox.lean:70:0: 'RiemannPrimeGearbox.forward_comp' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannPrimeGearbox.lean:71:0: 'RiemannPrimeGearbox.forward_reverse' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannPrimeGearbox.lean:72:0: 'RiemannPrimeGearbox.reverse_forward' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannPrimeGearbox.lean:73:0: 'RiemannPrimeGearbox.mul_fibre' depends on axioms: [propext]
info: ././././RiemannPrimeGearbox.lean:74:0: 'RiemannPrimeGearbox.preserves_fibre_of_factorization' does not depend on any axioms
Build completed successfully.
702 axiom reports passed (standard axioms only)
```

The Lean theorems cover affine composition, finite matrix products and their transpose fibres, the additive description of a multiplication fibre and the implication of observation factorization. Lattice double-coset identification and the Gaussian interval count are written proofs. The exact controls use local models rather than admitted charged data.

## Isolated historical regression suite

All 56 scripts passed. The suite ran scripts/round*.py plus the timestamp-prefix axiom audit regression, the reviewed standalone-note checks, and the Prime Circle product sieve regression. The experimental checks were deterministic or used their existing fixed seeds. The protected paper, note, validation and data trees have an empty diff from the authorized baseline.
