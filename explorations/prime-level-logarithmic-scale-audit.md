# Prime-level scales and the signed size residual

With the notation of the [window reconstruction](prime-level-window-reconstruction.md), set \(t_b=|\Phi_b|/f\) and \(c_M=(\log M)/L\in[20,22]\). The exact divisibility \(q_1x_1\mid b\) removes the floor from the off-\(\Phi_b\) weight \(a/x_1\). Thus both endpoints share the center \(H=m\bar K+(m-1)G\), with
\[
\begin{aligned}
L_-={}&[m+(m-1)c_M-\tfrac{15}{2}]L
-m(1-t_b)(\log x_1-\log x)\\
&+(m-1)(\log\operatorname{rd}_E-\log(2\pi)),\\
L_+={}&L_-+\sqrt L .
\end{aligned}
\]
The leading scale is \(mL\) with variable leading coefficient \(1+c_M\) on the canonical scales. The field term is bounded using \(\log\operatorname{rd}_E\le\log(q_1d)=O_P(\log x)\) from \(s=22\log_2 m\) and the cyclotomic conductor bound. The profile correction is \(O(m(W+\log x))\). The exact term \(-(c_M+15/2)L\) has scale \(L\). The fixed field parameter \(P\) comprises the upstream base data, including \(q_0,d\). From the canonical floor \(x_1=\lfloor e^W\rfloor\), \(W-1\le\log x_1\le W\) eventually. The least allowed multiple gives \(W^6\le L\le W^6+1\). The choice of \(p_i\) in their fixed intervals is already accounted for by \(c_M\). No universal finer asymptotic expansion for those primes is needed.

\[
W_N=\sqrt L,\qquad
\frac{1}{24m\sqrt L}\le\frac{W_N}{L_-}\le\frac1{m\sqrt L},
\qquad N_{\max}/N_{\min}=e^{\sqrt L}.
\]
The last ratio describes the real endpoints. On the canonical family \(W=x^{\epsilon/6}\), \(W_N/W\ge W^2\). The relative logarithmic width tends to zero while the multiplicative width tends to infinity. The prime-existence comparison uses the proved uniform windows in the [existence audit](prime-level-existence-and-compatibility.md).

## Level sensitivity and retained rank

The explicit term in the unabsorbed squared-norm bound changes by \(-A\Delta\), where \(A=n_a a-fm\,\mathrm{halfGap}\) is the actual branch weight sum. At the stage that treats the half-gap loss separately, the main part changes by \(-n_a a\Delta\). A sufficient extra squared-norm budget is \(d_N=n_a a\max(0,-\Delta)\), provided the other bounds, including the half-gap envelope and the carrying witnesses, are retained. This is zero throughout the admissible window. The sharper variation does not control the actual norm of a form in a different level space.

The rational normalization also contains a factor at \(p=N\). There \(g_N=\lfloor-2mfb\rfloor=-2mfb\) (integer parameters), since the positive prime gain is zero; hence the explicit \(N\)-term of \(2\log c_B\) is \(4mfb\log N\). At the raw level the combined explicit slope is \(-A+4mfb\) when all other parameters are fixed and the small-prime support stays unchanged. The carrying budget likewise includes the local \(N\)-loss. Such terms are absorbed in the proved uniform \(\mathrm{errorUnit}\) envelope across the window. Outside it, keeping that envelope is a hypothesis of the downstream calculation, not a statement about construction at the new level.
[Allowed loss](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/Estimates.lean#L285) · [Restriction and error absorption](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ArchimedeanSize.lean#L399)

Write \(T=m\mathcal R,\ M_{\rm dir}=mkD_{\rm arith}\), \(S=faL^4\), \(I=10\log(1+2b^2)faL^3\), \(C=2x_1^2b^2+b\). Conditional on retaining the original remaining witnesses and errors, a forward increase by \(d_N\) gives
\[
(1-\delta)T\le(2-\delta)S+b+2I+\delta(C-M_{\rm dir})+(1-\delta)d_N .
\]
Division by the retained proportion charges \(d_N/(fa)=\max(0,-\Delta)/\varphi(q_0)\), using \(f=n_a\varphi(q_0)\). The calculation preserves the coefficient on \(T\). A fixed power of \(L\) in the downward shift fits Round 111's analytic tolerance under the original eventual scale selections. A shift of order \(mL\) gives a positive power of \(x\) in this sufficient cost for fixed \(q_0\), outside the audited subpower regime. This is sensitivity of the present certificate. The positive shift *reduces* the main forward size term, while Theorem B still requires its own moment and filling premises.
[Round 111 retained rank](direction-cancellation-and-rank-defect.md) · [Analytic tolerance](minimal-analytic-zero-detection.md)
