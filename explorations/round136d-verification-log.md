# Round 136D verification

Authorized merge abe93c4cdade10a1d37c89189675888838bb744e (PR #29). Pinned upstream 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The finalized v50 manuscript, standalone note, validation outputs and historical artifacts have an empty diff against the authorized baseline.

## Exact arithmetic and admitted example

The isolated round136d_galois_theta_transport.py regression checks actual cyclotomic place labels, matched and unmatched trace-frame sums, root-of-unity scalar exponents, and algebraic controls for a ramified sign, conjugated product coefficients and compensated factors with factorial pairing. It reuses exact one-curve CM(-7) non-flat logarithmic coefficients. The synthetic degree-two determinant control has valuation 2 at all five sampled primes, and the tested ramified sign is detectable beyond depth \(1/2\).

| \(p\) | Order of \(R_q\) in the pinned \(d=230999\) label calculation | CM(-7) non-flat log-factor degree and depth |
| --- | --- | --- |
| 3 | — | \(6,-1/4\) |
| 5 | — | \(4,1/6\) |
| 13 | 4860 | \(4,1/42\) |
| 17 | 810 | \(4,1/72\) |
| 19 | 1620 | \(4,1/90\) |

The actual admitted nonzero pair in the written proof is existential, using three genuine vacuum generators, a height-one Weyl filling and a pinned null-frame witness. No numerical value of the pinned full vacuum jet or its target determinant was computed. The one-curve and resolution controls are not that example.

## Lean and CI

The complete Lean 4.19.0 build passed with **762 standard-axiom reports**. Five new lemmas verify substitution, finite products, reindexed factorial row covariance, residue transport and factor compensation. The CM, level-one, period-unit, chart-admissibility and nonzero-example arguments are written proofs using the pinned declarations. All **64 isolated historical regressions** passed. GitHub CI status is recorded on the review PR.
