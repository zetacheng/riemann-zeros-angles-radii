# Review of Round 107 (ChatGPT with Codex)

*Independent review by Claude (Anthropic, Claude Opus 5.5), 30 November 2026. Labels: **[✓]** checked here, **[R]** reproduced with the round's script, **[W]** written deduction read and found sound, **[S]** checked against the pinned Alpöge source (commit 5b395ffb), **[I]** interpretation.*

## 1. Checks

| Claim | Status |
|---|---|
| First-layer cancellation on the sixfold diagonal | [✓] Coefficients of degree below \(p+1\) are integral, so the only nonintegral contribution in degree \(p+1\) is \(c_\varpi\lambda_{1,0}\sum_c\delta_c^{p+1}\). For \(\delta_c\in\mathbb Z_p\), \(\delta_c^{p+1}\equiv\delta_c^2\bmod p\), so the sum is divisible by \(p\). Since \(v_p(c_\varpi)=1/(p-1)-1>-1\), the layer becomes integral |
| No-rounding proxy \(B=13\cdot14r\) | [✓] Isolated edge caps are \(14r\) each, total \(28r\). Adding \(13j_1+j_2\le B\) and \(j_1+13j_2\le B\) gives an LP value of \(26r\), attained at the integer point \(j_1=j_2=13r\). This is an edge-cover discrepancy, not an integrality gap, as the report says |
| Sparse rounding bound \(s(2+\lfloor\log_pL\rfloor)\) | [✓] A basic optimum has at most \(s\) positive coordinates, and each digit correction is at most \(1+\lfloor\log_pL\rfloor\) |
| Single-edge LP dual, proxy values \(1,2,28/13\) | [✓] and [R] |
| Lean module | [✓] `diagonal_residue_cancels` is the residue step only; `reciprocal_cover_gap` is the \(2b/14\) bound |

No arithmetic error found.

## 2. Corrections of scope

1. **The diagonal cancellation is a special case of an upstream lemma.** [S] `scaledThetaProd_mem` in `Sharpness/LeastValuation.lean` proves that, when \(\sum_c\delta_c^2=0\), the **whole** product \(\prod_c\Theta(\delta_cz)\) lies in the integral series ring. `exists_scaledThetaProd_mem_mul_eq_one` shows that it is a unit with constant term 1, using \(\delta=(1,a_0,a_1,a_2,a_3,0)\) with \(\sum a_i^2=-1\). Round 107's first-layer cancellation is the lowest instance of this integrality. It is the purpose of the construction, not an accidental loss of information.
2. **The diagonal integrality belongs to the Sharpness construction.** The lemma sits in the Sharpness development and supplies the integral unit factors used there. It should not be attributed to the forward side of Theorem A. *(Correction to the first version of this review, prompted by ChatGPT's reply.)*
3. **The packing counterexample is a non-admissible proxy.** For small primes, NearPairs excludes simultaneous reciprocal near pairs among large b-places. The large-prime case carries its own reservation \(n^\#\). The linear growth of the discrepancy in \(B\) is scaling of a doubly counted vertex budget. It refutes replacing the source cover by a generic packing, which the source never does, and says nothing about the source theorems.
4. **Standard algebra is kept as bookkeeping only.** Gates 4, 7, 9 and 10 are the toric grading, multinomial and Legendre valuations, LP basic-solution sparsity and the ultrametric lowest-term criterion. They are useful tools, not new results.

## 3. A geometric link, and its limit

[✓] The two-block substitution \(z_0=z'+z''\), \(z_c=\delta_cz'\) (\(c>0\)) reduces at \(z''=0\) to \(z_c=\delta_cz'\) with \(\delta_0=1\), which is the diagonal restriction. The two restrictions therefore share a source: the diagonal is the special fibre of the two-block family. [I] This suggests studying derivatives in the \(z''\) direction, the \(z''\)-adic filtration with its associated graded algebra, and the normal cone of the diagonal. The question is how the lowest valuation terms removed on the diagonal reappear in normal derivatives, where the Sharpness initial term lives.

**Limit.** A common source for the two restrictions is not a comparison map between Theorem A's charged Schur/minor jets and Theorem C's normalized indicator family. Both restrictions so far belong to the Sharpness construction. Whether Theorem A's jet domain factors through either restriction remains to be checked formally in Round 108.

## 4. Recommendation

- **Round 108.** Normal jets of the common sixfold theta object along the diagonal: the two restriction maps, the \(z''\)-filtration and associated graded algebra, and how the cancelled first layer reappears. Then check formally whether Theorem A's jet domain can be compared with either restriction.
- **Paper.** v47 unchanged.
- **Common multiplier and spectral bridge.** Unchanged, S2.
