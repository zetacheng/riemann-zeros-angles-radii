# The first logarithmic layer at the actual partner interface

Let \(L_j=\sum_{\tau,c}\mu_{j,\tau,c}z_{\tau,c}\) be the integral dagger forms of the actual identity resolution in `ThetaProducts.lean:251,411,449`, with integer multiplicities \(m_j\). Here \(\tau\) labels infinite places of \(K(\zeta_{q_1})\) and \(c\) is the column coordinate. The theorem gives
\[
 \sum_j m_j L_j^{p+1}\equiv\Gamma_1=\sum_{\tau,c} z_{\tau,c}^{p}z_{u\tau,c}\pmod p,\quad
 u=\mathrm{placeOfInt}(-p).
\]
For odd \(e\) the shift is multiplication by \((-p)^e\bmod q_1\), defined because the nonsplit argument has \(p\nmid q_1\). Its orbits have the order of \(u\) in the cyclotomic group, and the step by \(e\) splits an orbit of length \(s\) into \(\gcd(s,e)\) cycles. Each \(\Gamma_e\) is the sum of its exact orbit polynomials with coefficients one. Swapping endpoints reverses the shift and generally changes the polynomial, since the exponents \(p^e\) and 1 are on distinct positions. Permuting all places by a common shift preserves each sum, but the resolved higher logarithmic tensors, marking and directional bases need not be invariant under it. The action of CM on coefficients and the partner labels are used in the pinned congruence; this does not define a scalar involution on the full charged jet.

Let \(n_1=k+m=p(p+1)\), \(n_2=k+2m\), and \(\eta=(\Xi_{\log})_{n_1}/p\in R\). In degree \(n_1\) the **actual resolved logarithmic exponent** has coefficient polynomial
\[
 p\eta\sum_j m_j L_j^{p(p+1)}
 \equiv p\eta\,\Gamma_1^p\pmod{p^2}.
\]
The congruence follows by applying Frobenius over \(R/pR\) to the source identity; the integer multiplicities satisfy \(m_j^p\equiv m_j\). This argument keeps independent variables and their place/column labels. For a nonempty carrier \(\Gamma_1^p\bmod p\) has distinct monomials with coefficient one, so the first layer is nonzero before directions whenever \(\eta\) is a residue unit. In particular the identity resolution itself does not annihilate this layer in the depth-one examples. Additional scalar rescaling \(c\,\mathrm{periodFactor}\) multiplies the homogeneous layer by an integral scalar to the \(n_1\)-th power, which can only improve the estimate.

For an actual Count direction \(Z\), with \(B\ge n_1\), its chosen null frames and charges give \(\Gamma_1(Z)\equiv0\pmod p\) by `dvd_subst_coupling_directionSubst_of_charges` (338) and the construction in lines 600–621. Thus the resolved layer is in \(p^2\) after the charged substitution. When \(B<n_1\) it is already absent. This is a source-specific first-layer gain (P2). Degree \(n_2\equiv-1\bmod p\) is not a Frobenius power of degree \(p+1\), so the same deduction supplies no depth-two bound there. The full-log and pairing limits, including the finite-degree omission error, are in [reconstruction](nonlinear-channel-reconstruction.md).
