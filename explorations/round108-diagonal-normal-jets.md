# Round 108 — Diagonal restriction, normal jets and arithmetic Sharpness

Baseline is Round 107 at 01432bd84e629b8ce6d466763a9d523e5dbbb799 and Claude's review at 7ef69c1. The formal-group, Sharpness and Schur statements are checked against upstream 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. Round 107's diagonal calculation is an instance of a complete pinned unit theorem. The new test is on the forward differential-polynomial space at the actual first-step diagram. [Round 107 review](review-round107.md)

## Result

The marked two-block Sharpness theorem has a normal-jet proof using the pinned integral unit and the residue of the indicated partner derivatives. Dividing by the diagonal unit preserves the specified strict lowest residue in that proof. After this division the ratio is still field-valued and has negative valuation at some marked coefficients.

The comparison with Theorem A encounters a **rank-one kernel in the full formal jet module at the actual admissible shape**. The actual first-step lift has height-\(k\) columns, \(k>1\), and sufficient place degree to pad the marked twelve-row coefficient into one column. The labeled coefficient survives with the exact original normalization, but every forward Schur test vanishes on that padded submodule. This gives a written no-factorization theorem for coefficient-preserving one-column padding. The construction uses a real inverse witness and the actual admissible diagram with a formal padding between them. It remains open whether another map from marked finite data into the actual charged lattice can supply enough source directions and preserve the marked coefficient. [Main comparison](forward-jet-indicator-comparison.md)

Over the shared field one can form the sixfold formal ambient algebra; its diagonal kills all normal directions and the two-block map keeps \(d\) of \(5d\). The jointly graded finite formal jet lattice is split by monomials. Selecting the first nonzero degree sequentially in the two filtrations can yield different pieces. Neither geometric construction restores what the matrix minors lose. [Diagonal kernel and Rees audit](rees-algebra-valuation-filtration.md)

## Fixed data and quantifiers

Fix admissible \(D\), the actual two-scale \(\kappa_\sigma\), a qualifying main pair of critical index \(z\), and \(l_\sigma=\operatorname{negWeight}(\sigma)-z\) in \([\kappa_\sigma,\kappa_\sigma+x^{42}]\). For the local coupling calculation take an odd inert comparison prime \(p\), a chosen embedding \(\iota_p\), and an allowed family at that prime. The inverse twelve-copy theorem fixes \(t\) for the profile and chooses \((\alpha,y_0)\) after the modulus, prime and embedding. It gives an inequality at twelve copies and an equality for the specified, scaled two-block coefficient. Every admissible parameter argument here is symbolic. Finite polynomial tests are algebraic proxies. [Inverse theorem and normalization](upstream-diagonal-integrality.md) · [Two-block calculation](normal-jet-frobenius-couplings.md)

The forward profile \(a,\kappa\), charged standard data, congruence cover and restricted-lattice colength keep their own roles. The common rank-\((1,12)\) finite datum interface does not transport them to the first actual rank pair. No usable valuation-loss bound \(C_p\), new common multiplier, or improvement of \(6B-J+P_*\) follows. The existing proof still carries the partner ramp. This round derives no new prime transform or zero restriction. Spectral bridge remains **S2**.

## Decision gates

| Gate | Result and status |
| --- | --- |
| 1. Full diagonal integrality | Upstream theorem reconstructed for the actual translated-parameter image, with inversion and scale. |
| 2. Marked two-block coefficient | Upstream theorem reconstructed at the selected indices, with \(\nu''!\), scale and residue. |
| 3. Common ambient | Exact formal field ambient for the two restrictions and integral finite jets after scaling. A common charged-forward/indicator ambient on the arithmetic data remains unresolved. |
| 4. Diagonal ideal and two blocks | Standard coordinate computation. The induced graded surjection loses \(4d\) normal directions. |
| 5. Recovering normal jets from values | Exact algebraic obstruction via \(1+w_{j,i}\) and \(1\). |
| 6. Normalized ratio and original ring | Exact field identity. The marked positive-\(J_0\) coefficient obstructs integrality of the whole ratio. |
| 7. Rees algebra | Structural reformulation without additional valuation control. |
| 8. Normal vs. valuation degrees | Standard split bigrading in finite jets. Sequential lowest pieces can differ, as \(p+y\) shows. |
| 9. Source/partner asymmetry | Source-level reconstruction after isolating \(c_\varpi\), with a separate self-partner calculation. |
| 10. Marked initial form | Upstream nonvanishing preserved by dividing out the integral diagonal unit in the marked calculation. |
| 11. Six to twelve copies | Upstream existence bound transfers, followed by new coefficient and indicator selection. No label-preserving map is proved. |
| 12. Forward Schur comparison | Exact written obstruction for one-column padding at the admissible diagram. A comparison on the restricted lattice is unresolved. |
| 13. Filtered comparison | The padded witness is killed before taking initial forms. No arithmetic loss estimate on a different domain is established. |
| 14. Height certificate | Original common multiplier and budget remain necessary inputs. |
| 15. Next research step | Stop extending the formal Rees model. Continue only with a source-level transport of marked data into genuinely independent source columns of the actual lift lattice. |

## Verification and Claude handoff

The Lean module formalizes the coordinate obstruction, rank-one determinant, weighted pairing support and Frobenius difference. The pinned arithmetic inputs and the admissible-shape comparison are written deductions. The exact Python tests exercise binomial valuations, coincident directions, noncommuting initial selections, and small determinant proxies. Independent review should check the first-step diagram degree inequality, the scope of the universal Schur domination, and the gap between formal padding and realized marked standard data. [Teaching note](tutorial-normal-jets-and-arithmetic-sharpness.md)
