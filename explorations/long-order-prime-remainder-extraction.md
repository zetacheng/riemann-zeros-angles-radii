# Exact extraction of the long-order prime remainder

At fixed quadratic discriminant parameter \(d\), let
\[
 \lambda_{d,q}(u)=\mathbf1_{u\equiv1\bmod q}\Lambda(u)(1-\chi_K(u)),\qquad
 R_q(y)=\sum_{1\le u\le y}\lambda_{d,q}(u)(1/u-1/y)
              -\log y/\varphi(q)-\Re G_q(1).
\]
The sums are at \(\lfloor y\rfloor\), the kernel is positive-part first-order Riesz smoothing, and \(G_q\) is the signed character average of the logarithmic derivatives with principal pole removal. This is the exact upstream normalization. \(R_1\) retains the quadratic weight. [PrimeError definitions](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Zeros/PrimeError.lean#L47-L78)

For the long order \(y=a\), the bulk profile is \(\kappa_{\rm off}=a/x_1\) and the \(b\)-profile is \(a/x\). Apply the permutation \(u\mapsto\mathrm{placeOfInt}(-u)\) to the place labels, with the source's identity convention for nonunits modulo \(q_1\). For fixed integer \(u\), the number of \(\tau\in\Phi_a\) with partner in \(\Phi_b\) equals \(\#\Phi_b\) if \(u\equiv1\pmod{q_0}\), and zero otherwise. This is the pinned counting lemma card_filter_mem_bPlaces, so no unit assumption should be added to the final sum. The long prime contribution is therefore exactly
\[
 a\,\#\Phi_a\sum_u\lambda_{d,1}(u)(1/u-1/x_1)_+
 + a\,\#\Phi_b\sum_u\lambda_{d,q_0}(u)\{(1/u-1/x)_+-(1/u-1/x_1)_+\}.
\]
The two terms with \(q_0\) have the same constant \(\Re G_{q_0}(1)\), which cancels. Subtracting \(\#\Phi_a\,\mathrm{mainPrimeSum}\) cancels the remaining \(\Phi_a\) constant and the appropriate logarithms by the identity for \(\sum_\tau\log\kappa_\tau\). Thus \(\mathcal R=a[\#\Phi_b(R_{q_0}(x)-R_{q_0}(x_1))+\#\Phi_a R_1(x_1)]\). For \(u\le x\) the bracket of kernels in the correction is the negative constant \(1/x_1-1/x\), while on \(x<u<x_1\) it is \(-(1/u-1/x_1)\). Some absolute contribution may therefore cancel, but the residue indicator and the smoothing cutoffs survive. [PrimeSums, counting and subtraction](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/PrimeSums.lean#L86-L190)

At orders \(y=\kappa_\tau\), split weights vanish, inert weights use odd powers, and the ramified term has the half-normalization in the local sum. Both orders retain the same \(-p^e\) partner rule. However the short ramps vanish for \(u\ge b/(a/x_1)=x_1/x\), whereas the off-scale long ramps can persist until \(x_1\). In particular the short-order scalar deficit contains no coefficients from the nonempty interval \(x_1/x<u<x_1\). In a weighted-sum proxy one may change one coefficient of \(\lambda\) there at an index with a nonzero long kernel without changing any short ramp. This gives a support-level information loss of that proxy. The actual weights remain fixed by \(\Lambda\) and the quadratic character.

## Transmission through the forward estimate

1. LocalDivisibility proves colength-controlled local gauge bounds with gain \(m(\sum_{\Phi_a}s_p(a,\tau)+k\sum_\tau s_p(\kappa_\tau,\tau))\), with losses. At this point the long contribution is present at each prime as labelled divisibility, before naming a global remainder. The local proof treats exceptional collisions and the level prime using restricted source lattices.
2. The identity two_mul_sum_gain_mul_log groups the prime powers with the exact factor 2. The algebraic junction mainAmount_sub_add_two_mul_sum_gain rewrites the split archimedean and finite terms as \(M_{\rm dir}-m\mathcal R\) plus the local gain contribution and prescribed main terms. The norm level \(N\) absorbs the long expected term (chainSize_sub_le), with a remaining \(32fa\log b\) allowance there.
3. ShortAndEnough uses a rational rescaling with exponents \(\lfloor\mathrm{gain}(p)-\mathrm{allowedLoss}(p)\rfloor\) and intersects local restrictions. The factors \(p^{-2\cdot\mathrm{gainExponent}(p)}\) in squared norms offset the gains in the archimedean expression. Floor and local losses enter \(S\) and the carrying bound. This gives the actual short span with the **signed** \(-m\mathcal R\) term. Determinant estimates later retain its coefficient \(n\), since each selected short vector contributes one log squared norm.
4. The reverse volume comparison has \(-M_{\rm dir}\) and has no long-order remainder of its own. Combining at the same twists yields the rank-sensitive inequality and finally the one-sided bound on \(R_{q_0}(x)\).

[Local divisibility](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/LocalDivisibility.lean#L390-L488) · [Gain and archimedean junction](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L139-L356) · [Short-vector realization](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L55-L284)
