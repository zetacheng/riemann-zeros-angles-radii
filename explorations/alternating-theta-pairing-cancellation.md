# Alternation and the actual local pairing

Use the [pre-registered M2 data](faithful-charged-pairing-model.md). For the fixed filling write
\[
 b_\alpha=(P_{\rm det})_\alpha\alpha!,\qquad
 t_\alpha=b_\alpha(G_{\rm dir})_\alpha,\qquad S=\sum_\alpha t_\alpha.
\]
The determinant product is first expanded with its permutation signs and equal monomials collected. Its final coefficients are the signed counts (or signed coefficient sums) for each exponent. Cancellation at this stage changes \(b_\alpha\); after directional substitution internal cancellations in \((G_{\rm dir})_\alpha\) have already taken effect too. Only the sum over distinct exponents in the display measures inter-term cancellation. For nonzero terms let \(\lambda_{\min}=\min v_p(t_\alpha)\). If \(S\ne0\) the gain is \(v_p(S)-\lambda_{\min}\); an identically zero sum is handled by its infinite valuation, and an all-zero list has no pivot.

## Conditional alternating residue criterion

Suppose a variable permutation \(\sigma\) preserves the relevant support and satisfies \(\sigma(P_{\rm det})=-P_{\rm det}\). For instance, swapping two direction indices \(k\) at a fixed \((\tau,h)\), for all rows, changes the sign by \((-1)^{\kappa_{\tau,h}}\). It preserves the exponent factorials. With \(b_{\sigma\alpha}=-b_\alpha\), the exact contribution of a distinct two-cycle is
\[
 b_\alpha\big((G_{\rm dir})_\alpha-(G_{\rm dir})_{\sigma\alpha}\big).
\]
At odd \(p\) a fixed exponent has zero determinant coefficient. For further pairings using a general permutation, if normalized signed terms satisfy \(t_\alpha/h+t_{\sigma\alpha}/h\in I_r\) at every index, summing gives \(2S/h\in I_r\), hence \(S/h\in I_r\) because 2 is a unit. The Lean theorem checks this conditional argument for an arbitrary ideal. For the variable transposition it suffices that each raw coefficient difference have valuation at least \(\lambda_{\min}+r-v_p(b_\alpha)\). A \(\sigma\)-invariance up to that precision would have to hold **after** using the actual charge, directions and Theta coefficients. A place shift does not guarantee that it preserves the filling, the block counts, the selected direction matrices or the marked/conjugate data. Parity also supplies no \(\sigma\)-invariance of the actual degree-\(B\) jets. The displayed proof states the missing congruence precisely.

## Genuine local Theta family gives both outcomes

The pre-registered \(H=(p^mQ)(\psi)\) vanishes below degree \(B\) and has degree-\(B\) component \(p^m Q\). The true \(\Theta\) product has constant 1, so \(F\) has exactly that same leading homogeneous component. Restricting to the active variables does not change the two coefficients used by the pairing. The choice \(Q=K\circ L^{-1}\) therefore gives
\[
 (G_{\rm dir})_B\big|_{\rm active}
    =\varpi^B p^m (X_{00}X_{11}+bX_{01}X_{10})T^a .
\]
This computation uses the genuine Theta product and membership of \(H\) in the allowed integral series ring. It does not replace \(W'\) by an arbitrary integral polynomial as an assumption. In the two determinant monomials \(T\) has exponent \(a\) and each other nonzero exponent is 1, so the exact terms are \(a!\varpi^B p^m\) and \(-b\,a!\varpi^B p^m\). Thus
\[
 \lambda_{\min}=v_p(a!)+B\rho_p+m,\qquad
 S=a!\varpi^B p^m(1-b).
\]
For \(b=2\) the two normalized terms are units and their sum is \(-1\), so there is no additional gain. For \(b=1+p\) their sum is \(-p\), giving exactly one unit of valuation. Taking \(b=1+p^r\) for positive integral \(r\) gives \(r\) by the same leading-term construction. For \(a=0\), \(g=I\) and \(m=2\); at 13 both terms have valuation \(2+1/84\). The normalized residue certificates are nonzero at precision 1 for \(b=2\), and zero mod 13 but nonzero mod \(13^2\) for \(b=14\). The valuation of the unscaled minor is obtained by subtracting the exact chain multiplier; this does not change the inter-term gain.

For positive \(a\), these are symbolic exact formulas for the local family including its degree-\(a\) block; \(m\) carries the actual choice of frame. They show that global cancellation of normalized terms does not follow from the pin's **local** Count hypotheses, even when the series comes from an authentic local Theta product. They do not prove that this particular choice of \(H\) or profile is reachable from a standard automorphic datum. Classification P2, with the general conditional alternating criterion P0/P1.
