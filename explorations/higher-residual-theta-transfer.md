# Theta transfer, including a genuine depth-one remainder

At the [pin](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives), `FormalGroup/FrobeniusCongruence.lean:277` gives the negative theta-log congruence with an integral correction. `FormalGroup/Exponent.lean:273–365` uses its \(p+1\bmod(q-1)\) component and gives, in the inert case, an exact identity of coefficients of the shape
\[
 (1-p^{n-2})\Xi_n
   =\lambda[Y^{p+1}]_n+\mu\varpi^{q-1}[Y^{p+q}V]_n,
\]
on the exponent support, with \(\mu\) a unit and \(V\) integral. The remainder begins at \(p+q\), and \(\lambda=(1-p^{p-1})\Xi_{p+1}\). In particular this remainder has a separate logarithmic origin. A congruence for the multiplication residual by itself gives no control of \(V\).

**Proved perturbation for the power model.** \(Y-Y_{\rm sp}\in p^2R[[z]]\) implies \(\lambda(Y^{p+1}-Y_{\rm sp}^{p+1})\in p^2R[[z]]\) by factoring the difference. Integral zero-constant substitutions and integral identity-resolution sums preserve this ideal, including after the conjugate embeddings and charged linear substitutions at fixed data. If such a difference is used as an exponent perturbation, multiplication by \(c_\varpi=\varpi^{p+1}/p\) leaves depth at least \(1+\delta\), where \(\delta=1/(p-1)\). A nonconstant coefficient in its exponential has depth at least \(1+\delta\): the \(r\)-th power divided by \(r!\) has depth at least \(r(1+\delta)-v_p(r!)=r+s_p(r)/(p-1)\). Constants are unchanged. This estimate compares the two **power models**. Applying the same argument at only depth one for the actual log-to-power difference gives merely \(\delta\), the existing exponential precision before factorial pairing. The log congruence and the coefficient-conjugation resolution are separate inputs: `ThetaProducts.lean:144,221,251,308,411,449` constructs the actual labelled couplings \(\Gamma_e\), and `Divisibility/NormalForm.lean:152` absorbs the exponential of the divisible error into the integral factor.

**Exact CM obstruction to lifting the one-curve congruence.** In the normalized [CM-\(-7\) chart](actual-cm-formal-group-coefficients.md), the logarithmic second derivative of a sigma translate is \(-\wp(z+t)\) (any extra linear exponential from twisted translation drops out). Thus \([z^n](-\log\theta)=[z^{n-2}]r/(n(n-1))\) for \(n\ge4\). From the actual definition `CMLattice.exponentSeries` (206–213), at \(n=p+1+im\),
\[
 \Xi_n=-p\,\frac{[z^{n-2}]r}{n(n-1)}\,(-p/b_1)^i .
\]
The script evaluates these coefficients exactly, dividing by the common factor \(a^{(p-3)/2}\), a unit at the tested primes \(p>3\) and equal to one at \(p=3\). The exact valuations of \((\Xi-\lambda Y^{p+1})_{p+1+im}\) are

| \(p\) | \(i=0,1,2\) |
| --- | --- |
| 3 | 2, 1, 2 |
| 5 | 4, 1, 2 |
| 13 | 12, 1, 2 |
| 17 | 16, 2, 4 |
| 19 | 18, 1, 2 |

At \(p=3,5,13,19\), even replacing \(\lambda\) by another scalar cannot improve the entire congruence mod \(p^2\): its first coefficient fixes that scalar mod \(p^2\), and the next coefficient has depth one. Substituting \(Y_{\rm sp}\) for \(Y\) cannot change this result mod \(p^2\). This is a genuine one-curve counterexample to that proposed theta transfer, in the pinned choice of exponent, without an admitted charged datum or an M3 witness. No global optimality claim follows for other exponent decompositions or determinants.
