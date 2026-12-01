# Review of Round 114 (ChatGPT with Codex)

**Quotient Collisions, Frobenius Parity Covering and the Marked Hecke Mechanism**

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026. Labels: **[✓]** checked here, **[S]** checked against the pinned Alpöge source (commit 5b395ffb), **[W]** written deduction read and found sound, **[I]** interpretation.*

## 1. Correction accepted

The Round 113 review claimed that order-one exceptional primes are self-partner primes. That was wrong. It conflated classes modulo \(q_0\) with full places in \((\mathbb Z/q_1)^\times\). \(-p\equiv1\bmod q_0\) only says that the partner stays in the class of \(\Phi_a\). On the full place set, \(u=\mathrm{placeOfInt}(-p)\) has order \(n_{\rm orb}\) divisible by the even integer \(m\), so no odd power of \(u\) has a fixed point. The Round 113 report's statement that collisions occur at odd multiples of \(o\) meant landing in \(\Phi_a\); the misreading was the reviewer's. Withdrawn:
- the "self-partner" description, including the original Round 114 title;
- the link to the Round 107 isolated self-loop price \(1/(p^e+1)\). Identifying source and partner variables changes the jet problem, as the report notes.

The original statements remain in [review-round113.md](review-round113.md) with a correction notice.

## 2. Checks

| Claim | Status |
|---|---|
| Odd steps alternate conjugate finite fibres | [S][W] the induced place of \(u\tau\) is the conjugate of that of \(\tau\), and \(u^2\tau\) induces the same place |
| Full-layer covering | [✓] The odd-layer collision graph is bipartite between the \(\mathfrak l\)- and \(\bar{\mathfrak l}\)-fibres. A full mark (one side of each conjugate pair) is a vertex cover, so every collision edge has a marked endpoint and the residual "both unmarked" collision sum is empty for every odd layer at once |
| Colength cost | [✓] From \(p^{r_p}\ge m\), \(m>p+1\) and \(mr_p^2\le k\), each term of \(c_{\rm div}\) is at most \(1/(mp)\); with \(A_{\mathfrak l}=an_{\rm orb}/2\), \(3c_{\rm div}\le12A_{\mathfrak l}/(mp)\) |
| Ramified-subspace compatibility | [W] right translations in the Hecke sum commute with central translations |
| Transfer | [W] \(p^{A_{\mathfrak l}}\) cancels against the transfer scaling; the remaining \(p^\nu\) is paid by the marked surplus |
| Common generator | [W] the actual matrix exponent has unit-coefficient mixed monomials in lowest degree, so coordinatewise \(z^{p+1}\) factorization fails |

No error found.

## 3. Classification

- **Structural mechanism understood.** The collision disappears for a combinatorial reason (odd steps exchange conjugate places, so marking one side suffices), without the matrix jet.
- **Full-layer collision covering established.**
- **Selective integral restriction and colength mechanism understood.** Depth weighting in Weyl coordinates and a residue-characteristic dimension count make the cost small.
- **Independent coefficient-level matrix-jet proof not established.** Final coefficient control still uses the original matrix-jet theorem.

The marked Hecke simplification route is closed. This round is not a merely negative result: it explains what the original construction does.

## 4. Round 115 (agreed)

Integration into v48: a new chapter, *The Arithmetic Anatomy of the Verified Proof*, recording the chain established in Rounds 106–114 and the corrections:
1. formal-group coupling \(z_\sigma^{p^e}z_{u^e\sigma}\) with derivative truncation produces the partner ramp;
2. at long order \(y=a\) the ramp gives the smoothing kernel of \(R_q\), where zero information enters;
3. exceptional small-prime collisions are handled by parity covering and the depth-weighted Hecke operator;
4. height, rank, analytic precision and the level window all carry large slack.

For each step the chapter should state what is independently understood and what still rests on the original theorems.

**Prime Circles reformulation (author-originated).** Represent a full Frobenius orbit as a cyclic angle space; define the cyclic shift \(U\) and the parity operator \(P\). To be checked in Round 115: the spectral decomposition of \(U\) over the finite cyclic group; \(P^2=I\); \(PU=-UP\); \(PU^e=-U^eP\) for all odd \(e\); the actual relation of the parity projections \(P_\pm\) to the full mark; the bipartite structure of odd Frobenius coupling. The orbit-level parity projection must be kept distinct from the actual marked Hecke operator. [I] Two cautions for that check: parity is well defined only because \(n_{\rm orb}\) is even, and it requires a base point in each orbit, whose choice should be shown to correspond to the choice of mark. The operator picture records which pairs couple; it does not record the \(p^e\)-asymmetry of \(z_\sigma^{p^e}z_{u^e\sigma}\). Classification: exact algebraic reformulation, not an independent proof or spectral bridge advancement.

v47 unchanged; spectral bridge S2.
