# Round 105. Common-origin prime circles and simultaneous twist selection

Baseline is main at `6ef6de5b2fc8f40e6160d588f5d254e32cc1425d`, including Claude's independent Round 104 review and v46 Part X §47. The Round 104 research commit is `74a352693325aff6ec091a69648ec5f30282c8c8`. The upstream source stays pinned to Alpöge at `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. This round uses fixed imaginary-quadratic tame edge models. It does not enumerate the actual upstream measure. [Round 104 report](round104-prime-circle-twist-selector.md) · [Claude's Round 104 review](review-round104.md) · [v46](../paper/Angles_and_Radii_of_the_Riemann_Zeros.pdf)

## Main results

**Common returns.** A common origin and clock give exact LCM and translated CRT laws for integer divisibility. In the CM model the clock is the exponent of a character and the zero fibres are obtained after summing actual arithmetic coefficients. Sharing the zero basepoint supplies no additive-period rule for those fibres. Actual Gaussian weight 16 at \((p,q)=(37,13)\) already has a proper nonempty bad set on a prime-order group, so there is no nonzero translation period in that example. [Geometry and local extension](common-origin-prime-circle-geometry.md)

**Counting by poles.** For \(p\nmid D\), \(D=(q-1)/w\), let \(d\) be the degree of the content-normalized derivative polynomial in the torsion coordinate. The full Fourier support has at least \(|\mathcal A|\) elements whenever \(d\sum_{\alpha\in\mathcal A}N(\alpha)<D\) for nonassociate CM integers with norms prime to \(pq\). The proof uses a unique pole in each maximal term of a relation, then compares its total pole degree with the number of torsion points. An explicit grid gives order \(\sqrt{D/d}\) good rows in the full spectrum for \(D/d\) sufficiently large, and excluding orders \(\le m\) costs at most \(\sum_{a\mid D,\ a\le m}\varphi(a)\). This is a gain over the Round 104 existence bound. It leaves a bad-count bound of order \(D\), which is insufficient to force general simultaneous selection. [Support theorem](cm-bad-character-counting.md#quantitative-coefficient-space-theorem-from-poles)

**Frobenius and a common selector.** At split comparison primes the bad rows are invariant under multiplication by \(p\) on the exponent group. At inert primes individual gauges are invariant under \(p^2\), and \(-p\) couples the two gauges with the specified root convention. As a consequence, at split \(p\) with prime \(D\), primitive \(p\bmod D\), and \(D>\max(m,\max_n d_n)\), every nonzero row works simultaneously for all designated weights, powers up to \(m\), and both gauges. Gaussian \((p,q)=(5,29)\) is a certified instance. At inert \((p,q)=(3,17)\) two nonempty bad sets coincide, so exact intersection succeeds even though the sum of their sizes reaches the number of allowed twists. The three Round 104 failures are reconstructed, including the two nonsemisimple examples and the distinct power-swap obstruction. [Orbit theorem, conditional selector and examples](cm-bad-character-counting.md)

**Content and slope.** For both curves and each good odd inert prime, the formal-group estimate and the difference of two conjugate CM traces give
\[
 \lceil\gamma_p(n-2)\rceil-1\ \le\ t_{p,n}\ \le\ v_p(B_n)+1 .
\]
On the Round 103 seeded classes this is \(t_{p,n}=\gamma_p n-1\). In the \(n!\) normalization and at \(n=(p^2-1)p^h\), the difference between selected baseline and smooth slope is \(h-1\). The \(\Gamma(n)\) normalization removes precisely this index contribution, leaving residual \(-1\) on those classes. The all-weight two-sided \(O(1)\) claim in \(\Gamma(n)\) normalization remains open in this work. [Proof and exact normalization](cm-polynomial-content-slope.md)

## Global-budget check

The pinned `New.Selmer.exists_mFoldTwist_hasDenominatorsLe` chooses one twist at a given p-adic isomorphism. Its powers satisfy ramified critical-pair ratio bounds and actual projection-denominator conditions simultaneously. `heightLe_inv_ratio` uses the same selected twist in the local pair of tests and concludes the inverse budget \(6B-\mathrm{directionAmount}\), with \(B=fa(\log b)^3/(mk)\). In Round 102 normalization, the finite-place target at a chosen gauge is
\[
v_\iota(A_{\eta_\iota}/c)\le \beta_p/\log p +2\,\mathrm{twistError}(p,D_{\rm up})+2S_p .
\]
The archimedean part is on \(c/A_1\) at every conjugate, and the assembled budget \(6B-J+P_*<0\) includes the actual prime contribution. Here \(D_{\rm up}\) is the upstream datum, separate from the model group order. [Pinned selector](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Congruences/FitTwistsExist.lean#L487-L550) · [Pinned inverse height](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L982-L1108) · [Round 102 exact normalization](round102-paired-nonvanishing-compression.md)

At fixed modulus the model charges \(v_p(D)\) for Fourier inversion, zero in the orbit and pole theorems, and can pay a fractional excess when \(p\mid D\). The dilation has signed archimedean log modulus \(-\tfrac n2\log q\). Optional Gauss sums have log modulus \(\tfrac12\log q\) and are units at \(p\ne q\). The index contribution and polynomial content are tracked separately. Changing \(q\) to make its Frobenius orbit usable changes all these data. The one-value Linnik bound from Round 104 does not force a prime ray-group order and primitive Frobenius in the same progression. Neither an upper bound for a general common conductor nor a certified instance that exceeds the *actual* upstream budget can be asserted without a bridge between model and upstream parameters. The common multiplier and all-conjugate estimate are missing even in the finite successes. There is no partner-ramp construction and no change to spectral bridge S2.

## Decision gates

| Gate | Classification and result |
|---|---|
| 1. Common divisibility | **Exact theorem.** Common zero returns are the LCM condition; shifted conditions use generalized CRT. |
| 2. Homomorphism | **Counterexample.** The CM return map on \(C_3\) in residue characteristic 37 has a nonzero value and cannot be additive. |
| 3. Nontrivial period | **Counterexample and exact theorem.** The same model has no nonzero additive period; Frobenius supplies multiplicative invariance under its specified hypotheses. |
| 4. Cosets | **Counterexample.** An inverse Fourier example realizes a bad set with no single-coset or proper-period description. For actual spectra the justified decomposition is into Frobenius orbits. |
| 5. Intersections | **Exact theorem and certified finite computation.** CRT handles congruence classes. Actual bad sets can be intersected on the orbit quotient and their covers were computed exactly in the test cases. |
| 6. Beyond a union bound | **Certified finite computation.** The paired Gaussian \((3,17)\) example succeeds where the size-sum inequality fails. The improvement uses the coincident fibres, which the common origin alone gives no way to infer. |
| 7. Bad-character bound | **Exact theorem.** Pole counting gives order \(\sqrt{D/d}\) support for large \(D/d\), with explicit allowed-row correction. A sublinear upper bound for the bad count is unresolved. |
| 8. Common selector | **Exact theorem under the split transitivity criterion**, with a certified example. A common selector under any size-only condition \(D>F(n,m,w)\) in these models is unresolved. |
| 9. Effective common conductor | **Unresolved** generally. The conditional criterion gives a finite test, and the Round 104 effective bound is for a single value and gauge. |
| 10. Round 104 failures | **Certified finite computation.** The orders 5 and 7 cases lose the prime-power character factor on reduction. The order 3 case is a cover by two square-related preimages. |
| 11. Content slope | **Exact theorem.** Two-sided comparison for good inert primes and equality on seeded classes. |
| 12. Unbounded error | **Counterexample.** The seeded normalized baseline has residual \(h-1\) in the \(n!\) convention. The seeded \(\Gamma(n)\) residual is constant. |
| 13. Gauges and powers | **Exact theorem for the fixed model** with one common character, including the paired Frobenius convention. Transfer to the upstream certificate is unresolved. |
| 14. Global budget | **Unresolved.** Common \(c\), all-conjugate bounds and the signed budget are not supplied. |
| 15. Proof ability of common origin | **Structural reformulation.** The gains come from Frobenius orbit control, exact covers and elliptic pole divisors. |
| 16. Theta Sharpness | **Exact theorem in the edge model only** without Sharpness. No reduction of the upstream proof's dependence was obtained. |

## Verification and Claude handoff

The Lean module checks common and translated LCM return, the finite bad-preimage cover criterion, common selection by orbit transport, and the order-3 covering obstruction. The arithmetic on CM elliptic curves, the Lubin–Tate estimate and the trace comparison are written proofs using the cited inputs. The Python script independently reruns the decisive model tests using the Round 104 algebraic local engine, checks Frobenius on the tested rows, gives exact finite-field inverse Fourier covers, and tests the content bounds through weight 240. [Lean module](../lean/RiemannCommonReturnSelector.lean) · [Exact tests](../scripts/round105_common_return_tests.py) · [Tutorial](tutorial-common-return-and-twist-selection.md)

For independent review, first check that an exact-annihilator point in the maximal-norm kernel survives specialization and contributes an uncancelled pole. Then check the inverse-root convention in the paired Frobenius formula, and reproduce the Gaussian union-bound equality at \((3,17)\). For content, check the rounding at \((p^2-1)\mid n\) and that the difference of the two equal-cardinality torsion traces cancels the *constant polynomial coefficient*, while the Laurent constant supplies \(B_n/n\). The mathematical next test is whether one can bound the simultaneous bad union when Frobenius has several relevant orbits at inert \(p\), using actual CM coefficients. A second test is a uniform upper bound for the \(\Gamma(n)\) content residual away from the seeded classes. Paper integration remains for Claude after independent review.
