# Round 78 — Theorem A: Jet Size, Derivatives and Arithmetic Shortness

**B for a tighter written accounting of sufficient size bounds.** The unabsorbed squared-norm estimate separates row inflation, the long-jet/level cancellation, prime clearing, and rounding. Keeping the actual \(k-1\) short rows saves \(m\sum_\tau J(\kappa_\tau)\) against the proof's intermediate row majorant with the same slack term. This is a subleading improvement for the pinned construction. No matching lower bound for shortness has been derived.

[Round 77](round77-arithmetic-recoverability.md) · [Research baseline and pin](RESEARCH_MAP.md)

## 1. What A supplies

(L) Let \(L=\log b\), \(E_0=faL^3\), \(M=\mathrm{mainAmount}\), and \(R=\mathrm{totalRemainder}\). The globally integral ramified source vectors whose normalized Poincaré images obey
\[
 \|\Theta_1(c_B P_s\phi)\|_\sigma^2\le \exp(M-mR+faL^4)
\]
for every chosen-group translate \(s\) and every \(\sigma\in\mathrm{Aut}\,\mathbb C\) span the ramified complex source. For any family of such integral images from a translate set \(t\), the logarithmic index is at most \(2\#t\,\dim(\mathrm{ramifiedSourceForms}) E_0\). This is a separate assertion from the squared-norm bound. Source shortness comes from the spanning construction in ShortColumns, including projection to mean-zero central blocks. The index argument supplies a local submodule on which the lifted forms pass every allowed twist, takes a preimage on the integral ramified source, then adds indices over the translates. It uses the full-source versus ramified dimension factor at most 2. [A(a), A(b)](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L197) · [Index proof](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L299) · [Spanning short sources](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L1021)

## 2. Derivatives at infinity and prime powers at finite places

(L) The jet map takes the differentiated theta kernel, with adelic translates of the normalized vacuum as data, to a map of Weyl-coordinate modules. The pole-free growth estimate for the normalized functions is combined with the combinatorial norm of the Schur jet, organized by row lengths of its Young diagram. Converting Taylor growth to derivatives incurs the factorial. With \(M_0=p_0p_1\) the principal level and \(\Omega=\exp(\gamma-\Re L'/L(1,\chi_K))\,2\pi/\mathrm{rd}_E\), the exact book entry is
\[
 J(j)=\log(j!)+j\log(M_0/\Omega).
\]
The conjugates of the scale \(\overline{\pi_M}\) have squared modulus \(M_0\); this fixes the scale in the row bound. The geometric and conjugate-count terms in the jet estimate are bounded by \(x^{50}\). The full unsquared-norm bound is its exponential times \(\exp(\mathrm{rowSizeSum}(j)/2)\). The factorial is in the definition and estimate, while Stirling is used later to compare \(J(a)\) to the level. No statement that the operator actually attains the factorial growth is used. [Definition](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/AdmissibleData.lean#L269) · [Jet bound and proof](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L228) · [Factorial inequality](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Kernels/JetConjugatesAndBounds.lean#L772)

At finite places the row weights determine available derivative degrees after subtracting the shifted weight in a prime-power partner direction. The pinned local identity is
\[
 s_p(y,\tau)=\sum_{e\ge1}\frac{1-\chi_K(p^e)}2
       \big(y/p^e-\kappa(u(-p^e)\tau)\big)_+ .
\]
The positive part records the available excess and vanishes once the partner degree is too small. At inert primes only odd powers contribute; at the ramified prime every positive power has coefficient \(1/2\); split primes contribute zero. The pin assigns the identity place when the residue input to \(u\) is not a unit. The bound \(y\le a\) and \(\kappa\ge a/x_1\) makes the sum finite. On regrouping prime powers, \(\Lambda(p^e)=\log p\) gives exactly \(\mathrm{primeSum}(y,\tau)=2\sum_p s_p(y,\tau)\log p\). The von Mangoldt factor is therefore the logarithmic weight of finite valuations, with \(\chi_K\) coming from the CM partner structure. The gain per prime for the chain is \(m(\sum_{\tau\in\Phi_a}s_p(a,\tau)+k\sum_\tau s_p(\kappa_\tau,\tau))\). The local lift proof combines vanishing and changes of lattice to guarantee gain less allowed loss, on an input submodule. In the exceptional non-split case it uses a full mark with zero collision sum and an index for its Hecke image; the split and other uncharged primes use the integral gauge, and the separate \(N\)-preimage covers the level with no prime-sum gain there. None of the modeled \(s_p\)'s is asserted to be the exact valuation of a selected output. [Partner exponents](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L89) · [Grouping](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/Estimates.lean#L62) · [Local submodule budgets and cases](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/LocalDivisibility.lean#L419)

For example at the level the all-twist gauge bound is a **forward** clearing estimate. The Round 74 trimmed family and Round 75 affine Fourier coefficient give smaller sufficient charges on that same input preimage. The Round 76 inverse controls the image of the preimage in the direct parent and hence permits comparison of minors before selection. The Round 77 contraction is a criterion on the selected image. Neither reverse result is required to prove the forward size bound or gives an improvement to the principal allowed loss. [Round 74](round74-local-elementary-divisors.md) · [Round 75](round75-all-twist-determinantal-ideals.md) · [Round 76](round76-proportional-rank-minor-witness.md) · [Round 77](round77-arithmetic-recoverability.md)

## 3. Exact unabsorbed accounting

(O) Use \(C_{\rm row}=m(\#\Phi_a J(a)+k\sum_\tau J(\kappa_\tau))\) and \(G=\sum_p\mathrm{gain}(p)\log p\), on the pinned prime support. Exact regrouping gives
\[
 C_{\rm row}-2G=M-mR + m\#\Phi_a(J(a)-\mathrm{mainPrimeSum}).
\]
Here \(M=mk\sum_\tau[J(\kappa_\tau)-\mathrm{primeSum}(\kappa_\tau,\tau)]\) is the common charge on the k nominal directions of one lift, accumulated over m lifts. The lower comparison in C uses the same direction amount. This is a common reference for the volume comparison rather than a measured log determinant of the chosen short family. Its positivity and scale follow from the lower estimate on \(J(\kappa)-\mathrm{primeSum}(\kappa,\tau)\) and the occurrence of weight \(b\) on the supplied places. The long row introduces the separate \(\#\Phi_a\) term. Restriction divides its squared norm by the power of \(N\) specified by the branching exponent \(E_{\rm br}=\#\Phi_a a-fm\,\mathrm{halfGap}\). The choice of \(\log N\) balances that long-row term with \(E_{\rm br}\log N\). [Exact prime and chain identity](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L148) · [Branch exponent](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Objects/Weights.lean#L643)

For the stated short sources the proof before coarse absorption gives the following upper bound for the log squared norm:
\[
\begin{split}
 M-mR\ &+ E_0 + H
 + \big(\sum_{j<m}\mathrm{rowSizeSum}(j)-C_{\rm row}\big)\\
 &+\big(m\#\Phi_a(J(a)-\mathrm{mainPrimeSum})-E_{\rm br}\log N\big)
 +2\sum_p\big(\mathrm{allowedLoss}(p)+\{\mathrm{gain}(p)-\mathrm{allowedLoss}(p)\}\big)\log p,
\end{split}
\]
where \(H=x^{99}+x^{70}+2(mx^{30}+x^{60}+mx^{50})\). Here the first overhead is source size, the \(x^{99}\) term is the scaled good projection, \(x^{70}\) is the branching bound, and the three doubled terms arise before squaring from the lift operator, the translated/glued datum sum, and the jets. The final sum follows from \(\mathrm{gainExponent}=\lfloor\mathrm{gain}-\mathrm{allowedLoss}\rfloor\). Squaring the rational normalizer gives exactly \(2\log c_B\), cancelling \(2G\). The fractional-part term at \(N\) is zero for the pinned integral level allowance, and remains zero for integer replacements from Rounds 74–75. The proof's published absorption uses \(x^{99}+4E_0+2b\le faL^4\). The ledger entries are upper allowances, sometimes signed after changes of reference; they need no equality with actual operator growth. [Restricted chain expansion](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L420) · [Rational flooring and final absorption](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L102)

A tighter row bound follows by retaining the count \(k-1\) after the first row. Write
\[
 H_{\rm row}=25 f L \sum_{j<m}(b+\mathrm{offWeight}+n_j\,\mathrm{halfGap}^2).
\]
The pointwise row slack comparison bounds the actual row total by \(C_{\rm row}+H_{\rm row}-m\sum_\tau J(\kappa_\tau)\), using the exact row sum for each \(j\) instead of replacing \(n_j\) by \(n_m\) and \(k-1\) by \(k\). Both replacements go in the correct direction, since the jet sizes are nonnegative on the supplied domain. This saves the stated positive amount in the earlier upper majorant and also retains the exact stage count. The factorial increment itself is exactly \(\sum_{\ell=1}^u\log((j+\ell)M_0/\Omega)\) for an added \(u\) boxes. The unabsorbed estimate keeps this potential saving distinct from the still unmeasured glued-scalar cost. [Exact row count](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L282)

## 4. Why a positive prime remainder shortens the vector

(L) Sum over the \(a\)-places, those of class \(1\) modulo \(q_0\). Each prime power enters the default ramp with threshold \(x_1\). The shift lands at a \(b\)-place, of class \(-1\), only for the \(q_0\)-class \(1\). On those translated places replace the ramp at \(x_1\) by the ramp at \(x\). Subtract the mean exactly, using \(f=\#\Phi_a\,\varphi(q_0)\). The resulting total remainder is
\[
 R=a\left[\#\Phi_b(R_{q_0}(x)-R_{q_0}(x_1))+
                  \#\Phi_a R_1(x_1)\right].
\]
A positive excess is additional expected divisibility; removing the prime gains makes the normalized vector shorter. The gain is counted over m lifts and the factor 2 has already been absorbed by counting prime sums in the squared-norm convention. Dropping either endpoint in this identity would change the statement. [Place shift and remainder](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/PrimeSums.lean#L132)

## Candidate chapter — The Arithmetic Origin of Shortness: Jets, Derivatives and Prime Divisibility

State A(a), A(b), the partner formula and the signed identity in §3. Use the exact row count to display the independent improvement. This gives a proof outline with the derivative, finite-lattice and normalization inputs identified separately. Lean checks the normalization algebra in the finite ledger; the refinements from the actual source inequalities are written proofs. Round 79 must explain how many of these individual short vectors can be used at once. [Lean](../lean/RiemannLocalCost.lean)
