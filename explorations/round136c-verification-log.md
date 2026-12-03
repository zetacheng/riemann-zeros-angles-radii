# Round 136C verification

Authorized merge 999f4db0204510ca48a2fdf95827095e1f821632 (PR #28). Pinned upstream 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The finalized v50 manuscript, standalone note, validation outputs and historical artifacts have an empty diff against the authorized baseline.

## Exact arithmetic

The isolated round136c_frobenius_charts.py regression includes a cubic finite field with coefficients outside the \(q\)-fixed field, a nilpotent root model modulo \(p\) and \(p^2\), coefficient checks of every mixed binomial term in two variables, charge-dependent valuations, factorial weights, and one-coordinate precision tests on finite products.

| \(p\) | Sharp depth-one mixed exponent | Weighted depth at zero charge | CM(-7) geometric log-factor degree and depth | \(d=230999\) unmatched trace-frame pair after relabelling |
| --- | --- | --- | --- | --- |
| 3 | \((3,6)\) | 4 | \(6,-1/4\) | — |
| 5 | \((5,20)\) | 6 | \(4,1/6\) | — |
| 13 | \((13,156)\) | 14 | \(4,1/42\) | \((0,2)\) |
| 17 | \((17,272)\) | 18 | \(4,1/72\) | \((0,2)\) |
| 19 | \((19,342)\) | 20 | \(4,1/90\) | \((0,17)\) |

At \(13,17,19\) the full-place resolution controls also retain the matched edge after exact relabelling. Those controls and the one-curve geometric coefficients are different inputs. No full admitted integral factor and paired charged chart were computed.

## Lean and CI

The complete Lean 4.19.0 build passed with **757 standard-axiom reports**. Seven added proofs cover Frobenius of linear forms, scaled twisted evaluation, its integral reduction, the partner null equation, ideal-valued residue precision, a nilpotent kernel, and the square-zero root-lift obstruction. The source chart, degree and precision theorems are written proofs. GitHub CI status is recorded on the review PR.

All **63 isolated regression scripts** passed, including the standalone-note, prime-circle and axiom-audit regressions.
