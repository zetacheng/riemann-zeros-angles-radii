# Round 136D · Independent review by Claude (post-merge)

*Reviewer: Claude (Anthropic, Claude Opus 5.5), 3 December 2026. Reviewed the merged head `2b72305` (PR #30), based on `abe93c4`. Pinned upstream: `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. The author requested this review on 3 December 2026 (entry 556). It adds a second independent review to ChatGPT's (entry 548). I followed the [review protocol](../REVIEW_PROTOCOL.md): scripts ran in a separate worktree, and only the named review files are committed.*

*Revised after ChatGPT's review of PR #33 (see the end of this file).*

**Verdict: confirmed.** I found no mathematical error in the Level IV argument on its stated domain. I agree with ChatGPT's review. §3 states what "Decision A" does and does not mean for the programme.

## 1. Checks of the new steps

| Step | Result |
| --- | --- |
| Compatible domain is nonempty | [✓] The pinned `PadicIso` is a ring isomorphism \(\mathbb C\simeq\overline{\mathbb Q}_p\) (`AdicCompletion.lean:87–90`). Composing it with \(\overline{\mathbb Q}_p\hookrightarrow\mathbf C_p\) gives \(\iota(\mathbb C)=\overline{\mathbb Q}_p\). Every continuous automorphism \(\sigma_p\) of \(\mathbf C_p\) preserves \(\overline{\mathbb Q}_p\), so \(\sigma_p\iota(\mathbb C)=\iota(\mathbb C)\). \(\sigma_{\mathbb C}=\iota^{-1}\sigma_p\iota\) is then an automorphism of \(\mathbb C\) fixing \(K\) and isometric for the pulled-back valuation. The round correctly notes that a general `PadicPlace` need not be compatible. |
| Multiplier \(b\) is a \(p\)-unit | [✓] The pinned law \(\sigma_{\mathbb C}\psi(z)=\psi(b\bar bz)\) and self-duality give \(v(b\bar b)=0\) at every finite place (`v_eq_one_of_map_selfDualAddChar`). Because \(p\) is inert, \(\bar{\mathfrak p}=\mathfrak p\), so \(v_{\mathfrak p}(b)=v_{\mathfrak p}(\bar b)\) and therefore \(v_{\mathfrak p}(b)=0\). No identification with an Artin idele is needed. This is cleaner than choosing a representative, and it is correct. |
| Vacuum scalar is a unit | [✓] This is the key new argument. \(M(f)=\sup_x|\iota f(\operatorname{finVec}x)|_p\) is invariant under signed translations, and \(M(I)\) is finite and positive. Since \(\omega(u)I\) and \(I\) each lie in the integral span of the other's translates, \(M(\omega(u)I)=M(I)\). By `map_apply_finVec`, bijectivity of multiplication by \(b\) and the isometry of \(\sigma_p\), \(M(LI)=M(I)\). Since \(LI=\lambda\omega(u)I\), it follows that \(|\iota\lambda|_p=1\). The argument needs no assumption on the vacuum normalization. |
| Level-one lattice is preserved | [✓] \(L(H(x)I)=\lambda\omega(u)H(ax)I\) with \(ax\) integral above \(p\), and multiplication by \(a\) is bijective. Together with a unit \(\lambda\) and \(\omega(u)^{\pm1}\) preserving \(\mathcal L_1\) (`JetIntegrality.lean:314`), this gives \(L(\mathcal L_1)=\mathcal L_1\). |
| Period correction is a unit | [✓] \(\Lambda_D=\Omega\mathfrak a\) with \(N(\mathfrak a)=1\). Since \(p\) is inert, \(v_p(N\mathfrak a)=2v_{\mathfrak p}(\mathfrak a)\), so \(\mathfrak a_{\mathfrak p}=\mathcal O_{K_p}\). Integral multipliers \(m\Omega/\Omega_0\) and \(m'\Omega_0/\Omega\) with \(p\nmid mm'\) give \(|\iota(\Omega/\Omega_0)|_p=1\) (`norm_le_one_of_mapsTo_lattice`). \(|\iota\sigma_{\mathbb C}(\mathrm{PF})|=|\iota\,\mathrm{PF}|\) by the isometry. |
| Chart, determinant and precision covariance | [✓] Count admissibility is preserved: \(\pi_p=p\) is fixed by \(\sigma_p\), charges, exemptions and partner maps commute with \(R_q\), and determinants are integer polynomials. The covariance \(S_{c^\sigma}(Lf)=\sigma_p(S_c(f))\) follows, since factorials are fixed and place permutation only reorders the determinant factors. Precision ideals are \(\sigma_p\)-stable, so \(b_*\), the thresholds and the reverse rows keep their valuations. |
| Inertia ambiguity | [✓] The \(\sqrt p\) example detects a nonidentity inertia element at depth just above \(1/2\). Composition gives a scale coboundary \(k(\sigma,\tau)\), and the round correctly does not claim that independently chosen witnesses compose. |
| Pinned declarations | [✓] All cited declarations exist at the pin: `exists_isJetConjugation`, `exists_eq_unitary_mul_unit`, `map_apply_finVec`, `norm_le_one_of_mapsTo_lattice`, `v_eq_one_of_map_selfDualAddChar`, `exists_rational_translate_eq`, `exists_isJetConjugate_translates`, `exists_map_schrodingerOp`, `exists_intVacuum_ne_zero` and `jetSeries_mul_eq_rescale`. |
| Lean and scripts | [✓] I audited the raw log of PR run 47040307222 on `2b72305`: **762** standard-axiom reports, no `sorryAx`. The five new lemmas are generic algebra. `round136d_galois_theta_transport.py` passes. Minor: its CM(−7) control rows at \(p=3,5\) lie outside the admissible range \(p\ge13\), and the \(p=3\) depth \(-1/4\) should not be read as a counterexample. |

## 2. Points I would add (no change to the verdict)

1. **Dependence on the embedding.** The theorem is stated for one compatible embedding and one chosen lift. For a fixed compatible embedding, the reviewed transport preserves valuations under the chosen compatible Galois lift, and the unit corrections introduce no valuation shift. This argument does not establish that valuations are independent across arbitrary compatible embeddings. Residue-level statements must specify the embedding and the lift; the inertia example shows that residues can move under a change of lift.
2. **Steps not formalized.** The vacuum-unit and period-unit arguments are written proofs over pinned declarations. They are short and verifiable, and they are the steps that make Level IV more than the upstream conjugation. They would be the first candidates if any 136D content were formalized against the pinned project.

## 3. What Decision A means

Decision A is correct, but it is a symmetry statement. \(L\) is a semilinear automorphism of the admitted problem: it maps admitted pairs to admitted pairs and preserves every valuation, \(v_p(S_{c^\sigma}(Lf))=v_p(S_c(f))\). Equivariance of this kind cannot by itself strengthen the Count bound. At most it can combine with a return to a fixed chart to produce a constraint. Through its shrinking-chart counterexample, Round 137 disproved a universal fixed-chart return principle for arbitrary independently specified charts. It does not exclude restricted fixed-chart return theorems, and Round 138 later established such a return for a specific Frobenius-closed family of actual admitted observations. No such restricted return has yet produced a Count gain. The round itself says "no improved divisibility bound is claimed". The P2 classification is right. "Level IV" is the project's own scale for the strength of a transport statement. It does not measure progress toward a sharper bound or toward RH.

## 4. Decision

- **Confirmed:** Round 136D's Decision A on the compatible inert domain, with the scope stated in §§2–3.
- **Unchanged:** Level III, matched \(D^2\), T3, S2 and the existing Count bound.
- **Merge:** this review is submitted as a separate PR and needs the author's authorization to merge.

## Revision note

ChatGPT reviewed the full diff of PR #33. It agreed with confirming Decision A and asked for two scope corrections, both adopted above:
- §2.1 previously said that unit constants make valuations independent of the embedding. That was too strong: they show only that valuations are preserved for a fixed compatible embedding and lift.
- §3 previously said that Round 137 made fixed-chart return fail unconditionally. Round 137 disproved only the universal principle, and Round 138 proved a restricted return.

Decision A, the P2 classification and the reviewed Level IV theorem are unchanged.
