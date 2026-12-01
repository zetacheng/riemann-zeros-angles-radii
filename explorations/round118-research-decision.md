# Round 118 research decision and independent review

The finite orbit construction is an exact algebraic reformulation. There is an arithmetically specified splitting factor over \(\mathbb Q(\zeta_m)\) and an actual residue conjugation rule. At the model level there is an explicit splitting-field comparison with a nonunit determinant. Rational ramification, the comparison of shift squares, and the failure of the odd relabeling on the weighted depth filtration obstruct direct identification. No general nonexistence statement about all possible weighted jet subquotients follows. Leave this route at these limits unless there is an independently specified \(p\)-adic action on the actual integral diagram, with a new valuation or colength theorem. The Prime Circle Product Sieve stays paused. v48 and S2 are unchanged.

| Gate | Status | Result |
| --- | --- | --- |
| 1 | Complete | Pinned order-one exceptional branch, \(a\)-orbit and conjugate fibres reconstructed. |
| 2 | Complete | Anticommutation including the cyclic wrap. |
| 3 | Complete | Basepoint multiplies \(P\) by the parity of the basepoint shift; full mark fixes the fibre orientation. |
| 4 | Complete | Antipodal Fourier pairing. |
| 5 | Complete | Chiral operators, joint spectrum, multiplicities, kernels and zero index. |
| 6 | Complete | Complex full block algebra. |
| 7 | Complete | Centre and ambient commutant equal the even-shift algebra. |
| 8 | Complete | Two-dimensional \(U^2\)-blocks. |
| 9 | Complete | Hamilton and Clifford relations. |
| 10 | Complete | Global square-root choices and real obstruction for even \(r\). |
| 11 | Complete | Unit-quaternion realization of \(SU(2)\). |
| 12 | Complete | Conjugation on imaginary quaternions, double cover and kernel. |
| 13 | Complete | Distinct spin lifts as matrices, common adjoint rotation, no arithmetic choice from the central square alone. |
| 14 | Complete | \(B_{p,\infty}\) by good inert CM reduction and geometric endomorphisms; model-specific global order basis unnecessary. |
| 15 | Partial | Normalized local square and trace-zero criterion established. No pinned identification with a geometric \(\mathbb F_p\)-Frobenius chosen. |
| 16 | Complete | Reduced norm, half-integer valuation, maximal order and radical. |
| 17 | Complete | Odd-\(p\) rational ramification obstruction. |
| 18 | Complete | Scalar-extension maps, norms and distinction from the rational split factors. |
| 19 | Complete | Rational cyclotomic centre and split factors. |
| 20 | Complete | Generated integral order, conductor and index. |
| 21 | Complete | Abstract reduction and lattice-image reduction at 2. |
| 22 | Complete | Norm criterion, unit versus odd-valuation parameter. |
| 23 | Complete | Weighted split model and explicit lattice obstruction; no assertion that the model is the pinned edge operator. |
| 24 | Partial | Rank-two semilinear model and the actual residue step; no such action descended on the pinned jets. |
| 25 | Partial | Graded residue relation and incompatible valuation scales; no integral comparison with the upstream formal parameter. |
| 26 | Complete | Nonlinear exponents and cross-parity support preserved by the mask identity. |
| 27 | Complete | Weighted chart, edge action, restriction and source scope reconstructed. |
| 28 | Partial | Direct finite-order intertwiner and filtration-preserving odd relabeling obstructed. More general intertwiners unresolved. |
| 29 | Partial | Actual edge and ramified compatibility of the marked operator reconstructed. No quaternion intertwiner with it. |
| 30 | Complete | Comparison norm and lattice costs distinguished from the pinned colength bound; no new bound. |
| 31 | Complete | Residue conjugation, scalar-extension models and relabeling separated. |
| 32 | Complete | Orbit-length spectral invariants and no known connection with the long prime remainder or Riemann zeros. |
| 33 | Complete | Author, ChatGPT and Codex contributions recorded separately; historical entries preserved. |
| 34 | Complete | Full Lean 4.19.0 build, 647 repository axiom reports (10 new, standard axioms only) and exact tests passed locally. GitHub CI is reported by the PR checks. |
| 35 | Complete | Handoff below; Claude's independent Round 118 review is pending. |

## Review checklist

1. Check which step is the quotient identity and which is the even full-order theorem, and check basepoint versus mark orientation.
2. Recompute the cyclotomic algebra, order congruences and two reductions at 2. Check the difference between a real form chosen in a complex block and the rational descent.
3. Check the local presentation, the trace-zero condition, even local degree criterion for splitting, the forced splitting factor from the two-adic order bound, and the lattice comparison by \(\operatorname{diag}(1,t)\).
4. Check absence of a Frobenius identification on the pinned chart. Verify the finite-order vanishing and the depth reversal separately, with the correct range of claims.
5. Run `python3 scripts/round118_frobenius_quaternion.py` and the full Lean 4.19.0 build in `lean/`; inspect its `#print axioms` statements. Check paper files and historical contribution lines against the base.

[Round 118 report](round118-frobenius-chiral-quaternion-geometry.md) · [Attribution](../CONTRIBUTIONS_LOG.md)
