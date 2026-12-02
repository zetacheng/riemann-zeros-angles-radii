# What Frobenius says about residues

The reviewed [Round 114](review-round114.md) and [Round 115](review-round115.md) retain the full even orbit, including conjugate fibres; one odd step interchanges the fibres, so \(\mathcal P U^e=(-1)^e U^e\mathcal P\) for the orbit parity operator \(\mathcal P\). It selects the layer parity. The actual polynomial is still
\[
 \Gamma_e=\sum_{\tau,c}z_{\tau,c}^{p^e}z_{u^e\tau,c}.
\]
The shift of a label, the Frobenius on a residue field, the Witt Frobenius on an unramified lift, taking a power in characteristic zero, and multiplication by \(p\) act on different objects. For example the first two digits of \(2^p\) need not be those of the unramified automorphism applied to \(2\) (it fixes \(2\)); the simpler witness \(x=1+p\) gives \(x^p\equiv1\bmod p^2\) whereas an unramified automorphism fixes \(1+p\). Multiplying a unit by \(p\) changes its valuation from zero to one, while its \(p^e\)-th power remains a unit.

There is an actual coefficient congruence in pinned `ThetaProducts.lean:144,187,221`. For \(b\in E\) integral above \(p\),
\[
 \iota_p(\overline{\Phi(\tau)(b)})^{p^e}
       \equiv\iota_p(\Phi(u^e\tau)(b))\pmod{\pi_p}
\]
at permitted inert layers. The overline inside \(\iota_p\) is complex conjugation. With the integral resolution of the identity this gives the labelled \(\Gamma_e\) congruence (251), before choosing \(g\). In `Count.dvd_subst_coupling_directionSubst_of_charges` (338), the null-frame pairings or the charged powers prove that the **combined** \(\Gamma_e(Z)\) coefficients vanish modulo \(\pi_p\). Neither statement relates the normalized residues obtained by dividing those coefficients by the known modulus to the normalized residues of different couplings. In particular the fixed \(g\) is chosen by a divisibility and determinant inequality, with no additive equivariance condition on its residues.

Equal residues and opposite residues are independent conditions at odd primes. In a quadratic unramified residue field a generator \(u\) with \(u^2=d\) nonsquare has \(u^p=-u\); \(1^p=1\) has trace \(2\) and \((1+u)^p=1-u\) is neither equal nor opposite to \(1+u\). A Frobenius-conjugate relation would yield a trace, which vanishes only when its trace-zero condition has independent justification. These field examples and the parity-only four-cycle substitutions from [Round 123](theta-exponential-carry-valuation.md) falsify deriving sign, zero trace, or cross-layer cancellation from parity or residue Frobenius alone. The [genuine M2 examples](alternating-theta-pairing-cancellation.md) go further by retaining the charged hypotheses. No universal relation for M3 is claimed.
