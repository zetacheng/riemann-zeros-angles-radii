# Round 140 · Independent review (Claude)

Reviewed head: `cd34f580fa28f6c5d104041fd478e042bcdaca97` (PR #49). Reviewer: Claude. This review is one of two AI reviews. Neither review replaces a formal proof check or external peer review.

## Verdict

**Conditional PASS.** I found no mathematical error in the claims as scoped. The conditions are scope conditions, listed in the last section. They need no new computation before merge.

## 1. Scope and protected content

- The diff against `origin/main` touches only:
  - `explorations/round140-*.md`, `scripts/round140_collision_residue.py`;
  - `lean-upstream/GearResidue.lean`;
  - the generalized `audit_tensor_axioms.py` and the workflow entry for GearResidue;
  - the log, map and register.
- `paper/`, `notes/`, `validation/`, `data/` and the Lean 4.19.0 tree `lean/` are unchanged (`git diff --quiet origin/main`).
- The Count bound, v50, the Round 136D scope and M3 status are untouched. No document claims RH progress.

## 2. Source build (raw log recount)

- Run 47564592110 was triggered by workflow_dispatch with `source_build=true` on commit `34c853d`.
- `git diff 34c853d cd34f580 -- lean-upstream .github` is empty, so the run covers the reviewed head.
- From the raw job log:
  - The build ran from 20:18 to 22:52 UTC and executed 16852 jobs.
  - The only download was the toolchain. There was no Mathlib cache activity.
  - All 37 `#print axioms` reports list only `propext`, `Classical.choice` and `Quot.sound`.
  - The audit lines read "Verified 19 TensorLaw" and "Verified 2 GearResidue".
  - No `sorry` appears.
- The source-build requirement is met for `GearResidue.lean`.

## 3. Formal statements (GearResidue.lean)

**`weightedCoeff_mul_scale`** is the rank-one covariance identity
r^{|ν|}·a_ν(g) = σ(a_{π⁻¹ν}(f)), for an `IsJetConjugate` pair at scales J and rJ.
- The factorial weighting matches `BoundAttained`'s ∏ l! convention.
- The index pull-back `pullIndex` has the direction the documents use.
- Nothing about v(r) = 0 or residue normalization is formal. These are written arguments.

**`weightedCoeff_rat_finite`** takes the real Weil eigenvalue χ as a **hypothesis** (`hχ`) and concludes χ·a_ν(T f) = a_ν(f).
- The following are written proofs, as the research decision table states correctly:
  - the explicit value χ = C_ν = ∏Φ_τ(η)^{ν_τ};
  - its specialization at η = ζ_{q₁} and at η = −1;
  - the ideal argument.
- The formal content is therefore the transport of an eigenvalue to coefficients, not the separation theorem itself.

## 4. Written mathematics checked by hand

**Minor identity.** Let a(Tg) = λ_α a(g) and b(Tg) = λ_β b(g). Then

D(f,Tg) − λ_α D(f,g) = (λ_β − λ_α)·a(f)·b(g).

- Both terms of D lie in the minor ideal 𝔡, provided Tg is again an admitted generator, or an R-combination of admitted generators.
- So (λ_β − λ_α)J₁ ⊆ 𝔡 ⊆ J₁, and 𝔡 = J₁ when λ_β − λ_α is a unit.
- Correct.

**Units.** Distinct roots of unity of order prime to p differ by a unit at p. This holds because ∏_{k≠0}(1 − ζ^k) = n is a p-unit. The η = ζ_{q₁} test (Σ m_τ α_τ ≢ Σ m_τ β_τ mod q₁) and the η = −1 parity test are both valid sufficient criteria.

**Decomposition group.** The relative decomposition group of inert (p) in E/K is ⟨p² mod q₁⟩. An odd power of −p lies in it iff o₁ = ord_{q₁}(−p) is odd. The script asserts this, and I re-derived it.

**Orbit obstruction (Task C).** The F₉ counterexample is correct:
- det[(1, θ(1)), (w, θ(w))] = θ(w) − w = −2w ≠ 0.
- It refutes only the formal implication "return + semilinear covariance ⇒ rank drop".

## 5. Independent recomputation

The script and all 69 regression scripts pass (0 failures). I ran them in a separate worktree, and the working tree stayed clean. With my own code (sympy `n_order` and Legendre symbols, independent of the PR script) I confirmed:

- d = 230999, s = 1 gives q₁ = 8981280.
- The inert collision candidates with o₀ odd are 479, 5519, 10799, 12239, 14159 and 18959.
  - Only 479 has o₁ odd (1215). It is therefore the only one with a fixed-place lift.
  - The other five have o₁ ∈ {2430, 270, 810, 2430, 2430}.
  - "Five of six" is correct.
- 10559 is split at d = 230999 and inert at d = 46199. 46199 is the first prime d ≡ 9239 (mod 18480) with 10559 inert.
- At d = 46199, p = 10559: o₀ = 3 and o₁ = 243.

## 6. Scope conditions to keep explicit

1. **Admissibility of T_η.** The separation proof needs T_η = ω(1, ratEmbed(γ_η).2) to map the admitted generator family into the same R-module, including the signed translates and the Round 138 chart conditions. The documents state this. A reader should see it as a hypothesis of the restricted equality theorem, not a consequence of the collision analysis.
2. **The existential pair is not the Round 139 pair.**
   - 𝔡 = J₁ is proved for a parity-separated actual pair at d = 230999, p = 479.
   - The fixed Round 139 pair (α, β) remains unclassified.
   - After this round, a strictness question 𝔡 ⊊ J₁ can survive only for pairs with equal characters under every admissible rational rotation.
   - The handoff should state this residual class directly.
3. **No collision loss.** As the documents already say:
   - Nothing here makes the a/p^e term an exact loss.
   - Nothing here applies the rank-12 bound-attainment theorem to a rank-one minor.
4. **Gearbox reading.** The new result is an explanatory refinement:
   - A collision (a q₀ mirror hit at an odd step) is a statement about reduced labels.
   - Compatible coefficient transport depends on the parity of the full order o₁.
   - The two can disagree, and do for five of the six candidates.
   - This is worth one sentence in the collision-gear note in a later PR. It is not needed for this merge.

Merge remains subject to the author's explicit authorization.
