# Round 115 — Arithmetic anatomy and Prime Circles

Version 48 is a **review candidate**. The new Part XI follows the full labelled CM coupling, the positive-part cutoff, the signed long-order prime remainder, the full-fibre mark and the selective marked Hecke action, then the local carrying and reciprocal volume comparison. Prime Circles is the original geometric insight of Zeta Cheng, documented in entry 412. The precise orbit and polynomial formulations, independent checks and implementation are attributed separately. [Attribution](round115-author-contribution-attribution.md)

The baseline is Round 114 implementation 1fd0cf35d23635d129852d30eeac90ee10245f43 and Claude review 4e6bb3d, with Alpöge 5b395ffb49b628e2f373f664a8160f4fbfb7e88c and TauCeti 2a9233e5be32675476ae438bef6f6dd4ba93eb64. In particular, the order-one equality is in the quotient only, and the direction deficit does not supply the signed zero test. No independent RH theorem is claimed.

| Gates | Result |
| --- | --- |
| 1–6 | Source-level reconstruction. Formal exponent, odd/even and ramified layers, truncated degree prices, long weighted kernel, direction cancellation. |
| 7–11 | Source-level reconstruction and exact combinatorial mechanism. Full quotient correction, all odd collision coverage, selective edge integral image and \(m\)-fold prefix transfer. |
| 12–15 | Written algebraic reformulation. Residue-circle covering and compatible modulus chain, torus-valued displacement and fixed orbit-angle displacement. |
| 16–20 | Written finite operator proof. Unitarity, finite Fourier spectrum, parity anticommutation, zero same-parity odd blocks and paired opposite modes. Lean verifies the finite-index and parity components. |
| 21 | Written proof. Choose the origin over the globally marked prime for each conjugate pair. Flipping only one of several orbits over one pair is incompatible. |
| 22–24 | Exact polynomial and formal-series reformulation. Ordinary transpose, \(p^e:1\) exponents, characteristic-zero cross terms and independent variable masks retained. |
| 25 | Domain distinction established. An intertwiner with marked Hecke and integral Fourier jet compatibility remain unresolved. |
| 26–29 | Source-level reconstruction. Common local quantifiers, rational normalization, rank and height cancellation, final inequality and analytic nonvanishing hypotheses. |
| 30–31 | Completed audit of the quantitative margins and original author attribution. |
| 32–33 | Manuscript and diagrams completed as a candidate. Build and verification scope recorded separately. |
| 34–35 | Dependencies recorded and independent review handoff prepared. Claude has yet to review v48. |

## Navigation

- [Verified proof information flow](verified-proof-arithmetic-information-flow.md) · [Slack and dependency audit](arithmetic-anatomy-slack-and-dependency-audit.md)
- [Quotient congruence](prime-circles-quotient-congruence.md) · [Finite shift and parity](frobenius-orbit-operators.md) · [Full-mark compatibility](frobenius-parity-full-mark-compatibility.md) · [Nonlinear identity](weighted-nonlinear-frobenius-coupling.md)
- [Tutorial](tutorial-prime-circles-and-arithmetic-anatomy.md) · [v48 change log](../paper/VERSION_HISTORY.md) · [Verification and handoff](v48-integration-and-verification.md)
- [Research decision](round115-research-decision.md) · [Unresolved register](unresolved-research-register.md)
