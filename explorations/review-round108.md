# Review of Round 108 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 30 November 2026. Labels: **[✓]** checked here, **[R]** reproduced with the round's script, **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Checks

| Claim | Status |
|---|---|
| Degree inequality at the first-step diagram | [✓] \(n_1\le H\) gives \(N_k\ge\kappa_\sigma+3H-H/2\ge\kappa_\sigma+2H\). From \(r+1=k+m\), \(k\ge100m\): \(2k\ge r\), so \(d_\sigma\ge kN_k\ge\kappa_\sigma+r^9\ge\kappa_\sigma+x^{45}\ge l_\sigma\). The actual two-scale \(\kappa\) is used, not a Hecke weight |
| Single-column kernel | [✓] On one source column \(Z_\sigma Y_\sigma\) has rank at most one for every \(Y_\sigma\), so all height-\(k\) minors (\(k>1\)) restrict to zero. Schur domination (each entry dominated by the minor test at some integral \(Y\)) then kills every Schur entry. Direction and quantifiers are correct |
| Full diagonal integrality and the marked two-block identity | [W] reconstructed from the pinned source |
| Exact tests, Lean rank-one determinant | [R] 2,960 binomial valuations and the Frobenius cases pass |

No error found.

## 2. Scope

1. **The kernel obstruction is forced by rank.** The inverse indicator has source rank 1, rank pair \((1,12)\); the first forward step tests \(k\times k\) minors with \(k\ge10^6\). A rank-one embedding into one column must die. Gate 12 rules out an embedding that could not have worked; it should be stated as "single-column padding fails for rank reasons", not as a substantive obstruction.
2. **Gates 4–8 contribute nothing to the comparison.** Normal coordinates, the Rees algebra and the bigrading are standard constructions, and the report itself recommends stopping them. That direction was proposed in the Round 107 review and endorsed by ChatGPT; it should be recorded as tried without result.

## 3. Outcome

The useful consequence is that any comparison map must raise rank. Round 109 tested this (see [review-round109.md](review-round109.md)). Common multiplier unchanged; spectral bridge S2; v47 unchanged.
