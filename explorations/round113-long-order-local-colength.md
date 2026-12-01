# Round 113 — Long-order local colength

**Partial replacement of the marked Hecke construction.** For actual small nonsplit \(p,\iota\), let \(L\) be the integral source module, \(\lambda=\mathrm{loss}(p)\), and \(c=m\,\mathrm{collisionSum}(p,\varnothing)\). When
\[
t=\lceil\max(0,c-\lambda)\rceil\le2\lambda ,
\]
the common module \(p^t L\) gives the original gauge bound and determinant carrier \(p^{t\dim_{\mathbb C}(\mathrm{SourceForm})}\). A written existence proof supplies exceptional primes in this subclass with \(t>0\) on actual admissible scales. The matrix-jet input is still used. The scalar criterion can fail at fixed order-one exceptional primes. Those primes retain the original Hecke proof in the mixed global carrying argument.

**Ramp correspondence — formal analogy only.** The finite free actual source chart is over a nondiscrete valuation ring. It gives exact coordinates for form values and an explicit intersection of all tested gauge rows. It does not prove a bounded Smith profile for the whole family. The positive part in the jet bound retains divisibility, while the Smith positive part charges for extra divisibility.

Baseline: Round 112 c68a980fc44ffefdb094740082235f0652b2dbe2, Claude review and correction afe6c9d. Alpöge pin 5b395ffb49b628e2f373f664a8160f4fbfb7e88c, TauCeti pin 2a9233e5be32675476ae438bef6f6dd4ba93eb64. The short-order ramp enters the cancelling direction term. The long-order ramp supplies the original smoothed prime-power kernel and signed remainder. The level and source span are fixed in each local comparison, v47 is unchanged, and spectral bridge remains S2.

- [Local theorem and cases](local-colength-theorem-reconstruction.md) · [Partner ramp and losses](long-order-partner-ramp-and-local-loss.md)
- [Elementary-divisor identities](elementary-divisor-colength-ramp.md) · [Actual source chart and common tests](common-submodule-colength-audit.md) · [Correspondence decision](partner-ramp-correspondence-assessment.md)
- [Partial replacement and which primes it covers](independent-local-colength-replacement.md) · [Carrying and analytic compatibility](local-colength-to-global-carrying.md) · [Tutorial](tutorial-partner-ramp-and-elementary-divisors.md)

| Gate | Result |
| --- | --- |
| 1–5 | Complete, source-level reconstruction. Exact valuation ring, quantifiers, definition of ColengthDvd, prime cases and both named inputs. |
| 6–8 | Complete, source-level reconstruction. The jet bound retains labelled long-order gains; only the scalar gain has been split from the short-order part. A map-level separation remains unresolved. |
| 9–10 | Complete, standard algebraic lemmas for discrete lengths and principal finite valuation-ring carriers. |
| 11 | Partly complete, exact actual source chart and scalar map. The common composite-lift tests admit a row formulation, with no jointly controlled finite Smith matrix. |
| 12 | Unresolved as an actual correspondence, classified as formal analogy. |
| 13 | Complete on the proved subclass, unresolved on the remaining exceptional primes without the original Hecke argument. |
| 14 | Unresolved for a quantified common row module or filtration. |
| 15 | Unresolved. The unmarked gauge proof keeps the matrix-jet theorem le_divisibilityBound. |
| 16 | Partial replacement of \(m\)-fold marked Hecke, including a nonvacuous set of exceptional primes. Full replacement unresolved. |
| 17–19 | Complete for the partial replacement and its mixed global propagation. Both local bounds, carrying, the original signed long remainder and its analytic precision are preserved. Full-family independent propagation is not triggered. |
| 20 | Round 114 should focus on the exceptional primes with \(\operatorname{ord}_{q_0}(-p)=1\). Seek an actual common integral restriction which controls the growing range of active collision layers with the same gauge and determinant bounds. Removing any fixed number of layers leaves the unmarked scalar test insufficient at fixed \(p\). Stop general Smith correspondence and keep the paused routes closed. |

## Claude independent review handoff

Check the free-level source chart with representatives integral above \(p\), the determinant-carrier argument for \(p^tL\), the geometric-series calculation of the unmarked collision sum with no truncation, and the choice of an order-three congruence and dyadic \(m\) which yields positive \(t\). Verify that no marked-operator result enters the new gauge or colength proof. Check that the mixed proof makes the identical local assertions at every prime and keeps the original eventual analytic quantifiers. The finite computations are proxies, with no evaluation of actual large-dimensional lifts. Run the exact script and Lean 4.19.0 build. The Lean module proves the budget inequalities for the scalar step. The actual lattice application and the prime subclass are written proofs.
