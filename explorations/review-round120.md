# Review of Round 120 (ChatGPT with Codex): Theta Integrality and Isogeny Transport under Nonmaximal CM Orders

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026, of PR #8, commit `8065f55b957bb105020a1773339f1283b0eb64c0`. Labels: **[✓]** checked here, **[R]** reproduced, **[W]** written deduction read and found sound, **[I]** interpretation. Contribution record: entries 435–438.*

## 1. Checks

| Item | Status |
|---|---|
| 1. Global endpoint | [✓] \(\Lambda_0\subset\Lambda_1\subset p^{-1}\Lambda_0\), index \(p\); away from \(p\) the orders are maximal, at \(p\) the lattice \(p^{-1}\mathbb Z_p+\mathcal O_{K_p}\) has multiplier ring \(\mathbb Z_p+p\mathcal O_{K_p}\), so the global order is \(\mathbb Z+p\mathcal O_K\). Schematic closure of \(H\) is finite flat (finite, torsion-free over a DVR); the quotient abelian scheme and \(g\) with \(gf=[p]\) exist. \(t_1=f(t_0)\), \(g(t_1)=t_0\) since \(pt_0=t_0\) |
| 2. Normalization | [✓] With \(Y^2=X^3+AX+B\), \(X=\wp\), \(Y=\wp'/2\): \(g_2=-4A\) and \(\wp''(t)=6e^2+2A=2s\), \(s=3e^2+A\), the derivative of the cubic at \(e\), a unit because the roots are distinct mod \(p\). \(c^4=s\) is solvable in an unramified extension for odd \(p\). Scaling by a unit keeps the discriminant a unit; in the translated model \(y^2+a_1xy=x^3+x\) with discriminant \(a_1^4-64\) a unit, and \(y=z+\cdots\) is a strict integral parameter |
| 3. Degree-and-sum | [✓] \(q^*[t_{\rm tgt}]=\sum_{b\in b_0+H}[b]\) has sum \(pb_0+\sum H=pb_0=\hat q(t_{\rm tgt})=t_{\rm src}\) (kernel sum zero for odd order; \(pt=t\) for 2-torsion), equal to the sum of \(p[t_{\rm src}]\). Hence \(q^*\mathscr L_{\rm tgt}\cong\mathscr L_{\rm src}^p\) generically. Appell–Humbert uniqueness of the character [W] |
| 4. Integral extension | [✓] On the regular model a generic isomorphism differs from an integral one by \(\pi^k\) times the special fibre. Both canonical sections generate at the zero section: \(t\) reduces away from 0, and \(q^{-1}(t_{\rm tgt})=b_0+H\) reduces to \(\bar b_0\ne0\) since \(H\) is infinitesimal and \(q(b_0)\) reduces to \(\bar t\ne0\). Rigidification with value 1 forces \(k=0\). Equivalently, the ratio \(q^*\theta_{\rm tgt}/\theta_{\rm src}^p\) is a rational function, regular along the zero section of the integral model with value 1 there, so its expansion is an integral unit series |
| 5. Analytic frame versus pinned lattice | [✓] Sections of \(\mathscr L^n\) divided by \(s^n\) are regular away from \(t\) with pole order \(\le n\); with pole orders 2, 3 for \(x,y\) the basis \(x^j\) (\(2j\le n\)), \(x^jy\) (\(2j+3\le n\)) has distinct pole orders. \(\sigma^2=x\theta^2\) and \(y\theta^3\) identify it with the pinned monomial span |
| 6. Distribution and kernel norm | [W] Paired twisted translates match automorphy and divisor; normalization scalars \(T_h\theta(0)\) have valuation zero by the model metric, since \(h\) reduces to 0 where \(s\) generates. The finite locally free norm handles the nonreduced kernel without dividing by \(p\) |
| 7. \(c_f=c_g=0\) | [✓] Follows from item 4 with \(\alpha=1\); uniform in \(n\) (take powers) and valid for each of the \(p+1\) lines separately. No average over lines is used |
| 8. Local metric and height | [✓] \(h(2z)=h(z)^4\): \([2]^*[t]\) has sum \(4b_0+\sum E[2]=2t=0=4t\). Torsion-shift boundedness and the doubling contradiction follow the pinned `TorsionValues` argument. These are \(p\)-adic statements at one place; the text does not call them a global height bound |
| 9. Composition | [✓] \(f^*g^*=[p]^*\), \(B_{[p]}=B_f^p\cdot(B_g\circ f)\); a middle-frame scalar cancels with degree powers |
| 10. Jet determinant | [✓] Triangular with diagonal \(B(0)q'(0)^j\): \((M+1)v(B(0))+v(q'(0))M(M+1)/2\). \(B(0)=1\) removes the first term only. Divided-power ratio \(i!/j!\) with \(i\ge j\) is integral; shifted jets handled as stated |
| 11. Global pullback | [✓] Reduction of \(f^*:L_{1,n}\to L_{0,pn}\) is injective (pullback by a dominant, purely inseparable map), so the image is saturated with free cokernel of rank \((p-1)n\). No contradiction with item 10: saturation concerns the global sections, the jet cost concerns a quotient (see §2) |

**Verification.** [R] `scripts/round120_nonmaximal_cm_theta.py` passes at \(13,17,19,23\). Lean workflow re-dispatched by the reviewer on `8065f55` ([run 46782772393](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46782772393)): build succeeded; 653 axiom reports (646 "depends on", 7 none), standard axioms only, no `sorryAx`; the 3 new theorems of `RiemannNonmaximalCMTheta` included. The geometric transport is a written proof; Lean covers only the finite jet determinant.

No mathematical error found.

## 2. Item 12: a candidate route through the saturated global map

[I] Concrete observations:
- **Saturation survives restriction, not quotients.** If \(N/M\) is torsion-free and \(W\) is a saturated subspace, then \((N\cap W)/(M\cap W)\hookrightarrow N/M\) is torsion-free. For a quotient \(N\to N/K\), saturation of the image requires \(M+K\) saturated, which is not automatic. Jet truncation is such a quotient, and that is exactly where the derivative cost appears.
- **The cost is intrinsic to the vanishing-order filtration.** Filter sections by order of vanishing at the identity. Since \(q(T)=q'(0)T+\cdots\), \(q^*\) preserves this filtration and acts on the \(k\)-th graded piece by \(q'(0)^k\). The map is not strict for this filtration, with defect \(k\,v(q'(0))\) in degree \(k\). Delaying truncation does not remove the cost; any construction that respects vanishing orders through \(q\) pays it.
- **The fixed degree profile is not the real obstruction.** The pinned framework already handles degree multiplication by local trivialization (`exists_rescale_eq_theta_pow_mul` divides by \(\theta^{Nn}\)). The candidate map is: theta-normalized pullback \(G\mapsto q^*G/\theta_{\rm src}^{pn}\) into \(R[[y]]\), followed by the pinned charged filtration. On graded pieces this is the ordinary jet map above.
- **Remaining question, which is quantitative.** Whether the intrinsic cost \(\sum_k k\,v(q'(0))\) over the derivative orders actually needed, summed over the coordinates and letters where the transport would be used, fits within \(\mathrm{allowedLoss}(p)=2fa(\log b)^2/p\). With \(v(q'(0))=1/(p+1)\) and pinned derivative orders up to \(l_\sigma\le\kappa_\sigma+x^{42}\), the quadratic growth in the order looks unfavourable, but the actual orders and multiplicities in the charged Schur quotient must be inserted before deciding. This is a concrete check for any continuation, and it should come before constructing Schur or edge maps.

## 3. Items 13–16

- **13.** Zero scalar correction is not zero total cost: the ordinary jet determinant is positive for \(M>0\), and the weighted carriers, source-lattice indices and gauge budget are untouched. Correct as stated in the budget note.
- **14.** T3 is the right classification. T4 (total budget) and T5 (weighted or marked transport) are not established. No new marked Hecke colength, prime remainder or spectral theorem.
- **15.** See verification above.
- **16.** Entries 435 (Claude), 436 (ChatGPT) and 437 (Codex) are correctly attributed; classical geometric and theta theory keeps its original attribution; historical entries preserved.

[I] The result is consistent with the Round 119 supplementary assessment, which predicted no genuine integrality obstruction at the conductor-one endpoint.

## Decision

Approved; merged under the authorization in PR #8 and the author's message. v48 unchanged; existing pauses remain; spectral bridge S2.
