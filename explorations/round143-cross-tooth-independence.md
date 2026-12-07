# Round 143 · Actual simultaneous Weil witnesses

## Decision A on the local domain

Use the [selected families and support conditions](round143-cross-tooth-structure.md). For \(m=1+2N+M\), the actual fraction-field rank is \(m\) and the projection-normalized residue rank is exactly one. The same signed generator \(f_*\) attains every projection minimum. In particular there are \(N\) independent first-partner constraints already at relative raw threshold \(\epsilon\), and \(M\) further independent mixed-coordinate bounds at \(2\epsilon\), all with absolute raw baseline \(u\). The first-Frobenius rows have baseline \(u+1\). Independence here has two checks: the lower congruence chart is integral unitriangular with distinct output pivots, and the actual source supplies full-rank finite witnesses below. In particular the constraints do not follow from a field-rank deficiency. Exact attainment of the lower cuts remains open.

Write \(M_{\rm raw}\subset R^m\) for the actual raw image and \(\mathfrak d\) for its full determinant ideal, with \(J_{\rm proj}\) the product of the raw projection ideals. The bounds are
\[
N(1+3\epsilon)+2M\epsilon
\ \le\ \inf v(\mathfrak d)-v(J_{\rm proj})\ \le\ 4N+2M .
\]
One exact full-rank witness has raw elementary valuations
\[
u,\quad (u+1)^{[N]},\quad (u+2)^{[M]},\quad (u+4)^{[N]} .
\]
In this order the weights are sorted. Both statements allow all first and first-Frobenius rows from the same full orbit or from distinct orbits. The optional mixed rows allow every unordered pair of distinct selected teeth, including adjacent starts. [Absolute threshold bounds](round143-effective-cost.md)

## Simultaneous first and second character differences

The actual Round 140 rational Weil operator \(T_\eta\) preserves the integral level-one module and acts on its raw row \(\nu\) by \(\lambda_\nu(\eta)\), for norm-one \(\eta\) a unit at every place above \(p\). Let \(\chi_i=\lambda_{w_i}\). The eigencharacters of \(a,b_i,m_{ij},d_i\) are \(1,\chi_i,\chi_i\chi_j,\chi_i^p\), respectively. Their reductions are all trivial by the partner norm identity. The exact Round 141 two-row gap for distinct labels has valuation cut 2 only for a pair of first-Frobenius rows or for a first-Frobenius row paired with the constant. All other cuts are 1. Indeed the valuation of their exponent difference is read from the unit digits of the first-partner edge, from their two-element set for a mixed pair, or from the common factor \(p\) in the two Frobenius exponents. The multiple rows here use a single simultaneous witness construction. [Actual eigenrelations](round140-rational-weil-separation.md) · [Exact pairwise gap theorem](round141-character-gap.md)

Take \(\eta\) principal at all places above \(p\), and write \(\ell_i=\chi_i(\eta)-1\in pR\). In the chosen local embedding,
\[
L_i(Y):=\overline{\ell_i/p}=-Y_{gi},
\]
where \(Y_\tau\) is the residue of \(\log(\Phi_\tau(\eta))/p\). The inverse \(p\)-power in the first exponent contributes zero to this derivative, and the partner exponent is one. Weak approximation realizes each permitted tuple \(Y\) by an actual rational norm-one \(\eta\). In a paired factor choose the local unit \(\exp(pY)\) at one representative, with the inverse at its conjugate. In a self factor lift the trace-zero residue via \((1-F^h)/2\), where \(F\) is absolute Frobenius and \(h=\operatorname{ord}_{q_1}(p^2)\). Use the local Hilbert 90 preimages to approximate in the global field exactly as in Round 141, so the local units agree modulo \(p^2\). This keeps every component principal and preserves \(L_i\).

Over \(k=R/\mathfrak m_R\), the evaluation vectors \((L_i(Y))_i\) span \(k^N\). The evaluation vectors
\[
\big((2L_i(Y)L_j(Y))_{\{i,j\}\in\mathcal P},\,(-L_i(Y)^2)_i\big)
\]
span \(k^{M+N}\). Here is a joint proof. For a paired orbit of \(\langle g\rangle\), the relevant independent parameter is one variable over \(\mathbf F_{p^{2h}}\), and all tooth forms in that factor are nonzero scalars times distinct Frobenius powers \(Y^{p^a}\), \(0\le a<2h\); the conjugate coset gives the odd powers with a minus sign. For a self factor the parameter is \(y\in\mathbf F_{p^h}\) along the trace-zero line. Its exponents reduce to \(p^{2j\bmod h}\), distinct since \(h\) is odd. The partner translation permutes the labels within each factor. Distinct full \(\langle g\rangle\)-orbits give independent parameters. Products in one factor have distinct degree exponents \(p^a+p^b\), with double exponents allowed. Since \(p\) is odd, base-\(p\) digits determine the unordered pair. Their degrees are at most \(2p^{r-1}<p^r\) in a parameter over \(\mathbf F_{p^r}\). Products in distinct factors have distinct exponent vectors on the product of their finite fields. A polynomial with degree in each variable less than that variable's field cardinality cannot vanish throughout this product unless all coefficients are zero, by the root bound and induction on the variables, even with coefficients in \(k\). This proves both spanning claims independently of projection surjectivity or an integral character decomposition. [Accepted local orbit and embedding conventions](round141-residual-character-classification.md)

## Witness columns and row chart

Divide each row by its own value at \(f_*\). Call the coordinates \(x_0,x_i,z_{ij},y_i\) in constant, first, mixed and Frobenius order. Keep \(x_0\) and use the integral unitriangular chart
\[
P_i=x_i-x_0,\qquad
B_{ij}=z_{ij}-x_i-x_j+x_0,\qquad
Q_i=y_i-x_0-pP_i.
\]
Use \(f_*\) for the constant column, then \(N\) columns \((T_\eta-1)f_*\) chosen to give an invertible first-order evaluation matrix, then \(M+N\) columns \((T_\eta-1)^2 f_*\) chosen for an invertible quadratic evaluation matrix. These inputs are all integral by the pinned stability. In a first-difference column, the three nonconstant types are
\[
\ell_i,\qquad \ell_i\ell_j,\qquad (1+\ell_i)^p-1-p\ell_i .
\]
They are divisible by \(p,p^2,p^3\), respectively. The last assertion uses the binomial coefficients and \(p\ge3\). In a squared-difference column the corresponding types are
\[
\ell_i^2,\qquad
(\ell_i+\ell_j+\ell_i\ell_j)^2-\ell_i^2-\ell_j^2,\qquad
((1+\ell_i)^p-1)^2-p\ell_i^2.
\]
Upon division by the same scales \(p,p^2,p^3\), their residues are \(0,2L_iL_j,-L_i^2\). The constant row is zero in these columns. Consequently, after scaling the rows the matrix reduces to a block triangular matrix with invertible diagonal blocks. Its determinant is a unit in \(R\). The witness span in these normalized coordinates is exactly
\[
R\ \oplus\ (pR)^N\ \oplus\ (p^2R)^M\ \oplus\ (p^3R)^N .
\]
Conjugating the chart by the diagonal which restores the projection baselines gives a unitriangular chart over \(R\) in the raw coordinates after factoring \(a_*\). The only potentially different baseline is the first-Frobenius row, and its coefficients multiplying the earlier rows have nonnegative valuation because its baseline exceeds theirs by one. The witness therefore has the raw slopes stated above. This also proves nonzero actual determinants and the upper bound. The lower determinant bound follows by adding the [simultaneous raw remainder thresholds](round143-cross-tooth-structure.md#exact-extraction-of-low-baseline-rows) in a Leibniz expansion and subtracting \(v(J_{\rm proj})=mu+N\).
