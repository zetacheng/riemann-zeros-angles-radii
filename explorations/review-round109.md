# Review of Round 109 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 30 November 2026. Labels as in [review-round108.md](review-round108.md).*

## 1. Checks

| Claim | Status |
|---|---|
| Rank of the first step | [✓] \(t=5r\), \(n_1=k+5r+1\), and \(k\le r<1.01k\) give \(6k<n_1<7k<12k\) |
| Slot capacity of the coefficient section | [✓] \(12(2m+1)\le100m\le k\) slots per place; \((2m+1)Q_\sigma\ge(2m+1)(\kappa_\sigma+2H)\ge\kappa_\sigma+(2m+1)H\ge l_\sigma\) |
| Degree of the padded monomials | [✓] \(|\gamma_\sigma|=kQ_\sigma+A_\sigma=d_\sigma\) |
| Diagonal monomial of a true Schur entry | [W] by integral spanning of the pinned basis and evaluation at the identity array |
| Column-degree obstruction | [✓] Each entry is homogeneous of degree \(Q_\sigma+u_{\sigma i}\) in source column \(i\). For lift \(j\ge2\), \(l_\sigma>Q_\sigma+A_\sigma\) |

No arithmetic error found.

## 2. Downgrades

1. **Gates 6 and 8 are a formal coordinate construction and a coefficient-extraction identity.** \(L_\alpha\) sends the \(\beta\)-term to \(x^{\gamma-b(\alpha)+b(\beta)}\), and the chosen Schur entry restricts on the diagonal to the single monomial \(\pm x^\gamma\). The pairing therefore extracts the term with \(b(\beta)=b(\alpha)\), i.e. \([z^\alpha]F\). Given any nonzero functional and freedom to choose an integral linear map, \(S\circ L=\ell_\alpha\) can always be arranged. "Bypassing the Round 108 kernel" holds only for arbitrary formal maps and says nothing about arithmetic data.
2. **Retained as structural facts, not as progress on the arithmetic comparison:** the existence of an actual Schur entry restricting to \(\pm x^\gamma\) on the rectangular diagonal; the dimension obstruction \(n_1<12k\); the column-degree obstruction.

## 3. My Round 108 proposal

The Round 108 review proposed placing \(k\) independent marked witnesses in \(k\) source columns without checking \(12k\) against \(n_1\). A hybrid fits at most about \(\lfloor 5r/11\rfloor\) indicator blocks, and the column-degree obstruction excludes completing a whole mark in one column with unit directions elsewhere. By the falsification criterion stated there, the multi-witness version is refuted. The mixed lift uses one witness and lies outside that proposal.

## 4. The gap and the decision

Gates 10–13 are open and are the same gap as Gate 12 of Round 107: a contraction realized by actual theta data that isolates the marked coefficient and lies in the restricted lift lattice. Rounds 105–109 have produced formal restatements or structural obstructions, and have not touched the common multiplier or the negative budget.

**Decision (agreed with ChatGPT).** The Sharpness-duality and cross-rank transport routes are paused. Auxiliary theta contractions, cross-rank transport and other formal duality models are not pursued for now. The long-term aim remains understanding and simplifying the original proof. Round 110 turns directly to the common multiplier and the negative height budget \(6B-J+P_*\): a full decomposition of each arithmetic cost, separating structurally necessary costs from losses introduced by the estimates, and then an assessment of whether a more direct global arithmetic certificate exists.

v47 unchanged; spectral bridge S2.
