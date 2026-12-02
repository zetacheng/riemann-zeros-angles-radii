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

## 3a. Supplementary review (requested items)

*Added after the merge, at the author's request; no conclusion above changes.*

**Items 1–3 (endomorphisms, framing, quotient).** [✓] Characteristic-zero endomorphisms of the fixed canonical lift are \(\mathcal O_{K_p}\); \(\Pi\) exists only on the special fibre (Deuring) and acts on the deformation functor by changing the quasi-isogeny framing, at framing height \(v_p(\operatorname{Nrd}\Pi)=1\), not by a characteristic-zero group map. The Dieudonné module, Lubin–Tate space and geometric Frobenius are kept distinct in the text. The schematic closure of a generic-fibre subgroup of \(G[p]\) is finite flat. Since the special fibre is supersingular, \(G[p]\) is infinitesimal and every degree-\(p\) subgroup reduces to the Frobenius kernel; \(f_H\) reduces to relative Frobenius, identified with \(\Pi\) only after choosing the target identification. No line is \(\mathcal O_{K_p}\)-stable (\(\mathbb F_{p^2}^\times\) permutes the \(p+1\) lines transitively).

**Item 4 (conductor one; even height).** [✓] The lattice \(p^{-1}\mathbb Z_p+\mathcal O_{K_p}\) has multiplier ring \(\mathbb Z_p+p\mathcal O_{K_p}\). Between two maximal CM lifts, the kernel of a \(p\)-power isogeny is an \(\mathcal O_{K_p}\)-submodule of \(G[p^\infty]\cong K_p/\mathcal O_{K_p}\), hence \(p^{-k}\mathcal O_{K_p}/\mathcal O_{K_p}\) of order \(p^{2k}\): the height is even.

**Item 5.** [✓] The pinned scalar \(\varpi\) with \(\varpi^{p^2-1}=-p/b_1\) has the torsion valuation \(\rho\) but is not identified with a torsion point; the text says so.

**Items 6–8.** [✓] \(d_f=1/(p+1)\), \(d_g=p/(p+1)\) hold for any strict integral parameter (a unit-linear change of parameter does not change \(v(f'(0))\)). The determinant \(d_fM(M+1)/2\) is for ordinary monomial jets \(T^0,\dots,T^M\). Divided-power bases keep the diagonal but change off-diagonal integrality, and the weighted Schur jets and determinant-carrier colength are different objects, as the text states. Gauss-valuation transport [W].

**Item 9 (literature).** [✓] Quasi-canonical lifts of level \(s\) have multiplier order \(\mathcal O_s=\mathbb Z_p+p^s\mathcal O_{K_p}\) and are defined over a totally ramified extension of degree \([\mathcal O_{K_p}^\times:\mathcal O_s^\times]=(p+1)p^{s-1}\); the formal modulus is a uniformizer, of valuation \(1/((p+1)p^{s-1})\) (Gross, Invent. Math. 84 (1986); Wewers). Gross–Hopkins (1994) is cited for the period map only, with no affine-chart numerics claimed. Correctly normalized.

**Item 10 (the ratio \(p:1\)).** [✓][I] There is a shared ingredient but no identity. Both \(f_H\) and \(g_H\) reduce to purely inseparable degree-\(p\) maps (Frobenius, \(T\mapsto T^p\) up to a unit), and the dual-kernel radius \(p\rho\) comes from the dominance of that \(T^p\) term. The \(z_\sigma^{p^e}\) in the coupling is likewise a Frobenius power. But the ratio \(d_g/d_f=p\) is specific to height two and to \(e=1\):
- for a one-dimensional formal group of height \(h\), \(\rho=1/(p^h-1)\), \(d_f=(p-1)/(p^h-1)\) and \(d_g/d_f=p(p^{h-1}-1)/(p-1)\), equal to \(p\) only for \(h=2\);
- for the cyclic \(p^2\)-isogeny from the canonical lift (level two), the primitive \(p^k\)-torsion valuations \(1/(p^{2(k-1)}(p^2-1))\) give \(d_f=1/p\) and \(d_g=2-1/p\), ratio \(2p-1\), not \(p^2\).

The coupling exponent \(p^e\) does not depend on the height. The derivative-valuation ratio is therefore not the monomial exponent ratio; the agreement at \(e=1\) is a numerical coincidence resting on the common Frobenius reduction.

**Item 11 (full-CM hypotheses in `IsogenyIntegrality`).** [✓][I] Reading the pinned file:
- The underlying mathematics is the standard fact that an isogeny between elliptic curves with good reduction acts on formal groups by an integral power series (the file cites Silverman IV, VII). That fact needs good reduction, not maximal CM.
- Maximal CM enters through the `CMLattice d` structure (prime \(d\equiv7\bmod8\), the period normalization \(\wp''(t)=2\) at the chosen 2-torsion point, the theta normalization \(\theta(0)=1\), the naive height and its comparison `naiveHeight_mul_le`, and the unit discriminant \(a_1^4-64\) that gives integrality of \(y_\Lambda\)). The pullback proof `exists_rescale_eq_theta_pow_mul` needs both endpoints to carry these normalizations: the target's theta height bound and the source's integrality principle for sections. `exists_rescale_twistedTranslate_eq_theta_pow_mul` also uses a CM multiplier \(\bar\delta\) of the source lattice.
- A curve with CM by \(\mathbb Z+p\mathcal O_K\) still has potentially good (supersingular) reduction, and its integral formal-group arrows exist, as Round 119 computes. No genuine theta-integrality obstruction is known at the conductor-one endpoint. **The existing theorem does not cover the case; it is not shown to fail.**
- Feasibility: a generalization needs, for non-maximal orders, a normalized model with the analogue of \(\wp''(t)=2\), a unit discriminant over the ramified field of definition, and the height comparison. This looks mathematically plausible, but it is a separate formalization project. Even if completed, it gives only integrality; the weighted Schur and marked-edge lattices would still have to be compared, and the twisting data are built for full-CM lattices.

**Item 12.** Confirmed: no new weighted-jet, marked-Hecke colength, prime-remainder or spectral theorem.

**Item 13.** Attribution entries 430–432 correct. Lean rebuilt and audited as recorded in §1; exact tests rerun.

## 4. Attribution

Entries 430 (Claude, objection and proposal), 431 (ChatGPT, criteria) and 432 (Codex, audit, proofs and verification) are correct; standard deformation results keep their original attribution.

## Decision

Approved and merged under the authorization recorded in PR #7 (merge `fa795b6`); the author's later explicit authorization is consistent with it. v48 unchanged; Product Sieve and direct quaternion/\(SO(3)\) pauses remain; spectral bridge S2.
