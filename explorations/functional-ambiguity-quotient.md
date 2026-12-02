# The functional ambiguity quotient

For a target \(\ell:L\to R\) and the observational kernel \(K_Q\), restrict \(\ell\bmod \pi^H\) to \(K_Q\). Its kernel is \(K_Q\cap\ell^{-1}(\pi^H R)\) and its image is \((\ell(K_Q)+\pi^H R)/\pi^H R\). The first isomorphism theorem yields the claimed isomorphism. If \(\ell(K_Q)=\pi^E R\), the length is \(C_\ell=(H-E)_+\). With \(E=\infty\) the image is zero. For a Smith decomposition with normalized \(p\)-valuations the generator valuation is
\[
 v_p(\pi) E=e_\ell(q_{\rm obs})
  =\min_{j:(wU^{-1})_j\ne0}
    \big[v_p((wU^{-1})_j)+\max(0,q_{\rm obs}-s_j)\big],
 \qquad q_{\rm obs}=Qv_p(\pi).
\]
This is the Round 126 precision criterion applied to the full ambiguity, from independently varying the diagonal-coordinate differences and taking the generated ideal. For integral \(\ell\), its target ambiguity is a quotient of the full input ambiguity, so \(C_\ell\le C_{\rm full}\); for \(T=\operatorname{diag}(1,\pi^2)\), \(Q=H=2\), the projection to the first coordinate is already determined and \(C_{\rm full}=2\). For several targets use the joint image of \(K_Q\) in their product of residue modules and its length. The joint length can be smaller than the sum of the individual lengths when the images are dependent. These are lengths over a DVR, not automatic length statements over the ambient \(\mathcal O_{\mathbb C_p}\).

**Non-circular test.** Given an independent supplement \(B\) into its declared precision quotient, it is sufficient exactly when \(\ker T_Q\cap\ker B\subseteq\ker\ell_H\). The minimum information count does not certify independent computability. Sending \(\ell(x)\) minus its value on a chosen observational representative reaches the quotient size but requires computing the target itself, or a certified alternative. Computing from \(T_Q x\) alone cannot distinguish anything further inside the fibre. Selecting the required raw Smith digits of \(x\) avoids evaluating \(\ell\) directly in the proxy model, but still requires those coordinates independently. For arbitrary source sets replace all kernel tests by equality on joint fibres. The Lean module checks the image isomorphism for linear maps and the joint-fibre criterion independently of the DVR computations. No rank or colength savings for the actual proof follow from these standard quotient deductions (P0/P1).
