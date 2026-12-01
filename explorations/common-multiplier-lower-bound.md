# Necessary costs for fixed normalizations

Fix the selected ratio family \(R_\iota=A_{\eta_\iota}/A_1\) and a nonzero algebraic witness \(H=c/A_1\). In a certificate with total budget \(C=-D_{\rm arith}+E<0\), nonnegative finite allowances and the empty-set inequality give \(\alpha\le C\). Therefore every conjugate of \(H\) has modulus \(\le\exp(-D_{\rm arith}+E)\). The absolute Weil height of \(H^{-1}\) has an archimedean contribution at least \(D_{\rm arith}-E\), and
\[
 h(H)=h(H^{-1})\ge D_{\rm arith}-E.
\]
Equivalently the normalized finite denominator contribution to \(h(H)\) is at least this large, since all archimedean contributions to \(h(H)\) are zero. A nonzero integral \(H\) is impossible by its integer norm. This fixed-class necessity is already implicit in Round 102. It applies to the **relative** witness \(H\), with \(E=6B\) or the tighter certified allowance. The displayed \(c=n_{\mathfrak p}F_{\rm flat}(1)c_0\bar c_0\) is itself an algebraic integer. The forced norm deficit of \(H=c/A_1\) gives no bound of the same form on \(h(c_0)\) or on the additive loss \(6B\). It also supplies no matching upper bound on the optimized absolute height of \(H\). [Round 102 obstruction](round102-paired-nonvanishing-compression.md) · [Explicit normalization](upstream-height-certificate-reconstruction.md)

## The ideal attached to prescribed local bounds

**Exact written criterion.** Fix a finite number field \(F\) for the candidate \(c\) and \(A_1\), the selected ratios at all gauges, and real nonnegative \(b_\ell\) such that the requirement is \(v_\iota(A_{\eta_\iota}/c)\le b_\ell\). The \(A_{\eta_\iota}\) need not all lie in \(F\). At \(v\mid\ell\) put
\[
 m_v=\left\lceil e(v/\ell)\sup_{\iota\;\mathrm{inducing}\;v}
                   \big(v_\iota(A_{\eta_\iota})-b_\ell\big)\right\rceil .
\]
Positive infinite supremum makes the class infeasible. For integral candidates use \(m_v^+=\max(0,m_v)\). Since \(v_\iota(c)=\operatorname{ord}_v(c)/e(v/\ell)\), the constraints are exactly \(\operatorname{ord}_v(c)\ge m_v^+\). Assuming finite support, they say \(0\ne c\in\mathfrak D=\prod\mathfrak p_v^{m_v^+}\). In the original fixed witness field with one feasible integral \(c\), finite support follows from \(\operatorname{ord}_v(c)=0\) almost everywhere. For fractional candidates and finitely supported signed \(m_v\), use the corresponding fractional ideal. A common element of an ideal always exists. Whether it generates the ideal is separate, and an element may carry additional valuations. When the two gauges at the same twist are prescribed separately, include both in the supremum. The ratio bound is independent of \(X,X'\) once the family and budgets are fixed. Trying to optimize the paired test vectors or the selector before fixing the bounds requires a new simultaneous argument, since projection admissibility, nonvanishing and the ratio bounds are coupled.

In the integral class the finite degree gives the necessary bounds
\[
 \max_\sigma\log|\sigma c|\ \ge\
 \frac{\log|\operatorname{Nm}_{F/\mathbb Q}(c)|}{[F:\mathbb Q]}
 \ \ge\ \frac{\log\operatorname{Nm}\mathfrak D}{[F:\mathbb Q]},
 \qquad
 h(c)\ge\frac{\log\operatorname{Nm}\mathfrak D}{[F:\mathbb Q]} .
\]
The second height bound uses the product formula or the negative contributions to the height of \(1/c\). Maximum-conjugate and average-log requirements differ. For fractional \(c\) the norm inequality uses the full signed lower exponents and the height lower bound uses their positive parts. The required maximum in the original archimedean certificate is for \(c/A_1\); an ideal for \(c\) cannot enforce it alone. The norm inequality also gives a necessary compatibility check \(\log\operatorname{Nm}\mathfrak D/[F:\mathbb Q]-\log|\operatorname{Nm}(A_1)|/[F:\mathbb Q]\le\alpha\), not a sufficient condition. Actual supremal value depths over the selected ratios are uncomputed. This prevents comparing \(\mathfrak D\) sharply with the explicit \(c\) and prevents any claim of near-optimality.

## Exact check cases

Over \(\mathbb Q\), constraints \(v_2(c)\ge4,\ v_3(c)\ge3\) require a common integral multiple of \(432\). Separate witnesses cost \(\log16\) and \(\log27\) individually, while the shared minimum is their sum. In \(\mathbb Q(\sqrt{-5})\), the norm-two ideal \((2,1+\sqrt{-5})\) is not principal since no \(a^2+5b^2\) equals 2. The smallest nonzero element norm in it is 4, attained by \(2\). A unit adjustment changes the archimedean vector without changing finite valuations. For example \(2(1+\sqrt2)^j\) has conjugate moduli \(2(1+\sqrt2)^{\pm j}\), norm of modulus 4 and maximum minimized at \(j=0\). The log-vector shifts along a discrete unit lattice. Equality with the average need not be achievable for a prescribed generator. These examples concern the necessity of global compatibility, without giving a lower bound for the actual optimal test multiplier.
