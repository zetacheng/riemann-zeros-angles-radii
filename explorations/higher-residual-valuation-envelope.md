# Uniform bounds and cancellations at higher support indices

For the pinned \(b_i\), [factorization](cm-frobenius-factorization.md) gives \(\beta_i=v_p(b_i)\ge1\) for \(i\not\equiv1\bmod q\), with the general floor zero elsewhere. In particular \(\beta_2\ge1\), so a unit \(b_2\) is impossible in the pinned chart. The recursion gives \(v_p(a_i)=i-1+\beta_i\). Since all \(a_i\) for \(i\ge2\) are divisible by \(p^2\), and \(y_i\) is integral, **the full residual belongs to \(p^2R[[z]]\)**. This improves the parameter guarantee modulo \(p\); it does not give a uniform \(p^{q-1}\) bound.

Exactly,
\[
 (1-p^{2q-2})e_2=\frac{p^{2q-2}q}{1-p^{q-1}}-\frac{pb_2}{b_1^2}.
\]
The first valuation is \(2q\); if distinct from \(1+\beta_2\), their minimum is exact. At equality divide both terms by \(p^{2q}\). The gain is the valuation of the difference of the resulting units and can include exact cancellation. For \(i=3,4,5\), use the explicit \(C_i,A_i\) in [the recursion](cm-formal-group-coefficient-recursion.md). The minimum of \(im+v_p(C_i)\) and \(v_p(A_i)\) is again exact if unequal, with the same normalized cancellation rule at equality. Inside either sum a uniquely lowest nonzero summand makes the minimum exact. Integral calculations of actual CM examples give exact values rather than assuming no ties.

A recursive infinite envelope begins with \(v_p(y_1)=0\) and incorporates \(v_p(y_i)\ge1\) whenever \(n_i\) is not a power of \(q\). For each coefficient \([X^r]V^N\) take the minimum over all tuples in [the carry formula](formal-group-arithmetic-carry-structure.md) of their multinomial valuation plus the weighted known lower bounds for earlier \(y_s\). Call this \(L(N,r)\). Then use
\[
 v_p(y_i)\ge\min\{L(q,i-1),\min_{2\le j\le i}(j-1+\beta_j+L(n_j,i-j))\},
\]
and combine with the congruence bound by taking their maximum. For \(e_i\) the corresponding bound adds \(im\) to \(L(q,i-1)\) inside the minimum. This is an effective lower envelope, with independent group cancellations left for exact computations.

For \(g\) the initial Newton edge is \((1,1)\) to \((q,0)\), and all later valuations are nonnegative, with the improved restrictions off \(q\)-multiples above. For the normalized \(A(w)=g(\varpi w)/(p\varpi)\), the two initial coefficients have valuation zero and the higher bounds are \(i-1+\beta_i\). For \(Y\), the lower horizontal envelope is sharp at the powers \(q^j\) by the pinned congruence. For \(Y^{-1}\), the two unit coefficients are at \(1,q\), with all other coefficients in \(pR\). Its sharper comparison with the sparse inverse below is coefficientwise. For \(E\) the first point is \((q,q-1)\) and the uniform floor is two; the recursive bounds do not imply a monotone infinite sequence or any periodic valuation pattern. The finite table concerns five exact support indices in a specified chart.
