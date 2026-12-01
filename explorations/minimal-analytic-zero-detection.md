# One-sided zero detection and the required precision

For \(q\) coprime to odd prime \(d\), orthogonality averages over \(\psi\bmod q\). Write \(E_\psi(s)=L(s,\psi)\) for nonprincipal \(\psi\) and \((s-1)L(s,\psi)\) for principal \(\psi\). With \(\psi^K\) the quadratic twist, the source uses
\[
 G_q(s)=\{\sum_\psi(E_{\psi^K}'/E_{\psi^K}-E_\psi'/E_\psi)(s)-1\}/\varphi(q).
\]
For \(\Re s>1\) the Dirichlet series of \(\lambda_{d,q}\) equals \(s/(\varphi(q)(s-1))+G_q(s)\). For one summand the Mellin integral of the uncentered kernel is
\[
 \int_n^\infty (1/n-1/y)y^{-s}\,dy
   =n^{-s}\Big(\frac1{s-1}-\frac1s\Big).
\]
The factor \(1/[s(s-1)]\) has no zeros. In the pinned integral_primeRemainder the identity is proved for \(\Re s>2\) with \(y=e^v\) and \(y^{-s}dy=e^{(1-s)v}dv\), giving
\[
 \int_1^\infty R_q(y)y^{-s}\,dy
       =\frac{G_q(s)/s-\Re G_q(1)}{s-1}.
\]
The principal contribution is subtracted and \(s=1\) is removable by reality of \(G_q(1)\) and nonvanishing of the completed factors there. The formula gives meromorphic continuation in the right half-plane. At \(s\ne0,1\) the residue is \((N_{\rm untwisted}(s)-N_{\rm twisted}(s))/[\varphi(q)s(1-s)]\). Zeros of equal total multiplicity can cancel. Thus neither a single fixed \(d\) nor a generic claim about a zero of one factor suffices. [PrimeError, transform and poles](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Zeros/PrimeError.lean#L279-L490)

The first analytic criterion takes fixed \(q,d\), \(d\equiv7\bmod8\), \(\gcd(q,d)=1\), \(\beta>0\), an eventual **upper** bound \(R_q(y)\le A y^{\beta-1}\) for all sufficiently large real \(y\), and \(N_{\rm twisted}(u)\le N_{\rm untwisted}(u)\) on real \(\beta<u<1\). The latter makes the real residues nonnegative; there are no such poles to the right of 1. In the Landau argument the upper bound produces an eventually nonnegative function by subtracting \(R_q(e^v)\) from the majorant. A pole at the real abscissa would require a residue of the opposite sign for the original transform, so it is excluded. Then residues vanish for \(\Re s>\beta\). Without the real-axis condition, the one-sided sign need not exclude a real zero. [Landau](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Analytic/Landau.lean#L46-L75) · [Criterion](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Zeros/Criterion.lean#L33-L130)

For the final criterion the modulus \(q_0\) is fixed, \(8\mid q_0\), \(d_0\) is prime to it and \(d_0\equiv7\bmod8\), and \(\beta>1/2\). One needs the bound for **every** prime \(d\equiv d_0\bmod q_0\), with constants and eventual starts allowed to depend on \(d\). The analytic quadratic-twist nonvanishing theorem then picks one such \(d\) for the target height box \(|\Im s|\le|\Im\rho|,\ \Re s\ge\beta\). This also eliminates twisted real zeros and overlap with the target zero in that box. New.grh chooses \(q_0=18480q,\ d_0=q_0/2-1\); induction of the original character introduces only finite Euler factors, with no extra zeros in \(\Re s>1/2\). The half-plane result is for Dirichlet \(L\)-functions with the principal \(s=1\) exception. The public RH and full-strip GRH theorems apply the appropriate symmetry and nonvanishing reductions to this result. [OneSidedBound.grh](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/OneSidedBound.lean#L216-L289) · [Public conclusions](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Main.lean)

## A weaker arithmetic input suffices

**Conditional analytic tolerance theorem (written).** Keep eventual existence for every large integer \(x\) at each sufficiently small fixed \(\epsilon>0\), with \(m\ge\sqrt x,\ \log b\le2x^\epsilon,\ \log x_1\ge x^{\epsilon/12}\). Replace the arithmetic conclusion by \(m\mathcal R\le fa E\). The exact conversion is
\[
 R_{q_0}(x)\le\varphi(q_0)(\#\Phi_a/\#\Phi_b)E/m
     + |R_{q_0}(x_1)|+(\#\Phi_a/\#\Phi_b)|R_1(x_1)|.
\]
Use \(\#\Phi_a/\#\Phi_b\le\log b\) and the pinned prime number theorem estimate at \(x_1\) making the two absolute remainders \(\le x^{-2}\) before the cardinality factor. If \(E\le C_{P,\epsilon}(\log b)^L\) for any fixed \(L\ge0\), the first term is \(O_{P,\epsilon}(x^{-1/2+(L+1)\epsilon})\). Choose \(\epsilon\) small enough for the desired \(\beta-1/2>0\). More generally it suffices that for every \(\eta>0\) there is an eventual scale selection of this kind with \(\epsilon<\eta/2\) and \(E=O(x^{\eta/2})\); then \(R_{q_0}(x)=O(x^{-1/2+\eta})\). This is a theorem about sufficient replacement input and does not prove that any weakened assumptions yield it arithmetically. A fixed power \(E=O(x^\vartheta)\), \(0<\vartheta<1/2\), instead gives the same argument for zeros with real part \(>1/2+\vartheta\). It offers no uniform exclusion down to \(1/2\).

The pinned integers-to-reals estimate loses at most \(26/y\) from floor interpolation, with a bounded factor for the power kernel. An unrestricted subsequence is insufficient for this inference. A sequence with \(\log(x_{i+1}/x_i)=O(x_i^{\beta-1})\) and \(1/2<\beta<1\) would suffice by the pinned logarithmic variation bound and \(x_{i+1}/x_i\to1\); this condition is optional and has no new scale-existence claim. [Scale selection and PNT conversion](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/OneSidedBound.lean#L45-L243) · [Logarithmic variation](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Zeros/PrimeNumberTheorem.lean#L101-L141)
