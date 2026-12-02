# Residual Fourier invertibility and spectrum

Let \(N=p^k\), \(k\ge1\), and \(R\) be the integers of a finite extension of \(\mathbb Q_p\) containing a primitive \(\zeta_N\). Use \(v_p(p)=1\), \(M_{ij}=\zeta_N^{ij}\), \(A_\lambda=I+\lambda M\) with \(\lambda\in R\), and \(P f(x)=f(-x)\).

**Integral precision theorem.** All \(p\)-power roots reduce to 1, so \(\bar M=J\), the all-ones matrix, and \(J^2=NJ=0\) in residue characteristic \(p\). Thus \((I+\bar\lambda J)^{-1}=I-\bar\lambda J\). The determinant is a unit and \(A_\lambda\) and its inverse preserve \(R^N\). This holds also at \(p=2\). For each valuation ideal \(I_h\), both preserve \(I_hR^N\), so they give inverse isomorphisms modulo \(I_hR^N\). Applying both directions to a difference gives equality of \(\max_i |x_i|_p\) before and after applying \(A_\lambda\). In particular all elementary divisors have exponent zero and every nonnegative or negative power of \(A_\lambda\) is isometric. This assertion concerns \(x\mapsto x+\lambda Mx\), for an available \(x\).

**Exact inverse.** Orthogonality of the characters gives \(M^2=NP\) from the coefficient \(\sum_x\zeta_N^{x(i+j)}\), and \(P^2=I\), so \(M^4=N^2I\). Multiplying the length-four geometric polynomial gives
\[
 A_\lambda^{-1}=\frac{I-\lambda M+\lambda^2NP-\lambda^3 NMP}{1-\lambda^4N^2}.
\]
The denominator is congruent to 1 in the residue field. The identity reduces modulo any ideal, using the unit denominator. In particular \(A_\lambda^m\bmod\mathfrak m=I+m\bar\lambda J\) for \(m\in\mathbb Z\). The residual relations \((A_\lambda-I)^2=\lambda^2NP\) and \((A_\lambda-I)^4=\lambda^4N^2I\) are immediate.

**Exact characteristic and minimal polynomials.** In a characteristic-zero splitting field choose \(t^2=N\) and \(i^2=-1\). Put \(B=M/t\) and let \(q\) run over \(1,-1,i,-i\). The projector \(\frac14\sum_{j=0}^3 q^{-j}B^j\) gives multiplicity
\[
 m_q=\tfrac14\bigl(N+q^{-1}g+q^{-2}\gcd(2,N)+q^{-3}g_-\bigr),\quad
 g=t^{-1}\sum_x\zeta_N^{x^2},\quad g_-=t^{-1}\sum_x\zeta_N^{-x^2}.
\]
Indeed \(B^2=P\) whose trace counts fixed points, and \(B^3=t^{-1}MP\). This finite-sum formula handles all signs and small levels without a branch choice for the Gauss sum. The eigenvalues of \(A_\lambda\) are \(1+\lambda tq\) of these multiplicities. Its characteristic polynomial is the product with exponents \(m_q\), and its minimal polynomial is the same product over occurring distinct roots with exponent one. For \(\lambda=0\) these are \((X-1)^N\) and \(X-1\). For \(\lambda\ne0\), every eigenvalue is a valuation unit since \(v_p(t)=k/2\). These spectral identities give no new source lattice.

This is classical matrix algebra (P0), with a P1 residual application. The Lean module verifies the all-ones square, the nilpotent inverse and the geometric polynomial before localization. The DVR and spectral conclusions use the written proofs.
