# Integral discrepancy and its filtered bound

For \(L_i=\sum_j a_{ij}s_j\), the coefficient of a mixed monomial \(s^k\) in \(R_q(L_i)=L_i^q-\sum_j a_{ij}^qs_j^q\), \(|k|=q\), is \(\binom{q}{k}\prod_j a_{ij}^{k_j}\). Its exact valuation for nonzero factors is
\[
   \frac{\sum_j s_p(k_j)-1}{p-1}+\sum_{j:k_j>0}k_jv_p(a_{ij}).
\]
The first summand is at least one for mixed terms, and is exactly one at \(k=(p,q-p)\) with unit coefficients. Multiplying that mixed coefficient by \(\prod_j k_j!\) cancels its multinomial denominator exactly, giving valuation \(v_p(q!)+\sum_j k_jv_p(a_{ij})=p+1+\sum_j k_jv_p(a_{ij})\). A determinant entry multiplies this by its own polynomial coefficient, and summing multiple terms can increase valuations by cancellation. Thus \(R_q(L_i)\in pO[\mathbf s]\) and depth one is sharp on the unrestricted inputs. If every nonzero direction coefficient has a common charge valuation at least \(w\), the depth grows by \(qw\). In the pinned chart the charges vary over \(h\) even for one fixed \((\tau,b,a)\). Use the actual sum of charges \(\sum_j k_j w_{\tau,h_j,b}\); the null equations alone do not force a further gain for every mixed coefficient.

Take any specified lift \(b_{ij}\) of \(\bar a_{ij}^q\). Put \(X_i=\beta L_i^q,\ Y_i=\beta\sum_j b_{ij}s_j^q\) and \(T_i=X_i-Y_i\). The mixed and pure terms of \(T_i/\beta\) have disjoint supports. The mixed terms are those above and the pure coefficients are \(a_{ij}^q-b_{ij}\). Thus lift ambiguity enters only in the \(q\)-multiple monomials of each generator error. An explicit finite correction is
\[
   f(X)-f(Y)=
   \sum_\nu f_\nu\!\!\sum_{0<k\le\nu}\binom{\nu}{k}Y^{\nu-k}T^k.
\]
This works at all finite cutoffs, uses chart coefficients, and preserves the input degree \(n\) as output degree \(qn\). It is a substitution discrepancy, not an independently observed correction to a transformed standard datum.

For a sharper valuation envelope put \(m_i=\min_j\{qv_p(a_{ij}),v_p(b_{ij})\}\) and \(d_i=v_p(T_i/\beta)\) (minimum coefficient valuation). From each term \(\nu,k\) above, after collecting the common \(\beta^n\), one obtains
\[
 v_p(f_\nu)+n v_p(\beta)+v_p\binom{\nu}{k}+\sum_i[(\nu_i-k_i)m_i+k_i d_i].
\]
Count only nonzero factors and interpret exponent-zero terms as contributing zero. One may refine this by minimizing over contributing output monomials before summing. In particular for integral \(f\) and direction coefficients this gives output depth at least \(1+n v_p(\beta)\) at \(qn\), using \(d_i\ge1\). If no degree \(qn\) lies at the determinant degree, all terms vanish there. When the row is nonzero there, apply its actual factorial weights to this estimate once. For \(\beta=0\), the positive-degree discrepancy is identically zero.
