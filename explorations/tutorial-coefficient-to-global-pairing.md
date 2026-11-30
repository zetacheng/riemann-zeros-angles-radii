# From a CM theta coefficient to a global pairing

This is a reading guide to Alpöge's pinned proof, commit **5b395ffb49b628e2f373f664a8160f4fbfb7e88c**, and the paired height convention in TauCeti **2a9233e5be32675476ae438bef6f6dd4ba93eb64**. It follows one main critical pair at a fixed lift step \(j\). The [Round 99 report](round99-coefficient-level-siegel-weil-rallis-sharpness.md) gives source locations for the steps and records the limits of the comparison.

## 1. Formal group and a marked coefficient

The local arithmetic starts with a translate of a CM formal parameter, integral in its own coordinates. In the variable of the Taylor expansion one uses a fractional rescaling \(\varpi\) with \(v_p(\varpi)=v_p(\pi_p)/(q_p-1)\), where \(q_p\) is the norm of a prime over \(p\). The first \(q_p\)-power layers survive with unit coefficients modulo \(\pi_p\). Rescaling back and converting a Taylor coefficient to a derivative introduce the powers of \(\varpi\) and the factorial respectively. The single-variable Katz rate is \(\gamma_p=1/(p-1)-v_p(\varpi)\); the single-curve existence bound follows from the coefficients at \(q_p\)-power orders and submultiplicativity. The upper bound on norms of prescribed jets uses an independent count of weights and couplings.

At an inert odd prime a part of the logarithmic exponent has terms indexed by directed edges
\[
 z_\tau^{p^e}z_{\operatorname{pr}_p(e,\tau)},\qquad e\ \mathrm{odd},
 \qquad \operatorname{pr}_p(e,\tau)=\mathrm{placeOfInt}(-p^e)\tau .
\]
The \(p\)-power terms that survive differentiation, followed by reduction and by setting unused source variables to zero, are determined by the strict lowest-degree condition on a coupling family. If a selected edge is used \(j_\tau\) times, its start uses \(p^e j_\tau\) units of source derivative degree and its endpoint uses \(j_\tau\) units of partner derivative degree. One may differentiate the partner block first and then specialize that block to zero. The selected leading coefficient has unit residue after removal of \(c_\varpi^{\sum j_\tau}\), where \(c_\varpi=\varpi^{p+1}/p\). With \(G\) the two-block substituted product, this gives the exact relation
\[
 |\nu''!|_p\,|[z'^{\nu'}z''^{\nu''}]G|_p=|c_\varpi|_p^{\sum j_\tau}.
\]
The sixfold square-canceling dilation gives an integral unit with constant coefficient one for the requisite specialization. Its inverse exists in the formal coefficient ring. Higher Taylor coefficients can change under multiplication by the unit.

At a marked edge the supply, before rounding, is \(\kappa_\tau/p^e\). The partner can account for at most \(\min(\kappa_\tau/p^e,\kappa_{\mathrm{pr}})\), leaving the positive part of the difference. In the formal construction the allocation is integral, with near-pair and cutoff constraints, factorial estimates and a loss product. In particular the collection of all these real edge capacities is not an independent integral basis of allowed couplings. The resulting prescribed sum is
\[
 S_p=\sum_\tau v_p(\pi_p)\sum_{e\in I_p}
       \left(\frac{\kappa_\tau}{p^e}-\kappa_{\mathrm{pr}_p(e,\tau)}\right)_+,
\]
where \(I_p\) is empty at split primes, positive odd at inert primes and all positive at the ramified prime. The charged-minor estimate and sharpness witness have opposite norm inequalities and address different quantifiers. [Round 99 §4](round99-coefficient-level-siegel-weil-rallis-sharpness.md#4-sharpness-units-and-the-partner-defect)

## 2. Turning formal selection into a global test

Fix the length \(l_\tau=\mathrm{negWeight}(\tau)-z_\star\) in the admissible window. There is a common nonzero \(t\), chosen before the prime, embedding and eligible modulus. At a given embedding one finds an allocation \(\alpha\) of length \(l_\tau\) in each row and an indicator \(x_0\) of the residue data. The construction extracts a monomial from the formal bound, uses tight-frame multiplicities to replace the formal factors by entire theta sections, and applies finite Fourier averaging to realize an indicator. The main lower bound in that slot is
\[
 p^{-S_p}\le
 \left|\iota_p\!\left(\frac{V^{12}}{t}\prod_\tau l_\tau!\,
 [z^\alpha]\mathrm{twelveTaylor}(\mathrm{indicator}_{x_0})\right)\right|_p
\]
with \(V\) the vacuum normalization. The actual scalar \(t\) contains \(M^{12f}\), the fixed nonzero integral vacuum value and the square of the product of the loss factors.

Let \(s(g)\) be the twelve-row character-quotient kernel for this labelled monomial and indicator. Let \(A_\psi\) be its normalized \(\psi\)-weighted mean over the \(N\) rank-one classes, using a fixed list of translated representatives so the term at the identity is \(s(1)\). Fourier inversion recovers the list; in particular \(|s(1)|_p\le\max_\psi|A_\psi|_p\). The valuation bound alone is an inequality. Independently, for the chosen \(\psi\), one factors \(\psi=\psi_3\psi_1\) and chooses the auxiliary flat lifts so the product \(W\) of their integral algebraic parts has \(p\)-adic norm at least that of the fixed geometric mean \(L\). This multiplicative pigeonhole step supplies the second inequality.

The arithmetic mark is the Weyl vector dual to \(z^\alpha\) with its factorial normalization. The point form at the residue condition is then summed over three auxiliary blocks (twisted flat, untwisted flat, and the remaining flat block). The resulting \(\Xi\) is integral at every embedding over the fixed rational prime and orthogonal to the specified false-lift space. For \(\phi\) the original normalized twisted rank-one lift, the calculation is
\[
 \frac{N^2}{\rho}\langle\Xi,\phi\rangle
 =t L_{\mathrm{twist}} W\, C_\alpha A_\psi,\qquad
 C_\alpha=\frac{V^{12}J}{t}\frac{\prod_\tau l_\tau!}{\prod_{\tau,b}\alpha_{\tau b}!}.
\]
Here \(J\) is the main jet/period scale at degree \(\sum l_\tau\) and \(\rho\) is the auxiliary flat twisted-to-untwisted ratio. The source first proves a kernel identity pointwise, then takes the normalized class mean in \(g\) by adjointness. The arithmetic test enters as an explicit form, before any projection or determinant. After the two inequalities and the identity, the common multiplier is \(c_0=tL_{\mathrm{twist}}L\). [Round 99 §5](round99-coefficient-level-siegel-weil-rallis-sharpness.md#5-the-actual-paired-package-and-its-ideal-comparison)

## 3. The distinct role of Siegel–Weil and Rallis

The convergent Siegel–Weil mean on the doubled split space is a quotient volume times a sum of parabolic zero terms. Clean support restricts its doubling sum to graph terms. Unfolding gives the absolutely convergent mixed Rallis pairing for two lifts of rapid source vectors with the specified common Weil model and clean datum. The rank-one specialization evaluates the appropriate norm in terms of an incomplete \(L\)-value with a conductor factor. For the general-rank comparisons it is an operator whose Hecke determinants later enter the volume formula.

The equality for \(\langle\Xi,\phi\rangle\) above instead uses the point-kernel coefficient pairing and the class-sum construction. The three auxiliary algebraic parts and the ratio \(\rho\) obtained from the norm formulas enter that construction, and the norm identity for \(\phi\) permits comparison with the desired ratio. The test condition does not assert \(\Xi\) is itself a lift in the Rallis domain. Consequently the arithmetic coefficient formula is a finite marked contraction, with division by specified class counts. It is not an asserted Euler product for the marked coefficient. [Round 99 §§2–3](round99-coefficient-level-siegel-weil-rallis-sharpness.md#2-where-analytic-coefficient-extraction-applies)

## 4. Pair the gauges, then take the height

Fix the original selected twist \((\theta(\iota))^j\) at \(\iota\). Select the second test at \(\iota\circ\mathrm{conj}\) for that same twist. The allocations and indicators in the two slots can differ. They share the fixed lengths and multiplier and use the same lift \(\phi\). Multiplying the two inequalities yields the lower bound for
\[
 P=\langle\Xi,\phi\rangle\langle\phi,\Xi'\rangle
\]
with multiplier \(c_0\overline{c_0}\), factor \(\rho^2\), and exponent \(2S_p\). Projection of the two actual test forms onto the line of \(\phi\) gives their paired inner product \(P/\|\phi\|^2\). The regular-family denominator budget controls this projection. Multiply by the independent untwisted norm, the conductor factor and the two inverse factors \(\rho^{-2}\) and \(\rho^2/P\). The \(P\)'s and \(\rho\)'s cancel and the remaining numerical value is the desired inverse main-pair ratio. This explains why the marked coefficients are needed to give a height certificate even though they are no longer reconstructible from its numerical ratio.

This goes into the determinant comparison for the selected twists. The forward bound uses the original integral lattice, effective independent family and completion; the inverse bound uses the preceding jet and norm calculation. Applying the product formula to the same-twist product with value \(1\) gives the lower bound for the joint height budget. Using the numerical determinant with new arbitrary vectors would not give either the projection cost or the marked coefficient inequalities. [Round 99 §6](round99-coefficient-level-siegel-weil-rallis-sharpness.md#6-information-retained-including-the-prime-power-test)

## 5. From the original labels to the remainder

The partner weight, times \(2v_p(\pi_p)\) for admissible exponents, is exactly the factor \(1-\chi_K(p^e)\). Replacing \(\log p\) by \(\Lambda(p^e)\) and summing over primes gives the prime sum. For the inverse-height term this uses numerator \(\kappa_\tau\); the remainder in the main argument also uses numerator \(a\) at the \(a\)-places. Counting the \(b\)-partners in each residue class gives a difference of ramps at \(x\) and \(x_1\), plus the unrestricted ramp at \(x_1\). Subtracting the explicit main term gives the pinned weighted remainder. Its Mellin transform uses the quadratic-twisted logarithmic derivative difference and a subtraction at \(1\), not the Mellin transform of \(\Xi\) or its Gram operator.

Thus the original proof makes several incompatible kinds of data cooperate. The coefficient and partner labels give arithmetic sensitivity. Selection and carrying preserve quantitative dimension. The independent norm and height give a global constraint. At the determinant stage the selected labels, mixed kernel amplitudes and individual local lower bounds are compressed into a scalar family. The Round 99 two-slot presentation makes the inverse-height input explicit, while linear independence of the surviving forms and the Mellin pole test still enter by their own theorems. [Full audit](round99-coefficient-level-siegel-weil-rallis-sharpness.md)

For the finite Fourier probe matrix and the distinction between its rank and the rank supplied by Theorem B, see the [rank and determinantal filtration tutorial](tutorial-divisibility-rank-and-determinantal-filtration.md).
