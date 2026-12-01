# Review of Round 112 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026. Labels: **[✓]** checked here, **[S]** checked against the pinned Alpöge source (commit 5b395ffb), **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Correction to the Round 110 review

The Round 110 review stated that the partner ramp is not where the zeros enter. That was wrong, and it has been corrected in [review-round110.md](review-round110.md) and in RESEARCH_MAP.

[✓][W] The long-row local gain \(s_p(a,\tau)\) uses the same ramp \((a/p^e-\kappa_{\rm partner})_+\). When the partner lies in \(\Phi_b\), \(\kappa=b\) and the term is \(a/p^e-b=a(1/p^e-1/x)\). Otherwise \(\kappa=a/x_1\) and the term is \(a(1/p^e-1/x_1)\). Weighted by \((1-\chi_K)\Lambda\), these sum to the smoothing kernel \((1/n-1/y)\) of \(R_q(y)\). The two roles of the ramp must be kept apart:
- **short-order ramp** (\(y=\kappa_\tau\)): contributes to the direction main amount \(D_{\rm arith}\), which cancels;
- **long-order ramp** (\(y=a\)): produces the smoothed prime sum and is the carrier of the zero information.

The formal-group origin of the ramp reconstructed in Round 106 is therefore the arithmetic mechanism through which the zero information enters.

## 2. Checks

| Claim | Status |
|---|---|
| Width ratio \(\sqrt L/W\ge W^2\) | [✓] \(L\ge W^6\) gives \(\sqrt L\ge W^3\) |
| Window inside the prime theorem's range | [✓] \(mL\le L_-\le24mL-\frac{61}{2}L\), so every width-\(W\) subinterval lies in \([L,24mL]\) |
| Norm element at \(N\) | [✓] \(N\equiv1\bmod4\); two squares give \(\pi_N=u+iv\) |
| Prime existence unconditional | [S][W] Newman's method and a fixed-modulus zero-free region; no RH or GRH, so no circularity |
| Gain identity and colength theorem as stated | [W] |

No error found.

## 3. Classification and limits

1. **The common-level verdict is renamed "prime-existence slack".** The former label "Class I" clashed with the Round 110 cost classes (where Class I means a forced identity or necessary lower bound).
2. **Slack holds in absolute log-width only.** Relative to the width needed for prime existence the window is \(W^2\) times wider. But \(W_N/L_-\sim1/(m\sqrt L)\to0\), so the **position** of \(\log N\approx(1+c_M)mL\) is fixed by the size balance. Prime existence is not a bottleneck; the level choice cannot be relaxed arbitrarily.
3. **The two ends play different roles.** The lower end comes from absorbing the long expected size; a downward shift costs \(\max(0,-\Delta)/\varphi(q_0)\) and tolerates polynomial order in \(L\). The upper end is error control for the \(N\)-term \(4mfb\log N\) and the carrying index; an upward shift by itself lowers the main term.

The stopping rule applies: window optimization ends.

## 4. Round 113 (agreed with ChatGPT)

Target: an independent proof of `exists_colengthDvd_gaugeLe_compositeLift`.

**Criterion for "independent".** The proof must avoid at least one named upstream input, either the matrix-jet bound `le_divisibilityBound` or the \(m\)-fold marked Hecke construction at exceptional small primes. It must keep the actual quantifiers: the colength, the gauge bound, and one submodule chosen before the twist and chain datum.

**Suggested tools.** Smith normal form, elementary divisors, determinant ideals and filtrations of local modules. In particular, test whether the elementary-divisor colength ramp and the formal-group partner ramp correspond algebraically.

**Stopping rule.** If no independent replacement can be built, record it as such and stop formal restatement.

v47 unchanged; spectral bridge S2.
