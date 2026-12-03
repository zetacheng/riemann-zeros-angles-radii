# Upstream-compatible Lean formalization: feasibility assessment

*Claude (Anthropic, Claude Opus 5.5), 3 December 2026. The author requested this assessment (entry 558). Nothing in the existing `lean/` project, which uses Lean 4.19.0 with Mathlib only, is changed.*

## Why a separate project is needed

The repository's Lean project depends only on Mathlib (`lean/lakefile.toml`, toolchain `v4.19.0`). The pinned upstream `leanprover-community/riemann-hypothesis@5b395ffb` uses toolchain `leanprover/lean4:v4.37.0-rc1` and its own Mathlib revision. It has about 800 source files. Statements about the pinned definitions cannot be formalized in the current project, because those definitions include `intVacuum`, `finHeisenbergOp`, `exists_isJetConjugation`, `jetSeries` and the Count charts. A separate Lake project is needed, pinned to the upstream toolchain, with the pinned upstream as a git dependency.

## Findings

| Question | Finding |
| --- | --- |
| Toolchain | The `v4.37.0-rc1` release archive downloads from GitHub (HTTP 200 from the review environment). |
| Caches | Upstream CI restores Mathlib from `cache.mathlib.org` and its own modules from `rh-cache.taucetiproject.org` and `cache.taucetiproject.org`. None of these hosts is reachable from Claude's review sandbox. They are public over HTTPS and are expected to be reachable from GitHub-hosted runners. |
| Cold build | Upstream `build.yml` notes about two hours on 4 cores for builds without a cache baseline. Its main CI uses large self-hosted runners with a 360-minute timeout. A cold build of Mathlib plus the upstream chain in the review sandbox is not practical. |
| Scope of a build | `lake build` of a downstream module compiles only its import closure. The target theorems import deep parts of the upstream (vacuum, Weil and Count modules), so most of the upstream will be in the closure. |

**Assessment.** The approach is feasible on GitHub-hosted runners if the public caches restore. It is not feasible inside the review sandbox. The first step is a probe that builds a trivial module importing the needed upstream files.

## Proposed plan, in priority order

1. **Toolchain and dependency build.** Add a new top-level directory (for example `lean-upstream/`) with its own `lean-toolchain` (`v4.37.0-rc1`), a `lakefile` requiring the pinned upstream commit, and a separate GitHub workflow. The workflow restores the Mathlib and Tau Ceti caches and builds one probe file that imports `IntegralVacuum`, `JetConjugatesAndBounds` and `Count`. Success criterion: the probe builds within the runner time limit.
2. **Round 136D vacuum-unit theorem.** \(|\iota(\lambda)|_p=1\) for \(LI=\lambda\,\omega(u)I\), via the translation-invariant finite-value supremum.
3. **Round 136D period-unit theorem.** \(|\iota(\Omega/\Omega_0)|_p=1\) and \(|\iota(t/J)|_p=1\) at inert \(p\).
4. **Round 138 signed-generator tensor product law.** The product law for actual standard vacuum generators in disjoint row variables.
5. **Load-bearing theorems for the joint arithmetic image**, if Round 139 or later rounds produce them.

## Conditions

- The new directory and workflow must not touch `lean/`, its toolchain, its CI workflow or any verified historical file.
- If a central conclusion of Round 139 depends on the tensor product law, full formalization of that law is a formal acceptance condition for the round (Tier 3 for an M3 or Count result; otherwise as decided at review).
- Formalization runs alongside the mathematical research and does not pause it.
- Adding the new directory and workflow is a repository change and needs the author's authorization before it is merged.
