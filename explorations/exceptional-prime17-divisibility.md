# The extra step at \(p=17\) in CM-\(-7\)

Use the normalized Round 128 curve and 2-torsion point \((7,0)\). The script solves the Weierstrass recurrence and the pinned parameter projection exactly, then separately extracts the formal contribution and \(V\). The computations remove the common factor \(a^{(p-3)/2}\) (where \(a=21/c^2\), \(c^4=112\)); it is a unit in the tested charts, including the power zero at \(p=3\).

| \(p\) | \(v(\Xi-\lambda Y^k)\) at \(k,k+m,k+2m\) | \(v(\Xi_{\rm FG})\) | \(v(\Xi_{\log})\) | \(v(V_0),v(V_m)\) | reduced \((\Xi_{k+m},(\Xi_{\rm FG})_{k+m})\bmod p^2\) |
| --- | --- | --- | --- | --- | --- |
| 3 | 2,1,2 | 0,0,1 | \(\infty,1,2\) | 0,2 | 2,8 |
| 5 | 4,1,2 | 0,0,1 | \(\infty,1,2\) | 0,2 | 13,8 |
| 13 | 12,1,2 | 0,0,1 | \(\infty,1,2\) | 0,2 | 157,79 |
| 17 | 16,2,4 | 0,0,1 | \(\infty,2,4\) | 1,2 | 48,48 |
| 19 | 18,1,2 | 0,0,1 | \(\infty,1,2\) | 0,2 | 353,182 |

For \(n_1=k+m\), the exact criterion for the extra step is \(V_0\in pR\), equivalently
\[
 \Xi_{n_1}\equiv\lambda k/((1-p^m)D_{n_1})\pmod{p^2}.
\]
This follows since \(D_{n_1}\) and \(\varpi^m/p\) are units. The left side is an explicitly computable expression in the Weierstrass recurrence and integration denominators. All five rows have a unit geometry-to-exponent coefficient at this degree and the same integration valuation. At 17 the residues agree to the next precision and separate at modulus \(17^3\); \(V_0\) is therefore divisible exactly once. The third log coefficient involves \(n_1 y_1 V_0+V_m\) with \(y_1=(1-p^m)^{-1}\). At 17 both terms have valuation two and cancel to depth three, giving the observed valuation four after multiplying by \(\varpi^m\). Both terms are in the same symmetry character. This is a certified residue cancellation in this curve and normalization, with no general CM, torsion or prime-17 theorem inferred. The \(d=230999\) curve was not evaluated.
