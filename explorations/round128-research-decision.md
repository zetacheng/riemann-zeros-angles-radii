# Round 128 · Decisions and independent-review handoff

| Component | Decision | Scope |
| --- | --- | --- |
| Higher coefficient recursion | B | Exact unit recursion for all supported indices. First five expressions are tabulated. |
| Genuine CM coefficients | B | Exact \(d=7\) pinned-type data at five inert primes, with independent Lagrange checks at \(p=3\). The \(d=230999\) coefficients were not computed. |
| Coordinate invariance | D for invariance of higher valuations | The first normalized coefficient and the \(p^2\) floor survive the admissible changes; the second and later valuations vary. |
| Frobenius factorization | B | Pinned double relative Frobenius modulo \(p\), giving a genuine strengthened parameter floor. Exact monomial reduction in the audited \(d=7\) chart needs its additional descent. |
| Lubin–Tate comparison | B for the explicit \(d=7\) local module, C for charged relevance | An integral strict comparison over the indicated fields. No equality of transported theta data or charged test. |
| Sparse model and carries | B for the sparse envelope, C for charged relevance | Exact degree-dependent estimate, with finite or recursive carry calculations. |
| Theta transfer | D for the proposed uniform depth-two one-curve congruence | Explicit genuine CM remainder at depth one, despite the stronger parameter estimate. The perturbation estimate between power models remains valid. |
| Actual M3 restrictions and RH relevance | C | No new admissible charged witness, condition on the image, better Count estimate, or global gain. |

Suspend the route from higher universal parameter divisibility to a stronger charged estimate on the current interface. A reopening would require new information about the actual logarithmic correction or admitted charged image. The one-curve counterexample addresses a specific comparison and leaves other decompositions open. T3 and S2 are retained. This round does not start Round 129 or v50.

## Verification and review

The written proofs carry the geometric factorization and actual CM coefficient identification. The Lean module checks the algebraic recursion, sparse factor, coordinate correction and divisibility calculation. The reproducible script uses independent Lagrange inversion at \(p=3\), exact rational arithmetic for all tables, and controlled comparisons for equal-valuation cancellation and strict coordinate change. Historical scripts run in an isolated copy. v49, notes and validation outputs are protected.

For Claude's review, check the derivative argument over the possibly nonreduced \(R/pR\); verify the integral formal-group identification at the translated 2-torsion point and the pin's degree-\(p\) support; then check the two rational coordinate comparisons and the actual one-curve log coefficient computation. In particular check that the \(p=13,d=7\) obstruction is separate from the unsampled \(d=230999\) curve and from M3. Rerun Lean, axiom audit and isolated regression scripts. Leave the PR open until review and explicit author authorization.
