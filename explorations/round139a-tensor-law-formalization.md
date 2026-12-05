# Round 139A · Actual signed-generator tensor law

Authorized main was `44b58b207fc54b0253624671f2eb0a7ceba0886b` at the start. The implementation uses `leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c` with Lean `v4.37.0-rc1`. During development main advanced to the author-authorized documentation-only merge of PR #43, 762e52e63d207d17684767d7065f3471cde73484. The branch incorporates that main commit and preserves its README verbatim. This is the tensor dependency of PR #36. Its two-row ideal decomposition and valuation arguments remain in that PR.

## Actual carriers and correspondence

Put \(E=P.E(s)\). The two Weil spaces in the module are the pinned \(\mathrm{stdSpace}(E,\mathrm{Unit})\) and \(\mathrm{stdSpace}(E,\operatorname{Fin}(2)\times\mathrm{Unit})\). `rows` sends the two unit coordinates to their actual matrix row indices. The transformation is the pinned continuous complex-bilinear `New.Space.boxProd` with that identification. It exists on the actual Weil vectors and does not select an expression as a finite sum. Its restriction to the admitted modules therefore has presentation independence. Each scalar action in the span arguments is that of `embValRing` by restriction of the same complex action.

Upstream `boxProd` already supplies the decomposition of the adelic model. Its defining product compares the adelic bicharacter by `adelicHeisenberg_beta_eq_prod` and the Gaussian times finite lattice indicator by `vacuumFn_eq_prod`. The added rank-two argument separates the finite signed phase itself: the coordinate sum in `stdLattice.semichar` splits, and `selfDualAddChar` converts the sum into the product. The scalar in `intVacuum` is the fixed `vacuumScale` raised to the coordinate cardinality. The product uses exponents \(1+1=2\), so its equality is exact. [Pinned Weil product](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/ProductsAndTransport.lean#L126-L209) · [Pinned signed phase](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/FiniteMultiplier.lean#L244-L246)

The written Round 138 argument uses line Taylor expansions and uniqueness. The implementation uses the equivalent upstream pairing interface. `jet_jetSeries_eq_theta` inserts a real Fock vector for the rescaled polynomial. `boxProd_integrated` and `realBoxProd_polyVector` multiply these insertions in disjoint real row variables. `theta_boxProd` applies since the adelic point of a standard space is the identity matrix and splits into the indicated standard blocks. Finally `copyExponent` and `coeff_prod_rename_copyEmbedding` compare every multivariate coefficient. Equality of all coefficients gives the full jet identity. The explicit box product avoids any need to recover the Weil input by jet injectivity. [Pinned theta product](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/CanonicalTheta.lean#L210-L238) · [Pinned jet convention](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/ThetaJets.lean#L73-L101)

## Normalization and chart inputs

The formal `derivative` tests \(z^\alpha\) on \(\operatorname{jetSeries}(J)f\), with \(J=P.\mathrm{jetScale}(s)\). After the fixed embedding \(\iota_p\), it is exactly \(a_f=\alpha!f_\alpha^0\). The same definition with \(\beta\) gives \(b_f\). The superscript \(0\) indicates raw coefficients at \(J\), before the radius. The period and vacuum normalization are already part of this derivative. The factorial is supplied by `jetPairing_monomial`, not inserted again after that theorem. In the Round 138 display the coefficients already contain the radius, so \(\beta!(\alpha!)^{m-1}g_\beta(f_\alpha)^{m-1}\) there contains \(\varpi^B\). Round 139 uses raw coefficients and puts that factor into \(k\).

With uniform exponent one on each filling charge, the substitution is \(\varpi\) times the integral direction series with charge \(p\). The exact pre-norm chain rule gives the scalar \((p\varpi)^B\) since every occupied frame has determinant one. The paired observation then reads \((b_f a_g,a_f b_g)\) after division. In the chart wrapper the three structural inputs are the independently specified raw minor \(z^\nu\), the box count \(|\nu|\), and determinant one on occupied frames. These are the already identified properties of the Round 138 height-one fillings. They are not equalities about the desired observation or its image. The pin supplies the algebraic chain rule, and there is no additional unit or period correction. [Pinned chain rule and scale](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L207-L254) · [PR #36 normalization](https://github.com/zetacheng/riemann-zeros-angles-radii/blob/307545ebc2ae2a3285db992fcd2c0e0d5e9f7a52/explorations/round139-count-normalization.md)

## Dependency table for Round 139

| Written step | Declaration in `LeanUpstream.TensorLaw` |
|---|---|
| Rank-two integral vacuum with the same normalization | `box_intVacuum` |
| Product of actual signed translates, with their exact phases | `box_signed` |
| Admission in both directions and exhaustive rank-two generator coverage | `join_admitted`, `generators_two` |
| Well-defined product on actual vectors and extension within the admitted lattice | `box`, `box_mem` |
| All admitted two-row vectors integrally spanned by admitted products | `span_admitted_products` |
| Raw polynomial and monomial derivatives on products | `jetPairing_box`, `rawPair_box` |
| Exact jet-series equality before and after embedding and radius rescaling | `jetSeries_box`, `jetSeries_box_embedded`, `normalized_series_box` |
| Conversion to raw coefficient and factorial convention | `derivative_eq_factorial_coeff`, `derivative_integral` |
| Both coordinates and both inclusions for the normalized image | `rawObservation_box`, `rawObservation_image` |
| Count scale removal on the actual charged directions | `charged_chart_monomial`, `charged_substitution_uniform`, `actual_normalized_charged_box` |

The raw joint-image theorem is stated over `embValRing` in \(\mathbb C^2\). Applying the fixed embedding to both coordinates gives the exact \(R\)-span in the embedded field used in Round 139. The theorem does not require the radius to belong to that field, since the charged equations divide by the common nonzero scalar before the image comparison. For odd \(p\), PR #36 splits that span through the two swap idempotents and identifies its ideals \(J_1,\mathfrak d\). That last ideal calculation is outside this source-level tensor dependency. No general tensor-product isomorphism is asserted.

## Proof reuse and review

The proof invokes the upstream product, coefficient and Count declarations directly. It does not fork upstream declaration bodies. The charge conversion from the integral substitution is the uniform-charge specialization of the substitution calculation in `norm_jet_columnDetProd_subst`. The local derivation records the equality before taking norms and uses the same two reductions, expansion over the finite direction variables and the multiplicative coefficient embedding. The remaining new work is the specific row identification, signed-phase multiplication, integral generator equivalence and passage to the exact swapped observations.

The requested independent review is Tier 2, with separate assessments by ChatGPT and Claude. Verify the two generator implications and the ring used by the span equality, then the two copies of the shared normalized chart with swapped indices. The PR records compilation, axiom audit and source-build status. PR #36's mathematical and authorization gates stay separate.

## Pinned inputs for verification

The Lean release is v4.37.0-rc1 at 0b77e12952ad39077d80d8bd6b66d601f225c321. The upstream manifest pins Mathlib to 31ce06eaadf4a200c0e1407c5f10953cf606b8f8 and Tau Ceti to 2a9233e5be32675476ae438bef6f6dd4ba93eb64. The cold workflow prints every manifest dependency, checks its fresh checkout, disables compiled-artifact cache hosts and compiles VacuumUnit, PeriodUnit, CMUnits and TensorLaw in that order. The tensor audit requires an exact report for every listed declaration and rejects dependency on any axiom outside the prescribed three. The candidate/run bindings and final evidence are recorded in the PR body.

The acceptance scope is the actual level-one rank-one and rank-two carriers. The matching of raw monomial and chart is specified as a structural input to the charged adapter.
