# Exact local decomposition of the arithmetic direction deficit

Use the convention \(U_\kappa=\sum_\tau\kappa_\tau\), \(J=\sum_\tau\log(\kappa_\tau!)+U_\kappa\log(M/\Omega)\). The pinned scale is
\[
 \Omega=2\pi\exp(\gamma-\Re L'/L(1,\chi_K))/\operatorname{rd}_E,
\]
where \(\gamma\) is Euler's constant and \(\operatorname{rd}_E\) the root discriminant. The exact derivative factorial is separate from the period and principal-level norm. Legendre gives \(\log(u!)=\sum_p\sum_{e\ge1}\lfloor u/p^e\rfloor\log p\). The sum is finite, and the expression uses rational-prime normalization. [Definitions](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/AdmissibleData.lean#L266-L284)

For \(p\) prime write \(\tau_{p,e}=\mathrm{placeOfInt}(-p^e)\tau\) and
\[
 R_{p,e,\tau}=(1-\chi_K(p^e))
               (\kappa_\tau/p^e-\kappa_{\tau_{p,e}})_+.
\]
The place is the identity if \(p^e\) is not prime to the cyclotomic modulus, which makes the indicated ramp zero. Away from that case the minus sign is part of the actual partner label. Split primes contribute zero, inert primes contribute at odd \(e\) with weight two, and the ramified prime contributes at all positive \(e\) with weight one. The local sum \(S_p\) uses half these weights, in particular \(v_p(\pi_p)=1/2\) at the ramified prime. There is no ramified level-zero contribution to this prime sum. The factor \(\Lambda(p^e)=\log p\) is exact. Terms with \(p^e\ge x_1\) vanish on the admissible profile, which bounds the global sum. No exceptional projection prime is deleted from this arithmetic identity. [ShortColumns](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L77-L102) · [Exact grouping and partial sum bound](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/Estimates.lean#L61-L172)

For arbitrary finite prime sets \(T\), \(2\sum_{p\in T}S_p\log p\le P_*\). For the full support there is an **upstream exact equality**, primeSum_eq_sum_localPrimeSum. Thus, with the level factor assigned to infinity,
\[
 D_{\rm arith}=U_\kappa\log(M/\Omega)+\sum_p D_p\log p,\qquad
 D_p=\sum_{\tau,e\ge1}
        \left(\lfloor\kappa_\tau/p^e\rfloor-R_{p,e,\tau}\right).
\]
An equivalent convention uses \(-U_\kappa\log\Omega\) at infinity and \(D_p+U_\kappa v_p(M)\) locally. This moves only integer depths. These labelled rational prime coefficients do not depend on the local embedding used by an individual test. Their terms explicitly preserve the partner labels. The summed coefficient need not allow recovery of the labels.

## Finite arithmetic and the sign

Write \(\kappa_\tau=p^e q+r\), \(0\le r<p^e\). For a nonzero ramp its contribution to \(D_p\) is
\(q-(1-\chi_K(p^e))(q-\kappa_{\tau_{p,e}}+r/p^e)\).
Without an active ramp it is \(q\). This separates the exact floor correction from the smooth ramp. At split primes it is nonnegative. At the ramified prime it is nonnegative termwise, since the partner weight is an integer at least one and \((q+r/p^e-\kappa_{\tau_{p,e}})_+\le q\). At inert primes the weight two removes that implication. For example the exact two-scale proxy \(p=3,\ (\kappa_1,\kappa_2)=(101,1)\) with swapped partners at odd layers gives \(D_3=48-2(101/3-1+101/27-1)=-616/27\). This is a proxy and makes no existence claim for the same sign at a particular genuine admissible profile. Split and ramified nonnegativity were derived for the actual integer profile.

Let \(E_p\) be the highest active exponent with nonzero character weight at \(p\). If there is none, \(D_p\) is integral. Otherwise \(D_p\in p^{-E_p}\mathbb Z\) and its highest digit obeys
\[
 p^{E_p}D_p\equiv-(1-\chi_K(p^{E_p}))
      \sum_{\tau\ {\rm active\ at}\ E_p}\kappa_\tau\pmod p.
\]
This follows by multiplying the exact expression by \(p^{E_p}\): all integral terms and lower layers vanish mod \(p\). A nonzero residue forces exact reduced denominator \(p^{E_p}\), an independent divisibility test on the scalar formula. The source does not establish this residue is nonzero uniformly on its real data. The normalized valuation of a determinant at a place of a fixed number field lies in \(e(v/p)^{-1}\mathbb Z\). A nonintegral \(D_p\) at an unramified place therefore cannot directly be such a valuation, and exact denominator \(p^{E_p}\) would require \(p^{E_p}\mid e(v/p)\). An ordinary lattice length over the local integer ring is integral. These are conditional obstructions to the proposed local interpretation, not obstructions to real arithmetic divisors or to comparison with a different integer-valued lower bound.

## True scale and zero detection

The source gives \(J\ge20U_\kappa\log b\) and \(P_*\le4U_\kappa\log x_1\). Since \((\log x_1)^6\le\log b\),
\[
 0\le P_*/J\le \tfrac15(\log b)^{-5/6},\qquad
 D_{\rm arith}=J\big(1+O((\log b)^{-5/6})\big).
\]
This is a bound on the exact scalar \(P_*\), not permission to drop the paired local bound. The period and level term lies between \(20 U_\kappa\log b\) and \(23 U_\kappa\log b\); the factorial contributes at most \(2U_\kappa\log b\). \(U_\kappa=b\#\Phi_b+(f-\#\Phi_b)\lfloor a/x_1\rfloor\). The pinned lemma le_mainAmount derives \(mkD_{\rm arith}\ge x^4fa\) using the \(b\)-place lower bound and the rank and place counts. Since \(B=fa(\log b)^3/(mk)\) and \((\log b)^{100}\le x\), division gives \(D_{\rm arith}/B\ge x^{397/100}>6\) for the admitted \(x\ge2\). This is an **unconditional** statement about admissible data; there is no appeal to an off-line zero in its proof. [Size, direction and main amount](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/PrimeSums.lean#L210-L301)

Zero detection uses the uncancelled **long-order** remainder
\[
 \mathrm{totalRemainder}=a\{\#\Phi_b(R_{q_0}(x)-R_{q_0}(x_1))+\#\Phi_a R_1(x_1)\}.
\]
The main amount \(mkD_{\rm arith}\) has opposite signs in the two volume estimates. It cancels along with the appropriate dimension factors, leaving a one-sided estimate on this remainder. The source controls the \(x_1\) terms by prime-number-theorem estimates, obtains a one-sided \(R_{q_0}\) bound of exponent arbitrarily close to \(-1/2\), and tests an assumed zero with real part larger than \(1/2\) using an intermediate exponent and the analytic one-sided criterion (Mellin/Landau pole argument). The Mellin step concerns the smoothed residue-class remainder and its Dirichlet \(L\)-functions. It does not detect zeros through the numerical sign of \(J-P_*\). [Exact remainder](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/PrimeSums.lean#L169-L190) · [One-sided reduction](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/OneSidedBound.lean#L56-L290)
