# Quadratic energy and logarithmic duality

Use \(e(z)=e^{2\pi iz}\) and \(\widehat f(\xi)=\int_{\mathbb R} f(x)e(-x\xi)\,dx\).

**Quadratic energy (P0).** For continuous even \(E:\mathbb R\to\mathbb R\) with \(E(x)+E(y)=E(\sqrt{x^2+y^2})\), let \(g(t)=E(\sqrt t)\) on \(t\ge0\). The premise gives \(g(t+u)=g(t)+g(u)\) and \(g(0)=0\). Repeated addition and division give \(g(q)=qg(1)\) for nonnegative rationals; continuity and evenness give \(E(x)=cx^2\). The sum over all integers converges for all \(t>0\) exactly if \(c>0\). This uses additivity over independent coordinates and the stated radial condition. General automorphic symmetry provides no premise of this form.

For \(f_{r,t}(x)=e^{-\pi t|x|^r}\), \(r=1,2,3,4\), only \(r=2\) has a Fourier transform of the form \(A e^{-\pi s|\xi|^r}\) with \(A,s>0\). Each Fourier transform is twice differentiable and has strictly negative second derivative at zero by differentiation under the integral. For \(r=1\) the candidate is not differentiable at zero (in fact the transform is rational by direct integration on the two half-lines); for \(r>2\) its second derivative is zero. This tests closure inside each specified family. Fourier eigenfunctions in general include other functions, such as Hermite functions.

For \(f_t(x)=e^{-\pi t x^2}\), the Gaussian integral gives \(\widehat f_t(0)=t^{-1/2}\); integration by parts gives \(\widehat f_t'(\xi)=-(2\pi\xi/t)\widehat f_t(\xi)\), proving \(\widehat f_t(\xi)=t^{-1/2}e^{-\pi \xi^2/t}\). Diagonalizing and changing variables gives in dimension \(r\) the factor \((\det(tQ))^{-1/2}\) and quadratic form \((tQ)^{-1}\) on the dual for a symmetric positive definite matrix \(Q\). Poisson summation on a full lattice contributes the reciprocal covolume and replaces the lattice by its dual. Equivalently the Gaussian is the shape of the heat kernel and Fourier multiplication diagonalizes its heat operator. These are classical results.

Poisson summation for the Schwartz Gaussian gives \(\Theta(t)=t^{-1/2}\Theta(t^{-1})\) for \(\Theta(t)=\sum_n e^{-\pi tn^2}\). Hence \(A(t)=t^{1/4}\Theta(t)\) satisfies \(A(t^{-1})=A(t)\), and \(\Psi(u)=A(e^u)\) is even. Positive scale multiplication becomes translation by its logarithm; inversion about scale 1 is reflection. Fourier transformation is an operator on the Gaussian before summation; the modular map sends \(\tau\mapsto-1/\tau\) and agrees with scale inversion on the positive imaginary axis. Neither is arithmetic Frobenius or a gear shift.

**Mellin transform (P0).** Absolute convergence for \(\Re(s)>1\) permits integrating termwise (the sum of the absolute integrals is a gamma factor times \(\zeta(\Re(s))\)). Thus
\[
 \Lambda(s)=\pi^{-s/2}\Gamma(s/2)\zeta(s)
   =\frac12\int_0^\infty (\Theta(t)-1)t^{s/2}\,\frac{dt}{t}.
\]
Splitting at 1 and substituting \(t\mapsto1/t\) on the lower half gives
\[
 \Lambda(s)=\frac1{s-1}-\frac1s
 +\frac12\int_1^\infty (\Theta(t)-1)
           (t^{s/2}+t^{(1-s)/2})\,\frac{dt}{t}.
\]
The integral is entire by exponential decay locally uniformly in \(s\). This proves continuation with the displayed polar contributions and \(\Lambda(s)=\Lambda(1-s)\). As \(|u|\to\infty\), \(\Psi(u)\sim e^{|u|/4}\), so its unregularized Fourier integral does not give an integrable kernel. The symmetry pairs zero locations by reflection and gives no restriction to the fixed line by itself.
