# Graded isogeny determinants

Let \(A:L_1\to L_0\) be a filtered map of finite free DVR lattices with saturated finite filtrations and matching ranks \(\mu_\alpha\) at each grade. Suppose the block at \(\alpha\) is \(\prod_\tau q_\tau'(0)^{\alpha_\tau}\) times a matrix of unit determinant. In the multigraded case assume a common ordering making the map block triangular. Lift bases of the free graded quotients to obtain adapted bases. The determinant is the product of the leading block determinants, so, with \(d_q=v_p(q'(0))\),
\[
C(A)=\sum_\alpha\mu_\alpha\sum_\tau d_{q_\tau}\alpha_\tau.
\]
For one variable this is \(d_q\sum_j j\mu_j\). A total degree does not determine the leading scalar when the \(d_{q_\tau}\) differ.

On ordinary jets \(R[[T]]/(T^{M+1})\) in the reviewed rigidified frames, each grade through \(M\) occurs once. The normalized determinant valuations are
\[
C_f=\frac{M(M+1)}{2(p+1)},\qquad C_g=\frac{p M(M+1)}{2(p+1)},\qquad C_{[p]}=C_f+C_g=\frac{M(M+1)}2.
\]
The per-dimension cost is \(d_q M/2\). The contravariant composite \(f^*g^*\) composes the normalized maps with their section-degree factors, which leave both constant coefficients equal to one. At \(M>0\) both costs are positive and the composite adds them.

For either actual ordinary arrow, the reduction of \(q\) has order \(p\). After reduction, the columns with \(0\le j\le\lfloor M/p\rfloor\) are independent by their distinct leading orders \(pj\), since the multiplier is a unit. The other columns vanish. Thus exactly \(r_+=M-\lfloor M/p\rfloor\) elementary divisors are positive. For ramification index \(e_R\) and reserve \(J\) the truncated valuation lies between
\[
\max\{\min(C_q,J),r_+\min(1/e_R,J)\}
\quad\text{and}\quad \min(C_q,r_+J).
\]
See [reserve analysis](reserve-truncated-colength-analysis.md). These are unconditional bounds for the stated ordinary jets and do not apply to the marked spectra.

Lean verifies the diagonal determinant identity and interchange of weighted sums in [RiemannChargedSchurCosts](../lean/RiemannChargedSchurCosts.lean). The filtered DVR determinant and residue-rank calculation are written proofs.
