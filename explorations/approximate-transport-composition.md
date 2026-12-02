# Composition and precision propagation

One common sequence of scales starts with \(r\) at the maximal CM end, chooses \(\eta=f'(0)\varepsilon\), and ends with \(p\varepsilon\), since \(g'(0)f'(0)=p\). In these three charts the two normalized maps have unit linear coefficient and are integral exactly when \(r\ge\rho\) and \(r+d_f\ge p\rho\), which are equivalent. The composite is the scaled \([p]\) with target radius \(r+1\). Pullback composes in the reverse order relative to the morphisms \(f,g\), with the theta multipliers transported along that composition and their constant coefficients still units. After restoration their two original derivative valuations add to one.

For linear maps \(A_i,\widetilde A_i\) with \(E_i=\widetilde A_i-A_i\), write \(\nu(A)\) for the minimum entry valuation in fixed integral finite bases. Telescoping the products shows that
\[
\nu(\widetilde A_n\cdots\widetilde A_1-A_n\cdots A_1)
\ge
\min_i\left(\sum_{j>i}\nu(\widetilde A_j)+\nu(E_i)+\sum_{j<i}\nu(A_j)\right).
\]
This follows from submultiplicativity of the matrix sup norm and the ultrametric inequality. The same proof applies to compatible valuation gauges with explicit operator bounds. In particular uniformly integral factors maintain the minimum error precision regardless of the number of repetitions. Negative valuation factors can consume it. Integral series substitutions with zero constant argument obey the two-factor congruence directly, by factoring differences of powers coefficientwise. A similar telescoping identity uses tensor products for independent copies instead of composition; it does not impose a fictitious chain of local arrows.

The actual \(m\)-step chain does not contain a proved sequence of these approximate maps. Even a uniform scaled congruence gives no final actual gauge before recovery and comparison with all transfer bounds. [Precision requirements](local-flattening-required-precision.md)
