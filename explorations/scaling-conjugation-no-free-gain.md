# No free gain from pure coordinate conjugation

Let \(A\) be the jet pullback matrix from the target of \(q\) to its source, using the original coordinates \(T'\) and \(T\), respectively. It may include the theta multiplier. With \(S_\varepsilon\) on the source series and \(S_\eta\) on the target series, the pullback in the scaled coordinates is
\[
A_{r,s}=S_\varepsilon A S_\eta^{-1}.
\]
On series this sends input \(B\) to the rescaled multiplier times \(B(\eta^{-1}q(\varepsilon Z))\). Thus restoring the original modules gives exactly \(A\), including every entry. In the same square monomial chart of degrees \(0,\ldots,M\) the determinant valuation in scaled bases is shifted by \((r-s)M(M+1)/2\). Equal radii give conjugation and preserve the determinant. With \(s=r+d\), the original ordinary substitution determinant is removed in scaled coordinates by precisely this shift and restored by the reverse change. Comparing different free lattices without returning to the original one is a different comparison. [Lean determinant identity](../lean/RiemannPadicLocalFlattening.lean)

For the additive commutator the scaling identity is
\[
D_{r,s}(X,Y)=\eta^{-1}D(\varepsilon X,\varepsilon Y).
\]
A coefficient of degree \(k\) gains \(kr-s\) and regains its original valuation upon restoring the original monomial and output scales. This applies coefficient by coefficient to mixed terms, including the extra \(p\) from the binomial coefficient. At \(k=p\) in normalized output the valuation for an extremal mixed term is \(1+(p-1)r-d\); the recovery shift restores 1 for the original unnormalized isogeny. For an integral scalar row with \(c^p-c\) a unit the restored degree-\(p\) value is 0. Neither recovery statement adds a new arithmetic allowance.

The theorem rules out a precision improvement on the original fixed jets from an invertible rescaling alone. It does not compare a new carrier, integrated norms on a different disc, or an independently proved order-lowering chart-changing map. A uniform scalar estimate can lose more information than the coefficientwise calculation. The negative control uses exact recovery degree by degree.
