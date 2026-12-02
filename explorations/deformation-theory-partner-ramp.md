# Odd coupling and the labelled partner ramp

At inert \(p\), the pinned rescaled parameter satisfies \(Y\equiv\sum_{j\ge0}z^{p^{2j}}\bmod p\). Degree selection and the CM theta-log congruence make the normalized exceptional exponent \(\lambda Y^{p+1}\bmod p\), with \(\lambda\) a unit. In the coefficient quotient of characteristic \(p\),
\[
 Y(z)Y(z)^p\equiv\sum_{i,j\ge0} z^{p^{2i}+p^{2j+1}}\pmod p.
\]
Sorting the two exponents gives a positive odd gap between their indices; factoring out the smaller power yields \((z^{p^e}z)^{p^j}\). Height two gives the even ladder. The selected theta-log degree and extra Frobenius give the odd ladder. A generic height-two slope alone does not determine this theta series.

For the actual independent characteristic-zero variables the pinned embedding congruence sends odd layers to the conjugate labels, with \(\tau'=u^e\tau\) at inert odd \(e\). The pinned normal form is
\[
 F(\varpi z)=W(z)\exp\!\left(
 c_\varpi\sum_{e,j}\lambda_{e,j}\left(
 \sum_{\tau,i}z_{\tau,i}^{p^e}z_{\tau',i}
 \right)^{p^j}\right).
\]
The terms inside the outer powers remain sums. Characteristic-zero mixed terms cannot be discarded by characteristic-\(p\) additivity. The coefficients belong to the pinned integral rings with the inert unit claims in Exponent; increasing degree gives formal convergence. [Exponent](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/Exponent.lean#L575) · [Normal form](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/NormalForm.lean#L41)

An endpoint carrying exponent \(p^e\) uses \(p^e\) boxes per occurrence, while the partner uses one. The congruence-cover estimate can charge a coupling from either endpoint, so its capacity bound has a minimum of the scaled source budget and partner budget. Subtracting this cap from the scaled source budget uses \(A-\min(A,B)=(A-B)_+\) for \(A,B\ge0\). In the matrix-jet comparison the relevant endpoint budgets give, for positive supported layers,
\[
 (L_\tau/p^e-L_{\tau'}-c_{\tau'})_+
 +(\ell_\tau/p^e-\ell_{\tau'})_+-c_\tau/p^e
\]
in the pinned partnerTerm. Here \(L\) is the long row after exclusions, \(c\) counts non-height-one low columns, and \(\ell\) counts their boxes. Replacing these by the prescribed profiles uses the long-row comparison with collision and marked surplus terms and the low-box comparison with error. It yields the labelled local-prime contribution \((1-\chi_K(p^e))(\kappa_\tau/p^e-\kappa_{\tau'})_+\) in the prime-sum normalization. At inert \(p\) the character factor equals 2 at odd \(e\) and zero at even \(e\); the local gain uses the corresponding half-character indicator on those layers. The \(a\)-place long row has the separate source profile \(a\). The reciprocal \(p^{-e}\) is degree accounting. The partner derivative budget supplies the ramp truncation, and factorial valuations and \(v(\pi_p)\) are separate inputs. Neither a quasi-isogeny degree nor a conductor level recovers the two labelled profiles or the collision correction. [PartnerTerm and comparisons](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/JetExponent.lean#L74) · [Pinned gain inequality](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/JetExponent.lean#L507)
