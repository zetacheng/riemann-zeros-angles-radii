# Round 126 · Residual Fourier transport and integral automorphic reconstruction

Use reviewed merge `ac00a8d1c52b685636f07db0b967e0b935b44b8a` of [PR #14](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/14), with candidate `c9b7326`, [Claude's review](review-round125.md), and the author's merge authorization (entry 472). The implementation is based on corrected main `aea8300` ([PR #15](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/15)), which restores v49 outputs from `af5f4c2`. The upstream pin is `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. The review's distinction between valuation-neutral prime-to-\(p\) transport and precision-losing standard \(p\)-power transport is kept throughout.

Zeta Cheng proposed retaining the original signal as a bypass beside the relative transformed component, drawing on residual architectures. ChatGPT formulated \(A_\lambda=I+\lambda M_N\) and its elementary inverse and inhomogeneous intertwining. Codex independently checked the mathematics, extended the precision and source comparisons, and implemented the verification.

| Component | Result and proof |
| --- | --- |
| Additive residual | For \(N=p^k\), every integral \(\lambda\) gives a standard-lattice isometry preserving each congruence in both directions. The explicit polynomial inverse, spectrum, and repeated reductions are given in [invertibility](residual-fourier-invertibility.md). |
| Relative phase | The initial form of a nonzero phase difference gives the first differing digit modulo \(p\); full decoding needs higher precision. [Relative gears](residual-gear-connection.md) |
| Symmetry | The inhomogeneous law is consistent and is the original Fourier equation with a known defect. Homogeneous symmetry fails on every nontrivial pure generator. [Heisenberg and Weil](residual-heisenberg-weil-relations.md) |
| Graph | An integral shear gives a split saturated graph of rank \(N\) in rank \(2N\). The first projection is an isomorphism and the second inherits the Fourier cost. [Graph transport](reversible-graph-transport.md) |
| Binomial encoding | Unimodular evaluation, Lucas digits and exact valuation of the wrap correction. [Binomial and Mahler](binomial-mahler-gear-encoding.md) |
| No-go scope | No equal-precision bypass can be synthesized from degraded \(Mx\) on the standard lattice. Abstract simultaneous stable Weil lattices do exist; comparing an enlargement containing the standard lattice has an explicit lower cost. [Scope and proofs](residual-transport-no-go-theorems.md) |
| One-curve theta | Addition is well-defined in the reviewed complex section space. Frames give a conditional algebraic realization without identifying the integral geometric or automorphic lattice. [CM interface](residual-cm-theta-interface.md) |
| Adelic/M3 | The source takes an admitted \(f\), without an established standard gear model. The framed action has no integral lift through the standard datum, charged jets and determinant carrier. [Pinned source audit](integral-adelic-residual-lift.md) |
| Targeted recovery | For any identified Smith-coordinate row, the functional can be recovered exactly when the output precision satisfies the active-coordinate test. No favorable support is known for the actual charged row. [Exact criterion](functional-specific-precision-cost.md) |

The algebraic identities and standard filtration arguments are P0/P1. The existing pinned complex interface is retained as a Round 125 P2 application. This round makes no originality claim for residual architectures or integral change of basis. The [decision and review checklist](round126-research-decision.md) separate the available isometry from the unavailable arithmetic lift.
