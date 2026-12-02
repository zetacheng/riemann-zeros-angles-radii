# Review of Round 122 (ChatGPT with Codex): p-adic local flattening, recovery costs and the standalone note

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026, of PR #10, final head `73147b8` (baseline `1984d2c`). Labels: **[✓]** checked here, **[R]** reproduced, **[W]** written deduction read and found sound, **[I]** interpretation. Contribution record: entries 444–449.*

## A. Mathematical verification

| Item | Status |
|---|---|
| 1. Scaling and Newton bounds | [✓] \(\eta^{-1}q(\varepsilon Z)\) has coefficient valuations \(v(a_k)+kr-s\). The kernel Newton polygon gives \(v(a_k)\ge(p-k)h\) for \(1\le k\le p\) with \(h=d/(p-1)\) (\(h_f=\rho\), \(h_g=p\rho\)), so the Gauss valuation is \(\min\{d+r,pr\}\) |
| 2. Directional defects | [✓] Kummer: \(\min_{0<j<k}v_p\binom kj\) is 1 for \(k=p^e\) and 0 otherwise. Absolute versus relative precision differ by \(d\). The sharp example: a unit \(c\) with residue outside \(\mathbb F_p\) has \(c^p-c\) a unit, giving degree-\(p\) defect \((p-1)(r-h)\) |
| 3. Asymmetric thresholds | [✓] With \(\eta=a_1\varepsilon\), integrality \(\iff d+r\le pr\iff r\ge h\); natural pairs \((\rho,p\rho)\), \((p\rho,p^2\rho)\). [R] \(p=13\): \((1,13)/168\) |
| 4. Logarithm radii | [✓] At the maximal end, the pinned \(\varpi^{-1}T(\varpi z)\) (valuation \(\rho\), linear coefficient 1) is the scaled inverse logarithm; for Lubin–Tate over \(K_p\) the log has \(v(b_{p^{2n}})=-n\le-(p^{2n}-1)\rho\), with equality at \(n=1\). Transfer: \(L_{1,\eta}(\eta^{-1}f(\varepsilon Z))=L_{0,\varepsilon}(Z)\) with the middle map strict integral with integral inverse at the threshold. Sharpness: for \(r<h_i\) a nonzero kernel point lies in the open scaled disc and an injective homomorphism would kill it. At \(F_1\) the binding torsion point is the one of largest valuation, \(p\rho\) (points of \(F_1[p]\) outside \(\ker g\) have the smaller valuation \(\rho/p\)), so \(h_1=p\rho\) is right. The text keeps formal integrality at the boundary separate from closed-disc convergence above it |
| 5. No free gain | [✓] \(A_{r,s}=S_\varepsilon AS_\eta^{-1}\); restoring the original modules returns \(A\) entry by entry. This is invariance under change of basis and concerns only restoration to the original lattice, as stated |
| 6. Approximate descent | [✓] the induced map exists iff \(Q(K_1)\subseteq K_0+I_NL_0\); the \(Z-X-Y\) model reaches L2 exactly when \(N\le\delta_{q,\le M}(r)\). L3 (actual pinned \(W_1\)) is not established |
| 7. Reserve perturbation | [✓] \((A+E)(V)+K=A(V)+K\) if \(E(V)\subseteq K\); the gauge counterexample \(E=\pi^J\) shows images can agree while the gauge fails. Colength and gauge correctly separated |
| 8. Composition | [✓] telescoping with submultiplicativity; integral factors keep the error precision under repetition |
| 9. Precision at point of use | [W] matches the pinned `Count`, `IsMarked.ω_ofSplitPlaces_mem_raises` and the late full-mark gauge; no common \(N\) or loss \(t\) is claimed |
| 10. Decision C | Justified for pure rescaling; charged feasibility remains structurally unresolved |

## B. Post-review amendment

- **11.** [✓] \(\operatorname{gr}^k(q^*)=\operatorname{Sym}^k(dq)\), so recovering a matched primitive degree-\(k\) symbol costs exactly \(kd_q\). The text says this is a cost for that recovery, not a lower bound on charged relative colength.
- **12.** [✓] \(\langle P,G\rangle=\sum_\alpha P_\alpha\alpha!G_\alpha\); only \(\alpha\) with \(v(P_\alpha\alpha!)<N\) matter modulo \(I_N\), sharp on the ambient series via \(G=X^\alpha\). At \(\tau\in\Phi_a\) the height-one factors are \(a\) linear single variables, so every monomial of \(P\) has degree \(a\) in that block. The ambient witness is explicitly not treated as an automorphic-image witness.
- **13.** [✓] \(O_1=\mathrm{red}^{-1}(\mathbb F_p)\). A common scalar exists iff all ratios \(u_a=x_a/x_0\) lie in \(K_p\); minimal valuation \(j-t\) with \(j=\lceil t\rceil\), raised to 1 if a residue lies outside \(\mathbb F_p\). Torsion factor \(\varpi\) has valuation \(\rho\notin\mathbb Z\) and cannot be cleared by integer powers of \(p\). [✓] \(p=13\), \(u^2=6\): 6 is a nonsquare mod 13; correction \(1\), or \(1-1/168\) with \(\varpi\). Also [✓] \(X^qY-XY^q\) vanishes on \(\mathbb F_q^2\).
- **14.** [✓] The row \((1,u)\), \(u\notin K_p\), defeats descent from the universal hypotheses of `exists_newDirection_dvd`. Its scope is correctly limited: no actual automorphic representative is exhibited.
- **15.** The broader isogeny-transport branch should stay suspended. No mechanism has been found that preserves the long-order information at lower cost.

## C. Standalone note

**Assessment.** Mathematically correct and readable without the RH history. An arithmetic geometer could reproduce every statement from the note and its script. Checked:
- Teichmüller averaging gives (1): degrees \(\equiv1\bmod(p^2-1)\), unit coefficient at \(p^2\) by height two.
- Endomorphism order \(\mathbb Z+p\mathcal O_K\).
- Normalization: \((x+e)^3+A(x+e)+B=x^3+3ex^2+x\) when \(3e^2+A=1\); then \(y^2+\gamma xy=x^3+x\) with \(b_2=\gamma^2,b_4=2,b_6=0,b_8=-1\), so \(\Delta=\gamma^4-64\). At \((0,0)\), \(\partial_xF=-1\), so \(y\) is a parameter; \(X'(t)=0\), \(Y'(t)=1\).
- Basis (2): pole orders \(\{0,2,3,\dots,n\}\), rank \(n\).
- \(x\theta^2=\sigma^2\) from divisors and the \(z^2\) coefficient \(\wp''(t)/2=1\).
- Theorem: group sum \([p]b=\hat q(t_j-u)=t_i\); \(u\) reduces to 0; canonical frames generate at the origin; no vertical divisor; saturation by reduction injectivity.
- Slopes: \(f=U\prod(T-T(h))\); \(x-_Fh=(T(x)-T(h))\cdot\)unit gives \(v=p\rho\) on \(\ker g\).
- Jets, divided powers, reserve bounds and the saturation counterexample.
- Example at \(p=13\), recomputed independently: \(\#E(\mathbb F_{13})=14\); \((2,-1)\) is 2-torsion; short form \(X^3-\frac{35}{16}X-\frac{49}{32}\), \(e=7/4\), \(s=7\), \(\gamma^4=63\), \(\Delta=-1\); \(C_f=60/7\), \(C_g=780/7\) at \(M=15\). The \(p=17\) values also agree.

**Corrections.**
1. **Quotient reference.** The Stacks citation (Tag 07S7, described as "representability of the free finite locally free quotient of a projective scheme") does not obviously state the quotient of an abelian scheme by a finite locally free subgroup scheme, and I could not confirm the tag's content in this session. Replace it with a standard source for that statement (e.g. Raynaud's *Passage au quotient par une relation d'équivalence plate*, SGA 3 Exp. V, or Mumford, *Abelian Varieties*, §12, together with flat descent), and check the Moret-Bailly reference details.
2. **Theorem numbers.** Silverman III.3 Prop. 3.4 is the Abel–Jacobi statement; the degree-and-sum criterion is usually cited as Cor. III.3.5. Check and adjust.
3. **Hypotheses.** State explicitly that \(H\) and \(u\) are defined over \(R\) after the finite extension, and that the jet formulas use the normalization \(v(p)=1\) with \(e_R\) for lengths (already partly stated).
4. **Review status.** "Independent review of this note is pending" should now point to this review. (Updated in this commit.)

**Companion material.** Incorporate the sharp logarithm radii \(h_0=\rho\), \(h_1=p\rho\) as a short proposition in §3: same objects and hypotheses, short torsion proof, and useful to specialists. Leave the no-free-gain identity out (it is change-of-basis invariance); at most a one-line remark. The asymmetric scaling threshold \(r\ge h\) fits as a remark after the slopes proposition.

**Classification.** Classical: finite flat quotients, degree-and-sum, Newton polygons, triangular and Smith-form identities, Lubin–Tate. Explicit application: the combined normalized comparison at the conductor-one endpoint, the two jet costs and the example. No refinement in the note is claimed as original, and none should be inferred from the absence of an identical reference.

**Attribution.** Correct: the author directed the research and requested preservation; ChatGPT, Codex and Claude roles are stated separately. The author's local-flattening proposal (entry 444) is recorded separately from the AI-derived results (entries 445–446), and the note does not attribute AI deductions to the author.

## D. Verification

[R] `round122_local_flattening.py` at \(13,17,19,23\) (radii and slopes, e.g. \(1/288,17/288\); \(1/18,17/18\) at 17); `nonmaximal_cm_theta_note.py` reproduces both examples; `test_audit_lean_axioms.py` passes (2 tests). The note compiles cleanly (5 pages, no undefined references). Lean workflow re-dispatched by the reviewer on `73147b8` ([run 46809322236](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46809322236)): build succeeded; `audit_lean_axioms.py` on the **raw** downloaded log reports 660 standard-axiom reports, confirming the timestamp fix; no `sorryAx`. 36 decision gates present. v48 unchanged.

## E. Research direction for Round 123

[I] Return to Theorem A's long-order mechanism on the maximal-CM group, without isogenies or rescaling.

**Question.** In `norm_jet_minorProd_le_of_isChargeExponent`, the counting step needs integrality of the degree-\(B\) coefficients of \(G_{\rm dir}=F(\varpi\,\mathrm{directionSubst})\). At \(\tau\in\Phi_a\) the long-order gain is the partner ramp \(s_p(a,\tau)=\sum_e(a/p^e-\kappa_{\rm partner})_+\), which is the Legendre baseline \(\sum_e a/p^e\) minus the cheaper truncation costs (Round 106). Determine exactly how much of the predicted exponent for the height-one block is consumed by the Legendre factor \(\alpha!\) in \(\langle P,G\rangle\) and how much by the Frobenius-coupled coefficients of \(G_{\rm dir}\); then decide whether that block's predicted exponent is attained at the `Count` interface.

**Pre-check and stopping rule.** First compare with the inverse sharpness theorems (Theorem C and the `Sharpness` modules). If they already show the predicted exponent attained for this block, record that the long-order charge is sharp and stop: there is then no slack to simplify. Otherwise the size and location of the slack is a new, concrete fact about where Theorem A loses.

## F. Decision

No mathematical error found. Decision C confirmed for pure rescaling; L2 on the specified model only; T3 and S2 retained; the isogeny-transport branch stays suspended pending a genuinely new comparison mechanism. PR #10 approved and merged under the author's authorization. v48 unchanged.
