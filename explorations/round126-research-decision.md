# Round 126 · Decisions and independent-review handoff

| Area | Decision | Scope |
| --- | --- | --- |
| Residual invertibility | C | Exact integral isometry when the standard-lattice input is available. |
| Symmetry preservation | D for the original homogeneous action on nontrivial pure generators | The inhomogeneous correction is exactly the difference of the two actions. Reconstructing the normalized Fourier component retains its standard-lattice cost. |
| Graph transport | C, with D for equal-precision reconstruction from the Fourier output alone | Paired symmetry, saturated rank-\(N\) graph, and reversible ambient shear. The full direct sum has rank \(2N\). |
| Binomial encoding | C | Unimodular digit interpolation with a quantified wrap correction; the original Fourier elementary divisors are invariant. |
| Theta compatibility | C, with the inherited Round 125 complex comparison | Same complex section space and a conditional framed generic-fibre model. No comparison with the prescribed integral CM or automorphic lattice. |
| Integral adelic lift | C | The first unproved map is a lift of the framed action to admissible finite-adelic generators, compatible with normalization, twists and the required lattice. |
| M3 and RH relevance | C | The proposed encodings produce no source-derived relation, favorable charged Smith support, or net divisibility gain. No new bound to propagate. |

Stop the residual Fourier route on the given interface. A concrete reopening condition is an independently available, integral bypass map into the actual adelic datum, or a proved residue restriction on the charged image that identifies a useful functional in the transported coordinates. An abstract stable lattice by itself does not meet that condition. The published v49 and standalone note are preserved. Classifications stay T3 and S2.

## Verification

The Lean 4.19.0 build and the audit of 676 standard-axiom reports passed. Eight new Lean reports cover the all-ones square, nilpotent inverse, geometric polynomial, unit criterion, inhomogeneous identity, reversible shear, paired graph identity and the general no-factorization criterion. The DVR/spectral conclusions, occurrence of alternative lattices and exact functional precision are written proofs. The exact script tests \(p=2,3,5,13,17,19,23\) at both levels and every input in the \((3,1)\) residue example. The \(p=2\) tests are algebraic edge cases, and none of these tests are pinned charged automorphic witnesses. All 51 local regression scripts passed, including the historical, timestamp-prefix and standalone-note checks.

## Claude review checklist

- Check both directions of the integral congruence theorem and the separate normalization cost. Verify the trace-projector multiplicities including \(p=2\).
- Verify the uniformizer grading in the digit residual formula and the signed Heisenberg identities, including the exceptional half-turn conditions.
- Check the scalar-kernel argument for a common stable lattice, and the lower quotient cost for an enlargement containing the standard lattice.
- Check the exact functional criterion at low precision, including inactive coordinates. Verify the equal-precision no-factorization claim and its restriction to the unrestricted standard source lattice.
- Review the difference between the framed algebraic model, the pinned analytic one-curve sections, and the unproved finite-adelic lift. Confirm the Count bound and inert precision threshold are carried over with their scopes.
- Rerun the exact and Lean checks and record independent findings. Leave this PR unmerged pending review and author authorization.
