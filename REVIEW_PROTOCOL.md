# Review protocol

These rules are permanent. They apply to every review commit and merge. The author adopted them on 2 December 2026, after the incident recorded in contribution entry 473.

1. **Stage named files only.** Never stage review work with `git add -A` or `git add .`. Stage only the named files that the round explicitly requires.
2. **Run regenerating scripts out of tree.** Tests that may regenerate figures, tables or experimental data (for example `scripts/fig*.py`, `run_all.sh` and the paper experiment scripts that write to `paper/figures/` or `validation/`) run in a separate worktree or a temporary directory, never in the review checkout.
3. **Fix random seeds.** Randomized experiments use a fixed seed, so their outputs are reproducible.
4. **Check the full diff before merging.** Before any merge, inspect the full diff against the base (`git diff --stat <base>...<head>` and the file list). Confirm that archived or finalized material (`paper/`, `paper/history/`, `notes/`, `validation/`) has not been changed unintentionally.
5. **Merge only with authorization.** Merges happen only on the author's explicit authorization.

## Roles

The author adopted the following on 3 December 2026 (contribution entry 558).

- **Codex** is the primary research and implementation agent. It produces the rounds, proofs, source audits, exact computations and Lean code.
- **Claude** and **ChatGPT** act as independent reviewers. They also assess research directions and verify proof dependency chains.
- **No substitute for proof or peer review.** Agreement between the two AI reviewers is not a formal mathematical proof and does not replace external peer review.

## Tiered review

Every submission is assigned to the highest tier that applies. The tier is stated in its review handoff.

| Tier | Submission | Required review |
| --- | --- | --- |
| 1 | Exploratory research, non-load-bearing theorems, negative results and counterexamples | One independent review, by ChatGPT or Claude |
| 2 | New core or load-bearing mathematical theorems, meaning results that later rounds or the paper rely on | Independent reviews by both ChatGPT and Claude |
| 3 | A new M3 relation or a strict improvement of the Count bound | Both independent reviews, plus formalization of the key load-bearing proofs |
| 4 | Updates to the formal paper | Both independent reviews, full verification (build, archive, protected files, scripts, Lean) and a check of the proof dependency chain |
| 5 | A claimed proof of RH | Complete formalization, both independent reviews and review by external mathematical experts |

How the tiers are applied:

- **Promotion to Tier 2.** A Tier 1 result that a later round starts to rely on is promoted to Tier 2. It then needs the second review before that later round can be accepted. An example is Round 136D, whose Level IV theorem Rounds 137–138 build on; it received its second review in PR #33.
- **Disagreement.** Where the two reviewers disagree, the submission stays unmerged until the disagreement is resolved or the author decides. The author's final decision settles whether to merge. It is not a substitute for mathematical proof and does not waive an unresolved mathematical error. A finding of error stays recorded as open until a corrected argument has been reviewed.
- **Formalization.** For formalization requirements, see the upstream-compatible Lean plan in `explorations/upstream-lean-formalization-feasibility.md`. The existing Lean 4.19.0 research environment and verified historical results are not modified.
