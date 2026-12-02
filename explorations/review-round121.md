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

## 3. Attribution

Entries 439 (Zeta Cheng, research direction and preservation mandate), 440 (ChatGPT, framework) and 441 (Codex, proofs, formalization and audit) are correctly separated.

## Decision

Approved. Per the PR's instruction, **not merged**: merge awaits the author's explicit authorization. v48 unchanged; theta transport T3; spectral bridge S2.
