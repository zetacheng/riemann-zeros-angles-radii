# The fixed-filling determinant under height-block transport

For \(G\mapsto LG\) in the actual Count chart, keep \(P_c=\mathrm{columnDetProd}(i')\) as the same polynomial in the respective variable names. Let \(A_L\) be pullback by \(C_L\) on the full degree-\(B\) directional series. Then as a factorial-weighted functional,
\[
 A_L^\vee P_c=\left(\prod_{\tau,h<N}\det(L_{\tau,h})^{\kappa_{\tau,h}}\right)P_c .
\]
In the polynomial dual to substitution each entry sends the column-coordinate generator indexed by \(k\) to its \(L_{\tau,h}\)-linear combination. For each determinant matrix this multiplies on the right by \(L_{\tau,h}^t\). The factorial pairing transfers the substitution exactly by the chain rule; equivalently use Count.lean, jet_columnDetProd_subst at line 207, once with \(G\) and once with \(LG\). Its product formula proves the equality without canceling a potentially zero determinant. Row weights, filling and common rescaling are unchanged, and the determinant's multidegree still selects the same scalar test.

This provides an exact scalar transport for these **internal** chart changes before or after testing the selected coefficients. With an integral inverse the factor is a unit and its inverse gives a scalar return for this direction change on the same \(F\); balancing the row by that unit gives identical pairings. With arbitrary \(L\), no inverse is used. If the product is nonzero, recovering the old test by division costs the sum of \(\kappa_{\tau,h}v_p(\det L_{\tau,h})\); if it is zero the new scalar is zero and does not recover the old test. This is a source-specific use of the existing chain rule, independent of a Hecke claim.

For any genuine candidate \(A\) between two jet carriers, \(A^\vee P'=P'\circ A\). If this equals \(\chi P\), evaluation gives \(S'(\rho(g)f)=\chi S(f)\). An inverse-transpose formula requires invertibility, and defines a candidate row rather than proving it equals the actual destination filling row. The internal scalar identity above provides no \(L\) associated with a split branch. [Height-block substitution](charged-null-frame-covariance.md)
