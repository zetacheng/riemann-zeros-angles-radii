# Review of Round 121 (ChatGPT with Codex): Charged Schur costs of the conductor-one isogeny transport

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026, of PR #9, head `4d6569444a7ffca21476b188016939d206811622`. Labels: **[✓]** checked here, **[R]** reproduced, **[W]** written deduction read and found sound, **[I]** interpretation. Contribution record: entries 439–442.*

## 1. Checks

| Claim | Status |
|---|---|
| Ordinary jet costs | [✓] \(C_f=M(M+1)/(2(p+1))\), \(C_g=pC_f\), \(C_{[p]}=C_f+C_g=M(M+1)/2\); per dimension \(d_qM/2\). [R] e.g. \(p=17,M=19\): \(95/9\) and \(1615/9\) |
| Residual rank | [✓] \(q\equiv uT^p\) modulo the maximal ideal, so columns \(j\le\lfloor M/p\rfloor\) stay independent and the rest vanish: \(r_+=M-\lfloor M/p\rfloor\) positive elementary divisors |
| Reserve bounds | [✓] each positive divisor is at least \(1/e_R\) and they sum to \(C_q\); truncation at \(J\) gives \(\max\{\min(C_q,J),r_+\min(1/e_R,J)\}\le\cdot\le\min(C_q,r_+J)\) |
| Graded slope formula | [W] block-triangular determinant under adapted bases; the multigraded case needs the stated common order |
| Fixed-chart obstruction | [✓] Preserving \((Z-X-Y)\) forces \(q(X+Y)=q(X)+q(Y)\); the first nonlinear coefficient \(b_s\) gives coefficient \(sb_s\ne0\) of \(X^{s-1}Y\) in characteristic zero. The arrows are homomorphisms for the formal group laws, not for ordinary addition, while the pinned tests use ordinary linear directional changes. A strict integral logarithm would trivialize the height-two reduction of \([p]\). Scope correctly limited to a universal fixed-chart recipe |
| Stress test | [✓] \(m\ge x^{1/2}\ge B^{50}\) and \(pd_f=p/(p+1)>\frac12\) give \(mpd_f\ge\frac12B^{50}>4B^2\) (as \(B>2\)). The envelope comparison \(mfd_qM/2\le2faB^2/p\) gives \(M\le4aB^2/(mpd_q)\), so \(M=a\) fails for both arrows |
| Charged profile | [W] At \(h=1\) the nonzero profile is \(a\mathbf 1_{\Phi_a}\); the long column degree is fixed by the pin |
| Results register and publication audit | [W] Classes P0–P2 only, no priority claim; sources checked for scope only, as stated |

No mathematical error found.

**Verification.** [R] `scripts/round121_charged_schur_costs.py` passes. Lean workflow re-dispatched by the reviewer on `4d65694` ([run 46793973950](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46793973950)): build succeeded. The new `scripts/audit_lean_axioms.py` reports "657 axiom reports passed (standard axioms only)" after removing the GitHub timestamp prefixes from the downloaded log; on the raw downloaded log it reports every directive missing, because its `^info:` pattern does not allow the prefix. That is worth fixing so the script can be run on downloaded CI logs.

## 2. Assessment

Decision D (structural obstruction; budget undetermined) is stated correctly. [I] One point should be added because it bears on whether to continue:
- The zero information is carried by the long-order row \(y=a\) (Rounds 110, 112), and the charged profile has its nonzero entry \(a\) exactly at \(h=1\) on \(\Phi_a\).
- The stress test shows that ordinary transport is affordable only up to \(M/a\le4B^2(p+1)/(mp)\), i.e. orders below roughly \(a\cdot8B^2/\sqrt x\). These are far below the long order \(a\).
- So the jets that carry the zero information are exactly the ones whose ordinary transport cost exceeds the budget by a factor of order \(B^{48}\). This is not a proof that every charged map fails, but avoiding the cost would need a chart-changing transport that reduces vanishing orders, and the fixed-chart obstruction and the intrinsic filtration cost (Round 120 review) both point against one.

**Recommendation.** Close the nonmaximal-CM transport line as a route to the charged construction. Keep R120-I (zero scalar correction) and R121-F/L as standalone results in the independent-results register. Reopen only with a concrete chart-changing map that lowers the transported vanishing order at \(h=1\).

## 2a. Supplementary review (full request: parts A–D)

**A. Mathematical items.**
- **A1–A2, carriers and degrees.** [W] The carrier audit separates the forward theta-jet tests (`ThetaJets`, `Count`), the integral source-form lattice (`LocalDivisibility`) and the Hecke edge chart (`HeckeEdges`, `Depth`). Lift profile \(\kappa_j=\kappa_\tau+(2j+1)\Delta/2\), \(n_j=k+j(t+1)\), the \(h=1\) entry \(a\mathbf 1_{\Phi_a}\), and the inverse bound \(l_\tau\le\kappa_\tau+x^{42}\) (sharpness side only, not a forward count) are kept distinct. Factorials: `jetSeries` divides by \(\alpha!\) and the pairing multiplies by \(\alpha!\), so they cancel; [✓] \(i!/j!\) is integral for \(i\ge j\).
- **A3–A4, obstruction and scope.** [✓] as in §1, characteristic zero needed for \(sb_s\ne0\); the unit-multiplier variant forces equal multipliers by testing \(1\). The text states that \(Z-X-Y\) is not identified as a relation of a pinned charged quotient. Scope correct.
- **A5, annihilator criterion.** [✓] \(\mathcal Q\) is a pullback from target to source series, so a map of quotients \(R_1/\operatorname{Ann}W_1\to R_0/\operatorname{Ann}W_0\) exists exactly when \(\mathcal Q(\operatorname{Ann}W_1)\subseteq\operatorname{Ann}W_0\). Direction and the degree multiplier \(n\mapsto pn\) are right; integrality of the induced quotient lattices is a separate requirement, as stated.
- **A6–A7.** [✓] see §1; the multivariable formula needs the stated common block order.
- **A8, saturation.** [✓] The image of \(M\) in \(N/K\) is saturated iff \(M+K\) is. Example: \(N=R^2\), \(M=R(1,0)\), \(K=R(1,\pi^s)\); the quotient coordinate \(y-\pi^sx\) sends \(M\) onto \((\pi^s)\), defect length \(s\), unbounded.
- **A9, budgets.** [✓] Gauge exponent \(mC(\Lambda)+2\,\mathrm{loss}-\mathrm{gain}\); relative colength envelope \(\mathrm{loss}\cdot\dim V\) inside the terminal \(2\,\mathrm{loss}\cdot\dim V\); reserve \(J=\lceil2mfa/p\rceil\) with its own gauge. The two accounts stay separate and no positive gauge margin is claimed. Reserve example: \((0,6)\) and \((3,3)\) at \(J=2\) give 2 and 4.
- **A10–A11.** [✓] Stress test as in §1; it concerns only the repeated ordinary full-box model before reserve, and no necessary charged cost is inferred.
- **A12.** Decision D is justified. The coordinatewise transport should stay suspended.

**B. The polarized-construction route.** [I] The commutation obstruction and the cost obstruction must be separated.
- **Commutation.** In the analytic uniformizing coordinates \(z\), an isogeny is the scalar \(z\mapsto az\) on each coordinate, so \(f^{\times n}\) commutes with every linear directional change. The pinned tests are additive: \(P(\partial)F(0)\) with factorial-cancelling pairing is the pairing of the additive-group distribution algebra (divided powers in \(\partial_z\)) with functions of \(z\), and integrality is measured in \(\mathcal O[[y]]\subset\mathbb C_p[[z]]\). So the R121-F obstruction is an artifact of the formal parameter \(T=y\), where \(f\) is nonlinear. Transport on the polarized matrix construction in \(z\)-coordinates removes it. What it requires instead is that the directional change preserve the integral structure at both endpoints. At the full-CM end \(\mathcal O_{K_p}\)-integral coefficients suffice; at the conductor-one end only \(\mathbb Z_p+p\mathcal O_{K_p}\) acts. **A concrete, checkable question:** do the pinned directional coefficients \(c_{\tau,h,b}\beta_{\tau,h,s,a}\) (after the \(p\)-power and torsion rescalings) lie in \(\mathbb Z_p+p\mathcal O_{K_p}\), or does their failure cost a bounded power of \(p\)?
- **Cost.** This route does not remove the cost. For any homomorphism of formal groups or abelian schemes, the induced map on the graded pieces of the vanishing-order filtration at the origin is \(\operatorname{Sym}^k(df)\); for \(f^{\times n}\), \(df=a\cdot I_n\), so degree-\(k\) data are multiplied by \(a^k\), \(v(a)=d_f>0\). The same holds at every point, since \(df\) is translation invariant and the special-fibre map is purely inseparable everywhere, and on the dual side for distribution algebras (divided powers of degree \(k\) scale by \(a^k\)). The long-order data at \(y=a\) has degree \(a\), so the Round 121 stress test applies to every candidate in the list: polarized matrix transport, theta-group functoriality, chart changes, formal-group-law operations and distribution algebras.
- **Further cautions.** Mumford's theta-group isogeny theory needs an étale level subgroup; here \(H\) is infinitesimal on the special fibre, so integral theta-group representations are non-semisimple (Moret-Bailly's setting). Formal-group-law operations \([c]_F\) exist only for \(c\) in the endomorphism ring and would change the pinned test family. A characteristic-zero logarithm has denominators of valuation \(-k\) at degree \(p^{2k}\) (Lubin–Tate over \(K_p\)); these are small, but they do not touch the \(a^k\) cost.

**Recommendation.** Suspend the broader isogeny-transport branch. The only open piece worth recording is the order-membership question above, which settles commutation and integrality but cannot by itself make the transport affordable.

**C. Independent-results register and publication audit.** Every entry has hypotheses, a proof link and a review link; classical inputs are attributed (Lubin, Gross, Mumford, Katz, Bannai–Kobayashi, Smith normal form); P0–P2 are justified; absence of an identical reference is explicitly not treated as originality; AI-derived results are credited to Codex, ChatGPT and Claude, with the author credited for direction and the preservation mandate (entry 439); Lean-verified and written parts are distinguished. Suggestions for specialist readability:
1. Make each entry self-contained: state the curve, the prime (odd, inert, \(p\ge13\) where used), the strict parameter and the normalizations inside the entry rather than only by link.
2. Give one worked numerical instance per entry (e.g. \(p=13\)) with the values a reader can recompute.
3. Cite classical inputs by theorem or section number (Lubin 1967 §1; Gross 1986 Prop. 5.3 or equivalent; Silverman IV, VII; Stacks tags).
4. Add a "how it could fail" line for each entry: which hypothesis is essential (e.g. odd order of \(H\) for the degree-and-sum step, unit discriminant for normalization).
5. Collect the entries into one short standalone note with uniform notation, separate from the RH programme, so a specialist can evaluate it without the repository's history.

**D. Verification.** All 14 reports present (actual-arithmetic-loss-allocation, charged-derivative-order-multiplicities, charged-factorial-normalization, filtered-theta-transport-compatibility, graded-isogeny-determinant-costs, independent-mathematical-results-register, isogeny-cost-feasibility, pinned-charged-schur-carrier-audit, publication-audit-round119-120, reserve-truncated-colength-analysis, round121-charged-schur-cost-investigation, round121-research-decision, theta-quotient-saturation-defects, tutorial-charged-schur-and-isogeny-costs). Exact tests reproduced at \(13,17,19,23\); Lean rebuilt in CI with 657 standard-axiom reports and no `sorryAx`; v48 unchanged.

**Recommended next direction.** Close the isogeny-transport programme (Rounds 119–121) with its standalone results preserved. Before opening another line, write the standalone note of item C5: it is the most durable product of these rounds.

## 3. Attribution

Entries 439 (Zeta Cheng, research direction and preservation mandate), 440 (ChatGPT, framework) and 441 (Codex, proofs, formalization and audit) are correctly separated.

## Decision

Approved. Merged under the authorization in the author's review request (v48 unchanged; no unsupported mathematical or originality claim introduced). v48 unchanged; theta transport T3; spectral bridge S2.
