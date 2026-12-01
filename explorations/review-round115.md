# Review of Round 115 (ChatGPT with Codex)

**Arithmetic anatomy and Prime Circles**

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026, of implementation commit `bdd94aa8571faae9d0206c78e20a137f278ba947`. Labels: **[✓]** checked here, **[S]** checked against the pinned Alpöge source (commit 5b395ffb), **[R]** reproduced with the round's script, **[W]** written deduction read and found sound, **[I]** interpretation. The review of the manuscript itself is [review-v48.md](review-v48.md).*

## 1. Arithmetic information chain (items 1–2)

| Step | Status |
|---|---|
| Exceptional-prime conditions | [S] `IsExceptional`: \((p/d)=-1\), \(p\not\equiv\pm1\bmod m\), \(o_0=\operatorname{ord}_{q_0}(-p)\) odd and at most \(r_p\). Matches the manuscript |
| Positive-layer weights | [✓] Split: no positive layer, \(1-\chi_K=0\). Inert: coefficient 1 at odd \(e\), so \(2s_p\log p\) gives \(2\log p=(1-\chi_K(p^e))\Lambda(p^e)\). Ramified: coefficient \(1/2\) at all \(e\), giving \(1\). |
| Ramp as residual | [✓] baseline \(y/p^e\) minus \(\min(y/p^e,w)\) equals \((y/p^e-w)_+\) |
| Long-order kernel | [S] `lambdaKResidueClass_mul_posPart_le_ite` uses \(\Lambda_K(n)(y/n-\kappa)_+\); with \(\kappa=b\) or \(a/x_1\) this gives \(a(1/n-1/x)\), \(a(1/n-1/x_1)\) |
| \(\mathcal R\) | [S] `totalRemainder_eq` is exactly \(a\{|\Phi_b|[R_{q_0}(x)-R_{q_0}(x_1)]+|\Phi_a|R_1(x_1)\}\) |
| Theorem B | [S] `enough_forms`: \(\#t\dim\le5d_T\log(1+2b^2)\) and span \(\ge(1-4/b^2)d_T\). Index row \(20\log(1+2b^2)faL^3=2I\) in `MainInequality` |
| Retained-rank inequality | [✓] rederived in the Round 111 review |
| Mellin kernel | [✓] \(\int_n^\infty(1/n-1/y)y^{-s}dy=n^{-s}/(s(s-1))\) |
| Terminal division | [✓] \(faL^5/(ma|\Phi_b|)\le\varphi(q_0)L^6/m\) using \(f=|\Phi_a|\varphi(q_0)\) and \(|\Phi_a|/|\Phi_b|\le\log b\); with \(\log x_1\ge x^{\epsilon/12}\) the PNT error is \(\ll x^{-2}\) |

The chain is reconstructed accurately and keeps the necessary conditions: exceptional-prime hypotheses, the common local quantifiers (submodule fixed before twist and chain datum), the norm-prime branch, rational normalization, and the nonvanishing selection needed for the Landau sign condition. The three historical corrections are stated in the text.

## 2. Prime Circles (items 3–7)

- **Quotient projection.** [✓] \(\Phi_{q_0}(\pi\tau)=\Phi_{q_1}(\tau)^{d_q}\), and \(u\equiv1\bmod q_0\) gives a zero first component of the state difference. The manuscript correctly states that on the residue circle the displacement \(2\pi\tau(u^e-1)/q_1\) depends on \(\tau\): multiplication by \(u\) is a dilation, not a rotation, in additive residue coordinates. [I] The fixed displacement \(2\pi e/n\) lives on the orbit circle, which is the discrete logarithm to base \(u\) on \(\langle u\rangle\tau_0\). The modulus-chain divisibility \(n_i\mid n_j\mid n_k\) is correct.
- **Shift, parity, Fourier pairing.** [✓] \(Uf_k(j)=n^{-1/2}\omega^{-k(j-1)}=\omega^kf_k(j)\); since \(\omega^{-(n/2)j}=(-1)^j\), \(Pf_k=f_{k+n/2}\); \(PU^e=(-1)^eU^eP\); for odd \(e\) the same-parity blocks vanish. Parity is well defined because \(n_{\rm orb}\) is even, by `IsExceptional.m_dvd_orderOf` with \(m\) even. For \(o_0>1\) the step \(w=u^{o_0}\) has order \(n_{\rm orb}/\gcd(n_{\rm orb},o_0)\), still even since \(o_0\) is odd.
- **Orientation and full mark.** [✓] A base shift by \(r\) replaces \(P\) by \((-1)^rP\). Orienting every orbit at the marked prime of its conjugate pair realizes the full mark; flipping one of several orbits over the same pair does not. Correct.
- **Weighted coupling.** [✓] \((U^{-e}z)_j=z_{j+e}\) and \(u^e\tau_j=\tau_{j+e}\), so \(F_e(z)^TU^{-e}z=\sum_jz_j^{p^e}z_{j+e}=\Gamma_e\). The \(\pm\) split holds in characteristic zero because the supports are disjoint. Independent variables, \(p^e:1\) asymmetry, ordinary transpose and the \(p^j\)-powers of the whole sum are all retained.
- **Domain distinction.** [✓] The text states that \(P_\pm\) encode labels only, that \(H_{\mathfrak l}\) acts by neighbour sums with depth weights, and that no intertwiner is established.

## 3. Algebraic reformulation versus proof (item 8)

No equivalent algebraic representation is presented as an independent proof. The orbit operators are labelled an exact reformulation; the finite spectrum is stated to have no connection to the zeros. The spectral bridge is not advanced.

## 4. Decision gates (item 9)

The classifications are accurate. One scope note: the Lean lemma `odd_coupling_term` is correct, but it is a near-tautology in which the opposite parity of source and partner is built into the masking convention; the parity crossing itself is `even_cycle_odd_step`. Gates 16–24 should cite Lean support at that level. [R] The round's exact checks pass.

## 5. Attribution (item 10)

Correct. The concept is attributed to Zeta Cheng and entry 412 is preserved verbatim; ChatGPT, Codex and Claude contributions are stated separately.

## 6. Decision

No mathematical error found. Approved, subject to the manuscript corrections in [review-v48.md](review-v48.md), which have been made. Spectral bridge S2.
