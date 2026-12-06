# Independent Tier 2 review of Round 143 (Claude)

PR #57, head `844505b81041fde7ef1b7e9fd7a00ff4e56289fb` (branch `research/round143-cross-tooth`).
Reviewer: Claude. This review is an AI cross-check. It does not replace formal proof or external peer review, and agreement between two AI reviewers does not count as either.

## Verdict

**PASS, with notes.** I found no mathematical error in the Round 143 claims I checked. The note text should keep the filtered gap as a two-sided bracket (see Note 2). The log number 599 collides with PR #58 (see Note 1).

## 1. Scope and protected files

- The diff touches only these: the Round 143 notes, the maps and registers, `scripts/round143_cross_tooth.py`, the new `lean/RiemannCrossTooth.lean`, and additive entries in `lean/lakefile.toml` (a new `defaultTargets` item and a new `[[lean_lib]]`).
- Unchanged: the Count bound, v50, the Lean 4.19.0 environment, `lean-upstream/`, the workflows and every archived result.
- The `build` check passes at the head commit.
- Lean statements: `scaled_witness_image`, `mixed_elimination`, `mixed_square_difference` and `threshold_ramp` say what the notes use them for. All four are algebraic helpers. The valuation and rank arguments are carried in prose and in Python, not in Lean, and the notes say so.

## 2. Hand checks

Throughout, v(c′) = −ε, ε = 1 − 1/(p−1) and v(ϖ) = 1/(p²−1).

1. **Leading term at pw_i.** The coefficient of w^p in exp(c′(C₀w + C₁w^p)) is c′^p/p! + c′·(unit). The difference v(c′) − v(c′^p/p!) = (p−1)ε + 1 is positive, so c′^p/p! is the unique leading term. This gives the stated scales D and H_r and the valuations v(D) = 1 and v(H_r) = 1 + rε.
2. **Leading scales.** v(L) = 0 and v(H) = ε both follow from v(p!) = 1 and v(ϖ^{−(p+1)}) = −1/(p−1). The adjacent factor L_ij = (p+1)L² is a unit multiple of L², because p+1 is a unit.
3. **Mixed rows.** Subtracting the a, b_i and b_j rows from m_ij/L_ij leaves H²[w_i + w_j]U. This is the identity in `mixed_elimination`/`mixed_square_difference`. I rechecked it by hand, including the cancellation of the W_{i,1} terms.
4. **Threshold sums.** Measured against v(J_proj) = mu + N:
   - lower profile: Nε + 2Mε + N(2 + 2ε) − N = N(1 + 3ε) + 2Mε;
   - upper witness: N + 2M + 4N − N = 4N + 2M.

   Both match the notes. The deficit N + M at u < t < u + ε is the count of indices whose lower threshold exceeds u. It is consistent with `threshold_ramp`.
5. **Witness divisibility (p ≥ 3).**
   - ℓ_i ∈ pR and ℓ_iℓ_j ∈ p²R are immediate.
   - In (1+ℓ)^p − 1 − pℓ, the binomial terms C(p,k)ℓ^k for 2 ≤ k ≤ p−1 have valuation at least 1 + k ≥ 3. The term ℓ^p has valuation at least p ≥ 3. This step uses p ≥ 3, and the notes state that hypothesis.
   - For the squared columns, the scaled residues are 0, 2L_iL_j and −L_i². With ℓ = pL: Q₂ = ((1+ℓ)^p − 1)² − pℓ² ≡ p²ℓ² − pℓ² ≡ −p³L² modulo p⁴, so Q₂/p³ ≡ −L².
6. **Spanning.** A nonzero polynomial whose degree is below the cardinality of the residue field cannot vanish at every point. The degree count in the notes is below that bound.

## 3. Independent recomputation

`scripts/claude_review_round143_check.py` is my own code. It reuses nothing from `round143_cross_tooth.py`. Output: `explorations/review-round143-claude-output.txt`.

- **Support isolation.** On a Frobenius cycle of length o ∈ {3, 4, 5, 7} with p ∈ {3, 5}, the script expands exp(cC) exactly over ℚ[c].
  - C uses the characteristic-zero ordinary powers Γ_e^{p^j}, e ∈ {1, 3}, with unit l′, truncated at the cap w_i + w_j.
  - For adjacent, next-adjacent and far pairs, the only surviving monomials are 1, w_i, w_j and w_i + w_j. Their coefficients are 1, c, c and c². This is the isolation the mixed rows rely on.
  - At the cap pw_i, the coefficients are exactly c^r/r! for r < p, and c^p/p! + c at r = p.
  - All cases pass.
- **Witness residues.** I drew 200 random pairs ℓ_i, ℓ_j ∈ pℚ_(p) with exact valuation 1, using the fixed seed 143, for p = 3 and p = 5. Every case passes all six divisibility and residue checks in 2.5.
- **Codex script.** `round143_cross_tooth.py` runs cleanly. It reports 45 single-edge, 99 mixed and 495 integral character controls, with every block rank full.
- **Regression.** I ran 75 scripts (`round*.py`, `claude_*.py`, `nonmaximal_cm_theta_note.py`, `prime_circle_product_sieve.py`, `prime_gearbox_collision_gear.py`, `test_audit_lean_axioms.py`) in the PR worktree. None failed, and the working tree stayed clean.

Limits of my recomputation: the cycle models use unit l′ and a single Frobenius orbit. They confirm support isolation and leading coefficients. They do not independently recompute the full filtered rank on large orbits; there I rely on the written proof plus the Codex script.

## 4. Notes

1. **Log number collision.** Codex's Round 143 entry uses 599. PR #58 (Claude T1.4) already uses 599, and #59 to #61 use 600 to 602. Whichever of the two PRs merges second should renumber its entry. This review uses 603.
2. **The gap is a bracket.** N(1 + 3ε) + 2Mε ≤ gap ≤ 4N + 2M comes from a lower profile and an explicit upper witness. The exact gap is not determined. Summaries and maps should keep "≤" and should not quote either end as the value.
3. **Range of the witness.** The residues L_i(Y) = −Y_{gi} are a specific family of principal rational Weil rotations. The upper bound is a witness. It says nothing about general data.
4. Round 143 makes no claim of new RH progress. The notes correctly keep cross-tooth accumulation separate from any Count improvement.
