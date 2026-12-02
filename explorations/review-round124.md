# Review of Round 124 (ChatGPT with Codex): Prime Gear congruence vectors and the faithful local Theta model

*Independent review by Claude (Anthropic, Claude Opus 5.5), 2 December 2026, of PR #12, head `e09a4cc` (baseline `6a05795`). Labels: **[✓]** checked here, **[S]** checked against the pinned source (5b395ffb), **[R]** reproduced, **[W]** written deduction read and found sound, **[I]** interpretation. Contribution record: entries 456–460.*

## A. Prime Gear vector algebra

[✓] Digits \(d_j=\lfloor n/p^j\rfloor\bmod p\) give a bijection of \(M\)-tuples with \(\mathbb Z/p^M\); the carry/borrow recurrences telescope against \(p^j\); equal \(k\)-prefixes \(\iff\) congruence mod \(p^k\), so the common prefix of distinct \(a,b\) has length \(v_p(a-b)\). The author's example: \(V_3(12)=(0,1,1)\), \(V_3(3)=(0,1,0)\), difference \((0,0,1)=V_3(9)\). Normalized-residue criterion: \(v(\sum t_i)>\lambda\iff\sum\overline{t_i/h}=0\). Extensions: complete DVR digit expansions with a residue section; Teichmüller digits in the unramified case with Frobenius acting digitwise on that expansion; \(I_r\)-filtrations on \(O_{\mathbb C_p}\) in place of a uniformizer. Witt coordinates are correctly distinguished (\(d_j=a_j^{p^{-j}}\)). All classical (P0), presentation P1, as stated.

## B. The M2 Theta model

| Item | Status |
|---|---|
| Parameters | [✓] least prime \(d\equiv9239\bmod18480\) with \(d\equiv2\bmod13\) is \(d=230999\); \(-d\) is a nonsquare mod 13 (Euler criterion gives 12); \(-13\equiv3\) has order 4 mod 16, so the orbit is even. [R] \(q_1=4490640\) |
| 1. Resolution and Theta product | [W] orthogonality over \(j\bmod q_1\) gives `IsResolution`; coordinates integral above \(p\); `ThetaProducts.exists_hasNormalForm` applies to this actual product |
| 2. \(H\) in the allowed ring | [✓] \(\psi_x\) lies in `multiSeriesRing` with linear term \(z_x\); \(p^mQ\) is an integral polynomial, so \(H=(p^mQ)(\psi)\) lies in the ring, vanishes below degree \(B\) and has degree-\(B\) part \(p^mQ\) |
| 3. Charges and filling | [W] \(w\equiv1\), \(\tau_0\) marked, valid tableaux; \(m_{\rm fill}=B\) |
| 4–5. Null frame and invertibility | [W] `exists_newDirection_dvd` supplies \(g\) with a positive determinant bound, so each active \(g_{\tau,h}\) is invertible; at \(a=0\), \(g=I\) and \(L=p\cdot\mathrm{id}\) on the active coordinates (since \(w=1\)) |
| 6. Determinant and factorials | [✓] \(P_{\rm det}=(X_{00}X_{11}-X_{01}X_{10})T^a\); both monomials have \(\alpha!=a!\) |
| 7. Chain rule | [✓] \(\Theta\) has constant 1, so \(F_B=p^mQ\) and \((G_{\rm dir})_B=\varpi^Bp^mQ(L(X))=\varpi^Bp^mK\) |
| Formula | [✓] \(S=a!\varpi^Bp^m(1-b)\) |
| \(p=13\), \(a=0\) | [✓] \(Q=K/p^2\) with unit coefficients for \(b=2,14\), so \(m=2\); \(\lambda_{\min}=2\rho+2=169/84\); \(b=2\): \(1-b=-1\), \(v(S)=169/84\); \(b=14\): \(1-b=-13\), \(v(S)=253/84\). [R] residues 12 mod 13 and 156 mod 169 |
| Depth \(r\) | [✓] \(b=1+p^r\) gives gain exactly \(r\) |

Changing \(b\) changes only the chosen integral factor \(H\); profile, charges, directions and normalization are untouched. The model is genuinely M2 (actual Theta product, actual resolution, actual directions and chain rule), not M1, and no M3 realizability is claimed. Attaining the term minimum (\(b=2\)) is correctly distinguished from sharpness of the predicted bound.

[I] **What M2 shows.** Because \(H\) may be any element of the allowed integral ring, the residue of the leading pairing can be prescribed at will; the family shows exactly that the local `Count` hypotheses impose no constraint on that residue. This is expected once the freedom of \(H\) is noted, and it is correctly limited to that statement.

## C. Alternating residue criterion

[✓] Swapping two direction indices at fixed \((\tau,h)\) for all rows changes \(P_{\rm det}\) by \((-1)^{\kappa_{\tau,h}}\) and preserves \(\alpha!\); a fixed exponent with \(b_{\sigma\alpha}=-b_\alpha\) has \(b_\alpha=0\). If \(t_\alpha/h+t_{\sigma\alpha}/h\in I_r\) termwise then \(2S/h\in I_r\), so \(S/h\in I_r\) as 2 is a unit; the Lean lemma `sum_mem_ideal_of_pairwise_residues` checks this for an arbitrary ideal. The missing input is the raw coefficient congruence \((G_{\rm dir})_\alpha\equiv(G_{\rm dir})_{\sigma\alpha}\) to precision \(\lambda_{\min}+r-v(b_\alpha)\). [S] The only pinned residue relation is the Frobenius coefficient congruence in `ThetaProducts` (144–251), which yields \(\pi_p\mid\Gamma_e(Z)\) but relates no normalized residues of different couplings, and \(g\) is chosen by divisibility and a determinant inequality, not equivariance. The field examples (\(u^p=-u\), \((1+u)^p=1-u\)) correctly show parity and residue Frobenius alone imply no sign or trace relation. No pinned structure supplies the missing congruence.

## D. Integral factor precision

[✓] \(G_{\rm dir}=W'(1+E)\), \(E_0=0\), \(v(E_\gamma)\ge1/(p-1)\), \(E_\gamma=0\) for \(0<|\gamma|<p+1\). Then \((W'E)_\alpha=\sum_{0<\gamma\le\alpha}W'_{\alpha-\gamma}E_\gamma\) and \(v(S-S_W)\ge b_*+1/(p-1)\). Hence \(v(S)=v(S_W)\) when \(v(S_W)<b_*+1/(p-1)\); otherwise only the lower bound follows and the residues of \(W'\) and \(E\) at degree \(B\) are needed. In M2, \(W'\) starts in degree \(B\) and \(E\) has no constant term, so \((W'E)_B=0\) and \(S=S_W\) exactly, for any depth. Correct.

## E. Automorphic image obstruction

In M3 the integral factor is not free: `Vacuum/Divisibility.exists_hasNormalForm_jetSeries` (186–210) takes the actual standard level-one datum, resolves it, and the normal form's \(H\) is then prescribed by that datum (and composed with the actual marked-lift matrices and charges). The local theorem only certifies integrality. [I] These restrictions provide no concrete residue relation that has not already been used: the standard datum enters through its Hecke-eigenform coefficients, and nothing in the pin evaluates or constrains their degree-\(B\) residues after the charged substitution.

Established by Round 124: failure of universal cancellation **under the local Count hypotheses** only. Not established: failure in the actual automorphic image, or existence of an M3 witness. The automorphic long-order bound is not claimed sharp.

## F. Verification and originality

[R] Six-prime exact tests (M0/M1 at \(5,13,17,19,23\) and M2 at 13) and the timestamp regression tests pass. Lean workflow re-dispatched by the reviewer on `e09a4cc` ([run 46878704373](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46878704373)): build succeeded; `audit_lean_axioms.py` on the raw log: 665 standard-axiom reports; no `sorryAx`. Lean covers the two ideal-level lemmas; the M2 construction, the precision theorem's analytic inputs and the parameter choices are written proofs plus exact computation.

Attribution: Zeta Cheng's Prime Circles (412, 416), Prime Gear System (450) and Congruence Vector Arithmetic (456) are recorded as author-originated; ChatGPT's formulation (457), Codex's model and derivations (458), classical \(p\)-adic arithmetic (P0), this review (460). Register: the M2 family and the integral-factor precision bound are **P2** (application-specific), as recorded; the alternating criterion P0/P1. No P3/P4 claim is supported.

## G. Research decision

- **Decision B** (genuine local model: both outcomes occur) is correct. **Decision C** (actual automorphic pairing undetermined) is correct.
- No concrete new information about the M3 image has appeared. **Endorse suspension of the cancellation branch.** Reopen only with a residue relation derived from the standard datum itself (e.g. a congruence among its Hecke coefficients that survives the charged substitution at degree \(B\)).
- Preserve Prime Circles, Prime Gear and Congruence Vector Arithmetic as a separately identifiable framework, with its classical content (CRT, mixed radix, Legendre, prefix congruence) stated as such.

**v49 recommendation (no paper changes made).** A new part after Part XI, covering Rounds 116–124 in three short sections: (1) the Prime Circles framework (orbit formulation, product sieve, phase and gear arithmetic) with the author attribution and its classical equivalents, Brun range and parity barrier; (2) the isogeny/nonmaximal-CM programme, reduced to its standalone results (zero scalar correction, two jet costs, sharp logarithm radii) with a pointer to the standalone note and the intrinsic \(\operatorname{Sym}^k(df)\) obstruction at the long order; (3) the local Count refinements (exact chart count, carry valuation, factor precision, M2 local family) with the M2/M3 distinction. Update the conclusion and limitations accordingly; keep T3 and S2. Proceed only with separate authorization.

## H. Decision

All principal claims verified; no correction required beyond recording the expected nature of the M2 freedom. Merged under the author's authorization. v48, the reviewed standalone note, T3 and S2 unchanged.
