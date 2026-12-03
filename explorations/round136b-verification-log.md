# Round 136B verification

Authorized baseline 75441687d63bd3dc2ef533967b2e86f1824fbecd (merged PR #27). Read the pinned source at 5b395ffb49b628e2f373f664a8160f4fbfb7e88c. The finalized v50 artifacts, standalone note, validation outputs and historical files have no diff against the authorized baseline.

## Exact computations

The isolated script round136b_integral_theta_factor.py uses exact series over \(\mathbf Q(u)\), \(u^{p-1}=p\), through degree \(2(p+1)\) for formal compensation and factorial-row controls. Distinct fractional valuations of the reduced \(u\)-powers certify the minimum of the nonzero coefficients. It checks zero and nonunit factors and both directions of compensation relative to a fixed reference.

| \(p\) | Compensation depth | Uncharged obstruction depth | Synthetic minimum row depth and lower entry depth | CM(-7) non-flat log-factor degree and depth |
| --- | --- | --- | --- | --- |
| 3 | \(1/2\) | \(-1/2\) | \(2,5/2\) | \(6,-1/4\) |
| 5 | \(1/4\) | \(-3/4\) | \(2,9/4\) | \(4,1/6\) |
| 13 | \(1/12\) | \(-11/12\) | \(2,25/12\) | \(4,1/42\) |
| 17 | \(1/16\) | \(-15/16\) | \(2,33/16\) | \(4,1/72\) |
| 19 | \(1/18\) | \(-17/18\) | \(2,37/18\) | \(4,1/90\) |

The CM(-7) logarithm is from the geometric factor, and uses exact rational recurrence and the valuation of the normalization root. For the actual labelled places at \(d=230999\), the frame controls at \(p=13,17,19\) respectively give unmatched coefficients \(2,2,17\) modulo \(p\), raw moment defect pairs \((104,117),(68,85),(38,57)\) modulo \(p^2\), and witness-rescaling differences \(156,272,342\) modulo \(p^2\) on the leading exponent edge. These are resolution controls. No numerical positive-rank level-one integral factor or admitted charged chart is certified at \(d=230999\).

## Lean and regressions

The full Lean 4.19.0 build passed and the standard-axiom audit passed **750 reports**. The new module checks five algebraic theorems on witness compensation, composition, the fixed reference, the reverse row and ideal-valued coefficient errors. The mathematical analysis of the pinned source, valuation and charged domain is supplied by the written proofs. No extra axioms or placeholders were added.

All **62 isolated regression scripts** passed, including the standalone-note, axiom-audit and prime-circle scripts.

GitHub CI status is recorded on the review PR.
