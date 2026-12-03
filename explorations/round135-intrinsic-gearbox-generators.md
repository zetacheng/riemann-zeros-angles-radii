# Round 135 · Intrinsic Prime Gearbox generators

Use the authorized merge a61a30a8c2149d5e6552b890a85ffb97a0ddd52a and the pinned arithmetic source 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. This round fixes the generator alphabet and distinguishes state transformations, linear operator algebras and actual arithmetic representations.

| Track | Result |
| --- | --- |
| Finite and inverse-limit state maps | Rotation with carry, scale and the unit generators give the exact local affine monoid. Carry suppression is an additional digit operation unless it is the top gear. [Carry](rotation-carry-generator-algebra.md) · [Minimal generators](minimal-affine-generating-sets.md) |
| Homogeneous matrices | Rotation and scale generate exactly the upper triangular algebra over the local coefficient rings; the reverse channel is excluded by an invariant line. [Homogeneous](homogeneous-operator-completeness.md) |
| Free-state completeness | Depth kernels are exactly a subsequence of the augmentation-power flag in characteristic \(p\). The intrinsic algebra equals the full flag algebra at depth one over \(\mathbb F_p\) and is smaller at greater depth. [Depth](free-state-invariant-filtrations.md) · [Characteristic p](characteristic-p-rotation-algebra.md) |
| Scale and units | Scale multiplies degree by \(p\); tame eigencharacters group degrees mod \(p-1\); wild principal units have an exact leading change. [Scale](scale-frobenius-filtration.md) · [Unit channels](tame-wild-operator-channels.md) |
| Synthesis and reverse completion | Sharp reachable ideals for the intrinsic commutator alphabet, including the dyadic positive-degree exception. Reverse scale preserves the flag at fixed characteristic-\(p\) depth, fails across depths, and gives full generation only after inverting \(p\). [Synthesis](intrinsic-operator-synthesis.md) · [Completion](minimal-operator-completion.md) |
| Actual arithmetic comparison | The formal truncated map identifies coefficient-linear power substitutions only. There is no source-defined theta or charged-jet intertwiner. [Frobenius and logarithmic degrees](intrinsic-frobenius-comparison.md) |

The local results are mathematical statements on named finite carriers. Exact controls test them at primes 2, 3, 5 and 7 at depths 1–3. [Decisions](round135-research-decision.md) · [Verification](round135-verification-log.md)
