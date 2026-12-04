# Upstream-compatible Lean formalization

This directory is separate from `lean/`. It targets the pinned upstream
`leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c`
and its toolchain (`lean-toolchain`, `v4.37.0-rc1`). The existing Lean 4.19.0
project in `lean/` and its CI are not affected.

The plan and priorities are in
[`explorations/upstream-lean-formalization-feasibility.md`](../explorations/upstream-lean-formalization-feasibility.md).

## Probe (current stage)

The workflow `.github/workflows/lean-upstream-probe.yml` does the following:

1. Checks out the pinned upstream into `upstream/`.
2. Installs the upstream toolchain with elan.
3. Runs the upstream's `lake exe cache get`, which restores the Mathlib, Tau Ceti and project caches.
4. Compiles `Probe.lean`, which checks the import closure, and `ProbeNames.lean`, which checks the pinned declarations. Both are compiled with `lake env lean` from inside the upstream checkout, so no upstream file is modified.

A manual run can also build the import closure from source (input `source_build`).

## Verification standard

The upstream cache documentation states that its cached files are not verified. A
probe or development build may use the cache. A formalization offered for formal
acceptance must also pass a build from source without the cache, with only the
standard axioms (`propext`, `Classical.choice`, `Quot.sound`) and no `sorry`.

## Probe result (4 December 2026)

Run [47283491522](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/47283491522), on a GitHub-hosted `ubuntu-latest` runner, completed in under 4 minutes:

- **Cache restore:** succeeded for Mathlib (9133 files), Tau Ceti and all 803 upstream modules, and `lake build --no-build` reported nothing left to compile.
- **`Probe.lean`:** compiles; the import closure is available.
- **`ProbeNames.lean`:** compiles. The four pinned declarations resolve with their full signatures: `New.Parameters.exists_isJetConjugation`, `New.Parameters.IsJetConjugation.map_apply_finVec`, `New.Parameters.exists_intVacuum_ne_zero` and `New.Parameters.norm_jet_minorProd_le_of_isChargeExponent`.

Two earlier runs failed on probe setup. Lean v4.37 requires input files under the package root, and one namespace was wrong. Both are fixed. Building from source without the cache has not been tested yet. It is needed for formal acceptance and can be started manually with the input `source_build`.
