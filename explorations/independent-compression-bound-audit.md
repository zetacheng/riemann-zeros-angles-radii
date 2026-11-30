# Independent compression bound — Audit of the actual single lift

Fix the original step \(j\) and selected twist power \(\eta=\theta_\iota^j\). Write \(T_\eta=D.\mathrm{goodLift}(\eta,j)\) from good forms on \(W_j\) to forms in the definite target \(V_j\), \(Z_\eta=\mathrm{im}(T_\eta)\), and \(d_T=\dim Z_\eta\). The source separates the smaller definite tuple space carrying periodLift from the target carrying \(Z_\eta\). Its comparison operator on the target is
\[
 U_\eta=a_{\rm Aut}h_k^2 G_\eta G_\eta^\dagger,\quad
 G_\eta=\mathrm{glue}(j,\eta),\quad
 C_\eta=P_{Z_\eta}U_\eta|_{Z_\eta},\quad \Delta_\eta=\det C_\eta .
\]
Here \(a_{\rm Aut}\) is chosenGroupOrder and \(h_k\) is hookNumberMinus. The period identity \(G_\eta^\dagger T_\eta=(c'_\eta)^{-1}T^\circ\), and the exchange ratio \(\rho_\eta=H_j(\eta)/H_j(1)=|c'_1/c'_\eta|^2\), give \(T_\eta^\dagger U_\eta T_\eta=\rho_\eta U^\circ\) for a fixed positive definite \(U^\circ\) on the good source. The nonzero determinant \(Z_j(\eta)=\det(T_\eta^\dagger T_\eta)\) satisfies
\[
 Z_j(1)/Z_j(\eta)=(\Delta_\eta/\Delta_1)\rho_\eta^{-d_T}.
\]
The gluing adjoint and exchange already yield this identity. The finite frame expansion proves arithmetic and norm properties of the comparison operator. They are separate uses. [LiftVolumeHeight.comparisonOp, adjoint_glue_goodLift, inner_goodLift_comparisonOp](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L155-L240) · [liftCompression and its determinant identity](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L595-L633)

## 1. Exactly what has to be replaced

With \(A=fmb(\log b)^2\), \(B=fa(\log b)^3/(mk)\), the needed quantity is **one direction** of the family height of \(\Delta_\eta/\Delta_1\). Retain \(\Delta_1\) as the common multiplier. The original sufficient bounds are
\[
 \log|\sigma(\Delta_1)|\le3d_T A,\qquad
 \log|\iota(\Delta_\eta)|\le d_T r\beta_\ell,\qquad
 \sum_{\ell\in S}\beta_\ell\le B.
\]
They give \(d_T(3A+rB)\) per step, prior to combining with the rank-one inverse estimate. A replacement may shift the archimedean and finite budgets if their sum remains within the available envelope for the same family. It need not bound all conjugates of each twisted \(\Delta_\eta\), supply a lower bound on that determinant, yield an operator-norm bound, or control the inverse compression height. It also need not prove a new projection denominator when using the original carrying map. If replacing \(U_\eta\) by another operator, one must first recover the same period relation with fixed nondegenerate \(U^\circ\). [LiftVolumeHeight.heightLe_liftDeterminant_ratio](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L715-L767)

Writing \(m\asymp\sqrt x\), \(a=xb\), \(r\asymp k\), the sum of the assigned archimedean compression budgets is \(3d_T mA\asymp d_Tfa(\log b)^2\). The finite part is \(d_TmrB\asymp d_Tfa(\log b)^3\), the same assigned order as \(6d_TmkB\) from the inverse CM product. At the single step the combined budget is enveloped by \(d_Tk((\log b)B-\mathrm{directionAmount})\). The chain has a separate \(d_Tb\) allowance for scalar exchange factors. The forward certificate also has carrying costs and rank completion. The completion costs at most \(d_Tb\) using the near-full-rank input, independently of this compression estimate. These are upper budgets. No lower bound on the optimum compression height follows. [LongForms.heightLe_chainDeterminant_one_div and integral_forms_long_with_completion_cost](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Determinant/Twist/LongForms.lean#L175-L274)

## 2. Det-line reduction on the actual integral good image

Use the original gauge and \(L_\iota=Z_\eta\cap\mathrm{integralForms}_\iota\). Let \(\mathcal D_\iota\) be the integral ambient forms orthogonal to the false lifts, exactly the domain of projection clearing. The selected clearing map \(\Lambda\) is an endomorphism of \(Z_\eta\) with \(|\iota\det\Lambda|\ge e^{-d_T r\beta_\ell}\) and \(\Lambda P_{Z_\eta}\mathcal D_\iota\subset L_\iota\). The minimal local preservation test needed when using the actual \(U_\eta\) is only \(U_\eta L_\iota\subset\mathcal D_\iota\). It suffices even to prove \(\Lambda C_\eta L_\iota\subset L_\iota\) directly. The same argument can be applied at a conjugate gauge when its own clearing data are provided. It does not impose a new common determinant or a common optimal basis at the two places. The original compression family is evaluated at the prescribed \(\iota\), so no extra conjugate-place cost is inserted in its height.

Proof of the local implication in the actual valuation model: each eigenvector of \(\Lambda C_\eta\) has a scalar multiple of gauge norm exactly one (exists_smul_mem_integralForms_maximal). Applying the preservation condition shows that the corresponding eigenvalue has norm at most one. The determinant is their product. Hence
\[
 |\iota(\det C_\eta)|\le|\iota(\det\Lambda)|^{-1}.
\]
This costs the carrying determinant once. It uses the original gauge and does not treat the ring of integers of \(\mathbb C_\ell\) as a DVR. In an actual finite local field model with two full lattices \(L,CL\subset M\), the corresponding equality is
\[
 v_\pi(\det C)=\operatorname{length}(M/CL)-\operatorname{length}(M/L)
\]
with integer uniformizer valuation. Subtract the lengths computed in a common basis of \(M\), or use their top exterior lines. A finite field model for a separate marked evaluation does not supply such a model for the compressed operator. [FitTwists.ClearsProjection](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Determinant/Twist/FitTwists.lean#L163-L193) · [LiftVolumeHeight, maximal gauge and local determinant lemma](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L638-L674)

## 3. Frame-independent approaches and limits

| Approach | What is retained | First missing estimate |
| --- | --- | --- |
| Direct comparison-form calculation | For an actual basis matrix \(A_Z\) of \(Z_\eta\) in the target metric, the compressed determinant is \(\det(A_Z^\dagger U_\eta A_Z)/\det(A_Z^\dagger A_Z)\). This follows by solving the orthogonal projection equation. The numerator represents \(a_{\rm Aut}h_k^2\) times the Gram matrix of \(G_\eta^\dagger A_Z\). | Using \(A_Z=T_\eta\) in source coordinates makes the denominator the very Gram determinant being compared. The period identity computes the pullback ratio but gives no independent control on that denominator or its cancellation at the local gauges. |
| Integral kernel and paired duals | The original local proof expands \(U_\eta\) as a sum of weighted outer products. Frame values glued from integral representatives lie in each original gauge. The coefficient at one gauge pairs the opposite gauge with the test form and clears \(|\mathrm{Aut}|\). U images are orthogonal to false lifts through the gluing adjoint. | A direct replacement needs \(U_\eta L_\iota\subset\mathcal D_\iota\), or the already-cleared version. Integral columns of the gluing map alone do not show the adjoint lands in the correct paired dual lattice. No basis of the tuple lattice with an independently controlled Gram inverse and index was found. Expanding the same hook-number frame identity in coordinates uses the old input. |
| Exterior powers | With the preceding cleared map, the highest exterior line gives the exact single determinant charge. Round 91 improves the existing archimedean bound on the actual frame by positive exterior powers and keeps the sharper clearing part. | The all-conjugate bound in the alternative argument still needs independent estimates for top minors of the actual compressed map. Round 100's auxiliary carrying matrices live in a different evaluation for the chain target. Matching dimensions does not identify lattices, paired gauges or maps on this single-lift image. |
| Projection via adjugate, Grassmannian or discriminant | \(P_Z=A_Z(A_Z^\dagger A_Z)^{-1}A_Z^\dagger\) over the complex target. Over a discrete valuation model, a primitive lattice can still have a large metric discriminant. | Need an independently controlled paired Gram determinant for the actual \(Z_\eta\). Inserting unknown Grassmannian height, an orthogonal complement discriminant, or a saturation index restates the missing control. Keeping the pinned \(\Lambda\) avoids this circular step. |
| Arakelov slopes | Determinant-line degrees add when two model lattices and comparison maps are supplied. The slope theorems screened in Round 93 control slopes under stated metric and bundle conditions. | Neither a mean slope nor normalized height gives a uniform bound at every complex conjugate of the multiplier. A bundle of the actual one-step good images with controlled paired duals, saturation and compatible embeddings would have to be constructed before applying these results. [Round 93 slope audit](round93-arithmetic-selection-slopes.md) |

The old frame integral representation is comparisonOp_eq_sum, its use at the two gauges is comparisonOp_mem_integralForms, and the untwisted bound follows from normSqAt_comparisonOp_le and norm_map_det_liftCompression_le. The comparison of the tested good image with the false-lift orthogonal space uses isOrthogonalToFalseLifts_comparisonOp. The independent replacement proposed here retains the gluing identity, actual \(Q\), both gauge conventions, and the original carrying assumption. It would need a new estimate for the cleared map and the unscaled determinant at all untwisted conjugates. It uses no additional weighted prime-sum input. No such new estimate was proved. [Integral frame expansion and bound](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/LiftVolumeHeight.lean#L376-L540)

## 4. Falsification tests and independence

A model with the Euclidean metric uses \(u=(1,a)\), \(a^2\equiv-1\bmod\ell^N\) at \(\ell=5\): the upper-left entry is \(1/(1+a^2)\), of arbitrarily negative valuation. Thus saturation and full rank alone do not control metric projection. For archimedean versus finite depth, \((q+1)/q\to1\) with \(q=\ell^N\), while its valuation is \(-N\). Holding a rank-one factor fixed in the exact volume formula leaves independent variation of \(\Delta_\eta\) in a finite model. Rank matching, a small average, and a large denominator or carrying bound on a different matrix do not remedy these implications. The exact script uses the Euclidean primitive-generator model. These examples rule out the proposed general shortcuts, without exhibiting an automorphic counterexample.

**Track B classification C/D.** The same determinant problem is reduced to an explicit local preservation statement, with the old carrying data taking care of the projection charge. This reduction is already implicit in the pinned proof. Neither an independent height nor a new actual projection bound is established. No change to Theorem C's assembly is justified.
