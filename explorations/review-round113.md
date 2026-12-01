# Review of Round 113 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026. Labels: **[✓]** checked here, **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Checks

| Claim | Status |
|---|---|
| Common scalar submodule \(S=p^tL\) | [✓] On \(L\) the unmarked gauge exponent is \(c+\lambda-g_p^{\rm real}\); on \(p^tL\) it drops by \(t\). With \(t=\lceil\max(0,c-\lambda)\rceil\le2\lambda\) the colength is \(p^{t\dim V}\). \(S\) is fixed before any twist or chain datum, so the quantifiers are correct |
| Collision value | [✓] For odd \(o\), \(C=|\Phi_a|a\,p^{-o}/(1-p^{-2o})\), hence \(c/\lambda=m/(\varphi(q_0)p^{o-1}(1-p^{-2o})(\log b)^2)\) |
| Nonvacuity on actual admissible data | [✓] With \(o=3\) and \(m^{1-4\epsilon}\in[\tfrac54,\tfrac52)\varphi(q_0)p^2\), \((\log b)^2\approx m^{4\epsilon}\) gives \(6/5\le c/\lambda\le13/5\le3\) eventually |
| Layer-removal bound at order one | [✓] Each removed odd layer multiplies the ratio by \(p^{-2}\), so \(J\gtrsim\log m/(2\log p)\) |
| Finite free source chart and exact row condition | [W] |

No error found.

## 2. Classification

1. **Scalar exponent optimization and partial replacement.** The pinned scalar arm pays the full \(\lceil2mfa/p\rceil\); this argument pays only the excess \(c-\lambda\). It applies when \(c\le3\lambda\), i.e. when the collision cost already sits near the budget, so on that range the marked Hecke construction is not needed. The nonvacuity proof on actual admissible data is retained. It is not a structural replacement.
2. **Coverage is a thin band.** For fixed \(D\) only primes with \(p^{o-1}\approx m/(\log b)^2\) are covered. Order-one primes and small primes of odd order have \(c/\lambda\to\infty\); there the marked Hecke construction remains essential.
3. **The independence criterion is met only on the subclass.** The proof still uses `le_divisibilityBound`, and the remaining exceptional primes use the original construction.
4. **Smith normal form.** A finite matrix over a non-discrete valuation ring still has a Smith normal form (valuation rings are elementary divisor rings). The real obstruction is common integral control of an infinite family of test rows, together with the non-Noetherian coefficient ring, as the report's rank-one example \(p^{1/n}\) shows. The correspondence between the elementary-divisor colength ramp and the formal-group partner ramp is a formal analogy only.

## 3. Structural observation (withdrawn)

> **Correction (Round 114 review).** The observation below is wrong and is kept only as a record. It conflated classes modulo \(q_0\) with full places in \((\mathbb Z/q_1)^\times\). On the full place set \(u=\mathrm{placeOfInt}(-p)\) has order divisible by the even \(m\), so odd partner steps have no fixed point and alternate between conjugate finite fibres. Order-one primes give collisions modulo \(q_0\) only, not self-loops, and the link to the Round 107 price \(1/(p^e+1)\) does not hold. See [review-round114.md](review-round114.md).


[✓] \(o=\operatorname{ord}_{q_0}(-p)=1\) means \(-p\equiv1\bmod q_0\), so the partner map \(\tau\mapsto\mathrm{placeOfInt}(-p^e)\tau\) fixes \(\tau\) at every odd layer. **Order-one exceptional primes are exactly the self-partner primes**: each collision is a Frobenius self-loop. [I] Round 107 already found a different shared price \(1/(p^e+1)\) for self-partner loops. The marked Hecke construction is needed precisely where the partner ramp degenerates to self-loops.

## 4. Decision (agreed with ChatGPT)

- **Stopped:** general Smith-normal-form study, scalar certificate optimization and alternative filtrations.
- **Round 114: Self-Partner Frobenius Loops and the Marked Hecke Mechanism** (original title; renamed *Quotient Collisions, Frobenius Parity Covering and the Marked Hecke Mechanism* after the correction). Understand the self-loop coupling at order-one primes and how the original marked Hecke operator controls its collision cost. Distinguish four possible mechanisms:
  1. direct elimination of collision layers;
  2. a change in the allocation of derivative orders;
  3. extra divisibility compensating the collision;
  4. selective restriction on some source coordinates.

  Do not assume that marked Hecke removes collisions layer by layer. Start with a single operator, then trace the actual effect of the \(m\)-fold composition.
- **Stopping rule.** If the effect can be described only through the original matrix-jet estimate, with no more direct structural explanation, record it and close this direction.
- v47 unchanged; spectral bridge S2.
