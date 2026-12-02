# The scaled characteristic-zero residual and its first coefficient

Use [the pinned inert choice](intrinsic-frobenius-residual-identity.md) of \(\varpi,Y\), and write \(E=Y-Y^q-z\). The assertion \(E\in pR[[z]]\) is a direct conjunct of `exists_scaled_formalParam`. The following exact refinement uses the scaling **equation** from its proof, beyond just its congruence.

Put \(m=q-1\). `exists_rescale_piPrime_formalParam_eq` gives \(T(pz)=g(T(z))\) with \(g(z)=pz+\sum_{i\ge1}b_i z^{1+im}\), \(b_i\in R\), \(b_1\) a unit. Choose \(\varpi^m=-p/b_1\) as in `exists_scaled_formalParam`. Define \(A(w)=g(\varpi w)/(p\varpi)\). Then
\[
 Y(pz)/p=A(Y(z)),\qquad A(w)=w-w^q+\sum_{i\ge2} b_i(-1/b_1)^i p^{i-1}w^{1+im}.
\]
The coefficient formula is the one behind `exists_rescale_eq_smul_X_sub_X_pow`. In degree \(q\), if \(y_q=[z^q]Y\), comparison gives \(p^{q-1}y_q=y_q-1\). Hence, exactly,
\[
 [z^q]Y=\frac1{1-p^{q-1}},\qquad
 [z^q]E=\frac{p^{q-1}}{1-p^{q-1}},\qquad
 v_p([z^q]E)=q-1.
\]
Below degree \(q\), \(E\) is zero by the support condition of \(T\) and linear coefficient one. Thus the first nonzero degree is \(q\), and all support lies in \(1\bmod m\), including the powers \(Y^q\). If \(\varpi\) is replaced by \(\xi\varpi\) with \(\xi^m=1\), \(Y\) is unchanged by its support. An arbitrary rescaling of the same valuation need not give the pinned equation.

For \(n=1+im\), \(i\ge2\), an exact recursion is
\[
 [z^n]E=p^{n-1}y_n-
      \sum_{2\le j\le i}b_j(-1/b_1)^j p^{j-1}[z^n]Y^{1+jm}.
\]
Equivalently \(y_n\) is solved by the coefficient of \(A(Y)\), since \(1-p^{n-1}\) is a unit and the nonlinear coefficients there use only earlier \(y\)'s. For example if \(n=2q-1\), put \(a_2=b_2p/b_1^2\); then \((1-p^{n-1})y_n=q y_q-a_2\), and
\[
 (1-p^{n-1})[z^n]E=p^{n-1}q y_q-a_2 .
\]
Consequently divisibility of the first error coefficient to order \(q-1\) does not give such a bound for the entire series by this argument. Later exact valuations depend on the higher CM coefficients and cancellation. The general uniform source guarantee here is \(v_p([z^n]E)\ge1\) for nonzero coefficients, with the displayed recursion giving more for particular \(b_i\). No exact value of \(b_2\) in an admitted datum is inferred. At the reviewed inert \(p=13,d=230999\) choice, the degree-169 parameter residual has valuation exactly 168, independent of the filling. This is an actual source-parameter specialization, with no M3 pairing specialized.
[FormalParameter.lean, lines 185–215 and 234–267](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/CM/FormalGroup/FormalParameter.lean#L185-L267) · [IntegralParameter.lean, lines 505–541](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/CM/FormalGroup/IntegralParameter.lean#L505-L541)

The integral inverse \(U=Y^{-1}\) exists by the unit-linear recursion, and has the exact lift
\[
 U(w)=w-w^q-E(U(w)).
\]
In particular \(U-(w-w^q)\in pR[[w]]\) and its degree-\(q\) coefficient is \(-p^{q-1}/(1-p^{q-1})\). An iterative construction starts at \(U_0=w-w^q\) and sets \(U_{i+1}=w-w^q-E(U_i)\). Composition by \(E\in pR[[z]]\) on zero-constant series improves congruence by at least one power of \(p\), by factoring differences of powers coefficientwise. Therefore \(U_i\equiv U\bmod p^{i+1}\), and \((U_i-U_{i-1})/p^i\) for \(i\ge1\) gives a choice of integral corrections in the requested expansion. The iterations are determined by the chosen exact \(E\). Arbitrary digit lifts do not carry intrinsic higher-correction coefficients. This is a source-specific coefficient refinement (P2 application) and a standard inverse construction. The Theta exponent and the charged integral factor are separate variables in the source theorems.
