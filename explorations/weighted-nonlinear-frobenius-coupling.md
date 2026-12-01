# Weighted nonlinear Frobenius coupling

For each inert orbit with labels \(\tau_j=u^j\tau_0\) and independent variables \(z_{j,i}\), use \(Uf(j)=f(j-1)\) and \(F_e(z)_j=z_j^{p^e}\). Then \((U^{-e}z)_j=z_{j+e}\), yielding the exact polynomial identity
\[
 \Gamma_e(z)=\sum_{\mathcal O,i}F_e(z_i)^T U_{\mathcal O}^{-e}z_i .
\]
Use the ordinary transpose. The exponent asymmetry \(p^e:1\) is in the nonlinear map, while the shift locates the partner. The binomial cross terms prevent \(F_e\) from being additive in characteristic zero. Reduction to characteristic \(p\) permits Frobenius additivity.

Split the variables by coordinate masks into \(z_{i,+}\) and \(z_{i,-}\). For odd \(e\), both same-side terms are zero, leaving
\[
 \sum_{\mathcal O,i}\bigl(F_e(z_{i,+})^T U_{\mathcal O}^{-e}z_{i,-}
                 +F_e(z_{i,-})^T U_{\mathcal O}^{-e}z_{i,+}\bigr).
\]
This follows term by term from disjoint supports. Replacing \(\Gamma_e\) by this expression in \(c_\varpi\sum_{e,j}\lambda_{e,j}\Gamma_e^{p^j}\) keeps the whole sum inside each power. The \(p^j\)-th powers in characteristic zero retain mixed terms between orbits and parities. The normal-form \(\lambda_{e,j}\), the ring, the integral factor and formal convergence are inherited from the source. Inert odd-layer scope is essential. Ramified partners use the separately specified residue rule and may have even layers.

No variables are identified, so the original truncations still use the labelled \(y/p^e\) and \(\kappa_{u^e\tau}\). No Fourier change of basis is used in this polynomial calculation. In particular the finite spectral decomposition has no proved integral jet comparison. The normalized first layer consists of mixed terms with unit coefficient, which obstructs coordinatewise \(z_{\tau,i}^{p+1}\) factorization. Classification is exact polynomial and formal-series reformulation. [Source definition](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/NormalForm.lean#L41) · [Reproducible exact checks](../scripts/round115_prime_circle_orbits.py)
