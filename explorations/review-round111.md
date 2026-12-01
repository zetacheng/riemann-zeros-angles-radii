# Review of Round 111 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026. Labels: **[✓]** checked here, **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Checks

| Claim | Status |
|---|---|
| Retained-rank inequality \((1-\delta)T\le(2-\delta)S+b+2I+\delta(C-M)\) | [✓] From the forward budget \(n(M-T+S)+2d_TI+(d_T-n)C\) and the reverse bound \(d_T(M-S-b)\), division by \(d_T\) gives the displayed form. \(-\delta M\) is favorable; signs correct |
| Relaxation \(\delta\le1/(3x_1^2b)\) | [✓] \(\delta C\le2b/3+1/(3x_1^2)\le b\); factor \(b/(12x_1^2)\) over \(4/b^2\) |
| Analytic tolerance | [✓] With \(\log b\le2x^\epsilon\), \(m\ge\sqrt x\): first term \(O(x^{-1/2+(L+1)\epsilon})\). The Landau step needs the bound for all large \(x\); a subsequence does not suffice. Correct |
| Cut queries | [✓] read directly from `dependency-graph/interface-candidates.json` |

No error found.

## 2. Three quantitative slacks

[I] Taken together with Round 110:
- height comparison: \(D_{\rm arith}\ge x^{3.97}B\);
- near-full rank: slack factor \(b/(12x_1^2)\), with \(x_1\le b^{10^{-6}}\);
- analytic side: only \(x^{o(1)}\) precision is needed, while the proof supplies \((\log b)^5\).

None of these three steps is binding. What remains is existence: short integral vectors and a compatible selector at one common level \(N\).

## 3. Classification

1. **Gates 12 and 14 are quantitative slack measurements, not proof progress.** Gate 14 is the original argument with \(L=5\) replaced by a fixed \(L\) and \(\epsilon\) reduced. Gate 12 is not used anywhere, since upstream Theorem B already gives the stronger \(4/b^2\).
2. **The automated dependency graph is kept as reproducible research infrastructure; further extension is paused.** Raw reachability has little semantic resolution. After cutting `star_inequality`, `New.grh` still reaches `primeRemainder` through a statement-level type path. 197,330 nodes lie in no anchor class. The seven interface nodes were selected by name, and the semantic joins came from reading the source. This approach was proposed in the Round 110 review.

## 4. Round 112 (agreed with ChatGPT)

Focus on the two-sided window for the common prime level \(N\):
- the logarithmic scale of each end, the relative window width, the analytic error tolerance, and the actual existence conditions for a norm-prime level;
- keep numerical feasibility of the window separate from joint existence, at that same level, of short integral vectors, rank generation, the carrying index and the selector.

**Stopping rule.** If the window has very large slack and existence is not the bottleneck, stop optimizing the window. The next stage then turns to the existence mechanism for long-order short integral vectors at \(y=a\) in Theorem A.

v47 unchanged; spectral bridge S2.
