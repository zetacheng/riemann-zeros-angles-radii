# From local prime gains to normalized short images

The source span and local divisibility are separate inputs that meet at the normalized Poincaré map. This distinction matters when reconstructing the flow from \(y=a\) to the terminal remainder bound.

## From the long row to the prime sum

The main first row has excess \(a\) on \(\Phi_a\), the places of class \(1\bmod q_0\), and zero off it. The short profile is \(\kappa_\tau\) and its contribution has the separate multiplicity \(k\). At prime \(p\), the actual demanded gain is
\[
g^{\rm real}_p=m\left(\sum_{\tau\in\Phi_a}s_p(a,\tau)+k\sum_\tau s_p(\kappa_\tau,\tau)\right).
\]
Here \(s_p(y,\tau)\) uses the positive part of \(y/p^e-\kappa_{\operatorname{placeOfInt}(-p^e)\tau}\), with odd positive \(e\) at inert primes, all positive \(e\) and coefficient \(1/2\) at \(d\), and no positive layers at split primes. The local loss covers other terms in the integral chain estimate. For the long row the two possible cutoffs are \(x\) at a \(b\)-partner and \(x_1\) elsewhere. Translation of \(\Phi_a\) can meet \(\Phi_b\) only for the class \(1\bmod q_0\) of the prime-power index. The exact weighted summation is
\[
\mathcal R=a\bigl[|\Phi_b|(R_{q_0}(x)-R_{q_0}(x_1))+|\Phi_a|R_1(x_1)\bigr],
\]
with \(R_q(y)=\sum_{n\le y}\Lambda(n)(1-\chi_K(n))\mathbf1_{n\equiv1\bmod q}(1/n-1/y)-(\log y)/\varphi(q)-c_q\) and \(c_q=\Re\,\mathrm{logDerivMean}(d,q,1)\). The identity `mainAmount_sub_add_two_mul_sum_gain` rewrites
\[
M_{\rm dir}-m\mathcal R+2\sum_{p\in S_{\mathrm{ns}}}g^{\rm real}_p\log p
=m|\Phi_a|s_{\rm main}+mk\sum_\tau\mathrm{jetSize}(\kappa_\tau).
\]
There is no zero-sensitive contribution reducible to \(D_{\rm arith}\) alone.
[Weights](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L190) · [Local gain](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L80) · [Exact remainder](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/PrimeSums.lean#L130) · [Gain identity](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L145)

## Divisibility and carrying

At step \(j<m\), let \(S_\infty\) be the marked set of infinite places whose height-one columns are erased. The matrix-jet estimate \(\mathrm{le\_divisibilityBound}\) bounds its predicted exponent from below by
\[
\frac{g_p^{\rm real}}{m}-\mathrm{collisionSum}(p,S_\infty)
+v_p(\pi_p)|\Phi_a\cap S_\infty|\frac a{x_1}
-\frac{faL^2}{mp}.
\]
The collision sum counts paired long places outside \(S_\infty\); the signed marked-place term and the logarithmic error remain in the theorem. This step converts the long-row ramp into data for the integral jet and chain estimate. The unmarked collision bound and the marked Hecke argument then give the local chain theorem. For fixed \(p,\iota\), `exists_colengthDvd_gaugeLe_compositeLift` chooses \(j\) and a submodule \(S\) of source forms **before** the choices of twist and chain datum. It bounds \(j\le\mathrm{allowedLoss}(p)\dim_{\mathbb C}(\mathrm{SourceForm})\), with relative colength dividing \(p^j\) in the source integral module. For every twist whose modulus is coprime to \(p\), every valid chain datum, and every ramified \(\phi\in S\), the composite lift has gauge at most \(p^{\mathrm{allowedLoss}(p)-g^{\rm real}_p}\). In the nonexceptional cases \(S\) can be all integral sources. At exceptional small primes the constructed module uses the \(m\)-fold marked Hecke operator and \(p^{\mathrm{collisionExponent}}\) times the integral module. At \(N\), the gain is zero and the `upIntegralForms` condition handles level-related integrality. These are different reasons for an index loss.

Use \(g_p=\lfloor g^{\rm real}_p-\mathrm{allowedLoss}(p)\rfloor\) and \(c_B=\prod_{p\in S_{\mathrm{ns}}\cup\{N\}}p^{-g_p}\). At every \(p,\iota\), its norm is precisely that of \(p^{-g_p}\), since every other rational prime is a local unit. For each translate \(s\), the same \(c_B\) multiplies \(D.\mathrm{goodPoincare}(s)\) applied to the seesaw-scaled source. By the seesaw identity the composite-lift estimates suffice for `normalizedPoincare_mem_integralVectors` on the selected local module. Pulling back through the actual map and using colength gives the carrying bound. This is the point where a local scalar gain has consequences for actual integral vectors. It does not require one fixed submodule for all places.
[Jet divisibility](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/JetExponent.lean) · [Local cases and simultaneous theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/LocalDivisibility.lean#L416) · [Normalization and index](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L237)

## Size and terminal use

The archimedean chain estimate, with the level compensation, bounds the unnormalized squared norm with \(+2\sum_p g_p^{\rm real}\log p\) in its exponent. It holds for all conjugates and normalized translate labels after seesaw and projection. The log squared norm receives \(2\log c_B\). By the exact product and rounding estimate this cancels the displayed gain with loss \(\le 2\,\mathrm{errorUnit}+2b\), where \(\mathrm{errorUnit}=faL^3\). More explicitly, source shortness and the chain each charge one \(\mathrm{errorUnit}\), the projection charges \(x^{99}\), and the norm scalar charges the stated loss. The envelope \(x^{99}+4\,\mathrm{errorUnit}+2b\le faL^4\) leaves \(M_{\rm dir}-m\mathcal R\) unchanged. Theorem B selects sufficient independent target images of the same source span, A(b) carries them in the target lattice, and MainInequality completes and uses the reciprocal comparison. Its final output is \(m\mathcal R\le faL^5\).
[Short norm assembly](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L209) · [Terminal comparison](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/MainInequality.lean#L93)
