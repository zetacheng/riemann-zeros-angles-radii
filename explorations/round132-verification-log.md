# Round 132 verification log

Baseline a0848d8c98cbfef441a769707e72061062edd7fe. The upstream checkout used for the written comparisons is 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The manuscript, standalone note, validation and data trees have an empty diff.

## Exact controls

```text
Moving/fixed fibres, dual rows, directional determinant factors and exact central paths passed.
Split local rank-two representatives checked at 2, 3, 5, 7 and 13.
No admitted M3 chart, d=230999 datum, or higher moment experiment was constructed.
```

## Full Lean 4.19.0 build and audit

```text
ℹ [6757/6758] Built RiemannCovariantGearbox
info: ././././RiemannCovariantGearbox.lean:79:0: 'RiemannCovariantGearbox.transport_comp' does not depend on any axioms
info: ././././RiemannCovariantGearbox.lean:80:0: 'RiemannCovariantGearbox.return_sum' depends on axioms: [propext, Quot.sound]
info: ././././RiemannCovariantGearbox.lean:81:0: 'RiemannCovariantGearbox.dual_transport' depends on axioms: [propext, Quot.sound]
info: ././././RiemannCovariantGearbox.lean:82:0: 'RiemannCovariantGearbox.fibre_iff_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././RiemannCovariantGearbox.lean:83:0: 'RiemannCovariantGearbox.stabilizer_paths' does not depend on any axioms
info: ././././RiemannCovariantGearbox.lean:84:0: 'RiemannCovariantGearbox.observationKernel_largest' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully.
708 axiom reports passed (standard axioms only)
```

The Lean module covers abstract composition, return sums, dual evaluation, fibres, stabilizer comparison and the largest stable observation kernel. The pinned lift, height-block theorem and central representatives are written source comparisons. The exact controls use local split representatives and elementary observation models. No test identifies them with transported admitted data.
