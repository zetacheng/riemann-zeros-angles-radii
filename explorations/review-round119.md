# Review of Round 119 (ChatGPT with Codex): Arithmetic Frobenius, deformations and height-two formal groups

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026, of PR #7, commit `09ea783574cf65abcd8076030f9c75105822ff68`. Labels: **[✓]** checked here, **[R]** reproduced, **[W]** written deduction read and found sound, **[I]** interpretation. Contribution record: entries 430–433.*

## 1. Checks

| Claim | Status |
|---|---|
| Specialization obstruction | [✓] Characteristic-zero endomorphisms of the fixed CM formal group form \(\mathcal O_{K_p}\) (commutative); a lift of \(\Pi\) would commute with \(\mathcal O_{K_p}\), but \(\Pi a=\sigma(a)\Pi\). Standard (Deuring lifting) |
| Torsion valuations | [✓] \([p](T)=pT+b_1T^{p^2}+\cdots\), \(b_1\) a unit: the first Newton segment of \([p](T)/T\) has slope \(-1/(p^2-1)\), so the \(p^2-1\) nonzero torsion points have valuation \(\rho=1/(p^2-1)\) |
| Linear coefficients | [✓] \(f\) is a unit times the monic polynomial with roots \(H\), so \(d_f=(p-1)\rho=1/(p+1)\). From \(gf=[p]\), \(d_g=1-d_f=p/(p+1)\). Consistent check: for \(x\notin H\), \(v(f(x))=p\rho\), and the \(p-1\) nonzero dual-kernel points give \((p-1)p\rho=p/(p+1)\) |
| Target CM order | [✓] An \(\mathbb F_p\)-line of \(G[p]\cong\mathbb F_{p^2}\) is not \(\mathcal O_{K_p}\)-stable, so the quotient has endomorphism order \(\mathbb Z_p+p\mathcal O_{K_p}\) (quasi-canonical of level one) |
| Jet determinant | [✓] On \(J_M\) with basis \(T^0,\dots,T^M\) the substitution matrix is triangular with diagonal \(f'(0)^j\); valuation \(d_f\sum_{j\le M}j=d_fM(M+1)/2\) |
| Weighted Gauss bounds | [W] |
| Pinned-source audit | [W] The search finds no universal deformation ring, Gross–Hopkins map or quasi-canonical framing of the theta chart; `IsogenyIntegrality` requires two full-CM endpoints. As the report says, a phrase search is not a proof of absence |

No mathematical error found.

**Verification.** [R] `scripts/round119_frobenius_deformation.py` passes at \(p=13,17,19,23\). Lean workflow re-dispatched by the reviewer on `09ea783` ([run 46777520023](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46777520023)): build succeeded; 650 axiom reports (643 "depends on", 7 none), standard axioms only, no `sorryAx`; the 3 new theorems of `RiemannFrobeniusDeformation` included.

## 2. The two pre-registered tests

- **Action domain.** Answered negatively for the fixed group: \(\Pi\) acts only on the special fibre and, through changes of quasi-isogeny framing, on the deformation functor. The only characteristic-zero arrow is the degree-\(p\) quotient, whose target leaves the full-CM setting.
- **Scale.** All valuations are rational, so "commensurability" is automatic and carries no information. The informative result is that \(d_f=1/(p+1)\) and \(d_g=p/(p+1)\), neither equal to the quaternion's \(1/2\). The \(\Pi\)-filtration scale does not appear on the characteristic-zero arrows.

## 3. Classification

Standard Lubin–Tate and quasi-canonical-lift results, correctly applied to the pinned parameter; the ordinary jet determinant is elementary. No bound is obtained for the charged Schur or marked edge lattices, and the conductor-one endpoint lies outside the pinned theta pullback theorem.

The stopping decision is correct: direct lift, associated-graded action and weighted jet/Hecke branches closed; the deformation branch suspended pending a theta-section map with integral lattice and edge comparisons. [I] Together with Round 118, the Frobenius-quaternion programme has now reached the stage where any continuation requires new machinery not present in the pinned proof (a theta transport through non-maximal CM orders). Unless such a transport is in hand, I recommend not opening a further round on this line.

## 4. Attribution

Entries 430 (Claude, objection and proposal), 431 (ChatGPT, criteria) and 432 (Codex, audit, proofs and verification) are correct; standard deformation results keep their original attribution.

## Decision

Approved and merged under the authorization recorded in PR #7. v48 unchanged; Product Sieve and direct quaternion/\(SO(3)\) pauses remain; spectral bridge S2.
