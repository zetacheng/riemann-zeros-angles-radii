# Round 139 · Optimal joint arithmetic image and the cost of independence

Round 139 starts from authorized main `a86c00ce2fa485778ea01fe670a2c2d7e168df58` and upstream `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. PR #33 supplies Claude's second independent review of Level IV and PR #34 supplies the tiered protocol and formalization plan. Their submitted texts were read as review and governance inputs. Both were open when the baseline was verified. PR #35 is the separate upstream build probe and is not a dependency of this branch.

For the Round 138 all-marked height-one rows, the literal Count threshold, in charged units, is \(B/(p-1)-L_{\rm det}\). The pinned monomial jet-integrality theorem already forces \(v_p(S_i)\ge B+B/(p^2-1)\), strictly above that threshold. The gap arises before comparing different rows. There can therefore be no saturation of the *literal* box implied by the uniform Count estimate, even for one coordinate. The arithmetic question is whether an additional restriction survives after this existing common factor and the best coordinatewise image are taken into account.

For two distinct swapped observations on the reviewed written tensor law, the normalized actual image is
\[
 J_1(1,1)\oplus\mathfrak d(1,-1),
\]
where \(J_1\) is the product of the two rank-one derivative ideals and \(\mathfrak d\) is the ideal of actual rank-one two-by-two coefficient minors. The common independence threshold is the valuation cut of \(\mathfrak d\). This reduces the universal quantifier over rank-two data to a generator ideal at rank one, with separate treatment of nonattainment. A valuation-minimal pivot for each pair eliminates the avoidable denominator-clearing cost and gives exactly that pair's minor as the two-row witness scalar in normalized units.

The ideal computation does not decide whether \(\mathfrak d\subsetneq J_1\) for the pinned selected coefficient pair. Finding one unit minor proves full raw-coordinate saturation. Establishing an actual proper minor cut relative to the scalar product ideal would prove a coupled restriction. The exact low-degree recipe still needs the actual chosen vacuum presentation and translated torsion coefficients. No nonzero numerical value of that minor was extracted at \(d=230999\).

- [Exact Count normalization and witness cost](round139-count-normalization.md)
- [Two-row joint image and simultaneous depth](round139-joint-image.md)
- [Pivots, pinned coefficient extraction and source formalization route](round139-coefficient-minors.md)
- [Gearbox coupling and falsification](round139-gearbox-coupling.md)
- [Decisions and independent review handoff](round139-research-decision.md)
- [Verification](round139-verification-log.md)

The joint-image reduction is a written proof using the pinned tensor law. Its source-level Lean formalization is an acceptance gate still open. The included Lean 4.19.0 module verifies the generic pivot and split pieces. The two layers of review and verification are recorded separately.
