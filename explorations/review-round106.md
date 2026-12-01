# Review of Round 106 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 30 November 2026. Labels: **[✓]** checked here, **[R]** reproduced with the round's script, **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Checks

| Claim | Status |
|---|---|
| Height-one specialization of the congruence cover: residual \(v_p(\pi_p)\{y/p^e-\min(y/p^e,\kappa_\tau)\}=v_p(\pi_p)(y/p^e-\kappa_\tau)_+\); ramified layer zero handled separately | [W] against the pinned `NullFrames`/`Count` references; the algebraic step is the Lean lemma `residual_after_cheaper_cap` |
| Inert odd-layer partner index \(-p^e\sigma\) | [✓] Ordinary Frobenius conjugates \(K\) at odd \(e\); composing with CM conjugation returns to the type |
| Orbit valuation \(\ell_{\mathfrak P}=\sum_{h\in H}a_h\) | [✓] \(v_\iota(\sigma(\beta/\bar\beta))=[\sigma\in H]-[-\sigma\in H]\) since \(p\) is unramified and \((\beta)=\mathfrak P\). In \(E_{20}\), \(p=3\): \(H=\{1,3,9,7\}\), \(-1\notin H\), and \(\ell=c_0-c_1+c_2-c_3\) for the type ordered \((1,17,9,13)\) |
| \(V_{\mathfrak P}=(fz-\ell)_+\) for \(\ell\ne fz\) | [✓] ultrametric inequality for \(1-\chi(\mathfrak P)p^{-fz}\) |
| Characters: unit condition, conductor one, class number one | [✓] Weights divisible by \(N\) kill \(\mu(E_N)\). Minkowski bound for \(E_{20}\) is about \(7.8\) (the report's "below 13" is correct but loose); only the primes over 5 have norm below 8 |
| Non-Galois equivalence of \((200,20,40,80)\) and \((40,20,200,80)\) | [✓] The stabilizer of \(T\) is \(\mathrm{Gal}(E/K)=\{1,9,13,17\}\), acting by rotations of the conjugate-Frobenius 4-cycle; swapping positions 0 and 2 is not a rotation |
| Values 48 / 16, mixed differences −12 / +12, paired charge 148, ramps \(140/3\) / 0, \(6560/6561\), split check 112 | [✓] by hand and [R] (script output identical). Lean `layer 27 a d c b` encodes the \(e=3\) shift correctly |

No arithmetic error found.

## 2. Corrections of scope

1. **Gate 5 is not a critical-value theorem.** \(L^{(S)}(s,\chi)/L(s,\chi)=\prod_{\mathfrak P\in S}(1-\chi(\mathfrak P)N\mathfrak P^{-s})\) holds at every \(s\) with \(\Re s>1\). Neither the criticality of \(z=2\) nor the Blasius period enters. It should be called an Euler-factor valuation lemma, and should not be presented as a statement about special values.
2. **Gate 10 is not evidence.** The clipping \((fz-\ell)_+\) is the generic behaviour of \(v(1-x)\) and appears in every Euler factor. It shares no mechanism with the ramp's positive part, which comes from the cheaper of two root-rescaled congruence costs. It should not be read as a partial success.
3. **The obstruction was forced a priori, for the valuation.** Away from \(\ell=fz\), the valuation of one Euler factor depends only on the orbit sum \(\ell\), a linear functional of the weights. A sum of per-edge positive parts with dilation \(p^{-e}\) is not a function of \(\ell\). The octic profiles are a correct witness, but Gates 6–9 and 11 record one structural fact five times. This does **not** say that every invariant of the Euler factor depends only on \(\ell\): the unit part of \(\chi(\mathfrak P)\), and the equality case \(\ell=fz\), can carry further information and were not tested. *(Correction prompted by ChatGPT's reply to the first version of this review.)*
4. **The target is a proxy.** `modelRamp` substitutes \(c_\sigma\) for both \(y\) and \(\kappa\). The report itself notes that upstream \(\kappa\) is a two-scale weight and \(l_\tau=\mathrm{negWeight}-z\). The Lean module certifies the arithmetic of a transcribed model, not identity with `localPrimeSum`. This does not affect point 3.
5. **Gate 11 is downgraded accordingly.** It shows that the dilation \(p^{-e}\), the per-edge cutoff and the parity coefficient are not recovered from the orbit-sum **valuation** vector of a transcribed model ramp. It is not a counterexample for the upstream `localPrimeSum`, nor for other Euler-factor data.

## 3. Relation to my Round 105 proposal

[I] My proposal asked about the \(\ell\)-adic valuation of **period-normalised** critical values. Round 106 tested the relative Euler-deletion invariant, which cancels the primitive value by construction and so could not carry partner data. The proposal is therefore not falsified in its absolute form. It is, however, not worth pursuing further:
- at inert \(K\)-primes the induced type is supersingular, Katz interpolation is unavailable, and a certified \(p\)-integral absolute normalization for nonuniform types is a large separate project;
- even a positive answer would be a valuation pattern of a family of numbers. Gate 13 shows the Euler corrections carry no poles, and no route from absolute valuations to a zero-sensitive Mellin identity has been identified.

## 4. Recommendation

- **Pause the higher-CM absolute special-value route.** Reason: no workable integral period normalization and no zero-sensitive bridge are currently available. This is not a proof that no higher-CM mechanism can exist. The Euler-factor valuations alone cannot reproduce the ramp.
- **Spectral bridge** stays S2.
- **Paper.** Integrated into §47 of v47 together with Round 105, with the scope corrections of §2.
- **Round 107.** Agreed: return to the original mechanism (Frobenius-coupled graded algebra: the nonlinear coupling \(z_\sigma^{p^e}z_{-p^e\sigma}\), derivative capacity, coefficient divisibility, and Sharpness).
