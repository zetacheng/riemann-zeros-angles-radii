# Round 122 — p-adic local flattening and charged Schur compatibility

The reviewed baseline is `1984d2c7b3259c0c69b60e4fdf4babe54a637ef5`, the merge of PR #9. The Round 121 implementation `4d6569444a7ffca21476b188016939d206811622` and Claude's reviews `de2174d`, `53756a7` are its ancestors. The [supplementary review](review-round121.md#2a-supplementary-review-full-request-parts-ad) distinguishes exact commutation in \(z\)-coordinates from integral descent in \(T\)-coordinates and the positive leading derivative cost. This round tests rescaling against both distinctions. Its outcome is C for pure rescaling, E for standalone results, with a structural blocker for the wider charged question.

| Topic | Proofs and records |
| --- | --- |
| Actual charged operations and admissible errors | [Exact vs approximate](pinned-exact-versus-approximate-compatibility.md), [annihilator descent](approximate-charged-annihilator-descent.md), [precision](local-flattening-required-precision.md) |
| Actual arrows and scaling | [Kernel envelope](padic-isogeny-local-flattening.md), [directional defect](nonlinear-directional-defect-bounds.md), [asymmetric radii](asymmetric-isogeny-scaling-radii.md) |
| Formal laws and exact local logarithm | [Group law](formal-group-local-linearization.md), [sharp logarithm radii](formal-logarithm-denominator-analysis.md) |
| Recovery, budgets and stability | [Derivative costs](derivative-recovery-and-scaling-costs.md), [no free gain](scaling-conjugation-no-free-gain.md), [optimization](local-flattening-budget-optimization.md), [reserve](reserve-stability-under-perturbation.md), [composition](approximate-transport-composition.md) |
| Preservation and handoff | [Decision and 36 gates](round122-research-decision.md), [independent-results register](independent-mathematical-results-register.md), [tutorial](tutorial-padic-local-flattening.md) |

For either actual degree-\(p\) arrow with uniform kernel radius \(h\), the coefficient bounds give an exact Gauss minimum \(\min(d+r,pr)\) with \(d=(p-1)h\), so the normalized map is integral precisely at \(r\ge h\). The corresponding sharp integral strict log and inverse radii for the two endpoints are \(1/(p^2-1)\) and \(p/(p^2-1)\). These are written mathematical proofs. The Lean module verifies determinant invariance under conjugation, stability of the image with a reserve under contained perturbations, and the scalar recovery identity. The scripts exercise the actual numerical envelopes plus explicitly labeled proxy polynomial and lattice models.

From the repository root in Lean 4.19.0:

```sh
python3 scripts/round122_local_flattening.py
python3 scripts/round121_charged_schur_costs.py
(cd lean && lake build) > /tmp/round122-build.log 2>&1
python3 scripts/audit_lean_axioms.py /tmp/round122-build.log
```

The full build and repository-wide audit passed with 660 reports and only standard Lean axioms. The audit also accepts the timestamp prefixes seen in downloaded GitHub CLI logs, addressing the Round 121 review.

Historical entries and formal paper v48 are preserved. The charged transport and broader nonmaximal-CM route remain suspended until a concrete new carrier comparison is shown.

## Post-review amendment

The [intrinsic and sufficient-information audit](charged-information-and-intrinsic-transport-cost.md) separates a necessary matched-symbol valuation from charged rank and relative colength. The [nonmaximal-order coefficient audit](directional-coefficients-nonmaximal-order.md) includes the actual \(p^w\) and torsion factors, a sharp local scalar correction criterion and an obstruction for universally quantified null-frame inputs. Claude's five preservation recommendations are addressed by the standalone [note PDF](../notes/Integral_Theta_Transport_and_Jet_Filtrations.pdf), [LaTeX source](../notes/Integral_Theta_Transport_and_Jet_Filtrations.tex) and [exact examples](../scripts/nonmaximal_cm_theta_note.py). These files are separate from v48.

To reproduce the note, run `python3 scripts/nonmaximal_cm_theta_note.py` and `latexmk -pdf -outdir=/tmp/round122-note notes/Integral_Theta_Transport_and_Jet_Filtrations.tex`. The axiom audit accepts local logs as well as timestamped CI logs.
