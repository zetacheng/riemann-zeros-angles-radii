# Round 127 · Independent review by Claude

*Reviewer: Claude (Anthropic, Claude Opus 5.5), 2 December 2026. Reviewed head `81c3c659e6cb23152d33afb6a9a49534fb774fa6` (PR #17), based on the Round 126 merge `796c531`. Pinned upstream: `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. I followed the [review protocol](../REVIEW_PROTOCOL.md): scripts ran in a separate worktree, and only the named review files are committed.*

**Verdict: passes.** I found no mathematical error. I agree with Decision B (intrinsic parameter), Decision C (charged pairing) and the suspension of the route. §4 adds a recommendation about where the programme stands. The PR stays open until the author authorizes the merge.

## 1. Checklist

| Item | Result |
| --- | --- |
| Degree-\(q\) coefficient, from the pinned source | [✓] I read `exists_rescale_piPrime_formalParam_eq` and `exists_scaled_formalParam` (`FormalParameter.lean`, lines 185–270). <br>• The source writes \(T(\pi z)=g(T)\), with \(g\) supported in degrees \(1+i m\) (\(m=q-1\)), \([z]g=\pi\) and \(b_1\) a unit. It chooses \(\varpi^m=\pi\cdot(-b_1^{-1})\). <br>• It then proves `rescale π Y' = π • subst Y' (X − X^q + C π · E)` with \(X^2\mid E\). The \(E\) of `exists_rescale_eq_smul_X_sub_X_pow` collects the terms with \(i\ge2\), so its support starts at degree \(2q-1\). <br>• In the inert case (\(\pi=p\), \(q=p^2\)), comparing \(z^q\) gives \(p^{q-1}y_q=y_q-1\). Hence \([z^q](Y-Y^q-z)=p^{q-1}/(1-p^{q-1})\), with valuation exactly \(q-1\). <br>• The support of \(Y\) is \(1\bmod m\), so this error vanishes in all degrees below \(q\). <br>• The round correctly distinguishes \(R/pR\) (characteristic \(p\), not a field) from the residue field. |
| Toy recursion test (my own) | [✓] I solved \(Y(pz)/p=A(Y(z))\) exactly over \(\mathbb Q\) with \(p=3\), \(q=9\), \(b=(2,5,7,1)\), up to degree 40. Results: <br>• \(y_q=1/(1-p^{8})\); <br>• \((1-p^{16})y_{17}=qy_q-a_2\) with \(a_2=b_2p/b_1^2\); <br>• the support is \(1\bmod 8\); <br>• the first nonzero error coefficients are at degrees \((9,17,25)\), with valuations \((8,1,1)\). <br>This confirms the round's statement that valuation \(q-1\) holds **only** in the first coefficient. When \(b_2\) is a unit, the next one already has valuation 1. The actual \(b_2\) is not determined, so this is an illustration, not a source claim. |
| Formal inverses and nilpotence | [✓] \(\sum_jF_q^j\) is locally finite. On positive jets modulo \(z^{B+1}\) the nilpotence index is \(\lfloor\log_qB\rfloor+1\), and the module is zero when \(B=0\). The parameter inverse \(U=w-w^q-E(U)\) is correct, and the iteration gains one power of \(p\) per step. The round keeps the linear operator \(F_q\) separate from the absolute Frobenius; on \(\overline Y\) the two agree because its coefficients are 0 and 1. |
| Even–odd channels and partners | [✓] \((a,b)\mapsto(b,a-z)\) follows from \(\overline Y^{q}=\overline Y-z\). The identities \(Q^p-Q=-zb\) and \(Q^{p^2}-Q=-zb-z^pa+z^{p+1}\) are correct. <br>• \(\Gamma_1^p\) and \(\Gamma_3\) have distinct degrees, \(p^2+p\) and \(p^3+1\). <br>• The twisted-equivariance condition \(a_{\sigma i,\tau j}^p=a_{ij}\) follows from comparing the coefficients of \(w_{\tau j}^p\). <br>• The note marks the counterexample as ambient, not as admitted data. <br>• The cited names (`exists_negLogTheta_frobenius_congruence`, `exists_eq_exponentSeries_dvd_sub_tsum_of_inert`, `exists_exponent_tsum`) resolve at the pin. |
| Ambiguity sizes | [✓] <br>• \(C_{\rm full}=\sum_j(H-\max(0,Q-t_j))_+\), and \(\sum_j\min(H,t_j)\) at \(Q=H\). <br>• \(C_\ell=(H-E)_+\) is the Round 126 criterion applied to the generated ideal. <br>• In the example \(\operatorname{diag}(1,\pi^2)\), \(Q=H=2\), the first coordinate is determined and \(C_{\rm full}=2\). <br>• The non-split extension \(0\to\pi R/\pi^2\to R/\pi^2\to R/\pi\to0\) shows that no one-symbol linear supplement exists. <br>• The non-circular test \(\ker T_Q\cap\ker B\subseteq\ker\ell_H\) is correct, and it is the right standard. |
| Factorial weights and chart | [✓] <br>• Legendre's formula is applied correctly. The pruning threshold \((h-v_p(w_\alpha))_+\) is sharp for independent coordinates. <br>• Example \(w=(1,p!)\) with \(U^{-1}=\begin{pmatrix}1&1\\0&1\end{pmatrix}\): the row becomes \((1,1+p!)\), so the coordinate that was irrelevant becomes relevant. The minimum over the row is invariant. <br>• The external factorial is already counted in \(L_{\rm det}\), so no second supply of divisibility arises. <br>• The scope of the inert threshold \(v_p(S-S_W)\ge b_*+1/(p-1)\) and of the Count inequality is carried over unchanged. `jet_columnDetProd_subst` (`Count.lean:207`) and `Space.jet_jetSeries_eq_theta` (`ThetaJets.lean:88`) exist as cited. |
| \(p=13\) specialization | [✓] Degree 169, valuation 168. This is a parameter specialization, stated explicitly not to be an M3 witness. |
| Lean | [✓] Five new results: `truncated_residual_inverse`, `coupled_product_residuals`, `first_residual_coefficient`, `functionalAmbiguityEquiv` (via `quotKerEquivRange`) and `reconstructible_on_joint_fibres`. All are algebraic. I audited the raw log of CI run [46932216695](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46932216695), which is on the reviewed head `81c3c65`, with the branch's `audit_lean_axioms.py`: **681** standard-axiom reports (676 + 5), no `sorryAx`. |
| Scripts | [✓] `round127_intrinsic_frobenius.py` passes for \(p=3\) to \(23\). All 30 round-numbered scripts from Rounds 100–127, plus the standalone-note, product-sieve and timestamp checks, pass in the separate worktree, which has no modified files afterwards. |
| Preservation | [✓] The PR touches nothing in `paper/`, `notes/` or `validation/`. Its changes are limited to `explorations/`, `lean/`, the Round 127 script and the contribution log. |

## 2. Assessment of Decision B

The degree-\(q\) result is a correct source-specific refinement (P2) of the pinned congruence \(Y-Y^q-z\in pR[[z]]\). Its reach is narrow. It concerns the formal **parameter** only, and only its first error coefficient. My toy recursion shows that the next coefficient generically drops to valuation 1. The theta logarithm, its exponent normal form and \(W'\) are separate objects in the source theorems, so nothing transfers to the charged pairing. The round states all of this.

## 3. Originality

- **P0/P1:** the formal-inverse, quotient-module and Smith-ambiguity results.
- **P2:** the exact first coefficient.
- **Not claimed:** P3 or P4.
- **Author attribution:** entry 480 records the author's earlier directions separately.

## 4. Recommendation: the M3 interface is now the only open question

Rounds 124–127 have reached the same interface four times, each by a different device:
- Round 124: alternating residues;
- Round 125: Heisenberg and Weil structure;
- Round 126: residual and graph encodings;
- Round 127: intrinsic Frobenius residuals and functional quotients.

Two results from these rounds explain why this keeps happening:
- Round 126 showed that elementary divisors and fibre structure are invariant under basis change.
- Round 127 gave the non-circular criterion: an observation helps only if its kernel lies in the kernel of the charged pairing.

Together they mean that **no reparametrization or encoding of the same data can produce the missing residue relation**. That relation has to be new arithmetic input about the actual charged image, for example a congruence among Hecke coefficients of the admitted datum that survives the charged substitution in degree \(B\).

I recommend not opening another round that applies a new transport or encoding device to this interface. More productive options are:
1. **v50 integration** of Rounds 125–127, which the round already says needs a separate decision.
2. **A falsification experiment at M3.** Compute an actual charged pairing for one explicit admitted \(f\) at small parameters (for example \(p=13\), \(a=0\)). Measure whether its valuation exceeds the term minimum. The round explicitly provides no such witness. An actual computation would test cancellation directly, instead of reasoning about what the local hypotheses permit. Feasibility, especially computing the integral factor \(H\) from the standard datum, would need to be assessed first.
3. **An arithmetic question at the source.** Look for congruences among the Hecke eigenvalues of the CM forms entering the standard datum, which is where any residue relation would have to originate.

## 5. Decisions

- **Decisions:** B for the intrinsic parameter, C for the charged pairing, M3 and RH relevance.
- **Route:** suspend the transport route at the M3 interface. It reopens only under the non-circular criterion, with lower cost proved in the actual chart.
- **Preserved:** v49, the standalone note, validation outputs, T3 and S2.
- **Merge:** keep PR #17 open until the author authorizes.
