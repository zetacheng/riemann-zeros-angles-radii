# Additive and general directional defects

Over the common valuation field,
\[
q_r(X+Y)-q_r(X)-q_r(Y)=
\sum_{k\ge2}\sum_{1\le j<k}a_k\varepsilon^{k-1}\binom{k}{j}X^jY^{k-j}.
\]
Each monomial occurs once. Its least valuation is the infimum of the displayed coefficient valuations, or the finite minimum for \(k\le M\) in jets of degree \(M\) (empty minimum \(+\infty\)). The minimum of \(v_p\binom{k}{j}\) over mixed terms is 1 for \(k=p^e\), \(e\ge1\), and zero otherwise. The identity \((1+T)^k=\prod_i(1+T^{p^i})^{k_i}\) over \(\mathbb F_p\) proves the unit assertion from the base-\(p\) digits. For \(k=p^e\) all mixed terms are divisible by \(p\), and \(j=p^{e-1}\) gives valuation 1 by \(\binom{k}{j}=(k/j)\binom{k-1}{j-1}\) and the same digit calculation.

Thus absolute additive precision is \(\inf_{k\ge2}(v(a_k)+(k-1)r+\mathbf1_{k\text{ a }p\text{-power}})\). The actual coefficient envelope from the kernel gives
\[
\min\!\left\{\min_{2\le k<p} ((p-k)h+(k-1)r),\quad 1+(p-1)r,\quad pr\right\}
\ \le\ \delta_q(r)\ \le\ 1+(p-1)r.
\]
Restrict all degree ranges for finite jets, with the upper bound present only for \(M\ge p\). Relative normalization subtracts \(d\) from each valuation exactly. It can erase absolute precision.

For an integral row \(\sum_i c_iX_i\), compare \(q_r(\sum c_iX_i)\) with \(\sum_i c_i q_r(X_i)\). In total degree \(k\), pure monomials have factor \(c_i^k-c_i\); mixed monomials at \(\alpha\) have factor \(\binom{k}{\alpha}\prod_i c_i^{\alpha_i}\), both times \(a_k\varepsilon^{k-1}\). This covers each row of an integral matrix, including the \(p^w\beta\) coefficients in the pin's linear substitution wherever the same arrow and radius are used in that row. At \(k=p^e\) mixed factors have at least one \(p\), but a unit \(c_i\) with residue outside \(\mathbb F_{p^e}\) gives \(v(c_i^{p^e}-c_i)=0\). For \(c_i\in\mathbb Z_p\), the pure factor is divisible by \(p\). In ramified rings a residue-field congruence by itself gives only positive valuation. A scalar from the unramified quadratic with residue outside \(\mathbb F_p\) gives a degree-\(p\) defect of normalized valuation \((p-1)(r-h)\), with equality at every \(r\) for that coefficient. This is a sharp obstruction to any uniform binomial bonus for general integral changes, with no assertion that such a scalar occurs unweighted in the pinned charged test.

Rows with different arrows or different linear coefficients can already have linear defects. The row calculation applies to a fixed integral-coordinate family and does not construct the required conductor-one endpoints or Frobenius-coupled quotients. [Pinned operations](pinned-exact-versus-approximate-compatibility.md)
