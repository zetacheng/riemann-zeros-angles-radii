# Exact functional-specific precision

Let \(M=LDU\) be the Round 125 integral Smith decomposition in the standard Fourier coordinates, \(L,U\) unimodular, \(D=\operatorname{diag}(d_j)\), \(s_j=v_p(d_j)\). Let \(w\) be an integral coefficient row, \(a=wU^{-1}\), \(v_j=v_p(a_j)\) with \(v_p(0)=+\infty\). The output \(Mx\) is supplied modulo \(I_q R^N\) for an integral input \(x\). Take \(q,h\ge0\) in the value group of \(R\), or replace them by the valuation of the corresponding ideal generator. For any two integral inputs of equal reported output, put \(z=U(x-x')\). Then \(v_p(z_j)\ge\max(0,q-s_j)\). Conversely every such \(z\) is allowed. Thus the smallest possible valuation of the difference in \(w x\) is exactly
\[
 e_w(q)=\min_{j:a_j\ne0}\bigl(v_j+\max(0,q-s_j)\bigr).
\]
The lower bound is the ultrametric inequality, and equality is achieved by using just a minimizing coordinate at the threshold. For \(w=0\) use \(+\infty\). Recovery of \(w x\bmod I_h\) is possible **if and only if** \(e_w(q)\ge h\), or equivalently
\[
 q\ge\max_{j:v_j<h}\bigl(h+s_j-v_j\bigr)
\]
when any coordinate is active. With no active coordinate the functional is already zero at the requested precision. The supremum of the nonnegative uniform surcharge \(q-h\) needed over positive \(h\) is \(\max(0,\max_{j:a_j\ne0}(s_j-v_j))\). At low \(h\) this can overestimate the required surcharge, because highly divisible coordinates are inactive. For actual reconstruction one applies \(L^{-1}\), divides each active coordinate by \(d_j\), and multiplies by \(a_j\). This is an exact criterion for integral inputs and arbitrary errors within the stated precision.

The rows \(w\), \(wM\), and \(wA_\lambda=w+\lambda wM\) represent three distinct functionals on a common input. If \(A_\lambda x\) is independently available, the original functional is recovered by replacing \(w\) with the integral \(w A_\lambda^{-1}\). If \(Mx\) alone is available, \(wA_\lambda x\) has exactly the same ambiguity modulo \(I_q\) as \(w x\) at desired precision \(h\le q\): the extra term is obtained from the same reported \(Mx\) to precision \(q\). No more digits of \(wx\) can be obtained by this addition. At a common stronger target precision \(h>q\), apply the formula to the desired row and do not assume that the term \(w Mx\) is known at precision \(h\).

For the pinned functional the coefficient row in the homogeneous charged coordinates is \(((P_{\rm det})_\alpha\alpha!)_\alpha\). To use the criterion, one first needs an identified Fourier-basis map to those charged coordinates giving the actual pulled-back row and its valuations \(v_j\), along with sufficiency on the fixed M3 image. No such map is known. An illustrative row in Smith coordinates supplies no charged pairing or favorable support assertion. This is a written P1 filtered Smith-form deduction.
