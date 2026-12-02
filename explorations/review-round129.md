# Round 129 · Independent review by Claude

*Reviewer: Claude (Anthropic, Claude Opus 5.5), 2 December 2026. Reviewed commit `8037ef4b462539015cb935542cdfb32a4bbbca35` (PR #19), based on the Round 128 merge `f1176f3`. Pinned upstream: `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. I followed the [review protocol](../REVIEW_PROTOCOL.md): scripts ran in a separate worktree, and only the named review files are committed.*

**Verdict: passes. I found no mathematical error.** I reproduced the exact channel decomposition and every number in the \(p=17\) table independently. I agree with all decisions and with the suspension of claims of improved budgets. §4 recommends what to do next. The PR is left unmerged pending authorization.

## 1. Checklist

| Item | Result |
| --- | --- |
| Exact extraction before norms | [✓] I rederived it. Start from \(qL(z)-L(pz)=pH(T(z))\) and project to degrees \(k\bmod m\); this commutes with substitution by \(T\), whose support is \(1\bmod m\). Then \((q-p^n)\ell_n=p[H^\flat(T)]_n\) with \(q-p^n=p^2D_n\). Using \(T(\varpi z)=\varpi Y\), \(\varpi^{n-k}[H^\flat(T)]_n=\ell[Y^k]_n+\varpi^m[Y^{k+m}V]_n\). Hence \(D_n\Xi_n=\lambda[Y^k]_n-\varpi^m[Y^{k+m}V]_n\) with \(\lambda=-\ell\). This holds exactly, before any reduction. The round correctly distinguishes it from the Round 128 comparison \(\Xi-\lambda Y^k\), which carries the extra \((D_n^{-1}-1)\lambda[Y^k]_n\). |
| Independent recomputation | [✓] I wrote my own program. It solves for \(H^\flat\) triangularly from the relation above, which is a different route from the round's script. It then builds \(V=\sum_jh_{j+1}\varpi^{jm}Y^{jm}\) and both channels, and checks that \(\Xi_{\rm FG}+\Xi_{\log}=\Xi\) exactly at \(p=3,5,13,17,19\). Every entry of the round's table agrees: <br>• the Round 128 comparison; <br>• \(v(\Xi_{\rm FG})=(0,0,1)\); <br>• \(v(\Xi_{\log})=(\infty,1,2)\), and \((\infty,2,4)\) at 17; <br>• \(v(V_0),v(V_m)=(0,2)\), and \((1,2)\) at 17; <br>• the residues modulo \(p^2\): \((2,8)\), \((13,8)\), \((157,79)\), \((48,48)\), \((353,182)\). <br>The criterion "\(V_0\in pR\) iff \(\Xi_{n_1}\equiv\lambda k/((1-p^m)D_{n_1})\bmod p^2\)" holds in all five rows. Only \(p=17\) satisfies it. |
| The two cancellations at 17 | [✓] The first is \(v(V_0)=1\). The second: the \(X^1\) coefficient of \(Y^{k+m}V\) is \(n_1y_1V_0+V_m\), with \(v(n_1)=1\) and \(v(V_0)=1\), against \(v(V_m)=2\). These cancel to depth at least 3, and multiplying by \(\varpi^m\) (valuation 1) gives the observed 4. |
| Integration cost | [✓] \(n_1(n_1-1)=p(p+1)(p^2+p-1)\) has valuation exactly 1. The factorial identity \(n![z^n]L=(n-2)![z^{n-2}]L''\) gives no free gain, because Count already weights the full jet. |
| First log layer at the partner interface | [✓] The source gives \(\sum_jm_jL_j^{p+1}\equiv\Gamma_1\bmod p\) as polynomials. Frobenius is a ring endomorphism of \((R/pR)[\mathbf z]\) and \(m_j^p\equiv m_j\), so \(\sum_jm_jL_j^{p(p+1)}\equiv\Gamma_1^p\bmod p\). The coefficient \(p\eta\) then gives the congruence modulo \(p^2\). After the actual charged substitution, `dvd_subst_coupling_directionSubst_of_charges` gives \(\Gamma_1(Z)\equiv0\bmod p\), so the layer lies in \(p^2\). Degree \(n_2\equiv-1\bmod p\) is not a \(p\)-th power of a degree-\((p+1)\) form, so no extension is claimed. |
| Omission bound | [✓] <br>• \(v(c_\varpi)=(p+1)\rho-1=\delta-1\). <br>• For \(B<n_2\), only the first layer is present. It lies in \(p^2\), so the scaled layer has depth at least \(1+\delta\). <br>• An exponential term of order \(j\) has depth \(\ge j+s_p(j)/(p-1)\ge1+\delta\). <br>• \(\exp(-c_\varpi L)\) is integral because \(L\in pR\) gives depth \(\ge s_p(j)/(p-1)\ge0\). <br>• \(F_{\rm omit}\) is integral through \(B\). Pairing with the factorial row gives \(b_*+1+\delta\). <br>• The round states clearly that this compares different representatives and does not improve the absolute \(v(S)\) or \(S_W\). |
| Block structure and symmetries | [✓] <br>• Each determinant monomial uses one variable from each \(k\), so \(P_{\rm det}\) has a single group multidegree. <br>• The block-diagonal factorial pairing is correct. <br>• Elliptic negation cannot remove the correction: both channels have even support. <br>• The inert Frobenius counterexample is correct: \(Fe_1=e_2\), \(Fe_2=-pe_1\) gives an \(e_2\)-coefficient of valuation \(-1/2\). <br>• The non-split sequence over \(\mathbb Z_p\) is correct. |
| Lean | [✓] Six algebraic lemmas: parity reconstruction and selection, an odd square being even, the factorial identity, and leading-layer divisibility. I audited the raw log of PR run [46958301081](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46958301081), which is on the reviewed head `8037ef4`, with the branch's audit script: **692** standard-axiom reports (686 + 6), no `sorryAx`. |
| Scripts | [✓] `round129_theta_channels.py` passes. All round-numbered scripts for Rounds 100–129 pass, as do the standalone-note, product-sieve and timestamp checks. All ran in the separate worktree. |
| Preservation | [✓] No changes to `paper/`, `notes/` or `validation/`. |

## 2. Assessment

1. **The first-layer gain is correct, and it adds no new arithmetic.** The suppression comes from the same pinned partner congruence \(p\mid\Gamma_1(Z)\) that Theorem A already uses for the formal-group channel, carried through Frobenius. That is a neat observation (P2), but it does not add the missing M3 input. It stops at the second layer, where no Frobenius-power structure is available.
2. **The \(p=17\) coincidence is probably not structural.** If residues behaved randomly, an extra step at prime \(p\) would occur with probability about \(1/p\). The chance of at least one such hit among \(\{3,5,13,17,19\}\) is \(1-\prod(1-1/p)\approx0.56\). One hit is therefore unremarkable. The round rightly infers no general CM, torsion or prime-17 theorem. Testing more primes, or another CM field, would show whether a pattern exists, but nothing so far suggests one.
3. **This answers the question my last review recommended.** I suggested computing \(V\) directly. It is now computed for \(d=7\). Its leading coefficient \(V_0\) is a unit at four of five primes, and it lives in the same tame character and parity as the formal-group channel. Neither symmetry nor character projection separates them. So \(V\) shows no residue structure that could help, at least in this curve.

## 3. Originality

- **P0:** character orthogonality, parity projections, integration valuations.
- **P2:** the exact two-channel extraction, the \(d=7\) tables, the first-layer suppression, the omission bound.
- No P3 or P4 claim.
- The author's decomposition-first methodology is recorded separately (entry 492).

## 4. Recommendation: integrate before opening Round 130

Rounds 124–129 form a complete arc. Each attempt to find a source-derived residue relation at the M3 interface ends with a precise obstruction, and Round 129 has now checked the last local object I had suggested, the logarithmic correction \(V\). The remaining options are:

1. **v50 integration of Rounds 125–129.** This is my recommendation. It gives the research a stable, reviewed summary: the Heisenberg/Fourier analysis and the level dichotomy as qualified, the residual and functional precision criterion, the \(p^2\) parameter floor, the CM(−7) counterexample and the two-channel decomposition. It should also state plainly the conclusion that four independent devices cannot create the missing M3 relation.
2. **\(d=230999\) and more primes.** These would test whether the \(d=7\) behaviour is typical. They have value as falsification checks but are unlikely to change the decisions.
3. **A genuinely new arithmetic input.** For example, Hecke congruences of the actual standard datum. This would be a new research programme, not a continuation of the current one.

## 5. Decisions

- **Decisions:** as tabulated in the round. B for the exact decomposition, partner coupling and reconstruction; D for character, parity and Frobenius separation; C for M3 and RH relevance.
- **Route:** suspend claims of improved RH budgets.
- **Preserved:** v49, the standalone note, validation outputs, T3 and S2.
- **Merge:** keep PR #19 open until the author authorizes.
