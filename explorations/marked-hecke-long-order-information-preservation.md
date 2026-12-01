# Long-order information through the marked proof

The normalized local target uses the same \(g_p^{\rm long}=m\sum_{\tau\in\Phi_a}s_p(a,\tau)\) before and after marking. The marked argument changes the collision and neighbor costs in a bound for the same lift. The term \((a/p^e-\kappa_{\rm partner})_+\) is a nonnegative contribution to the gain, whereas \(a/p^e\) on an unmarked \(a\)-to-\(a\) collision is a loss in the comparison. The full mark takes the latter sum out of the gauge bound. The former stays inside \(g_p^{\rm real}\).

**Order-one refinement.** For odd \(e\), \(u^e\) preserves \(\Phi_a\), which does not meet \(\Phi_b\), and \(p^e\equiv-1\bmod q_0\). All long terms at this prime therefore have kernel \(a(1/p^e-1/x_1)_+\). In particular
\[
g_p^{\rm long}=m|\Phi_a|a\sum_{e>0,\ e\ {\rm odd},\ p^e<x_1}(p^{-e}-x_1^{-1}) .
\]
The corresponding *unmarked collision* sum has no subtraction or cutoff. Order-one inert primes contribute to the \(q=1\) background sum at \(x_1\); they do not enter the congruence-\(1\bmod q_0\) difference of kernels. Even powers are excluded by \(1-\chi_K(p^e)=0\). At general primes, a \(b\)-partner supplies \(a(1/p^e-1/x)_+\) and the others supply the \(x_1\) kernel. The \(a\)-place orbit count inserts the residue class \(1\bmod q_0\) in the difference.

The gauge and carrying argument keeps \(g_p=\lfloor g_p^{\rm real}-\mathrm{allowedLoss}(p)\rfloor\) and hence the rational multiplier \(c_B=\prod_p p^{-g_p}\). Summing \(2g_p^{\rm real}\log p\) uses the weight \((1-\chi_K(p^e))\log p\). The pin converts the long term, after the same main-term subtraction, into
\[
\mathcal R=a\bigl\{|\Phi_b|[R_{q_0}(x)-R_{q_0}(x_1)]+|\Phi_a|R_1(x_1)\bigr\}.
\]
The charged jet and selective image steps protect this input to the global volume comparison. The Hecke correspondence does not supply a further prime-distribution statistic. The proof does not change the old signed remainder or analytic criterion.
[Prime sums and residue weights](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/PrimeSums.lean#L130) · [Rational normalization and carrying](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/ShortAndEnough.lean#L54)
