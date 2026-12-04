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
