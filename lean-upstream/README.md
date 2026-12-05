# Upstream-compatible Lean formalization

This directory is separate from `lean/`. It targets the pinned upstream
`leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c`
and its toolchain (`lean-toolchain`, `v4.37.0-rc1`). The existing Lean 4.19.0
project in `lean/` and its CI are not affected.

The plan and priorities are in
[`explorations/upstream-lean-formalization-feasibility.md`](../explorations/upstream-lean-formalization-feasibility.md).

## Two separate paths

| Path | When | What it establishes |
| --- | --- | --- |
| **Cache-assisted development** (`cache-probe` job) | Pull requests, and manual runs without `source_build` | Restores the upstream's published compiled caches with `lake exe cache get` and compiles the probes against them. The upstream states that these caches are **not verified**, so this path is for development only and verifies nothing. |
| **Source-build verification** (`source-build` job) | Manual runs with `source_build=true` only | Runs on a fresh runner. It runs no `cache get`, blocks the cache hosts in `/etc/hosts`, builds the import closure (upstream modules, Tau Ceti and Mathlib) from source with `pipefail`, fails on any cache activity in the log, and then compiles the probes. It records the toolchain, the pinned dependency revisions and the build duration in the job summary, and keeps the build log as an artifact. |

**Status.** The source-build path has been run twice on the hosted runner (1 h 37 min and 1 h 53 min, well inside the 355-minute limit; see the runs recorded below). A successful source build, with only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`) and no `sorry`, is mandatory before a load-bearing theorem formalized here is formally accepted. It is not required for development work.

## Probe result (4 December 2026)

Run [47283491522](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47283491522), on a GitHub-hosted `ubuntu-latest` runner, completed in under 4 minutes:

- **Cache restore:** succeeded for Mathlib (9133 files), Tau Ceti and all 803 upstream modules, and `lake build --no-build` reported nothing left to compile.
- **`Probe.lean`:** compiles; the import closure is available.
- **`ProbeNames.lean`:** compiles. The four pinned declarations resolve with their full signatures: `New.Parameters.exists_isJetConjugation`, `New.Parameters.IsJetConjugation.map_apply_finVec`, `New.Parameters.exists_intVacuum_ne_zero` and `New.Parameters.norm_jet_minorProd_le_of_isChargeExponent`.

Two earlier runs failed on probe setup. Lean v4.37 requires input files under the package root, and one namespace was wrong. Both are fixed. Building from source without the cache has not been tested yet. It is needed for formal acceptance and can be started manually with the input `source_build`.

## Formalized results (development path)

| File | Theorem | Status |
| --- | --- | --- |
| `VacuumUnit.lean` | `LeanUpstream.VacuumUnit.norm_vacuumRatio_eq_one`: Round 136D vacuum-unit theorem, `‖ιₚ(σ(v) c / v)‖ = 1` for `L vacElem = c • ω(u) vacElem`, with `v = vacuumScale ^ rank`, given that `σ` is an isometry for `‖ιₚ ·‖` and `scalarFin n u` is integral above `p` | Source build passed (run 47406999694); accepted, restricted domain. |
| `VacuumUnit.lean` | `exists_vacElem_eq_smul_omega_integral`, `exists_norm_vacuumRatio_eq_one`: the two inputs derived. The integrality of `ω(u)` follows from the scale `b` being a unit at every place above `p`, using the same decomposition `b = u a` as the pinned `exists_map_schrodingerOp`; the isometry follows from a compatible isometric automorphism `τ` of `ℂ_p` with `ιₚ ∘ σ = τ ∘ ιₚ` | Compiles against the cache with standard axioms only (run [47373051603](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47373051603)). |
| `VacuumUnit.lean` | `exists_norm_vacuumRatio_eq_one_of_selfConj`: the unit condition on `b` derived from the pinned `selfDualAddChar` law when every place of `E` above `p` is self-conjugate | Same run. |

**Remaining input.** In the source construction `b = finAdeleIncl β` comes from an adele of `K`, so `b` is a unit above an inert `p` even when the places of `E` above `p` are not self-conjugate. That origin appears only inside the proof of the pinned `exists_isJetConjugate_translates`; the exported statements of it and of `exists_isJetConjugation` do not record it. So for a general inert `p` the unit condition on `b` stays a hypothesis here.

**Source build, first run.** Run [47371130411](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47371130411) on commit `1e2ccec`: cold build of the import closure with the cache hosts blocked, 16584 jobs in 1 h 37 min, no cache activity in the log. `norm_vacuumRatio_eq_one` compiles with axioms `propext`, `Classical.choice` and `Quot.sound` only, with no `sorry`. That commit does not yet contain the derived theorems; a second source build on the final file covers them.

**Source build, second run.** Run [47406999694](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47406999694) on commit `ad18922` (the final file): cold build with the cache hosts blocked, 16584 jobs in 1 h 53 min, no cache activity. `norm_vacuumRatio_eq_one`, `exists_norm_vacuumRatio_eq_one` and `exists_norm_vacuumRatio_eq_one_of_selfConj` compile with `propext`, `Classical.choice` and `Quot.sound` only, with no `sorry`. This meets the source-build requirement for these theorems.

**Acceptance.** After the independent statement review (ChatGPT: PASS, restricted domain) and author authorization, PR #37 was merged into `main` as `f81aa3a`. The accepted scope is the restricted domain: the vacuum-unit theorem with `b` assumed to be a unit above `p` (or every place above `p` self-conjugate) and a compatible isometric `τ`. The general inert case, which needs the `K`-adelic origin of `b`, is not yet formalized.

## General inert case (development path)

`VacuumUnit.lean`, namespace `LeanUpstream.VacuumUnitInert`:

- `exists_isJetConjugate_translates_incl` and `exists_isJetConjugation_incl` repeat the pinned `New.Parameters.exists_isJetConjugate_translates` and `New.Parameters.exists_isJetConjugation` verbatim. Only the statements change: they now record that the scale is `finAdeleIncl K E β` for a finite adele `β` of `K`. The proof diff against the pin consists only of the renamings this needs.
- `v_finAdeleIncl_eq_one`: at a place `w` of `E` whose restriction to `K` is self-conjugate, `incl β` is a unit when `incl β · (incl β)‾` is. The proof goes through `adeleMap_apply`, `exists_v_locMap_eq_pow` and `v_conjLoc`.
- `exists_norm_vacuumRatio_eq_one_of_inert`: if every finite place of `K` above `p` is self-conjugate (true for `p` inert or ramified in `K`), and `σ` is compatible with an isometric `τ` on `ℂ_p`, then there is a jet conjugation with scale `finAdeleIncl K E β` and `c ≠ 0`, `u` with `‖ιₚ(σ(v) c / v)‖ = 1`. This removes the unit hypothesis on `b`. The remaining input is the compatible isometric `τ`.

Status: compiles against the cache with standard axioms only (run [47439160667](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47439160667)). Source build passed: run [47439886084](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47439886084) on commit `d0f96ce` (the `VacuumUnit.lean` of this branch is unchanged since), 16584 jobs in 2 h 46 min, cache hosts blocked, no cache activity; all four theorems use the standard axioms only, with no `sorry`.

## Period-unit theorem, stage A (development path)

`PeriodUnit.lean`, namespace `LeanUpstream.PeriodUnit`:

- `norm_period_ratio_eq_one`: if multiplication by `m Ω/Ω₀` maps the lattice of `C` into that of `D`, multiplication by `m' Ω₀/Ω` maps it back, and `m`, `m'` are units for `‖ιₚ ·‖`, then `‖ιₚ(Ω/Ω₀)‖ = 1`. The proof uses the pinned `CMLattice.norm_le_one_of_mapsTo_lattice`.
- `norm_scale_ratio_eq_one`: with `C = cmCurve`, `Ω₀ = cmPeriod` and `σ` an isometry for `‖ιₚ ·‖`, the scale correction `t/J = (σ(PF)/Ω · areaScale) / jetScale` satisfies `‖ιₚ(t/J)‖ = 1`. This `t` has the same form as the scale constructed in the pinned `exists_isJetConjugate_translates`.

Status: compiles against the cache with standard axioms only (run [47443975909](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47443975909)). Source build passed: run [47444671595](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47444671595) on commit `16d2654`, 16584 jobs in 1 h 51 min, cache hosts blocked, no cache activity; both theorems use the standard axioms only, with no `sorry`. Stage B, which derives the two lattice maps from the pinned CM construction (`Λ_D = w𝔠²`, `Ω = w N(𝔠)`) at an inert `p`, is not done.

## Joint unit theorem and period-unit stage B (development path)

`CMUnits.lean`, module `LeanUpstream.CMUnits`. It imports `LeanUpstream.VacuumUnit` and `LeanUpstream.PeriodUnit`; the workflow compiles the formal files in the order `FORMAL_ORDER` to `.olean` files outside the tracked upstream tree.

- `exists_multiplier`: write `𝔠 = (p)ᵏ 𝔠'` with `(p) ∤ 𝔠'`. Then `m = N(𝔠')` is prime to `p` (an element of additive order `p` in `𝓞_K/𝔠'` would lie in `𝔠'` because `𝔠' + (p) = 𝓞_K`), `m N(𝔠) ∈ 𝔠²`, and `m 𝔠² ⊆ N(𝔠) 𝓞_K`.
- `complex_multiplication_theta_lattice`, `exists_isJetConjugate_translates_cm` and `exists_isJetConjugation_cm` copy the pinned proofs verbatim. Only the statements are strengthened, to record `𝔠`, `Ω`, `Λ_D = {Ω a / N(𝔠) : a ∈ 𝔠²}`, `t = σ(PF)/Ω · areaScale` and `b = finAdeleIncl K E β`.
- `lattice_maps`: derives the two lattice maps that stage A assumed, with multiplier `m`.
- `exists_joint_units`: at a prime `p` inert in `K` (the hypothesis is that `(p)` is prime in `𝓞_K`, together with self-conjugacy of the places of `K` above `p`), one jet conjugation satisfies both `‖ιₚ(t/J)‖ = 1` and `‖ιₚ(σ(v) c / v)‖ = 1`. The only analytic input is a compatible isometric `τ` on `ℂ_p`.

Status: compiles against the cache with standard axioms only (run [47450758769](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47450758769)). Source build passed: run [47452060666](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47452060666) on commit `7484c56`, 16584 jobs in 1 h 50 min, cache hosts blocked, no cache activity. The formal files were compiled in order to `.olean` files, and every theorem of `VacuumUnit`, `PeriodUnit` and `CMUnits` uses the standard axioms only, with no `sorry`. The self-conjugacy hypothesis follows mathematically from `(p)` being prime, but that derivation is not formalized, so both hypotheses are stated.
