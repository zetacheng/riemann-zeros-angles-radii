# Review protocol

These rules are permanent. They apply to every review commit and merge. The author adopted them on 2 December 2026, after the incident recorded in contribution entry 473.

1. **Stage named files only.** Never stage review work with `git add -A` or `git add .`. Stage only the named files that the round explicitly requires.
2. **Run regenerating scripts out of tree.** Tests that may regenerate figures, tables or experimental data (for example `scripts/fig*.py`, `run_all.sh` and the paper experiment scripts that write to `paper/figures/` or `validation/`) run in a separate worktree or a temporary directory, never in the review checkout.
3. **Fix random seeds.** Randomized experiments use a fixed seed, so their outputs are reproducible.
4. **Check the full diff before merging.** Before any merge, inspect the full diff against the base (`git diff --stat <base>...<head>` and the file list). Confirm that archived or finalized material (`paper/`, `paper/history/`, `notes/`, `validation/`) has not been changed unintentionally.
5. **Merge only with authorization.** Merges happen only on the author's explicit authorization.
