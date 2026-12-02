# Term slack, cancellation and long-order sharpness

Use the original chain scalar
\[
 C=\varpi^B p^{m_{\rm fill}}\prod_{\tau,h}\det(g_{\tau,h})^{\kappa_{\tau,h}},
 \qquad
 v_p(C)=B\rho_p+m_{\rm fill}+\sum_{\tau,h}\kappa_{\tau,h}v_p(\det g_{\tau,h})
\]
on active blocks. Count's determinant inequality bounds the last sum by \(v_p(\pi_p)D\); inactive blocks do not contribute. A predicted lower bound \(L_{\rm pred}\) for the original minor pairing, inclusive of its charge, is transported to the scaled gauge as \(L_{\rm pred}+v_p(C)\). Always compare valuations in the same gauge. For nonzero \(S\),
\[
 v_p(S)-(L_{\rm pred}+v_p(C))=
 \big(\lambda_{\min}-(L_{\rm pred}+v_p(C))\big)+
 \big(v_p(S)-\lambda_{\min}\big).
\]
Subtracting \(v_p(C)\) from both observed valuations leaves the cancellation gain unchanged. Term slack and cancellation slack have distinct roles. The corrected [Round 123 review §3a A8](review-round123.md#3a-supplementary-review-authors-request-parts-ah) applies the factorial-loss improvement at **all nonsplit primes** given the pinned degree-\(B\) integrality. This round uses the inert exponential margin only for its separate factor comparison.

In M2, the \(b=2\) family attains its **term minimum**, including at arbitrarily long \(a\), so a universal strictly positive inter-term gain under the local assumptions is false. This can occur with positive term slack. The family has a selected local profile and freedom in the specified resolution's integral factor. It does not give attainment of the full predicted lower bound, an asymptotic sharpness result, or a witness in M3. The \(b=1+p\) example proves a local cancellation of valuation one under the same profile and rules; varying \(b\) changes the chosen integral factor rather than imposing any systematic gain on the original automorphic datum.

Theorems `OneCurve.katz_divisibility_limit` and `BoundAttained.exists_rpow_neg_localPrimeSumTotal_le_norm_coeff` address the one-curve derivative slope and inverse witnesses near the short weights, respectively. They furnish no equality in the forward charged pairing with the same filling, exponent profile and \(G_{\rm dir}\). [Previous sharpness audit](long-order-carry-sharpness-audit.md)

The symbolic M3 formulation locates the exact unknown data but gives no finite witness or forced residue relation. Neither a gain growing with the actual long order nor a new arithmetic budget follows. v48, the reviewed note, T3 and S2 stay in force; no v49 integration here.
