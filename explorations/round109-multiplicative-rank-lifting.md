# Round 109 — Multiplicative rank lifting and integral Schur transport

The latest main at intake was Round 108, ec312ab010572d227b8c336c8e6595a98ae99c12. No review-round108.md had been committed at intake. The proofs use the pinned Alpöge source 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The paper remains at v47.

## Results

**Pure replication fails the actual rank test.** A source of rank \(k\) obtained by repeating all twelve-row indicators needs \(12k\) independent target directions. In the first actual step \(6k<n_1<7k\). Auxiliary unit directions cost fewer dimensions. They still cannot rescue every native one-column completion because the forward Schur entries have bounds on source-column degree. [Rank audit](upstream-rank-transport-requirements.md)

**A mixed formal lift recovers the marked coefficient from a single actual Schur entry.** Integral filling bases yield an entry which restricts to the diagonal monomial with exponents \((Q_\sigma+A_\sigma,Q_\sigma,\ldots,Q_\sigma)\) at each place, up to a sign. The section distributes exponents over disjoint diagonal slots and pads to that monomial at the fixed mark. It avoids the Round 108 single-column kernel in the actual formal jet module. The raw coefficients are preserved integrally, and the forward pairing gives the mark times the exact entrywise factorial and the original normalization conversion. This is a written theorem using the pinned defining Schur expansion. The Lean work establishes supporting finite algebra. [Single-entry recovery](integral-schur-branching.md)

**There is also an arithmetic lift of the finite residue data.** Extend a marked indicator on twelve entries to an indicator at the actual first-step rank by fixing complementary residues. The original label and modulus survive, and a pinned lemma gives standard-data membership after the explicit scaling. But this extension and the formal jet section are different constructions. The actual theta product does not automatically redistribute degrees or suppress competing terms of the forward polynomial. Realizing the formal comparison on the restricted source lattice remains unresolved. [Arithmetic interface and missing contraction](standard-data-rank-transport.md)

## Decision gates

| Gate | Result and classification |
| --- | --- |
| 1. Actual rank pair and diagram | Source-level reconstruction. Heights \(1,k\), with their exact counts, and the source determinant factor. |
| 2. Pure multiplicative fit | Exact obstruction \(n_1<7k<12k\). |
| 3. Elementary-divisor scaling | Standard algebraic identity over a DVR, checked by exact minors in a rectangular proxy. |
| 4. Normalized valuation profile | Standard algebraic identity at all indices, including nonmultiples of the number of copies. |
| 5. Exterior lifting and contraction | Standard split integral construction. Arithmetic chain-compatible primitive frame unproved. |
| 6. Marked Schur component | Exact written theorem for one true entry on a rectangular diagonal, using integral source and target fillings. |
| 7. Round 108 kernel | Bypassed by the formal section on multiple columns. The simple unredistributed one-column model has a separate degree obstruction. |
| 8. True Schur recovery | Yes on the formal module, with explicit factorial. Arithmetic realization unresolved. |
| 9. Cross-rank standard data | Yes for a finite residue-function extension and the scaled vacuum datum, via the pinned inclusion at the new rank. Full equivariant chain transport unresolved. |
| 10. Restricted lattice | Unresolved. The colength theorem controls a submodule of automorphic source forms, not membership of a residue-datum input. |
| 11. Profile and labels | Retained separately in the formal coefficient section and residue function. No compatibility with the large theta jet proved. |
| 12. Valuation-preserving comparison | Exact formal raw coefficient retraction and known scalar shift after Schur pairing. No integral inverse after division by an arbitrary factorial and no arithmetic comparison theorem. |
| 13. Global multiplier and frame | Unresolved. Original inverse certificate and separate standard-data multiplier remain distinct. |
| 14. Normalized height budget | No improvement. Powering an existing certificate scales both sides equally. |
| 15. Continue? | Pure block replication stops at the rank constraint. Test only a mixed arithmetic contraction on compatible auxiliary theta data and a specified chain source form. |

The computational tests use algebraic proxies for minors, support, denominators and colength. The rank comparison and formal section hold symbolically for admissible parameters. No test establishes a geometric realization of the formal padded polynomial. The original prime weights are carried by the original proof, and spectral bridge remains **S2**. [Height audit](rank-normalized-height-budget.md)

## Claude review handoff

Check the use of integral spanning at the rectangular identity, including the determinant factor in the source coordinate formula. Verify the group-slot capacity bound using the actual main-pair weight range. Audit the exact separation between finite data and redistributed Taylor series, especially the role of the complementary theta factors. The next meaningful comparison would identify a true contracted Schur polynomial on the marked coordinate chart and bound its scalar with the original gauges, then prove membership for an actual source form. [Teaching note](tutorial-multiplicative-dimension-lifting.md)
