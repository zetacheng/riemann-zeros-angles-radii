# Upstream-compatible Lean formalization

This directory is separate from `lean/`. It targets the pinned upstream
`leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c`
and its toolchain (`lean-toolchain`, `v4.37.0-rc1`). The existing Lean 4.19.0
project in `lean/` and its CI are not affected.

The plan and priorities are in
[`explorations/upstream-lean-formalization-feasibility.md`](../explorations/upstream-lean-formalization-feasibility.md).

## Verification paths

| Path | When | What it establishes |
| --- | --- | --- |
| **Cache-assisted development** (`cache-probe` job) | Pull requests, and manual runs without `source_build` | Restores the upstream's published compiled caches with `lake exe cache get` and compiles the files here against them. The upstream states that these caches are **not verified**, so this path is for development only and verifies nothing. |
| **Source-build verification** (`source-build` job) | Manual runs with `source_build=true` only | Runs on a fresh runner. It runs no `cache get`, blocks the cache hosts in `/etc/hosts`, builds the import closure (upstream modules, Tau Ceti and Mathlib) from source with `pipefail`, fails on any cache activity in the log, and then compiles the files here. It records the toolchain, the pinned dependency revisions and the build duration in the job summary, and keeps the build log as an artifact. |

**Acceptance rule.** A theorem formalized here is formally accepted only after (1) a source build in which it uses only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`) and no `sorry`, (2) an independent review of its statement, and (3) the author's authorization to merge. The cache path is not needed for acceptance.

**Feasibility.** On GitHub-hosted runners a cold source build of the closure (16584 jobs) has taken between 1 h 37 min and 2 h 46 min, inside the 355-minute job limit.

**Compilation.** `Probe.lean` and `ProbeNames.lean` are compiled on their own. The formal files listed in `FORMAL_ORDER` in the workflow (`VacuumUnit`, `PeriodUnit`, `CMUnits`) are compiled in that order to `.olean` files as modules `LeanUpstream.<Name>`, so later files import earlier ones. All outputs go to an untracked directory; nothing in the tracked upstream tree is changed.

## Accepted results: Round 136D unit theorems

All results below passed a source build with standard axioms only and no `sorry`. Their statements were reviewed independently, and they were merged with the author's authorization.

| Theorem | File | Merged in | Source build | Statement |
| --- | --- | --- | --- | --- |
| `LeanUpstream.VacuumUnit.norm_vacuumRatio_eq_one` | `VacuumUnit.lean` | PR #37 | [47406999694](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47406999694) | `‖ιₚ(σ(v) c / v)‖ = 1` for `L vacElem = c • ω(u) vacElem`, `v = vacuumScale ^ rank`, given that `σ` is an isometry for `‖ιₚ ·‖` and `ω(u)` is integral above `p`. |
| `exists_vacElem_eq_smul_omega_integral`, `exists_norm_vacuumRatio_eq_one`, `exists_norm_vacuumRatio_eq_one_of_selfConj` | `VacuumUnit.lean` | PR #37 | same | The integrality of `ω(u)` follows from `b` being a unit above `p`, using the decomposition `b = u a` of the pinned `exists_map_schrodingerOp`. The isometry follows from a compatible isometric `τ` on `ℂ_p`. The unit condition on `b` holds when the places of `E` above `p` are self-conjugate. |
| `LeanUpstream.VacuumUnitInert.exists_norm_vacuumRatio_eq_one_of_inert` | `VacuumUnit.lean` | PR #39 | [47439886084](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47439886084) | Vacuum-unit theorem when the places of `K` above `p` are self-conjugate. The `K`-adelic origin `b = finAdeleIncl K E β` is recorded by copying the pinned proofs. |
| `LeanUpstream.PeriodUnit.norm_period_ratio_eq_one`, `norm_scale_ratio_eq_one` | `PeriodUnit.lean` | PR #40 | [47444671595](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47444671595) | `‖ιₚ(Ω/Ω₀)‖ = 1` and `‖ιₚ(t/J)‖ = 1`, given two-sided lattice maps with `ιₚ`-unit multipliers and the isometry of `σ`. |
| `LeanUpstream.CMUnits.exists_joint_units` | `CMUnits.lean` | PR #41 | [47452060666](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47452060666) | At a prime `p` inert in `K`, **one** jet conjugation satisfies both `‖ιₚ(t/J)‖ = 1` and `‖ιₚ(σ(v) c / v)‖ = 1`. |

**Inputs of the joint theorem.**

- `hτ`, `hτ_norm`: `σ` is compatible through `ιₚ` with an isometric automorphism `τ` of `ℂ_p`. This is the compatible local–global pair of the domain audit. It is an assumption, not derived.
- `hp`: `(p)` is a prime ideal of `𝓞_K`, that is, `p` is inert in `K`.
- `hpK`: every finite place of `K` above `p` is self-conjugate. This follows from `hp`; the derivation is formalized separately in PR #42.

**Copies of pinned proofs.** Several declarations repeat pinned upstream proofs verbatim, with statements strengthened only to record data that the pinned statements leave existential:
- `exists_isJetConjugate_translates_incl` and `exists_isJetConjugation_incl` (in `VacuumUnit.lean`);
- `complex_multiplication_theta_lattice`, `exists_isJetConjugate_translates_cm` and `exists_isJetConjugation_cm` (in `CMUnits.lean`).

In each case the diff against the pin consists only of the renamings and additions that this requires.

## Files

- `VacuumUnit.lean`: the vacuum-unit theorem and its general inert form. The proof is the sup-norm argument of `explorations/level-one-vacuum-galois-audit.md`. Translates of the integral vacuum by integral signed Heisenberg operators do not increase `sup_x ‖ιₚ(f(finVec x))‖`, and `b` is a unit.
- `PeriodUnit.lean`: the period-unit theorem, with the lattice maps as hypotheses (stage A). It uses the pinned `CMLattice.norm_le_one_of_mapsTo_lattice`.
- `CMUnits.lean`: stage B and the joint theorem. `exists_multiplier` writes `𝔠 = (p)ᵏ 𝔠'` with `(p) ∤ 𝔠'` and takes `m = N(𝔠')`. Then `p ∤ m`, because an element of additive order `p` in `𝓞_K/𝔠'` would lie in `𝔠'`, as `𝔠' + (p) = 𝓞_K`. Also `m N(𝔠) ∈ 𝔠²` and `m 𝔠² ⊆ N(𝔠) 𝓞_K`. `lattice_maps` derives the lattice maps from the description `Λ_D = {Ω a / N(𝔠) : a ∈ 𝔠²}` of the conjugate lattice.
- `Probe.lean`, `ProbeNames.lean`: the original availability probes.

## Prime Gearbox: collision gear (development path)

`GearCollision.lean`, module `LeanUpstream.GearCollision`. For an inert prime `p` (`χ_K(p) = −1`) with `o₀ = ord(−p mod q₀)`:
- `isCollision_iff_of_inert`: `IsCollision p S τ e ↔ (e odd ∧ o₀ ∣ e ∧ τ ∈ aPlaces \ S ∧ −p^e τ ∉ S)`. The forward direction is the upstream `IsCollision.ne_and_odd_and_dvd`; the converse uses the upstream `placeOfInt_mul_mem_aPlaces_iff`.
- `isCollision_empty_of_inert` and `exists_isCollision_empty_iff_of_inert`: with nothing removed, every odd multiple of `o₀` is a collision at every a-place, and a collision exists exactly when `o₀` is odd.

Status: compiles against the cache with standard axioms only (run [47527166311](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47527166311)). Source build passed: run [47527628648](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47527628648) on commit `44ec3fb`, 16852 jobs in 2 h 08 min, cache hosts blocked, no cache activity. All 35 axiom reports (13 earlier, 19 `TensorLaw`, 3 `GearCollision`) list the standard axioms only, with no `sorry`.

## Not yet formalized

- The Round 138 signed-generator tensor law, which Codex is writing. It is the acceptance gate for Round 139 (PR #36).
- The Round 139 joint-image theorem.
- The complete Round 136D Galois covariance `S_{c^σ}(Lf) = σ_p(S_c(f))`.

## History

- 4 December 2026, probe: run [47283491522](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47283491522) restored the caches (Mathlib 9133 files, Tau Ceti, all 803 upstream modules) and compiled both probes in under 4 minutes. Two earlier runs failed on probe setup: Lean v4.37 needs input under the package root, and one namespace was wrong.
- Source builds: [47371130411](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47371130411) (1 h 37 min, first vacuum-unit file), [47406999694](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47406999694) (1 h 53 min), [47439886084](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47439886084) (2 h 46 min), [47444671595](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47444671595) (1 h 51 min) and [47452060666](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47452060666) (1 h 50 min, all three formal files). All passed, with no cache activity.
- Statements in earlier versions of this file that the source build was untested, that the general inert case was missing, or that stage B was not done are superseded by the results above.
