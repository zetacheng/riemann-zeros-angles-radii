# Theta exponent valuations and a sharper charged Count loss

Primary source [5b395ffb](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c). All valuations below use \(v_p(p)=1\) and \(v_p(0)=+\infty\). We work in the inert maximal-CM branch.

## The exact inputs from the pin

1. In `FrobeniusCongruence.lean:154,252,277`, the rescaled theta is its \(q_p\)-th power times \(1+\pi_p H\) with \(H\) in the integral one-curve series ring, and \(q_p g-g(\pi_p z)=\pi_p G\) for the negative theta logarithm \(g\) and an integral \(G\). The degree bound and factorization precede this congruence. Here \(q_p=p^2\), \(\pi_p=p\).
2. `FormalParameter.exists_scaled_formalParam` supplies \(T(\varpi z)=\varpi Y\), \(v_p(\varpi)=\rho_p=1/(p^2-1)\), and \(Y\equiv\sum_{i\ge0}z^{p^{2i}}\pmod p\). In `Exponent.lean:206,211,255,316,575,656` the chosen congruence part of the theta logarithm is extracted into the scaled exponential. Its exponent is congruent to \(\lambda Y^{p+1}\) modulo \(p\), \(\lambda\) a unit. Modulo \(p\), \(Y^pY\) has odd and even Frobenius index pairs, giving the representation \(\sum_{e>0,\ e\text{ odd}}\sum_{j\ge0}\lambda (z^{p^e}z)^{p^j}\). This regrouping of opposite parities is a congruence in the valuation ring modulo \(p\); the original expression before reduction is in characteristic zero.
3. `ThetaProducts.lean:251,308,411,449` replaces the sums over the actual integral linear forms in a resolution of the identity by the labelled couplings \(\Gamma_e=\sum_{\tau,c}z_{\tau,c}^{p^e}z_{u^e\tau,c}\), using the conjugate/Frobenius relation and resolution. `NormalForm.HasNormalForm.of_dvd_sub` (152) absorbs the exponential of the divisible error into an integral factor. Thus the final **exact** formal equality is
\[
 F(\varpi z)= W(z)\exp(c_\varpi\Xi(z)),\qquad
 \Xi=\sum_{e>0,\ e\ {\rm odd}}\sum_{j\ge0}\lambda_{ej}\Gamma_e^{p^j},\qquad
 c_\varpi=\varpi^{p+1}/p .
\]
Here \(W\) is integral and \(v_p(c_\varpi)=1/(p-1)-1\). The one-curve inert representation uses a common unit \(\lambda\); only integrality of the \(\lambda_{ej}\) is needed below. Further integral rescaling by \(\alpha\) multiplies \(\lambda_{ej}\) by \(\alpha^{(p^e+1)p^j}\), so they need not remain units in the actual matrix series. `Vacuum/Divisibility.lean:188–210` applies the resolution to standard level-one data and the actual \(\mathrm{jetScale}=(\mathrm{periodFactor})\,\sqrt{2\pi/\sqrt d}/\Omega_0\), with \(\Omega_0=\mathrm{cmPeriod}\), \(\mathrm{periodFactor}=\mathrm{vacuumRoot}/\mathrm{chowlaSelbergUnit}\), and integral rescaling at \(c\,\mathrm{periodFactor}\). At the marked lift \(c=\overline{\pi_M}\); see `ValuationAtNonSplitPrimes.lean:332–346`. The integral factor includes the series from the resolution and absorbed exponential; the counting proof has no relation among its residue coefficients that can be assumed in its place.
4. `Count.lean:338–355,583–639` and `NullFrames.lean:409ff.` construct integral directional substitutions \(Z=\texttt{linearSeries}(\texttt{directionSubst})\) with row factors \(p^{w_{\tau,h,b}}\) and new directions \(\beta\). For \(e\le\texttt{Nat.log}\ p\ B\), the substituted \(\Gamma_e(Z)\) is divisible by \(p\), using null-frame congruences for nonexempt pairs and charged factors for the exempt pairs. For \(p^e+1>B\) the layer contributes zero in those degrees. These steps rely on actual marked hypotheses and determinants. Characteristic-zero expansion alone does not supply these divisibilities.

## Exact grouped exponential valuation

Let \(b_{e,\mu}=[Y^\mu]\Gamma_e(Z)\) be the **combined** monomial coefficients after the directional substitution, and \(W'=W(Z)\). For each term in a coefficient of \(W'\exp(c_\varpi\Xi(Z))\), choose a \(W'\) exponent \(\beta\), outer multiplicities \(m_t\) for \(t=(e,j)\), and inner multiplicities \(r_{t,\mu}\ge0\) summing to \(p^j m_t\) in each \(t\). The output exponent is \(\alpha=\beta+\sum_{t,\mu}r_{t,\mu}\mu\); all sums affecting a fixed truncation are finite by positive homogeneous degrees. Ignoring terms with zero factors, the exact term is
\[
 W'_\beta \prod_t
 \frac{(c_\varpi\lambda_t)^{m_t}}{m_t!}
 \frac{(p^j m_t)!}{\prod_\mu r_{t,\mu}!}
 \prod_\mu b_{e,\mu}^{\,r_{t,\mu}} .
\]
Indeed the first multinomial, expanding \(\Xi^r/r!\), cancels the total \(r!\) with \(r=\sum m_t\), leaving the outer denominators; the second multinomial expands powers of each substituted coupling. By Legendre and \(s_p(p^j m_t)=s_p(m_t)\), the valuation is exactly
\[
 v_p(W'_\beta)+\sum_t\left[
 m_t\bigl(v_p(c_\varpi)+v_p(\lambda_t)-1/(p-1)\bigr)
 +\sum_\mu r_{t,\mu}v_p(b_{e,\mu})
 +\frac{\sum_\mu s_p(r_{t,\mu})}{p-1}\right].
\]
The digit-sum term of \(m_t!\) cancels the \(s_p(p^jm_t)\) from the inner multinomial. This is a term formula (P2 application of classical arithmetic), not a valuation equality for a sum of terms. A lower bound survives a finite sum by the ultrametric inequality. When the normalized term has \(r>0\) and \(v_p(b)\ge1\), the bracket is at least \((p^j-1)m_t+\sum_\mu s_p(r_{t,\mu})/(p-1)\). Thus the nonconstant coefficients of the truncated exponential are in \(I_{1/(p-1)}\); the scaled directional series is integral, with \(G_{\rm dir}\equiv W'\pmod{I_{1/(p-1)}}\) through degree \(B\). This recovers F1 by a carry calculation **using** the original null-frame divisibility; the pin already uses an elementary Legendre exponential bound. It does not independently simplify the proof of cancellation among directions. The integral factor \(W'\) can have unit nonconstant coefficients, so the positive exponential margin cannot be added to the final gain without extra information.

For example, on a four-cycle at \(e=1\), substitute \(X,X,-X,X\) into its four labelled variables. Since \(p\) is odd the four signed terms cancel. Substitution of \(X,X,X,X\) gives \(4X^{p+1}\), a unit coefficient at all odd primes. Both examples have identical degree, individual coefficient valuations and layer count. This is an algebraic diagnostic, not an automorphic witness; it shows why scalar carry counts cannot establish \(p\mid b_{e,\mu}\).

## Stronger local inequality at the actual Count interface

Keep every hypothesis of `norm_jet_minorProd_le_of_isChargeExponent` (583), including the nonsplit prime, `HasNormalForm`, independent directional variables, all `IsChargeExponent` hypotheses, and the original filling and \(y\). The following result holds for **all nonsplit primes** with the original normalizations, by the pinned degree-\(B\) integrality hypothesis `hG`. The preceding inert carry calculation is one way to obtain `hG`, rather than a hypothesis of the revised loss. Write
\[
 N=\#n',\quad f=\#\Phi,\quad B=\texttt{boxes},\quad
 m_{\rm fill}=\texttt{fillingCharge},\quad
 D=\sum_{e\ {\rm permitted},\ e\le\texttt{Nat.log}\ p\ B}\sum_\tau
 \texttt{deductionTerm}(p,\kappa,N,\text{marked},\tau,\operatorname{partner}(e,\tau),e).
\]
Let \(P_{\rm det}=\texttt{columnDetProd}\), of homogeneous degree \(B\). Write \(S(P_{\rm det})\) for its finite monomial support. If it is empty the pairing vanishes. Otherwise define
\[
 L_{\rm det}=\max_{\alpha\in S(P_{\rm det})}
 \left\{\frac{\sum_i s_p(\alpha_i)}{p-1}-v_p((P_{\rm det})_\alpha)\right\}.
\]
For the same \(F,w,\varpi,y,i'\), the original minor pairing satisfies
\[
 v_p\big(\langle\texttt{minorProd},F\rangle\big)+m_{\rm fill}
 \ \ge\ \gamma_p B-v_p(\pi_p)D-L_{\rm det},
 \qquad \gamma_p=\frac1{p-1}-\rho_p .
\]
In particular \(L_{\rm det}\) can be replaced by \(fN\binom{N}{2}\,(1+\texttt{Nat.log}\ p\ B)\), instead of the displayed \(fN^3(1+\texttt{Nat.log}\ p\ B)\) in the pin. This is a strictly smaller uniform error for positive \(f,N\), retaining the original slope and deductions. It is a written local strengthening of the charged lemma, with the chart cardinality separately checked in Lean. It has not been inserted into the global theorem.

**Proof.** By the pinned degree-\(B\) coefficient integrality `hG` (Count.lean:617–621), every summand \((P_{\rm det})_\alpha\alpha!(G_{\rm dir})_\alpha\) has valuation at least \(B/(p-1)-L_{\rm det}\), by Legendre per variable. The original chain rule (`Count.lean:603–626`) is the exact norm identity
\[
 \|\langle P_{\rm det},G_{\rm dir}\rangle\|=
 \|\varpi\|^B p^{-m_{\rm fill}}
 \prod_{\tau,h}\|\det g_{\tau,h}\|^{\kappa_{\tau,h}}
 \|\langle\texttt{minorProd},F\rangle\|.
\]
The argument choosing \(g\) gives \(\sum_{\tau,h}\kappa_{\tau,h}v_p(\det g_{\tau,h})\le v_p(\pi_p)D\). Subtract the cost of this chain-rule multiplier. This gives exactly the displayed exponent. The external factorials are used once; all other factors are included in the coefficient estimate. Each \(\alpha_i\le B\) has digit sum at most \((p-1)(1+\texttt{Nat.log}\ p\ B)\), also valid at \(B=0\), and the determinant polynomial has integral coefficients. The chart variables are \((\Sigma_{h<N}\mathrm{Fin}(h))\times\Phi\times n'\), hence exactly \(fN\sum_{h<N}h=fN\binom{N}{2}\). This proves the uniform replacement. At a fixed block \((\tau,h,s)\) the exponents across the \(N\) rows sum to \(\kappa_{\tau,h}\), so an optional sharper support-free bound on \(L_{\rm det}\) is the sum over these blocks of \(\min(N,\kappa_{\tau,h})(1+\texttt{Nat.log}\ p\ \kappa_{\tau,h})\). Both refinements leave the long height-one degree \(a\) and the labelled partner deductions in place.

In the height-one block at \(\tau\in\Phi_a\), let \(\alpha_b\) be its row multiplicities. They sum to \(a\). Its external factorial contribution is exactly \(a/(p-1)-\sum_b s_p(\alpha_b)/(p-1)\). Its share of the \(\varpi\)-cost is \(a\rho_p\), so the difference before charges and deductions is \(\gamma_p a-\sum_b s_p(\alpha_b)/(p-1)\), with the finite discrepancy explained in [the gear formulas](round123-prime-gear-system.md). The term \(v_p((G_{\rm dir})_\alpha)\) generally has no additive splitting by block. In the count, \(\Gamma_e(Z)\) divisibility and determinant cost use simultaneous source and partner directions. The contribution of \(D\) is the actual finite sum of these costs, not an additional factorial correction. In the unmarked comparison the height-one summand of `deductionTerm_empty` (443) is \(\min(a_\tau/p^e,a_{\tau'}+a'_{\tau'})\), with \(a_{\tau'}\) and \(a'_{\tau'}\) the height-one and remaining column counts. Marked erasure is handled by `deductionTerm_eraseHeightOne` (454). Converting this to lower bounds in terms of the short partner weight \(\kappa_{\tau'}\) occurs later in `JetExponent.le_divisibilityBound`; it does not identify the two capacities on the underlying coefficient lattice.

The formula with \(L_{\rm det}\) is optimal for the pairing when the \(G_{\rm dir}\) coefficients independently range over the full integral degree-\(B\) ambient lattice: choose the monomial attaining the maximum and all other coefficients zero. That monomial has not been shown to occur in the actual automorphic image. A proof of F2 bypassing coefficient integrality, an improvement of the long-order slope, and a better global remainder all remain open. [Scope of sharpness](long-order-carry-sharpness-audit.md)
