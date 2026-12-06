# Round 142 · Actual multi-row determinant bounds

## Decision A on the stated local domain

For the five rank-one rows \(a,b_1,b_p,b_v,b_{p^2}\) on the actual level-one module at odd inert \(p\nmid dq_1\) and \(\operatorname{ord}_{q_1}(-p)>2\), let
\[
\mathfrak d_5=(\det(b_i(f_j))_{i,j}: f_j\in L_1),\qquad J_5=\prod_i A_i.
\]
Here the zeroth row \(b_0=a\), and the ordered list uses the labels from the [extraction](round142-higher-partner-structure.md). Then
\[
\boxed{\,4+7\epsilon
\ \le\ \inf v_p(\mathfrak d_5)-\inf v_p(J_5)\ \le\ 14,\quad
\epsilon=1-\frac1{p-1}\,}.
\]
In particular the joint image has fraction-field rank five and the gain exceeds the two-row upper bound \(1\). The five observations come from one selected tooth, its first edge and Frobenius powers, and its third partner. Decision A establishes accumulation within this family. Independence across distinct selected teeth remains open for Round 143. The comparison is relative to the product of the five separate projection ideals, whose absolute valuations are \(u+(0,0,1,p^2,p+1)\). It is not an effective colength saving on the source lattice.

To prove the lower bound, divide rows by \(1,L_1,L_p,L_v,L_{p^2}\), with \(L_n\) denoting the leading scalar of a raw row in the extraction note, and apply the integral determinant-one elimination. Each Leibniz term has valuation at least the sum of the row thresholds \(5u+4+7\epsilon\). By the nonarchimedean inequality the determinant has the same bound. Restoring the original scaling contributes \(\sum v_p(L_i)=p^2+p+2\), exactly the difference between \(\inf v_p(J_5)\) and \(5u\). Thus no imposed scaling is counted as a relative gain. Integral linear combinations of determinants preserve the bound. The integral combinations of signed generators that exhaust \(L_1\) also show that signed-generator minors generate the same ideal. [Independent row elimination](round142-independent-divisibility-rank.md)

For the upper bound write \(\lambda_i(\eta)\) for the actual rational Weil character of row \(i\). At every tested pair the residue characters agree, indeed all five are residually trivial: the residue at \(s^e\tau\) is the inverse \(p^e\)-power of the residue at \(\tau\) for odd \(e\), and taking a Frobenius multiple preserves this divisibility. Round 141 proves that any two distinct indices have a gap attained by an admissible rational rotation, here of valuation \(g_{ik}=1+\min_{\delta_\ell\ne0}v_p(\delta_\ell)\) where \(\delta\) is the exponent difference. For each \(i\) choose a rotation \(\eta_{ik}\) separately for every \(k<i\) attaining that gap. Set
\[
f_i=\prod_{k<i}\bigl(T_{\eta_{ik}}-\lambda_k(\eta_{ik})\,\mathrm{id}\bigr) f_0 .
\]
Every factor is an actual integral endomorphism. Applying row \(j\) to any such composition multiplies its original value by the corresponding product of eigenvalue differences. Hence column \(i\) vanishes in rows \(j<i\), and its diagonal has valuation \(v_p(A_i)+\sum_{k<i}g_{ik}\). There is no need for one rotation to attain all gaps. In the full-order-three case, the exponent of \(v\) is \((p^3+1)e_\tau\). Its difference from either \(pw_*\) or \(p^2w_*\) still has an entry prime to \(p\) at \(\tau\), and its other pair gaps are also one. The column costs in order are \(0,1,3,3,7\), which sum to 14. The resulting determinant is nonzero. The argument with all \(k\ne i\) instead gives \(p^{\sum_{k\ne i}g_{ik}}\) times the normalized \(i\)-th coordinate axis in \(M_*\), after dividing its nonzero unit. These exponents are \(7,4,6,4,7\), giving the simultaneous containment \(p^7R^5\subseteq M_*\). [Actual rational specialization](round140-rational-weil-separation.md) · [Attained character gaps](round141-character-gap.md)

The upper witness attains valuation \(\inf v_p(J_5)+14\). The optimal determinant cut within the displayed interval, whether its endpoint is attained, and the exact deeper residual layers remain open. The sharp coefficient estimate in the eliminated row, including Claude's independent symbolic checks, concerns the multipliers of \(W_r\). It does not determine the joint values of those remainder coefficients on \(L_1\) or attain the lower endpoint for a determinant of actual inputs. [Independent review](review-round142.md#4-independent-recomputation) These statements do not use Smith normal form.

## Additional ranges and boundaries

For the shorter family \(a,b_1,b_p\) with the same support hypotheses, the same actual construction gives lower gap \(1+3\epsilon\) and upper gap \(4\) (pair costs \(1,2,1\)). Thus accumulation already occurs with two Frobenius-related observations on one partner edge. For a two-row observation \((a,b_v)\) the first estimate is \(\epsilon\) and the character upper bound is \(1\). Coincidence of these two separate intervals alone would not imply independence.

There is also a finite-range bound without the second elimination. For \(a\) and \(b_{p^j}\) with \(0\le j\le J_*\), assume \(o>J_*+2\). Every \(e\) which could contribute on the two selected places has \(e\le J_*+1\). The order inequality removes loops and all edge orientations except the forward \(e=1\) edge. The same unique minimum and remainder calculation works with the series truncated through \(w^{p^{J_*}}\). Subtracting \(a\) from each leading-scale quotient gives bounds \(j+\epsilon\) on the corresponding residual coordinates. Thus the relative lower bound is
\[
(J_*+1)\epsilon+J_*(J_*+1)/2.
\]
All projection minima still occur at \(f_0\). The pair gaps of the characters indexed by \(0,p^0,\ldots,p^{J_*}\) are \(1+j\) for \(0\) versus \(p^j\), and \(1+\min(j,k)\) for distinct nonzero entries. Their sum gives a finite upper bound by the same triangular construction. These lower bounds grow with the number of allowed rows within this support range. They supply no fixed-place asymptotic past the first possible return of other edges. Full order one or two, mixed support beyond this range, and exact optimal cuts require a new calculation.

## Local examples and falsification

At tower level \(s\) and level-one standard data, the exact script checks the following source parameter settings. The reduced collision label uses the empty removed set in the reduced criterion, independently of whether a global cutoff is available.

| \(d,s,p\) | \(q_1\) | Reduced order \(o_0\) | Full order \(o\) | Five-row lower gap |
| --- | ---: | ---: | ---: | ---: |
| \(230999,1,13\) | 8981280 | 20 | 9720 | \(125/12\) |
| \(230999,1,479\) | 8981280 | 15 | 1215 | \(11-7/478\) |
| \(46199,0,10559\) | 4490640 | 3 | 243 | \(11-7/10558\) |

For each row \(\mu\), realize the observation on actual rank-two charts by fixing the second factor to the signed generator \(f_0\) and feeding \(f\boxtimes f_0\) into the accepted tensor-law chart. Rank one itself has no height-one filling in the pinned Count convention \(h<\mathrm{card}(n')\). In rank two, use the all-marked height-one chart with \(B=|\mu|\) boxes distributed by \(\mu\), all in row 0 and none in row 1. The original column is Unit, its first direction entry is one, and the occupied frame is \([1]\). Use \(p I_h\) at higher heights and charge exponent one as in the accepted local audit. The chosen polynomial is the monomial of exponent \((\mu,0)\), with box count \(B\) and occupied frame determinant one. The constant observation uses the empty filling. The signed-generator tensor law and the pre-norm charged adapter give \(a(f_0)(p\varpi)^B a_\mu(f)\) on these actual inputs. The common nonzero spectator factor and each charge-radius factor cancel from relative valuations against the product of the charged projection ideals on this slice. The chart family compares different homogeneous observations on a common rank-one input via this tensor construction. It makes no assertion that the degrees and place profiles occur together in one global Data, filling or cutoff. A formal series family with only constant remainder would make all leading-scale rows proportional. The actual rational character action supplies the upper witnesses and rules out that degeneracy here. [Accepted height-one audit](round139-final-acceptance-record.md#fixed-chart-applicability)

The valuation computations are symbolic on actual \(L_1\), using the universal normal form and the actual Fourier generator. No normalized theta derivative or vacuum weight was numerically evaluated at these primes. Those values would require the pinned Fourier weights and certified translated jets through the displayed degrees. The exact finite controls compute the restricted exponential and verify the substitutions and factorial valuations. They are separate from the source-derived proofs.

**Tier 2 handoff.** Independently check the support restriction in characteristic zero, the dominance estimate for the exponential partitions, the shared-remainder eliminations, and the rotation witness for each diagonal entry. The generic Lean results check the determinant valuation inequality and the cancellation identity. The actual coefficient and isolation arguments are written mathematics. This local result leaves the Count bound, M3, Level IV, v50 and RH status in force. [Colength interface](round142-colength-interface.md)
