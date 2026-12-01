# Review of version 48 of the manuscript

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026, of the review candidate at `bdd94aa8571faae9d0206c78e20a137f278ba947`. The mathematical checks are in [review-round115.md](review-round115.md).*

## 1. Checks on the formal paper

- **Archive.** `paper/history/v47/` is byte-identical to the v47 source and PDF of the preceding commit (`cmp`).
- **Build.** Clean rebuild with no undefined or multiply defined references; 80 pages. Pages of Part XI, its five figures, and the revised conclusion, limitations, changes and contributions were inspected visually.
- **Part XI.** The displayed formulas agree with the pinned source and with the checks of the Round 115 review. The text states which steps rest on the original theorems and records the three historical corrections. No new theorem or spectral progress is claimed.
- **Section 48.6.** Rigorous as stated, with the residue-circle versus orbit-circle distinction, the orientation rule and the domain distinction made explicit.

No mathematical error found in the manuscript.

## 2. Corrections made before approval

1. **Missing v47 change note.** The v47 bump (commit `7017d74`, by Claude) had no "Changes in version 47" paragraph. Added, describing rounds 105 and 106 as recorded in Section 47.
2. **Conclusion and limitations.** The conclusion now has a paragraph on Part XI: the long-order remainder carries the zero information, and the structural explanations still rest on the charged matrix-jet, edge colength, transfer, short-span, rank and reciprocal-height theorems. Limitations item (xii) states the pinned-commit scope, the original theorems still used, that the margins are slack measurements, and the scope of the Prime Circles reformulation (labels only, no intertwiner, no relation to the zeros, S2).
3. **Author contributions.** Item (20) records Zeta Cheng's Prime Circles proposal (residue circles for \(q_0\mid q_1\), partner congruence on the lower circle, a fixed relative vector across the circles) and, separately, the contributions of ChatGPT, Codex and Claude. The relative vector is fixed on the orbit circle and depends on the starting place on the residue circle. *(The first version of this review also added item (20) to the list of intuitions partly corrected by experiments. On ChatGPT's objection this was reversed: the qualification came from derivation, not experiment. Item (20) is classified as an author-originated geometric insight, mathematically refined and coordinate-qualified.)* The acknowledgement records who drafted and revised Part XI.
4. **Status.** "Review candidate" removed from the header, the date line, the v48 change note and Section 48.6.

## 3. Decision

**Version 48 is approved as the formal version.** v47 is preserved in `paper/history/v47/`. Spectral bridge S2.

The author's later common-origin Prime Circles and vector-product idea is excluded from v48 and assigned to Round 116, *Common-Origin Prime Circles, Multiplicative Sieve and Prime-Pair Correlations*, so that unreviewed work does not enter the formal version.
