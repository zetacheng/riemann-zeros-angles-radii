# Exact substitution on a twisted chart

Write \(Z_A^*z_i=\sum_j a_{ij}s_j\) and \(\bar A^{[q]}=(\bar a_{ij}^q)\). Over \(R\), for the independent \(\mathscr V_{\beta,q}\) with \(\beta=\alpha^{q-1}\), one has
\[
Z_{\bar A}^*\mathscr V_{\bar\beta,q}
=\mathscr V_{\bar\beta,q} Z_{\bar A^{[q]}}^*.
\]
Both sides fix coefficients. On \(z_i\) the left side is \(\bar\beta(\sum_j\bar a_{ij}s_j)^q\), the right side is \(\bar\beta\sum_j\bar a_{ij}^qs_j^q\). This does not twist \(\beta\), \(\alpha\), or \(f\)'s coefficients. Formal extension follows degreewise since \(Z_A\) preserves homogeneous degrees and powering raises them by \(q\). At output cutoff \(B'\) either side only uses input degrees through \(\lfloor B'/q\rfloor\).

The identity determines the chart on the **right** from the chart on the left. For the candidate input action \(f\mapsto\mathscr V f\), a comparison from an already fixed input chart \(A_{\rm src}\) thus asks for a destination chart \(A_{\rm dst}\) with \(A_{\rm dst}^{[q]}=A_{\rm src}\) modulo \(p\). Forward twisting supplies a comparison from the twisted chart to the original chart; a unique reverse selector is unavailable on \(R\).

For a genuinely valuation-preserving coefficient automorphism \(\sigma\) the characteristic-zero formula is different:
\(\sigma(Z_A^*f)=Z_{\sigma A}^*\sigma(f)\). It preserves total degree, and applies \(\sigma\) to any scalar inside the series or substitution. The two charts may also be reindexed by the same permutation. This is the appropriate algebraic formula for a Galois candidate; it alone does not construct its action on standard data.
