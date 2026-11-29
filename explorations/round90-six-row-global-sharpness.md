# Round 90 — Six-row global sharpness and arithmetic height

**Classification A (written comparison).** Six rows suffice in the simultaneous global coefficient theorem. The common multiplier uses \(M^{6f}\), with the original loss products and a six-row integral vacuum. A reblocking of the rank-one test form retains the same ambient form space and character lift. Keeping the explicit archimedean envelope improves the reciprocal-height certificate in Theorem C by a positive additive term. The improvement does not change its asymptotic error scale. The independent Lean module verifies the local case assembly and budget algebra. The high-level theta and height proofs below use the pinned theorems in writing.

Baseline main `4e5269c` contains v39, including Claude's Round 89 review. The requested v38 was read at `71ca57eadc17ee250293e3a8bb039ecd4b32000d`. This round leaves the formal paper alone. The upstream source throughout is `leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. [Round 89](round89-theta-unit-sharpness.md) · [Round 88](round88-siegel-weil-rallis-norm.md) · [Review record](../CONTRIBUTIONS_LOG.md)

## A. Recheck of the six-copy local bound

Write \(V_n(l)\le R\) for the existential predicate `LeastValLE`, not a claim that an abstract infimum is attained. Let \(L_p=\sum_\tau v_p(B_\tau)\) and \(v(l!)=\sum_\tau v_p(l_\tau!)\). Under the original frame and near-weight hypotheses the comparison is \(V_6(l)\le S_p+2L_p-v(l!)\).

The Hensel triple follows from \(a^2+b^2=-1\) over \(\mathbf F_p\), with one nonzero coordinate and simple derivative for odd \(p\). At two, the tuple \((1,\sqrt{-7},1,1,2)\) is lifted by \(v_2(1+7)=3>2v_2(2)\). The square-zero and inverse arguments apply to **any** width with first entry one. `norm_coeff_pairExponent` also has arbitrary width and uses only the first coefficient one, the normalized integral specialization with constant one, and the normal form. It therefore gives the same factorial-corrected estimate at width three at inert \(p>2\). The span proof in `leastValLE_zero_of_span` constructs a one-copy witness, before appending five zero-degree copies. Appending degree-zero copies costs nothing because \(H=1\) and \(\Theta(0)=1\). Concatenation uses independent blocks and adds the bounds. [LeastValuation.lean#L499](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/LeastValuation.lean#L499) · [LeastValuation.lean#L590](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/LeastValuation.lean#L590) · [Couplings.lean#L382](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/Couplings.lean#L382)

| Pinned case | Revised active widths | Valuation and factorial comparison |
|---|---|---|
| Split, including \(2\) | At most 5, then padding | \(S_p=\gamma_p=0\), and the uncoupled power-series test gives \(-v(l!)\). |
| Non-split, \(p>k\) | \(3+1\), then padding | This prime is inert since \(d\le k\). Use \(e=1\), \(j_\tau=\min(\lfloor(l_\tau-n^\sharp)_+/p\rfloor,l_{\mathrm{partner}(\tau)})\); coupling contributes \(-\sum j_\tau\), span contributes zero, and `padicValNat_factorial_sub_min_le` gives \(v(l!)-\sum j_\tau\le S_p+2L_p\). |
| Non-split, \(p\le k\) | \(3+3\) | Admissibility gives \(p\ge13\). The near-pair block contributes \(\gamma_p|\nu'+\nu''|-\sum j_\tau-v(\nu'!)-v(\nu''!)\); the Katz remainder contributes \(\gamma_p|\eta|-v(\eta!)\). For the empty family, including at \(p=d\), the first block is all degree zero. |

For the last row, the factorial splitting error is \(3f(\log b+2)\), and `gammaPrime_mul_degree_sub_le_localPrimeSumTotal_add` bounds \(\gamma_p|l|-\sum j_\tau+3f(\log b+2)\) by \(S_p+L_p\). More explicitly the per-place errors \(3(\log b+2)+x^{42}+1+l_0a/x_1+2b/(kp)\) are covered by \(v_p(B_\tau)\) using the pinned near-pair estimate. This argument contains no width in the factorial error or in the partner floors. Taking \(L_p\ge0\) gives the uniform bound. The new Lean theorem `local_budget_six` checks the three-case assembly with these signed factorial and loss terms. The analytic CM, normal-form and near-pair inputs remain upstream/written. [Cases.lean#L320](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/Cases.lean#L320) · [Cases.lean#L493](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/Cases.lean#L493) · [Cases.lean#L586](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/Cases.lean#L586) · [NearPairs.lean#L461](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/NearPairs.lean#L461)

## B–D. The width-generic global witness

Fix \(w=6\) or \(12\), and write \(n_w=\mathrm{Fin}(w)\times\mathrm{Unit}\), \(W_w=\operatorname{Hom}(I_1,I_w)\), with positive standard Hermitian signs. All arithmetic data \(D\), the CM field \(E\), period parameters, tight frame, and \(M=N_{K/\mathbf Q}(\pi_M)\) are those of the original proof. Here \(f=|\Phi|\). Define the width-\(w\) Taylor map \(\mathrm{Jet}_w\) at the original argument scale \(a_*=\overline{\pi_{M,\mathrm{bar}}}\,\mathrm{jetScale}\), and the indicator \(I_w(\mathfrak m,y_0)=\operatorname{modDatum}(I_1,I_w,\mathfrak m,\mathbf1_{y_0},\mathrm{vacVector})\).

1. `LeastValLE.exists_monomial` applies at arbitrary \(w\). It gives degree allocations \(\alpha_b\) with \(\sum_b\alpha_b=l\), and monomials indexed by \(e_{bi}\), with \(\sum_i e_{bi}\le |l|\). The coefficient product from these monomials is at least \(p^{-R}\) in norm. It is the coefficient of the joint degree because the variables of different rows are disjoint. The degree and frame bounds \(|l|\le2fb\) and \(c_i\ge6fb\) give \(3e_{bi}\le c_i\) separately for each row. There is no sum over rows in this multiplicity test. [LeastValuation.lean#L378](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/LeastValuation.lean#L378) · [BoundAttained.lean#L488](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/BoundAttained.lean#L488)
2. Use the same entire curve sections \(\theta^{c_i-3e_{bi}}(y\theta^3)^{e_{bi}}\). The theorem `exists_isResolutionProduct_of_isTightFrame` takes a standard space indexed by any finite \(n\), and sections in \(J\times n\). With \(n=n_w\) and \(\delta=\pi_{M,\mathrm{bar}}\) it gives a vector \(F\) with integral finite values and signed theta translation law along \(\pi_M\mathfrak a_0^{\,n_w}\). The area identity is the original one with \(N=M\), independent of \(n_w\). Evaluate the resolution expansion at zero translation. The period cancellation is
   \[
     (\mathrm{cmPeriod}/\overline{\pi_{M,\mathrm{bar}}})\,
      a_*/\mathrm{areaScale}=\mathrm{periodFactor}.
   \]
   This identifies the Taylor coefficients after applying \(\iota_p\) with the specified \(w\) products along the original \(\mu_i\). No new integrality or rational translation law is required. [TightFrames.lean#L892](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/TightFrames.lean#L892) · [BoundAttained.lean#L195](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/BoundAttained.lean#L195)
3. Apply `Space.exists_fourier_coefficients` to that translation law. Its exact averaging cardinal is \(M^{|\Phi\times n_w|}=M^{wf}\), so \(M^{wf}F\) is a sum of translates of the vacuum with coefficients \(a_i\). At any finite vector \(y\), `norm_mul_vacElem_le_one_of_eq_sum` gives \(|a_i\mathrm{vacElem}(\mathrm{finVec}\,y)|_p\le1\) from the integral values of \(F\). A translated vacuum is a sum over residue matrices \(y_0\) modulo \(\mathfrak m=(\pi_M)\), with finite-order phases times \(I_w(\mathfrak m,y_0)\). Apply the linear functional \(\mathrm{vacuumScale}^w[z^\alpha]\mathrm{Jet}_w\). Norm-one phases and the ultrametric inequality give an indicator coefficient of norm at least
   \[
      p^{-R}\bigl|\iota_p(M^{wf}\mathrm{intVacuum}_{w}(\mathrm{finVec}\,y))\bigr|.
   \]
   In particular the number of terms in the second sum introduces no factor in the finite-place estimate. [FourierInversion.lean#L443](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/Construction/FourierInversion.lean#L443) · [LevelModulus.lean#L268](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/General/Algebra/LevelModulus.lean#L268) · [BoundAttained.lean#L301](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/BoundAttained.lean#L301)

Choose \(y\) **before** any finite place, with \(c_{0,w}=\mathrm{intVacuum}_{w}(\mathrm{finVec}\,y)\ne0\) by `exists_intVacuum_ne_zero`, which holds for any standard finite rank. The factorization of the integral vacuum values gives \(\mathrm{intVacuum}_{w}=\mathrm{vacuumScale}^{w}\mathrm{vacElem}\) and controls all conjugates by \(\exp(w\,P.\mathrm{constantBound}\,q_1^2)\). Fix
\[
 t_w=M^{wf}c_{0,w}\prod_\tau B_\tau^2.
\]
For each modulus \(\mathfrak m\) with ideal \((\pi_M)\), then each \(p,\iota_p\), apply the preceding argument with \(R=S_p+2L_p-v(l!)\). The valuation of the factor \(\prod_\tau l_\tau!/\prod_\tau B_\tau^2\) is \(v(l!)-2L_p\); cancellation yields
\[
 \exists \alpha,y_0,\quad \sum_b\alpha_{\tau b}=l_\tau,\qquad
 \left|\iota_p\!\left(\frac{\mathrm{vacuumScale}^{w}\prod_\tau l_\tau!}{t_w}
     [z^\alpha]\mathrm{Jet}_w I_w(\mathfrak m,y_0)\right)\right|\ge p^{-S_p}.
\]
Only \(\alpha,y_0\) and the selected unit form can depend on the finite place. This reproduces the simultaneous quantification of the original theorem at \(w=6\). [IntegralVacuum.lean#L432](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/IntegralVacuum.lean#L432) · [IntegralVacuum.lean#L525](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Vacuum/IntegralVacuum.lean#L525) · [BoundAttained.lean#L479](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/BoundAttained.lean#L479)

Keep the explicit uniform logarithmic envelope
\[
 A_w=w\bigl(f\log M+P.\mathrm{constantBound}\,q_1^2\bigr)
       +2f n^\sharp\log(2b+n^\sharp),\qquad n^\sharp=\lceil6b/k\rceil .
\]
Indeed \(B_\tau\le(2b+n^\sharp)^{n^\sharp}\) under \(l_\tau\le2b\), and the vacuum bound above supplies the other term. For all \(\sigma\), \(|\sigma(t_w)|\le e^{A_w}\). This is the intermediate expression in `norm_map_mul_intVacuum_le` with the row cardinal left in place. The pinned scale estimate gives \(A_{12}\le fmb/k\). Since \(M>1\), \(A_6<A_{12}\). This is a comparison of certificates, not a statement that independently chosen vacuum values have an exact quotient. [BoundAttained.lean#L424](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Derivatives/Sharpness/BoundAttained.lean#L424)

## E. Reblocking inside the same character lift

Let \(X=\mathrm{lValueData}(p,\vartheta)\) for a pinned main pair \(p\) of point \(z=p.z\). Keep the **original** index type \(I=\mathrm{RankOneIndex}(z)\), \(X\), its chosen inclusion of the line, \(\phi_\vartheta=\mathrm{CriticalPair.trivialLift}(p,\vartheta)\), and \(\mathrm{IsTestForm}\) on its original \(\mathrm{FormV}\). In particular there is no need to equate independently chosen rank-one embeddings under a reindexing. Use a block decomposition of \(I\) with sizes
\[
   (w,4,4,h_w),\qquad h_w=2z-w-8.
\]
For \(w=6\), identify the six derivative rows with the first six of the old derivative block. Preserve the two four-row blocks and the twist row. Place the other six old derivative rows at the end of the new flat block. This gives disjoint block embeddings and a bijection onto \(I\). The two ranks needed for the change are \(4\le h_w\le2D.t\), \(2\mid h_w\), for the flat pair, and \(2+2(w+8)+3<2z\) for period vanishing. They follow from \(m<z\le r\), \(m\ge10000\) and \(D.t=5r\). In particular the vanishing threshold improves from \(45<2z\) to \(33<2z\). [FitTwists.lean#L109](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Determinant/Twist/FitTwists.lean#L109) · [AlgebraicPartSize.lean#L420](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/AlgebraicPartSize.lean#L420) · [PeriodsOfFalseLifts.lean#L588](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/FalseLifts/PeriodsOfFalseLifts.lean#L588)

**Four-block test-form argument for these embeddings.** The following details explain why the reblocking preserves the hypotheses, rather than invoking the literal hard-coded twelve-row theorem.

1. Take the two flat character families used in the source, now at ranks \(4,h_w\), supplied by `exists_hasEmptyRow` over each specified tame character. Choose \(q_2\) as in the source on the other rank-four block, with its twist \(\vartheta\). For the width-\(w\) exponent \(\alpha\), the given degree per CM place is still \(X.\mathrm{rowLength}(\tau)\). On the same Weyl module, `exists_int_weylRep_invariant_fockPoly_eq_smul_monomial` with the embedding of the \(w\) rows gives an integer vector \(v\). Its conjugate Fock polynomial is the embedded monomial times \(T=\prod_\tau l_\tau!/\alpha!\), and every family of matrices fixing the derivative columns fixes \(v\).
2. At the chosen places concatenate the residue column from \(x_0\) in the derivative block and the three standard columns of the flat pairs. This column is still injective because its restriction to the last block is a standard inclusion of the line. At twist places use the same row of the second block as before. Define the point form at the group element acting by \((1,h_2,h_3,h_1)\) on these four blocks. The point-form gauge sends the integral vector to itself because the action is identity on the derivative columns. Thus the same `pointForm_mem_integralForms` test works at every embedding. The class sums against the flat factors preserve integrality by `trivialLiftClassSum_mem`; the only twisted sum uses the unchanged coprimality of the place and \(\vartheta.\mathrm{normQ}\).
3. For orthogonality to false lifts, use `stdClassSum_period_eq_zero` with the new bijection between \((I_w\sqcup I_4\sqcup I_4)\sqcup I_{h_w}\) and \(I\). The rank condition is the checked \(2+2(w+8)+3<2z\); the twist row is in the first summand. The last flat pair has weight zero, so the map from its representation vector into the fixed vector \(v\) is equivariant for its real group: it acts in the last block and leaves the derivative columns fixed. Its congruence group fixes the flat residue datum and its standard inclusion column, so the full block diagonal element fixes the concatenated chosen-place column. These are the two level hypotheses in the period theorem. The source's hypotheses of vanishing descent, vanishing Hecke polynomial and vanishing hyperplane sum are imposed on the **same** false-lift subspace. The last vanishing still follows from ramification of the same main pair at the chosen places. This gives zero periods for the inner class sum, and hence for the two outer class sums too. This proves membership in the original \(\mathrm{IsTestForm}\) space, including its orthogonality requirement.
4. In the descent pairing formula the residue test of the concatenated column is the product of the four column tests, as equality at the chosen places is equivalent blockwise. The twist-place determinant condition is supported on the same second row. The integer Weyl vector contributes \(T\) times the derivative monomial, with constant polynomials in the other blocks. Apply `modKernelStdSpace_block` successively with the block bijections. It allows arbitrary index equivalences. Its determinant characters multiply; select the derivative character as the total character divided by the three block characters, exactly as in the source. This proves the pointwise four-kernel product for the same \(X.\mathrm{kernelForm}\). Now sum in \(h_1,h_3,h_2\) using `smul_apply_trivialLiftClassSum`. If \(N\) is the class count of \(U(1)\), \(V=\mathrm{vacuumScale}\), \(W\) the product of the two auxiliary untwisted integral algebraic parts, and \(L_2(\vartheta)\) the twisted integral algebraic part of \(q_2\), the result at \(g\) is
   \[
      \langle\Xi,X.\mathrm{kernelForm}(g)\rangle\,N^3 V^{2z-w}
        =T\,W\,L_2(\vartheta)\,\psi(\det g)\,s_w(g).
   \]
   Here \(s_w\) is the six- or twelve-row indicator kernel, and \(\psi\) the selected character from the two untwisted blocks. Neither the class count nor the total normalized lift power \(V^{2z}\) changes. The flat contribution changes from \(V^{2z-12}\) to \(V^{2z-6}\). Multiplication by the derivative factor \(V^w\) gives \(V^{2z}\) in both cases.

[ExchangeData.lean#L774](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/ComparisonOperator/ExchangeData.lean#L774) · [KernelLaws.lean#L487](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Weil/DualPair/KernelLaws.lean#L487) · [TwistedValueHeights.lean#L190](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L190) · [TwistedValueHeights.lean#L393](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L393) · [TwistedValueHeights.lean#L528](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L528) · [TwistedValueHeights.lean#L689](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L689)

**Simultaneous multiplier for the pairing.** Let \(L\) be the geometric mean from `exists_root_prod_integralAlgebraicPart`, for the two new untwisted flat families. The theorem accepts arbitrary last rank and gives \(|\sigma L|\le e^{2x^{34}}\). Let \(L_{\rm twist}=L_2(1)\), with \(|\sigma L_{\rm twist}|\le e^{x^{34}}\). Both are nonzero and chosen before the finite places. Then
\[
 c_w=t_w L_{\rm twist} L,\qquad
 \log|\sigma c_w|\le Q_w:=A_w+3x^{34}.
\]
For each \(\iota_\ell,\vartheta\) the width-\(w\) witness supplies \(\alpha,x_0\) modulo the same ideal. The class-sum character selection gives a translated mean \(A\) with \(|A|_\ell\ge|s_w(1)|_\ell\), and a factorization of its character with \(|W|_\ell\ge|L|_\ell\). These finite selection lemmas use the same class group, and no dimension of the derivative block. At the identity the Taylor-to-Fock coefficient factor is \(V^wT J/t_w\), with \(J=a_*^{\sum l_\tau}\). The four-block formula and the original normalization of \(\phi_\vartheta\) give
\[
   t_w L_{\rm twist} W\, (V^wT J/t_w)\, A
        = N^2\langle\Xi,\phi_\vartheta\rangle/q_2.\mathrm{ratio}(\vartheta).
\]
This follows by summing the pointwise formula over the translated classes, using \(L_2(\vartheta)/L_{\rm twist}=q_2.\mathrm{ratio}(\vartheta)\) and \(V^w V^{2z-w}=V^{2z}\). Since \(N\) is integral, the result is the original finite-place inequality with \(c_w\):
\[
  |\iota_\ell(c_w\,q_2.\mathrm{ratio}(\vartheta))|\ell^{-S_\ell}
     \le |\iota_\ell\langle\Xi,\phi_\vartheta\rangle|.
\]
Apply it at \(\iota\) and \(\bar\iota\) with the same multiplier \(c_w\) and the same chosen twist, allowing two test forms. This matches the conjugate pair of bounds in `heightLe_inv_ratio`. No ratio for the original main pair, Rallis operator, regular twist, denominator projection, or target volume is redefined. The auxiliary flat pair on the complement does change. Its integral algebraic part has the same \(e^{x^{34}}\) budget by the rank-generic estimate. [AlgebraicPartSize.lean#L151](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/AlgebraicPartSize.lean#L151) · [TwistedValueHeights.lean#L776](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L776) · [TwistedValueHeights.lean#L811](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L811)

## F. Height comparison with an explicit saving

Let \(B=D.\mathrm{denominatorBudget}\), \(s=D.\mathrm{directionAmount}\), \(d_T=D.\mathrm{targetDim}\), \(S=fa(\log b)^4\), \(\mathcal M=mk s\), and define
\[
 \Delta=2(Q_{12}-Q_6)=12\bigl(f\log M+P.\mathrm{constantBound}\,q_1^2\bigr)>0.
\]
For a main pair the four-factor proof of `heightLe_inv_ratio` now gives
\[
 2B+2x_1+2Q_6-s \ \le\ 6B-s-\Delta .
\]
Indeed the untwisted norm contributes \(B-\sum_\tau\mathrm{jetSize}\), the projection \(B\), the \(q_2\) ratio \(2x_1\), and the reciprocal of the two pairings contributes \(2Q_6+\sum_\tau\mathrm{primeSum}\). For the last certificate use \(c_6\overline{c_6}\) as multiplier and the original finite exponents \(2S_\ell\log\ell\). This is the place where the smaller archimedean bound persists. The source gives \(Q_{12}\le B\) and \(x_1\le B\), yielding the inequality. The same tighter accounting at width twelve already gives \(2B+2x_1+2Q_{12}-s\). The difference between those two **unrounded** certificates is exactly \(\Delta\); any further slack comes from the original budget rounding, independently of the row count. [TwistedValueHeights.lean#L984](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L984) · [TwistedValueHeights.lean#L1049](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L1049)

The same Hecke product contains \(k/2\) main ratios before squaring, so its inverse height improves by \(k\Delta\), with the \(10mx_1\) ramified charge unchanged. In the one-step determinant comparison it is raised to \(d_T\) and multiplied by the same compressed comparison determinant quotient, giving a saving \(d_T k\Delta\). The source inequality \(k\log b\,B=S/m\) is still used. Over the \(m\) lifts the same chain factorization, with the same quotient-character costs, saves \(d_Tmk\Delta\) on the inverse certificate. The forward certificate uses the same all-twist lattice and the same selected twists. Its product with the inverse is still pointwise one, so `HeightLe.nonneg_of_one` yields the new inequalities
\[
 \begin{split}
 d_T(\mathcal M-S-b+mk\Delta)&\le c+2\delta+(d_T-n)(2x_1^2b^2+b),\\
 d_T(\mathcal M-3S+mk\Delta)&\le c+2\delta .
 \end{split}
\]
Here \(c,\delta\) are the original covolume and index certificates. The second line uses exactly the source's completion bound and its absorption of \(d_T b\). The same family from A and B satisfies \(n\le d_T\). In the proof of `star_inequality`, keep \(d_Tmk\Delta\) on the left, lower it to \(nmk\Delta\), and apply the original estimates for the rank and \(4S+2I\), where \(I\) is the index per dimension. This gives the strengthened statement
\[
 m\,\mathrm{totalRemainder}+mk\Delta\le fa(\log b)^5 .
\]
All these are comparisons with the stated source budget, with the original arithmetic hypotheses. No new estimate for the zero-detection endpoint, remainder exponent or RH is needed or claimed. [TwistedValueHeights.lean#L1205](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L1205) · [LiftVolumeHeight.lean#L715](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L715) · [LongForms.lean#L193](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Determinant/Twist/LongForms.lean#L193) · [MainInequality.lean#L93](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/MainInequality.lean#L93)

## G. Budget and remaining costs

| Stage | Pinned accounting | Six-row accounting |
|---|---|---|
| Local degree allocation | \(12\) copies | \(6\) copies, same \(S_p+2L_p-v(l!)\) |
| Global resolution and Fourier extraction | \(I_{12}\), \(M^{12f}\) | \(I_6\), \(M^{6f}\) |
| Common multiplier | \(M^{12f}c_{0,12}\prod B_\tau^2\) | \(M^{6f}c_{0,6}\prod B_\tau^2\) |
| Indicator normalization | \(V^{12}\) | \(V^6\) |
| Ambient lift normalization | \(V^{12} V^{2z-12}\) | \(V^6 V^{2z-6}\), same \(V^{2z}\) |
| Conjugate envelope for global multiplier | \(A_{12}\le fmb/k\) | \(A_6=A_{12}-\Delta/2\) |
| Finite pairing certificate | \(2S_\ell\log\ell\) | Same |
| Inverse main-ratio height | \(6B-s\) | At most \(6B-s-\Delta\) |
| Inverse one-lift determinant and then chain | Source bounds | Savings \(d_T k\Delta\) and \(d_Tmk\Delta\) respectively |
| Forward height and completion | Original integral lattice and the same twists | Same, including \((d_T-n)(2x_1^2b^2+b)\) |
| Theorem C | \(d_T(\mathcal M-3S)\le c+2\delta\) | Add \(d_Tmk\Delta\) to the left |
| Main inequality | \(m\,\mathrm{totalRemainder}\le fa(\log b)^5\) | Add \(mk\Delta\) to the left |

The saving is positive, but \(\Delta\le2A_{12}\le2fmb/k\), so \(mk\Delta\le 2fm^2b\le8fa\) under the source's \(m\le2\sqrt x\) and \(a=xb\). It reduces neither the power of the logarithm nor the asymptotic order of the displayed total error. It also does not reduce the global Hecke space rank \(2z\). The near-pair loss term in \(A_w\), the three flat conjugate envelopes, the factorial costs and the projection clearing in the determinant comparison all persist. The next question for this route is whether the compressed comparison determinant and its clearing can be estimated together with the same projected image, rather than bounding a full operator norm and a separate projection denominator. No dominance or optimality claim is made for that prospective improvement on the actual data. [Sizes and parameters](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/AdmissibleData.lean) · [Compression and height](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L715)

The coefficient realization also works for widths \(7,\dots,11\) by padding. The specific split with two four-row auxiliary blocks and an even last block works at even intermediate widths \(8,10\) under the same conditions. An odd \(w\) makes \(2z-w-8\) odd and does not fit this flat-pair split. No minimality for six rows is asserted.

## H. Dependency and verification scope

| Twelve-row dependency | Width-sensitive component | Reason the change is valid |
|---|---|---|
| `LeastValLE`, `exists_monomial` | Degree allocation and two-block concatenation | Arbitrary width, integral substitution and padding |
| `exists_isResolutionProduct_of_isTightFrame`, `jetSeries_translate` | Monomial sections on \(J\times n_w\), positive standard Heisenberg space and translation lattice | Generic finite index type, per-row multiplicity and unchanged area identity |
| `exists_fourier_coefficients`, `exists_rho_finVec_vacElem_eq_sum_modDatum` | Fourier denominator and residue data | Cardinal gives \(M^{wf}\), norm-one characters and the integral finite gauge |
| `intVacuum_finVec_eq_prod`, `norm_ringEquiv_intVacuum_le` | Vacuum scale and conjugate bound | Product of \(w\) line factors |
| `exists_int_weylRep_invariant_fockPoly_eq_smul_monomial`, `modKernelStdSpace_block` | Embedding of derivative rows into the fixed rank-one lift | Arbitrary row embedding and block equivalence |
| `testColumn`, `inner_pointForm_kernelForm`, `isTestForm_trivialLiftClassSum_pointForm` | Hard-coded first and last ranks in the wrappers | Replace their decomposition, check the fixed gauge, column injectivity and period inequality as in §E |
| `exists_hasEmptyRow`, `stdClassSum_period_eq_zero` | Last flat rank and false-lift exclusion | Even rank in range and \(2+2(w+8)+3<2z\) |
| `exists_root_prod_integralAlgebraicPart`, `exists_isTestForm_le_norm_inner_trivialLift` | Auxiliary mean and simultaneous pairing multiplier | Generic last rank, original conjugate budget, ambient vacuum identity |
| `heightLe_inv_ratio` through `star_inequality` | Four-factor inverse height, lift determinant, chain and final volume | Same scalar families and twists, archimedean cost retained before rounding |

The pinned source uses Lean 4.37.0-rc1. This repository uses Lean 4.19.0. Its independent module checks width assembly (`assemble_six`, `local_budget_six`), rank and multiplicities (`reblocked_rank`, `multiplicity_of_allocation`), vacuum scalar bookkeeping (`vacuum_split`), and the certificate propagation (`paired_budget_saves`, `comparison_saves`, `main_budget_saves`). It does not import or recheck the pinned automorphic source. The full CM comparisons, arbitrary-width realization, four-block proof and resulting mathematical height refinement are the written arguments in §§A–F. [Lean module](../lean/RiemannSixRowGlobalSharpness.lean)

The exact script checks the coordinate bijection into the *old* row set, factorial allocation, rowwise finite Fourier sums, vacuum-power cancellation, and the additive budget arithmetic. The binary Fourier calculation is a finite group model of the averaging law. It is not an evaluation of the pinned theta coefficient. [Exact experiments](../scripts/round90_global_sharpness.py)

**Claude independent-review handoff.** First verify the width commitment against `LeastValLE.add` and the three prime cases. Then check that the specified \(\varepsilon\) leaves the original two rank-four blocks intact and that its last summand satisfies all hypotheses of `stdClassSum_period_eq_zero`. Check the product \(V^w V^{2z-w}\), the nonvanishing of the auxiliary mean for the new last rank, and both embeddings in the pairing multiplier. Finally check the factor \(k\) from the squared product, and distinguish the saving \(\Delta\) from previously unused rounding slack. The new reblocked theorem and improved bound await independent review.

**Attribution.** The starting estimates and analytic infrastructure are due to the pinned upstream contributors. Zeta Hoi-Ho Cheng proposed propagating the six-copy comparison. Claude reviewed the source of the copy count and integrated it in v39 without claiming a global reduction. Codex independently rechecked the local cases, gave the width-generic realization and reblocked comparison in writing, and checked the stated finite lemmas and experiments.
