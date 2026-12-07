# T1.3: minor-type Schur rows in a square 2×2 model (a pure algebraic experiment, not an admissible lift shape)

*Exploratory computation by Claude (Tier 1 proposal). It uses the [T1 step 1](claude-t1-universal-kernel-matrix.md) framework (merged, PR #55) and the methods of PRs #56 (merged) and #59 (open). It uses exact arithmetic on toy weights only. It does not change Count, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

## Scope (revised after ChatGPT's first review)

The 2×2 Hom space used here (n = n′ = 2) is **not an admissible lift shape**: the pinned `IsLiftWeight` requires card n < card n′. Everything below is therefore a **pure algebraic experiment** on a square matrix model. The computations are correct for that model, but they model no actual lift, and **no inference about actual admissible lift weights is drawn from them**.

The earlier version of this note read the results as a negative signal for colength savings at actual, determinant-heavy weights. **That inference is withdrawn.** For comparison: on the admissible 3×2 shape (rank 2 → 3, Sym weights, p = 3; PR #61), the single-layer gain at k = 2 is 57ε, far from the suppression seen here.

## Model

- **Space.** A 2×2 Hom space (n = n′ = 2) at two places τ, gτ with o > 2. There are 8 variables z_{τ,bc} and z_{gτ,bc}.
- **Coupling.** C = Σ_{(b,c)} z_{τ,bc}^p·z_{gτ,bc}, with k < p, so no H^p term is needed.
- **Weights.** At each place, Sym^a ⊗ det^b of GL₂: a columns of height 1 and b columns of height 2, of degree a + 2b. The profile is k·(p, 1).
- **Schur matrix.** S(z)_{j,i} is the coefficient of x^j y^{a−j} in (z₁₁x + z₂₁y)^i·(z₁₂x + z₂₂y)^{a−i}, times det(z)^b. This is the standard matrix of z on Sym^a ⊗ det^b. Two binomial renormalizations are tested as controls.
- **Matrix.** 𝒦[i′, (i, ν)] = Σ_μ P_{i′i}[μ]·μ!·ϖ^{−|μ|}·[z^{μ−ν}]exp(c′C), i.e. 𝒦 = P·D_row·exp(c′A)| as in PR #59. Here i′ is the output Weyl index and the columns run over **all** input Weyl indices i, as Theorem K requires for the observation of the whole input vector.
- **Arithmetic.** Exact, in ℚ(ϖ) with ϖ^{p²−1} = −p and λ = ξ = 1.

Script: [`scripts/claude_t1_3_minor_schur.py`](../scripts/claude_t1_3_minor_schur.py) (default about 2 s; `--full` adds the k = 2 controls, about 4 min). Output: [`claude-t1-3-minor-schur-output.txt`](claude-t1-3-minor-schur-output.txt).

## Results (p = 3; gain = relative determinant gain over row minima, in units of ε)

| weight at τ \| at gτ | k | Schur rows, uniform over inputs | monomial rows, one input | single fixed input |
|---|---|---|---|---|
| Sym³ \| Sym¹ | 1 | **0** | 3ε | ε for the two extreme-weight inputs, 0 for the other six |
| Sym¹det \| Sym¹ | 1 | 0 | — | 0 for all inputs |
| Sym⁶ \| Sym² | 2 | **7ε** | 243ε | 9ε (extreme inputs), 7ε or 0 (others) |
| Sym⁴det \| Sym² | 2 | **4ε** | — | 4ε or 0 |
| Sym²det² \| Sym² | 2 | 0 | — | — |
| det³ \| Sym² | 2 | 0 | — | — |
| Sym⁶ \| det | 2 | 0 | — | — |
| Sym²det² \| det | 2 | 0 | — | — |
| det³ \| det | 2 | 0 | — | — |

- In every case 𝒦 has full row rank.
- Both binomial renormalizations give the same gains.
- In these Schur models the valuation shadow agrees with the true gain. This differs from the monomial and Round 142 models of PR #59, where coefficients mattered.

## What the square model shows (algebraic statements about this model only)

1. **Schur mixing weakens interference in this model.** The same 2×2 coordinates give the following gains:
   - as monomial observations: 3ε at k = 1 and 243ε at k = 2;
   - as Schur rows required to be congruent uniformly over all input indices: 0 and 7ε.

   Each Schur polynomial combines many monomials, so the leading terms of the couplings at different matrix coordinates no longer line up into common row congruences.
2. **Determinant columns weaken it further in this model.**
   - One height-2 column at τ lowers 7ε to 4ε.
   - Two or more, or any height-2 column at gτ, give 0 in all tested cases.
3. **Single inputs keep some interference.** For a fixed input index, congruences survive: ε at k = 1 and 9ε at k = 2, at the extreme weights.

## What it does not show

- It says nothing about actual lifts. The shape is inadmissible, and the admissible 3×2 shape behaves differently: 57ε at k = 2 (PR #61).
- It does not show that the rank-one mechanism of Rounds 141–142 fails at actual weights. It shows only that, in this square GL₂ model, Round 141's basic pair gives no congruence uniform over all inputs at k = 1.
- Whether determinant-type columns suppress Schur-level joint divisibility at admissible shapes is open. PR #62 gives a first height-2 test on the 3×2 shape: gain 0 at p = 3 and 1 at p = 5, for k = 1.

## Limits and next

- Exact for λ = ξ = 1 and the stated isolation; GL₂ only; heights ≤ 2; p = 3 only. p = 5 was not run, because the column counts make the exact arithmetic slow.
- Follow-ups were moved to admissible shapes: the restricted inputs and composite (PR #61), and gauges, lattice brackets and height-2 columns (PR #62).
