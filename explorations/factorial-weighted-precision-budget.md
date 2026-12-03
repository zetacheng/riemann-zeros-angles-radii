# Factorial precision at the charged determinant

For a nonzero row write \(b_*=\min_{|\nu|=B}v_p(d_\nu)\). Legendre gives \(v_p(d_\nu)=v_p(P_{c,\nu})+(B-\sum_i s_p(\nu_i))/(p-1)\) on its support. The source's Count proof yields \(b_*\ge h_C=B/(p-1)-L_{\rm det}\). It obtains the unscaled Count bound by subtracting \(Bv_p(\varpi)+m_{\rm fill}+\sum_{\tau,h}\kappa_{\tau,h}v_p(\det g_{\tau,h})\) from the valuation of the directional scalar, and bounding the last sum by \(v_p(\pi_p)D\). Thus a congruence precision for the directional scalar need not be the same precision for the original unscaled pairing.

Charged divisibility gives \(v_p(A_\eta)\ge\delta=1/(p-1)\) for \(0<|\eta|\le B\), and \(A_\eta=0\) for \(0<|\eta|<p+1\). Consequently:
- The top row \(|\mu|=B\) is exactly \(d_\mu\).
- The band \(B-(p+1)<|\mu|<B\) is invisible.
- The other entries have valuation at least \(b_*+\delta\), with possible gains from term support, exact factorial valuations or cancellation. A zero entry costs no precision at any \(h\).

For all integral factor coefficients, a sufficient precision is \(v_p(\Delta w_\mu)\ge\max(0,h-v_p(\ell_\mu))\). On the unrestricted coefficient lattice, these thresholds are sharp for separate coefficient ideals, by a one-coordinate test. Correlations between actual source coefficients can lower the requirements. The test does not establish such correlations.

| Directional target | Top-degree precision | Other coefficients |
| --- | --- | --- |
| \(h_C\) or \(b_*\) | None | None |
| \(b_*+\delta\), the original replacement threshold | Up to \(\delta\), attained at a minimum-weight coordinate | None |
| \(b_*+1+\delta\), the reviewed matched omission threshold | Up to \(1+\delta\), attained at a minimum-weight coordinate | Up to \(1\), with the band above still absent |

The Count threshold alone gives a zero observation modulo its ideal. The original replacement depth gives a natural first benchmark, and an improved replacement claim must exceed that benchmark. The enhanced omission threshold concerns \(S-S_{\rm omit}\), with \(S_{\rm omit}\) different from \(S_W\). For exact transport of the scalar there is in general no finite uniform threshold. A depth-one exponent error contributes a relative depth of only \(\delta\) from the unconditional exponential estimate. For an enhanced target the missing relative depth is one unless the actual reverse row, source relations or charged cancellations prove more. Factorial weighting has already been included in \(b_*\). This calculation neither upgrades the \(S_W\) estimate nor gives an improvement of the absolute Count bound.
