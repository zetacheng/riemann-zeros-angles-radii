# Round 141 · Independent review (Claude)

Reviewed head: `dbf0e336aa56da6bd36ca73164c46a8813dbbd5c` (PR #50, stacked on PR #49 at `68e34a5`). Reviewer: Claude. This is one of two AI reviews. Neither replaces a formal proof check or external peer review.

## Verdict

**Conditional PASS.** I found no mathematical error. The strictness theorem for the pair (α, β) = (0, p e_τ + e_τ′) holds as written. Its load-bearing step, the integrality of U_f in A·O, matches the pinned source as far as I checked. The conditions below are precision and scope notes and need no new computation before merge.

## 1. Scope and protected content

- Relative to PR #49, the diff touches only:
  - `explorations/round141-*.md`, the register, the map and the log;
  - `scripts/round141_residual_weil.py`;
  - `lean-upstream/GearHeisenberg.lean` and its workflow entries;
  - in the Lean 4.19.0 tree, the new file `lean/RiemannResidualWeil.lean` and an additive `lakefile.toml` entry (target name plus `[[lean_lib]]`).
- No existing file under `lean/` is changed. Every earlier round used the same additive pattern.
- `paper/`, `notes/`, `validation/` and `data/` are unchanged against `origin/main`.
- The Count bound, v50 and M3 status are untouched, and no RH progress is claimed.

## 2. Source build: raw log recount

Codex reports that the raw transcript was unavailable to it. I fetched the job log through the REST API (job 145876412986, run 47584545018).

- The run was a workflow_dispatch on commit `d3887d0`, from 23:50 to 02:27 UTC, and concluded success.
- `git diff d3887d0 dbf0e33 -- lean-upstream .github` is empty. The two later commits change only the strictness note and the verification log, so the run covers the reviewed head.
- "Build completed successfully (16852 jobs)". The last progress line is [16851/16852].
  - The only `curl` was elan-init, with toolchain `none`.
  - The cache-detection grep printed nothing.
- There are 39 `#print axioms` reports, all exactly {propext, Classical.choice, Quot.sound}. I checked the three line-wrapped reports in full.
- The audit lines read "Verified 19 TensorLaw", "Verified 2 GearResidue" and "Verified 2 GearHeisenberg".
- The only `sorry` match is the guard command itself.
- Final-head checks: `build` success, `cache-probe` success, `source-build` skipped (it is dispatch-only).

## 3. Lean statements

- **`GearHeisenberg.signedVacuum_eigen`:** an integral translation y acts on H(x)I by the character ψ(x̄·y). This follows directly from the pinned commutator and the fact that I is fixed by lattice translations.
- **`GearHeisenberg.signedVacuum_constant`:** the constant jet coefficient of H(x)I equals semichar(x)·I(finVec x). This is exactly the identity the strictness proof uses to place the Fourier weights a_i in A.
- **`RiemannResidualWeil.gap_mem` / `gap_mul_le`:** (v − u)·J₁ ⊆ 𝔡 for any diagonal T. This formalizes the Round 140 minor identity generically over a commutative ring.
- **`RiemannResidualWeil.coordinate_split`:** a unit gap yields a vector killing b while keeping a.
- The theta strictness argument itself is written mathematics, as the decision table states.

## 4. Strictness proof checked by hand

**Decomposition.** The pinned normal form is F(ϖz) = W · exp((ϖ^{p+1}/p)·Σ_{e∈S,j} l_{ej}Γ_e^{p^j}), with Γ_e = Σ_τ z_τ^{p^e} z_{pr_e τ}.
- The only exponent term of total degree p + 1 is e = 1, j = 0.
- Nonlinear exponential terms start in degree 2(p + 1).
- So [z^β] of the exponential equals (ϖ^{p+1}/p)·l′₁,₀·[z^β]Γ₁. Here [z^β]Γ₁ = 1, because τ′ ≠ τ and p > 1.
- Cross terms with U_f vanish, since the exponential has no degree 1 through p part.
- This gives b = κa + e with κ = (p − 1)!·l′₁,₀, which is a unit.

**Error valuation.**
- v(ϖ) = 1/(p² − 1) for inert p, from `varpiValuation` = piPrimeValuation/(primeNorm − 1) = 1/(p² − 1).
- v(p!) = 1, and [z^β]U_f has valuation at least u.
- Therefore v(e) ≥ u + 1 − (p + 1)/(p² − 1) = u + 1 − 1/(p − 1). Correct.

**Minor.**
- D(f,g) = a(f)e(g) − a(g)e(f), since the κ terms cancel exactly.
- Hence inf v(𝔡) ≥ 2u + ε.
- The Fourier generator f₀ attains v(a) = v(b) = u, so J₁ contains an element of valuation exactly 2u.
- Strictness follows from valuations alone.

**Upper bound.** For δ = β, the Round 141 classification gives:
- paired case: S_τ − p·S_{s_cτ} = p − p·1 = 0;
- self case: S_τ = p + p^{2j₀} ≡ p − p ≡ 0 (mod p^h + 1), using s_c = p^{2j₀} in H.

So the pair is degenerate with m = 0, 𝔠 = pR, and p·J₁ ⊆ 𝔡. I recomputed both cases independently:

| p | modulus | case | h | j₀ | test |
|---|---|---|---|---|---|
| 13 | q₁ = 8981280 | paired | 4860 | — | S_τ − p·S_{s_cτ} = 0 |
| 479 | q₁ = 8981280 | self | 1215 | 608 | S ≡ 0 mod p^h + 1 |
| 10559 | q₁ = 4490640 | self | 243 | 122 | S ≡ 0 mod p^h + 1 |

This is consistent with the remark that the mechanism is the same in collision and noncollision settings. It is also why the Round 140 rational Weil separation cannot apply to this pair: Γ₁ is itself the torus-invariant tooth–partner pairing.

**Pinned-source cross-checks** (upstream at 5b395ff):
- `exists_hasNormalForm` fixes ϖ and l **before** the universal quantifier over (u, m, H). The common exponential is therefore uniform across all translates, which is the point the proof relies on.
- `partnerExponents` contains every odd e for inert p, so e = 1 ∈ S, and l₁,₀ is a unit.
- `coupling` matches Γ_e above.

## 5. Precision and scope conditions

1. **Valuation vs ideal membership.**
   - The strictness 𝔡 ⊊ J₁ and both gap bounds use only valuations.
   - The ideal identities B₁ = A and A = A′ use that membership in R is decided by v_p, i.e. that R is a valuation ring at the chosen place. The note's phrase "imposes no discreteness on R" should be read together with that condition.
   - This affects the presentation, not the strictness.
2. **Phase units.** The proof uses that the signed phases semichar(x) and r_{ij} are p-units. For integral shifts these are roots of unity of order prime to p. One sentence citing where the pinned proof gives this would close the step.
3. **Specific expansion.** The A·O integrality depends on the specific Fourier expansion in the pinned proof of `exists_intVacuum_eq_sum_of_isThetaFunction`, not on an arbitrary `IsVacuumExpansion` witness. The note says this correctly. A future formalization must reproduce that construction, not cite the existential.
4. **What the result does and does not give.**
   - It answers the Round 139 question "𝔡 ⊊ J₁?" positively for one explicit, natural pair on the actual admitted family.
   - It does not resolve the fixed Round 139 pair.
   - It does not determine the exact gap in [1 − 1/(p − 1), 1].
   - It gives no Count improvement and no global cutoff statement.
5. **Round 140 revisions (68e34a5).** Both of my Round 140 conditions are addressed:
   - T_η-stability is cited through `omega_mem_standardData` in both directions.
   - The residual strictness class is stated as λ_α ≡ λ_β mod 𝔪_R on all of 𝒯_p.
   - The collision-gear note now separates reduced collision (o₀) from full fixed-place compatibility (o₁).

## 6. Regression

- All 70 regression scripts pass (0 failures) in a separate worktree, and the working tree stayed clean.

Merge of #49 and #50 remains subject to the author's explicit authorization.

## Final review at `5c5561b` (Claude)

**Verdict: PASS.** I found no mathematical error, and the three conditions from §5 are resolved. Merge still requires the author's explicit authorization, and PR #49 must merge first.

- **Revision scope** (`23e1fe6..5c5561b`):
  - One Lean 4.19.0 file, `lean/RiemannResidualWeil.lean`, gained four theorems (+112 lines). Ten documentation files changed.
  - This review record and contribution 588 are unchanged.
  - The branch is still stacked on PR #49 at `68e34a5`, which is still that PR's head.
  - Against `origin/main`, the Lean 4.19.0 tree shows only the added file and the additive lakefile entry. `paper/`, `notes/`, `validation/` and `data/` are unchanged.
- **Fresh cold build, raw log recount** (run 47611606004, job 145962323254). I fetched the transcript through the REST API.
  - The run was a workflow_dispatch on `660ee49` and concluded success.
  - `lean-upstream/` and `.github/` show no diff from `660ee49` or from `dbf0e33` to `5c5561b`.
  - "Build completed successfully (16852 jobs)".
  - The only download was elan-init. The cache and sorry greps matched only the guard commands themselves.
  - All 39 axiom reports are exactly {propext, Classical.choice, Quot.sound}, as parsed with line wraps joined.
  - The audit lines read "Verified 19 TensorLaw", "Verified 2 GearResidue" and "Verified 2 GearHeisenberg".
- **Final-head checks:** `build` success, `cache-probe` success; `source-build` is dispatch-only.
- **Regression:** all 70 isolated regressions pass, and the working tree stayed clean.
- **New Lean theorems:** read against the written proof.
  - `principal_mem_iff` and `principal_contract` give the quotient test in R = K_ι ∩ O and the contraction cO ∩ R = cR. This closes my §5.1 condition at the generic level.
  - `leading_term_minor_bound` takes b = κa + e with v(κ) = 1 and κ in the ambient field. Under a uniform error bound s strictly below the attained constant value, it yields both projection bounds, the equality at f₀, and the minor bound v(a(f₀))·s.
  - `projections_eq_and_minor_lt` concludes span(a) = span(b), 𝔡 ⊆ the valuation cut, and 𝔡 < J₁. Its strictness step correctly uses 0 ≤ s < v(a(f₀)), so a(f₀) ≠ 0.
  - Valuations are multiplicative, so "≤" means "at least as divisible", and the statements match the written argument.
  - As the response matrix states, the theta-specific inputs remain written proofs. These are the particular Fourier witnesses, the ideal-valued normal form and the first-partner extraction.
- **Phase units** (§5.2). The revision uses that `semichar` has finite order, so its image has valuation zero. This holds for any root of unity: xⁿ = 1 forces v(x) = 0, even when p divides the order. The explicit Heisenberg multiplier has norm one by `norm_map_selfDualAddChar`. An existential multiplier is used only integrally. Resolved.
- **Specific expansion** (§5.3). The proof now follows the particular witnesses of `exists_intVacuum_eq_sum_of_isThetaFunction`, with xᵢ, aᵢ = M⁻¹I(finVec xᵢ) and M = (b²)^{|Φ×n|} made explicit. A nonzero least-valuation weight exists because I ≠ 0. The source-level formalization targets are listed accurately.
- **Upper bound.** The direct residue computation (x^p·x^{−p})⁻¹ = 1 gives m = 0 and 𝔠 = pR. This agrees with my independent recomputation for p = 13, 479 and 10559.

Open, as the PR states: the fixed Round 139 pair, the exact gap in [1 − 1/(p−1), 1], pinned numerical theta coefficients, higher partners, multi-row accumulation, and any bridge to Count. Count, M3, Level IV, v50 and RH status are unchanged.
