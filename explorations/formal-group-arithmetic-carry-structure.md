# Carry valuations in supported coefficient generation

For \(V(X)=1+\sum_{s\ge1}y_sX^s\), the coefficient \([X^r]V^N\) is the finite sum over \(\sum_s s\,k_s=r,\ \sum_{s\ge0}k_s=N\), of
\[
 \binom N{k_0,k_1,\ldots}\prod_{s>0}y_s^{k_s}.
\]
Its summand valuation is exactly \((\sum_s s_p(k_s)-s_p(N))/(p-1)+\sum_{s>0}k_s v_p(y_s)\), by Legendre, or by base-\(p\) addition with carry multiplicities. In the normalized recursion the factor \(a_j\) adds \(j-1+v_p(b_j)\) independently of this combinatorial weight. The \(q=p^2\) power has only one unit multinomial at each surviving Frobenius term modulo \(p\), reflecting \(\overline V^q=\sum_s\overline y_s^{\,q}X^{qs}\). The exact integer coefficients of the remaining terms matter in characteristic zero. The minimum of summand weights is a guaranteed envelope; equality needs a unique minimum or a unit sum of normalized leading residues. The tested genuine CM coefficients show ties and differences in the resulting valuations, while the support and recurrence apply at all degrees. This uses the author’s Prime Gear interpretation only as an interpretation of classical carries, with no external Fourier step.

At the charged interface the separate multinomial loss, factorial scale, and Frobenius partner factors were already included in [Round 123](theta-exponential-carry-valuation.md). No valuation from this universal one-curve recurrence can be added to those weights without tracking the particular exponent difference and directional substitution.
