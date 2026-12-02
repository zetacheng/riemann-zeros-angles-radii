# Review of Round 123 (ChatGPT with Codex): Prime Gear system and Frobenius carry algebra

*Independent review by Claude (Anthropic, Claude Opus 5.5), 2 December 2026, of PR #11, head `d0a9796` (baseline `34898f6`). Labels: **[✓]** checked here, **[S]** checked against the pinned source (5b395ffb), **[R]** reproduced, **[W]** written deduction read and found sound, **[I]** interpretation. Contribution record: entries 450–454.*

## 1. Checks

| Claim | Status |
|---|---|
| Grouped exponential term formula | [✓] Expanding \(\exp(c\Xi)\) and then each \(\Gamma_e(Z)^{p^jm_t}\): the valuation of \((p^jm)!/(m!\prod r_\mu!)\) is \((-m+\sum s_p(r_\mu))/(p-1)\), using \(\sum r_\mu=p^jm\) and \(s_p(p^jm)=s_p(m)\). With \(v(c_\varpi)=(p+1)\rho-1=1/(p-1)-1\) and \(v(b)\ge1\), each nonconstant term has valuation \(\ge(p^j-1)m+\sum s_p(r)/(p-1)\ge1/(p-1)\) |
| Use of the pinned congruences | [S] The \(p\mid\Gamma_e(Z)\) input is `dvd_subst_coupling_directionSubst_of_charges` with the null-frame pairs, as in the pinned Step 2; the round recovers integrality from it and does not reprove it |
| Four-cycle diagnostic | [✓] \(X,X,-X,X\) gives \(X^{p+1}(1-1-1+1)=0\) for odd \(p\); \(X,X,X,X\) gives \(4X^{p+1}\) |
| Count scalar and sign | [S] The pinned theorem bounds \(\|\text{pairing}\|\le p^{m-(\gamma B-v(\pi)D-fN^3(\log_pB+1))}\); the chain-rule factor \(c=\|\varpi\|^Bp^{-m}\prod\|\det g\|^\kappa\). The new statement has the same form with \(fN^3\) replaced, so the sign of \(m_{\rm fill}\) is correct |
| Sharper error | [✓] Summands \((P_{\rm det})_\alpha\alpha!(G_{\rm dir})_\alpha\) have valuation \(\ge B/(p-1)-L_{\rm det}\) by Legendre per variable. `DirectionVar` is \((\Sigma_{h<N}\mathrm{Fin}\,h)\times\Phi\times n'\), of cardinality exactly \(fN\binom N2\); the pin used the coarse \(\le fN^3\) (`card_directionVar_le`). The block bound \(\sum\min(N,\kappa_{\tau,h})(1+\log_p\kappa_{\tau,h})\) is also correct |
| Carry formulas | [✓] \(\sum_{k\ge1}\lfloor n/p^{2k}\rfloor=(n-s_{p^2}(n))/(p^2-1)\) and the odd-layer formula, checked for \(p=3,5,7,13\), \(n<5000\) |
| Sharpness audit | [W] The inverse witnesses (`BoundAttained` at weights \(\le D.\mathrm{weight}+x^{42}\), `LeastValuation`, `NearPairs`) do not reach the degree-\(B\) charged pairing or its height-one block of degree \(a\) |
| Note corrections | [✓] SGA 3 Exp. V Thm 4.1 (Gabriel) for the finite flat quotient; Silverman Cor. III.3.5; rationality of \(H\), \(u\) over \(R\). New radii proposition: from \(E(pZ)=pA(E(Z))\), \((p^{k-1}-1)[Z^k]E=[Z^k](A(E)-E)\) with a unit on the left, so \(E\) is integral; \(A\) is integral because the degree-\(1+i(p^2-1)\) coefficient has valuation \(\ge i-1\). Second endpoint via \(Q=f(\varepsilon Z)/\eta\) with \(T(h)/\varepsilon\) integral and \(\varepsilon^p/\eta\) a unit. Sharpness by torsion. Correct, and cleaner than the earlier proof via the pinned scale |

No mathematical error found.

**Verification.** [R] `round123_prime_gear.py` passes at \(13,17,19,23\); the note compiles with no undefined references. Lean workflow re-dispatched by the reviewer on `d0a9796` ([run 46816120257](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46816120257)): build succeeded; `audit_lean_axioms.py` on the raw log: 663 standard-axiom reports; no `sorryAx`. v48 unchanged.

## 2. Classification

- **The local improvement (Decision A) is a counting refinement.** It replaces the coarse bound \(\#\mathrm{DirectionVar}\le fN^3\) by the exact \(fN\binom N2\), a factor \((N-1)/(2N)<\tfrac12\), in a lower-order error term. It is correct and may be stated, but it changes no slope, no deduction and nothing downstream: Rounds 110–111 showed that this part of the budget has a large surplus. "Decision A" should be read in that sense, not as progress on the mechanism.
- **The carry calculation (Decision C) is classical arithmetic.** It is Legendre and Kummer applied to the grouped exponential, and recovers the pinned integrality from the pinned null-frame congruences. As the report states, it does not simplify their proof.
- **Prime Gear.** The serial gear system is the mixed-radix representation, with Legendre's formula as its carry count; this is classical. The author's proposal is correctly recorded as an author-originated insight (entry 450), and the classical status of mixed-radix and carry identities is stated (entry 452).
- **Sharpness question from the Round 122 review.** Answered negatively in the sense of the stopping rule: no pinned theorem settles sharpness of the height-one block at the `Count` interface, so the question remains open rather than being closed by Theorem C.

## 3. Assessment of direction

[I] Rounds 106–123 have produced a coherent reading of the arithmetic of Theorem A (where the zero information enters, why exceptional collisions are covered, where the slack lies) and a reviewed standalone note. Since Round 115, however, each round has yielded results that are correct but classical, reformulations, or refinements of lower-order terms; none has touched the long-order slope or the global remainder. The one open question that could still carry information is whether the long-order charge at the `Count` interface is attained. Settling it would need either a new automorphic witness or an exact computation in a small but faithful model of the charged pairing.

**Recommendation.** Before another research round, either (a) define that small faithful model precisely enough to compute the valuation of \(\langle P_{\rm det},G_{\rm dir}\rangle\) exactly, with a pre-registered criterion, or (b) pause the active round cycle, integrate Rounds 116–123 into the paper (as v49, following the v48 pattern) and keep the standalone note as the preserved output. I would favour (b) unless (a) can be stated concretely first.

## 4. Attribution

Entries 450 (Zeta Cheng, Prime Gear insight), 451 (ChatGPT), 452 (Codex) are correctly separated; entry 453's "review pending" is resolved by entry 454.

## Decision

Approved. Per the PR's instruction, **not merged**; merge awaits the author's explicit authorization. v48 unchanged; T3; S2.
