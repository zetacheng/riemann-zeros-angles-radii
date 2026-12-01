# Long-order partner ramp and local loss

The scalar gain is
\[
g_p^{\rm real}=g_p^{\rm long}+g_p^{\rm short},\quad
g_p^{\rm long}=m\sum_{\tau\in\Phi_a}s_p(a,\tau),\qquad
g_p^{\rm short}=mk\sum_\tau s_p(\kappa_\tau,\tau).
\]
In \(s_p(y,\tau)\) the partner is \(\operatorname{placeOfInt}(-p^e)\tau\). At inert \(p\) the odd Frobenius powers take the chosen type to its conjugate and the extra conjugation gives the minus sign. The formal group has nonintegral positive layers only for odd \(e\) at inert \(p\), and all positive \(e\) at \(d\), where the coefficient \(v_p(\pi_p)=1/2\) and the partner relation is a residue congruence. At split \(p\) the positive layers vanish. The layer-zero ramified adjustment belongs to the full jet count, outside the positive-layer sum.
[Local gain](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L80) · [Pinned reconstruction of the formal-group normal form](upstream-partner-ramp-origin.md)

The logarithmic congruence and rescaled theta product give the exponential layer with coupling \(\Gamma_e=\sum_{\sigma,i}z_{\sigma,i}^{p^e}z_{\operatorname{partner}(\sigma),i}\) and additional integral combinations of Frobenius powers. Legendre's factorial count and the rescaling supply the baseline. To handle the nonintegral layers, the direction-change construction covers a coupling on the source side with the \(p^e\)-th root of \(\pi_p\), or on the partner side with \(\pi_p\). At height one, bounded source order \(y\) and partner cap \(w\) give costs \(v_p(\pi_p)y/p^e\) and \(v_p(\pi_p)w\). Subtracting the smaller cost from the layer baseline \(v_p(\pi_p)y/p^e\) gives \(v_p(\pi_p)(y/p^e-w)_+\). The determinant of the direction change enters the derivative estimate by the chain rule. The full proof controls products of minors with shared columns and higher-height corrections. The height-one formula computes a residual in the bound, with no termwise equality for the true jet valuations.
[Theta products](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/FormalGroup/ThetaProducts.lean#L439) · [Congruence covering](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/NullFrames.lean#L150) · [Determinant and derivative count](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Divisibility/Count.lean#L415)

At each \(j<m\), small nonsplit \(p\), and set \(S_\infty\) of erased height-one places, the exact statement of \(\mathrm{le\_divisibilityBound}\) is the lower bound
\[
\mathrm{divisibilityBound}(p,j,S_\infty)\ \ge\
\frac{g_p^{\rm real}}m-\mathrm{collisionSum}(p,S_\infty)
+v_p(\pi_p)|\Phi_a\cap S_\infty|\frac a{x_1}
-\frac{fa(\log b)^2}{mp}.
\]
The gain splits by definition. The collision subtraction covers pairs of long places surviving outside the marks. The positive marked-place term is a surplus in the estimate that pays low-column and transfer expenses. The negative last term is an estimation loss, absorbing box-count, weight-slack and truncation bounds. The displayed sum is an inequality against the full predicted exponent. Erasing height-one columns before estimating the Schur derivatives does not produce a factorization of the actual map into short and long sources. They share the highest-weight diagram, the directions in its congruence cover and the same class-coordinate kernel. No compatible integral quotient separating these gains was obtained.
[Jet exponent](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/JetExponent.lean#L494)

At \(y=a\) the terms are \(a(1/p^e-1/x)_+\) or \(a(1/p^e-1/x_1)_+\), according to whether the partner is a \(b\)-place or not. The \(\Phi_a\) orbit count selects \(p^e\equiv1\bmod q_0\) for the \(b\)-place modification. With \((1-\chi_K(p^e))\log p\), subtract the main term to get exactly
\[
\mathcal R=a\{|\Phi_b|[R_{q_0}(x)-R_{q_0}(x_1)]+|\Phi_a|R_1(x_1)\}.
\]
The factor of two on the local logarithmic gains is the one in the pinned gain identity. This is the zero-sensitive part of the ramp. By the corrected Round 110 review, the short-order ramp instead enters the cancelling direction amount. Any local method replacing a long gain must retain the same signed remainder or prove an adequate comparison with it.
[Exact prime sum](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/PrimeSums.lean#L130) · [Review correction](review-round110.md)
