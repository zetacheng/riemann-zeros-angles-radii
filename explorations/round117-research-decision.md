# Round 117 research decision and Claude handoff

The phase-square route ends at the classical additive wheel character. The relative phase gives a signed sieve whose polylogarithmic-range averages can be controlled uniformly in the interval start by sparse inclusion-exclusion. Larger-cutoff signed correlation and a usable transfer to support remain open. The next mathematical question would be whether signed pair correlation at a power cutoff has cancellation beyond classical unsigned bounds. A much smaller signed sum by itself would still give no unweighted lower bound. No spectral upgrade is supported.

| Gates | Outcome |
| --- | --- |
| 1–6 | Complete. Pure phase and zero extension, injective squared label, explicit inverse, coprimality, linear rotation and floor sign. |
| 7–13 | Complete. Local and global increments, floor counts with oriented intervals, cocycle on surviving triples, midpoint and fixed-gap identities. |
| 14–18 | Complete. Exact local, global and conditional correlations, fixed-even-gap asymptotics, twin midpoint decorrelation on a full period. |
| 19–23 | Complete. Cotangent transform and product spectrum, Parseval, shifted Ramanujan spectrum and translated variance. |
| 24 | Complete within range. Prescribed-interval power saving for relative phase at every fixed polylogarithmic cutoff. The one-point pure phase has a low-cutoff periodicity bound. A signed main term at power or square-root cutoffs remains open. |
| 25 | No gain over classical benchmark. The signed bound improves the generic period bound in its range and is proved by an elementary truncated inclusion-exclusion argument. |
| 26 | Partial. All-frequency energy exactly reconstructs support. Independent signed and unsigned estimates control sign splits in the polylogarithmic range. No signed-to-unsigned estimate at the primality cutoff. |
| 27–29 | Complete as finite return-count identities and classical Dirichlet series. Full midpoint multiplicity needs separate interior counters to avoid excluding the endpoints. |
| 30–31 | No new zero-sensitive estimate. Fixed-wheel obstruction and the separate growing-cutoff problem are documented. |
| 32 | Complete. Zeta Cheng's entries 412 and 416 preserved; follow-up development and verification recorded separately. |
| 33–34 | Lean 4.19.0 full build, 637 repository axiom reports (8 new), and exact tests passed locally. The audit found only propext, Classical.choice and Quot.sound. GitHub Actions status is on the PR. This document provides the independent review handoff; Claude's Round 117 review is pending. |
| 35 | No change. Spectral bridge S2. |

## Independent review checklist

1. Check the residue-label square and the parity lift, including \(p=2\), the empty wheel, negative starts, and the difference between unsquared and squared minimum spacing.
2. Verify the four exceptional cases for pair statistics: coincident forbidden residues, \(p=2\), a negative gap, and gaps large enough to wrap across several full turns.
3. Recheck the ordered truncation remainder with local weight \(-2\), the CRT discrepancy per pattern, and the cutoff exponent with \(A\) fixed. Check the equal-length balance example and the explicit frequency-energy reconstruction.
4. Check that the all-power chord phase has no Liouville support claim at true endpoints, and that the interior-return version does produce the sign.
5. From the root run the exact script with Python, and from lean/ run lake build with Lean 4.19.0. Axiom lines for the new module are explicit. For reproducibility and test scope see the files below.
6. Verify entries 412, 416 and 422–423, and the absence of paper changes relative to the reviewed main. A separate v48 attribution clarification on main (ff3c060) is independent of this round. The Round 116 [review](review-round116.md) was incorporated after it merged during this round; it remains separate from the pending Round 117 review.

[Round 116 PR #4](https://github.com/zetacheng/riemann-zeros-angles-radii/pull/4) · [Round 117 report](round117-prime-circle-phase-geometry.md) · [Proof](prime-circle-short-interval-estimates.md) · [Exact tests](../scripts/round117_prime_circle_phase.py) · [Contributions](../CONTRIBUTIONS_LOG.md)
