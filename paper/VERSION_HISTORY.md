# Paper version history

| Version | Status and location |
| --- | --- |
| 50 | **Formal version**, 2 December 2026, written by Claude at the author's authorization (entry 497), approved after ChatGPT's two independent reviews ([response](../explorations/v50-review-response.md)) and merged on the author's authorization (entry 502). Baseline for Round 130. [Source](Angles_and_Radii_of_the_Riemann_Zeros.tex) · [PDF](Angles_and_Radii_of_the_Riemann_Zeros.pdf) |
| 49 | Formal version, 2 December 2026, written by Claude at the author's authorization, approved after ChatGPT's independent review ([response](../explorations/v49-review-response.md)) and merged on the author's authorization; archived byte for byte. [Source](history/v49/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [PDF](history/v49/Angles_and_Radii_of_the_Riemann_Zeros.pdf) · [sections](history/v49/sections/)
| 48 | Formal version, 1 December 2026, approved after independent review ([review-v48](../explorations/review-v48.md)); archived byte for byte. [Source](history/v48/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [PDF](history/v48/Angles_and_Radii_of_the_Riemann_Zeros.pdf) · [sections](history/v48/sections/) |
| 47 | Historical source and compiled PDF, 30 November 2026, preserved byte for byte from baseline 4e6bb3d. [Source](history/v47/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [PDF](history/v47/Angles_and_Radii_of_the_Riemann_Zeros.pdf) |
| Earlier | The cumulative version notes remain in the manuscript. |

## v49 to v50

New Part XIII, *Transport, Residuals and the Automorphic Interface*, from Rounds 125–129 (new file `sections/transport_v50.tex`, Tables 22–23). It covers the following:
- **Section 52:** the pinned one-curve Heisenberg basis, the elementary divisors of the level-p^k Fourier matrix, the parity obstruction and the level dichotomy as qualified in Round 126.
- **Section 53:** residual transport and the functional precision criterion.
- **Section 54:** the exact degree-q coefficient, the double Frobenius factorization and the p² floor.
- **Section 55:** the exact two-channel theta decomposition, with the CM(−7) table (independently reproduced by Claude), the depth-one counterexample and the first-layer suppression.
- **Section 56:** the status of the M3 interface.

The abstract, introduction, conclusion, limitations (new item xiv), author contributions (items 25–27), acknowledgement, change notes and references are updated. Earlier text is unchanged; T3 and S2 are retained; the standalone note and validation outputs are unchanged. v49 (source, PDF and its four section files) is preserved in `history/v49/`.

**Revision after ChatGPT's review of PR #20 (2 December 2026).** The changes are listed point by point in [v50-review-response](../explorations/v50-review-response.md):
- normalized and unnormalized Fourier matrices are now distinguished throughout;
- the odd-order argument no longer uses an inverse of the parity operator;
- the functional criterion is stated with discrete value-group levels;
- the M3 conclusion is narrowed to the methods tested;
- the depth-one statements are limited to four of the five primes, with the exception at 17 kept.

**ChatGPT's second review (2 December 2026).** ChatGPT accepted all five corrections in `13d327d` and asked for two editorial alignments with the narrowed M3 conclusion: the opening of Part XIII, and the Part XII paragraph of the conclusion, where Hecke relations are now described as a candidate direction. Both are made. The author then approved the merge.

## v48 to v49

Added Part XII, *Prime Circles, Isogeny Transport and the Local Count Interface*, from Rounds 116–124 (new file `sections/frameworks_v49.tex`, Table 21). Section 49 presents Zeta Cheng's Prime Circles framework (common-origin circles, Prime Gears, congruence vectors) as a separately identifiable line of work, with its classical equivalents, the Brun range and the parity barrier. Section 50 reduces the quaternion and isogeny-transport programme to its standalone results (normalization, zero scalar correction T3, jet costs, the intrinsic Sym^k(df) cost, sharp logarithm radii), with a pointer to the standalone note. Section 51 records the exact count at the `Count` interface, the carry and precision bounds, the alternating criterion and the M2 family, keeping the local hypotheses separate from the automorphic image (M3). The abstract, introduction, conclusion, limitations (new item xiii), author contributions (items 21–24), acknowledgement, change notes and references are updated. Earlier text is unchanged. T3 and S2 are retained; the standalone note is unchanged.

**Revision after ChatGPT's review of PR #13 (2 December 2026).** The changes were requested before approval and are listed point by point in [v49-review-response](../explorations/v49-review-response.md).
- **§49:** the correlation normalizations (common-support density, unconditional and conditional correlation) are separated, and amplitude-weighted factors are distinguished from the common-support factors that give \(2C_2\).
- **§50:** the scope of the symmetric-power statement is narrowed; the budget excess is attributed to the repeated ordinary-jet model; the scaled-pullback criterion now includes the output scale.
- **§51:** the stronger Round 123 \(L_{\rm det}\) with the determinant coefficient valuation is restored; the inert and nonsplit scope, the precision and alternating criteria and the M2 hypotheses are made explicit.
- **Abstract, conclusion and limitations:** qualified to match.

**ChatGPT's final review (2 December 2026).** ChatGPT approved commit `a1961a8` subject to five minor corrections. They are now made:
- the three readings are described as complementary, at different resolutions of information;
- the local correlation factor is given in full, including \(d=0\);
- the `Nat.log` convention is used in Proposition 51.1;
- the decoding residue \(\beta\) is defined;
- the midpoint-sign interpretation is restricted to \(h=2\).

Approved by the author for merge on 2 December 2026.

v48 (main source, PDF and the three `sections/*_v48.tex` files it inputs) is preserved in `history/v48/`. To rebuild it, run `pdflatex` on `history/v48/Angles_and_Radii_of_the_Riemann_Zeros.tex` from the `paper/` directory with a separate output directory; its `\input` paths resolve to the unchanged v48 section files in `paper/sections/`.

## v47 to v48

Added Part XI, *The Arithmetic Anatomy of the Verified Proof*, and the author-attributed *Prime Circles, Quotient Congruence and Frobenius Orbit Operators* subsection. Five diagrams show quotient covering, a full illustrative orbit, collision covering, arithmetic information flow, and nonlinear weighting. The abstract, version headers, cross-references and pinned bibliography entries identify the addition. The earlier main text, E8 programme and historical experiments are preserved. The new chapter follows the corrected quotient-collision reading and keeps bridge S2.

Build the current paper with `pdflatex` from the paper directory. For the original v47 source copy, run `pdflatex history/v47/Angles_and_Radii_of_the_Riemann_Zeros.tex` from the same directory with a separate output directory, so the unchanged figure paths still resolve and the candidate is preserved.

## Finalisation of v48

Claude's independent review ([review-round115](../explorations/review-round115.md), [review-v48](../explorations/review-v48.md)) found no mathematical error. Before approval: the missing "Changes in version 47" note was added; the conclusion and limitations now record the original theorems Part XI still uses and the scope of the Prime Circles reformulation; the author contributions record Zeta Cheng's Prime Circles proposal with the ChatGPT, Codex and Claude contributions stated separately; the review-candidate labels were removed. The PDF was rebuilt and checked. v47 remains in `history/v47/`.

**Post-approval correction (1 December 2026).** Author-contribution item (20) is reclassified as an author-originated geometric insight, mathematically refined and coordinate-qualified, and removed from the list of intuitions partly corrected by experiments: the fixed relative vector was qualified by derivation (it holds in Frobenius orbit coordinates and is start-dependent in additive residue coordinates), not by experiment. No mathematical content changed.
