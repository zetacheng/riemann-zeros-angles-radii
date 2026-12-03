# The actual inert normalized exponent

Before reduction, write the pinned one-curve \(\Xi=\Xi_{\rm FG}+\Xi_{\log}\) and resolve it term by term:
\[
 E_{\rm res}(\mathbf z)=\sum_{n\ge1}\Xi_n M_n(\mathbf z),\qquad
 F(\varpi\mathbf z)=W_0\exp(c_\varpi E_{\rm res}).
\]
Here \(W_0\) includes the resolved integral initial factors and the separately supplied integral \(H\) after common rescaling. It is not part of the exponent. The reviewed exact inert logarithmic layer at \(n_i=p+1+i(q-1)\), \(i\ge1\), is \(p\eta_i M_{n_i}\) with \(\eta_i\in O\). The actual coefficient is \(-\varpi^{q-1}[Y^{p+q}V]_{n_i}/(1-p^{n_i-2})\) as in the Round 129 split; \(V\) in that one-curve formula is the logarithmic correction series, not the degree-substitution operator. This term vanishes modulo \(p\) even at unmatched degrees; comparison there does not reconstruct \(\eta_i\) modulo \(p\) or its higher valuation.

In the inert branch of Exponent.lean:658–690 the same integral unit \(\lambda\) is used for every odd \(e,r\). Thus \(\overline E_{\rm res}\) is precisely \(\sum_{n_{e,r}\le b}\bar\lambda\,\bar\Gamma_e^{p^r}\). This is the source-supported normalized exponent residue for the actual datum at the initial scale. For the final common rescaling \(\alpha\) in Vacuum/Divisibility.lean it becomes \(\sum_{n_{e,r}\le b}\bar\lambda\,\bar\alpha^{n_{e,r}}\bar\Gamma_e^{p^r}\).

On the matched span, take \(\Psi_\alpha(t^n)=\bar\lambda\,\bar\alpha^n\bar M_n\), and independently define the arithmetic substitution \(V_{\alpha,q}(f)=f(\bar\alpha^{q-1}\mathbf z^q)\) in the labelled polynomial quotient. The formula is the ordinary power substitution in the rescaled variable \(\alpha z\) rewritten in the old variables, and uses no inverse even for nonunit \(\alpha\). Homogeneity and the prime-field partnered moment yield
\[
 V_{\alpha,q}\Psi_\alpha(t^n)
 = \bar\lambda\,\bar\alpha^{qn}\bar M_{qn}
 =\Psi_\alpha D^2(t^n).
\]
The operator fixes the scalar \(\lambda\); using absolute Frobenius here would instead raise \(\lambda\) to the \(q\)-th power, and no fixedness is assumed. The image contains the normalized exponent residue as the image of the sum of the matched monomials. With unit \(\alpha\), it is faithful on this span before charged substitution. With nonunit \(\alpha\) it can lose coefficients as quantified separately. The unweighted semilinear map keeps the unmatched moments too, so their disappearance from the exponent residue is due to the source coefficient, not a projector decision. This proves the labelled comparison at the normalized exponent's actual residue precision, without a lift of its full logarithmic coefficients or the integral factor.
