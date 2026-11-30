# How CM periods enter the independent height in Theorem C

The original argument compares two reciprocal ratios of volumes of the same lift chain. There are several occurrences of a scalar in that computation. Tracking where each scalar comes from explains why a critical-value theorem is useful and why the existing independent comparison goes further.

## 1. From a norm-one character to an ordinary Hecke value

Start with the unitary character \(\nu\) of the norm-one ideles of the actual CM field \(E\), at compact weight \(-c_\tau\). Multiply by the chosen finite-order twist (or its inverse), invert, and evaluate at \(x/\bar x\). Since \(x/\bar x\) has archimedean angle twice that of \(x\), the resulting Hecke character has idelic exponents \(c_\tau,-c_\tau\). Its finite conductor is determined by the marked tame residue characters. The actual \(L\)-value omits the chosen and twist places and their conjugates. An omitted unramified factor multiplies the primitive value by its inverse Euler polynomial. [Character and conductor inventory](theorem-c-arithmetic-budget-decomposition.md#character-inventory)

The arguments of the completed gamma factors in the two halves of the functional equation are \(z+c_\tau\) and \(1-z+c_\tau\). They're positive throughout the proof's range \(1\le z\le c_\tau\). This is what criticality means in this example. It continues to hold at \(z=1\), where the Euler product is understood through its nonzero right limit. There is no gamma correction that turns a trivial zero into a derivative.

## 2. What dividing by a period achieves

The CM critical-value theorem supplies algebraicity of a normalized value by comparing rational structures. In a ratio with fixed type and point the common Gamma and \(2\pi i\) normalizations cancel; the period of the finite-order twist is algebraic up to the agreed convention. Knowing an algebraic number exists says nothing about the size of its denominators or the positive valuation of its numerator. For example a nonzero rational number \(p^n\) is integral while its reciprocal has valuation \(-n\). A periods theorem needs a second, quantitative input to be a height theorem.

Different periods should be kept separate. Chowla–Selberg identifies an elliptic lattice area after a unit rescaling of its conjugates. The resulting period enters the vacuum and jet scales. The algebraic CM period in a critical-value theorem refers to rational structures for a Hecke character over \(E\). The Petersson norm is a metric on automorphic forms. The rank-two determinant period is a finite class pairing. The original proof relates the latter two to special values by lift norm or exchange identities. [Applicable period theorems](cm-special-value-applicability-matrix.md#period-comparison-and-the-boundary-point)

## 3. Why the point 1 has its own proof

The usual rank-one lift normalization has target rank \(2z\) and is used for \(z\ge2\). At 1 upstream pairs a determinant kernel against \(\nu\eta\upsilon\) in rank two, with weights \(c_\tau-1\). Calling its period \(\Lambda_\eta\), the exchange identifies the ratio of squared norms of \(\Lambda_\eta\) and \(\Lambda_1\) with the conductor correction times the squared \(L\)-ratio. Clearing periods gives \(F_1(\eta)=F_1(1)NQ_\eta R_1(\eta)^2\). Evaluating its finite integral measure away from \(Q_\eta\) proves algebraicity by bounding every isomorphism into the same local algebraic closure. That estimate puts a lower bound on valuation. The inverse needs an upper bound on valuation, so the passage to the inverse is a separate step. [Boundary-period derivation](round101-rank-one-cm-independent-height.md#2-the-point-z1-at-the-three-relevant-levels)

## 4. What conjugacy and interpolation contribute

Shimura reciprocity transports CM lattices and level structures by the reflex norm under the hypotheses of the main theorem of CM. At an algebraic special value the Galois formula then involves the transported character and the appropriate period convention. A conjugate matching rule is not a uniform estimate. One still needs absolute bounds and control of the finite correction factors in the original test-form basis.

At suitable split primes an ordinary CM type gives an integral \(p\)-adic interpolation formula with the local Euler factors and periods appropriate to that measure. For the actual type defined by \(K\), nonsplit primes of \(K\) meet both halves of the type at some common finite place of \(E\). The ordinary hypothesis fails. A nonordinary formula can apply in another conductor range, but the main test character is unramified at the inert comparison prime. The explicitly screened imaginary-quadratic nonordinary formula uses specified wild conductors. In neither case does integrality alone control the inverse. [Interpolation and scope](cm-special-value-applicability-matrix.md#interpolation-and-local-comparison)

## 5. How the proof compares volumes

Let \(Z_\eta\) be the squared volume of the good lift and \(H_\eta\) the product of the three exchange values. The gluing adjoint and exchange identities compare pullback metrics. Compress the comparison operator to the good-lift image and write \(\Delta_\eta\) for its determinant. At the same twist they give
\[
 \frac{Z_1}{Z_\eta}=\frac{\Delta_\eta}{\Delta_1}(H_1/H_\eta)^{d_T}.
\]
There are two different inverse estimates. For \(H_1/H_\eta\) the original proof uses actual integral test forms with sharpness coefficients. Their residue choices can differ at the two conjugate gauges. They share the appropriate clearing factor and main pair, and pair with the same rank-one twisted lift. For \(\Delta_\eta/\Delta_1\) the proof uses the good-space frame operator and a quantitative projection clearer. This distinction survives passage to determinants. Even an independent estimate for the entire rank-one factor leaves the second ratio to control.

On the other side of Theorem C, the selected short vectors have archimedean bounds and carrying indices. Complete their family to dimension \(d_T\) using the scaled auxiliary basis, without changing the twist family. The completion bound uses the dimension remaining after Theorem B. The forward and inverse certificates now compare reciprocal quantities at the same twists. Their common multipliers and conjugate/finite inequalities let the product formula convert the two estimates into a volume inequality. Substituting a special-value formula without either direction of this bookkeeping does not give that inequality. [Budget and exact ratios](theorem-c-arithmetic-budget-decomposition.md#exact-volume-comparison-and-accounting)

The rank-one arithmetic inputs already explain the origin of the relevant scalars and some of their algebraicity. Theorem A supplies the marked coefficients and prime-sensitive weights. Theorem B supplies the surviving rank. The high-rank comparison still supplies the compression and lattice estimates in the known proof. An independent replacement would need a quantitative estimate at the prescribed inert places and, for the full claim, another argument for that remaining higher-rank factor. [Round 101 independence audit](round101-rank-one-cm-independent-height.md#3-independence-audit)
