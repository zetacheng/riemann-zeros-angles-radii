# Round 141 · Actual nonzero degenerate pairs, explicit candidates and strictness test

## Local parameter tests

The script checks primality, the pinned discriminant congruence, inertness, \(p\nmid dq_1\), the tower modulus and the local relative group. Level is `standardData V 1`. The table contains exact local data, with \(C\) the orbit of the identity label and \(j\) defined by \(s_c=p^{2j}\) when it exists.

| \(d,s,p\) | \(q_1\) | \(o_0\) | \(h\) | Type of \(C\) | \(j\) |
|---|---:|---:|---:|---|---:|
| 230999, 1, 479 | 8981280 | 15 | 1215 | self | 608 |
| 9239, 0, 479 | 4490640 | 15 | 1215 | self | 608 |
| 46199, 0, 10559 | 4490640 | 3 | 243 | self | 122 |
| 230999, 1, 13 | 8981280 | 20 | 4860 | paired | — |
| 230999, 1, 17 | 8981280 | 60 | 810 | paired | — |
| 230999, 1, 19 | 8981280 | 60 | 1620 | paired | — |

These are local admissible parameters. No global `Data` or working collision cutoff is needed for the coefficient comparisons. The first three have reduced odd return, and the other three are noncollision controls.

For every row the explicit candidate \(\alpha=0,\ \beta=p e_1+e_{s_c}\) is degenerate under the **full** residue torus. Its weight on the only affected local factor is zero modulo that factor's order, since the residue at \(s_c\) is \(x^{-p}\). This pair has character-gap ideal exactly \(pR\). For this pair the common theta normal form and the retained Fourier weights certify both coefficients as nonzero functionals and prove a positive minor gap. Absolute valuations still require the actual projection ideals. [Strictness theorem](round141-first-partner-strictness.md) Another candidate \(0,q_1e_1\) agrees on the cyclotomic subgroup and separates under the full torus, since its local factor order exceeds \(q_1\). This verifies that testing the full subgroup genuinely gives more information.

## Actual independent degenerate pairs exist

The signed-orbit argument gives an infinite complex-linearly independent set in the finite part, each member admitted in \(L_1\). Raw factorial-weighted coefficients at \(J\ne0\) jointly separate its complex span by pinned jet injectivity. The restrictions of the coefficient rows to that span have infinite-dimensional linear span: if just \(n\) independent rows spanned them, those rows would give an injective linear map into \(\mathbf C^n\). After embedding, linear independence over the image field is equivalent. The finite group of full torus residue characters partitions the set of coefficient rows into finitely many classes, so at least one class has infinite-dimensional span. Choose two linearly independent rows in that class. Their restrictions to the integral signed-generator span are nonzero and have a nonzero actual minor, since its complex span is the input space just used. In particular some pair of actual signed generators has nonzero minor by bilinear expansion. This proves existence of actual nonzero degenerate pairs in each tested local setting, including the three collision examples. It does not identify the class or its optimal minor cut.

For such a pair the Round 138 pivot works in the same residue character sector of *observation indices*: choose actual signed generators with nonzero minor, pivot on the smaller first coefficient valuation, and kill the first row with an admitted \(R\)-linear combination. This refines witness selection without claiming that the original fixed Round 139 pair, selected before this criterion, is in that sector. The original indices remain existential, and one cannot evaluate their character difference or their minor from the choice procedure alone. [Pinned jet injectivity](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/TightFrames.lean#L475-L491) · [Round 139 integral pivot](round139-coefficient-minors.md)

## Strictness and the computation boundary

The signed-orbit basis reduces an all-generator relation to the actual value sequences of these fixed derivatives on the away-\(p\) cosets. For attained projection minima, the candidate relation is proportionality of those sequences after dividing by the two minima and reducing. Without attainment it is a uniform minor bound with the correct endpoint. The integral density theorem addresses input algebra only and gives no such proportionality or counterexample to it. The character-gap bound guarantees actual independence at some finite depth for nonzero degenerate rows. The first-partner pair has strict inclusion by the separate normal-form calculation. Other degenerate pairs remain open.

The source normal form and finite theta expansion do not compute the normalized derivative sequences. The missing explicit inputs are the signed-vacuum presentation weights and normalized translated theta derivatives through the chosen degrees, together with certified projection bounds over all generators or a source relation on them. The low-order extraction formula from Round 139 still applies. Formal-group Frobenius gives matched moment comparisons rather than a comparison of these two fixed full-jet rows, and a Hecke action on their fixed observation quotient has not been established. The rank-12 bound-attainment theorem addresses a different family and cannot provide a rank-one minor valuation. No numerical CM minimum or residue vector is reported. For the explicit first-partner pair the symbolic strictness certificate uses the common exponent and precisely the constant-term evaluation ideal in the Fourier weights. [Existing extraction boundary](round140-actual-coefficient-tests.md) · [Normalized observation criterion](round139-joint-image.md)
