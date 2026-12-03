# Round 134 verification log

Authorized baseline 3b54db5d3a49ccb9e7fb5fc9c4899d7391609b0b. The finalized v50 manuscript, standalone note, validation outputs and archived data have an empty diff.

## Exact controls

The script used primes 3, 5 and 7 at depths 1–3, with a separate dyadic experiment. The affine coefficients are exhaustive at depth one and sampled as documented in the script at larger depths. The counts below were emitted by the successful isolated run.

```text
additive image candidates: 4744
affine ordered pairs: 10883
assertions: 61311
contraction inputs: 7019
cyclic projector pairs: 29
dyadic vector states: 84
fixed-point evaluations: 21303
local scalar states: 593
matrix response vector inputs: 548689
prime-channel pairs: 108
reverse input-output pairs: 3123
sampled ordering inputs: 32649
split table products: 144
synthesis coefficients: 2259
synthesis word pairs: 1323
Exact controls only. No admitted arithmetic data tested.
```

## Lean 4.19.0 full build and audit

```text
info: ././././RiemannPrimeChannelSelector.lean:108:0: 'RiemannPrimeChannelSelector.affine_order_difference' depends on axioms: [propext, Quot.sound]
info: ././././RiemannPrimeChannelSelector.lean:109:0: 'RiemannPrimeChannelSelector.affine_commute_iff' depends on axioms: [propext, Quot.sound]
info: ././././RiemannPrimeChannelSelector.lean:110:0: 'RiemannPrimeChannelSelector.twisted_pow' depends on axioms: [propext]
info: ././././RiemannPrimeChannelSelector.lean:111:0: 'RiemannPrimeChannelSelector.odd_order_anti' depends on axioms: [propext, Quot.sound]
info: ././././RiemannPrimeChannelSelector.lean:112:0: 'RiemannPrimeChannelSelector.unnormalized_selectors' depends on axioms: [propext, Quot.sound]
info: ././././RiemannPrimeChannelSelector.lean:113:0: 'RiemannPrimeChannelSelector.normalized_selector_square' does not depend on any axioms
info: ././././RiemannPrimeChannelSelector.lean:114:0: 'RiemannPrimeChannelSelector.normalized_selector_cross' does not depend on any axioms
info: ././././RiemannPrimeChannelSelector.lean:115:0: 'RiemannPrimeChannelSelector.graded_product' does not depend on any axioms
info: ././././RiemannPrimeChannelSelector.lean:116:0: 'RiemannPrimeChannelSelector.orthogonal_cross_block' does not depend on any axioms
info: ././././RiemannPrimeChannelSelector.lean:117:0: 'RiemannPrimeChannelSelector.prime_channel_orthogonal' does not depend on any axioms
info: ././././RiemannPrimeChannelSelector.lean:118:0: 'RiemannPrimeChannelSelector.affine_reduction' depends on axioms: [propext]
Build completed successfully.
728 axiom reports passed (standard axioms only)
```

The module formalizes the affine ordering test, twisted powers, odd-order obstruction, normalized and unnormalized selector properties, graded products, orthogonal block separation, prime-channel orthogonality, and affine reduction. Smith response analysis, periodic state classification, dyadic lattice analysis and the restricted synthesis theorem are written proofs. No admitted arithmetic application is asserted.
