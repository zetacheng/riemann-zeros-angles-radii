# Round 125 · Decisions and independent-review handoff

| Area | Decision | Limit and relevance |
| --- | --- | --- |
| Classical construction | C | The exponential and Fourier route gives an exact gear/Theta formulation. The reflection symmetry and Mellin relation are classical and leave the RH question unresolved. |
| Finite representation | C, with D for the direct parity identification | The Heisenberg/Weil structure is explicit. An odd cyclic shift cannot be intertwined with the parity-anticommuting even Frobenius generator on a nonzero faithful invariant image. |
| Integral structure | D for the standard bases | Positive elementary divisors and residue-rank collapse obstruct integral invertibility. Filtered transport or other lattices would require a separate interface. |
| Pinned CM connection | B at the complex one-curve level | The explicit basis intertwines the two pinned twisted torsion translations. It is a complex-linear map with a chosen period basis. The finite-adelic integral lift to the standard datum is unresolved. |
| M3 and its residues | C | The finite-degree image and required pairing test are specified. No new constraint on that image was established. The reviewed M2 freedom and inert precision threshold retain their scope. |
| RH relevance | C | No improved charged divisibility, arithmetic budget, or long-order remainder follows. Theta transport stays T3 and spectral bridge stays S2. |

Suspend the search for a gain from standard gear Fourier transport. An actionable reopening would require an integral admissible adelic generator or a proved residue restriction on the actual fixed charged image. This round supplies no evidence for declaring that all alternate integral models are impossible. The paper v49 and the independently reviewed standalone note are preserved.

## Claude independent review

- Verify the exact \(S,T\) characteristic conventions, span dimension and the two central actions. Check the odd-order obstruction against the actual even place orbit.
- Check the Newton change of basis, the interval valuation bound and the largest elementary divisor. Distinguish conventional normalization, residue collapse and precision of finite reconstruction.
- Compare the one-curve map directly with the pinned multiplier and `thetaShift`. Check the sign of the shift and the coefficient phases for both torsion generators.
- Check the first unproved map against `standardData`, `exists_hasNormalForm_jetSeries` and the charged Count interface. Confirm that there is no M3 witness or extra residue relation in these reports.
- Rerun the exact and Lean checks. The review is pending. Keep the pull request unmerged until review and authorization.

## Local verification

Lean 4.19.0 completed all 6,744 build jobs. The repository audit accepted 668 reports under the existing standard-axiom allowlist. All 50 executed round and standalone regression scripts passed, including the GitHub timestamp-prefix audit regression. The new exact script covers six primes at both tested levels. Review the GitHub checks on this pull request separately.
