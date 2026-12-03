# Round 138 verification

Baseline `80ed5fa232c6d41ec8ff6756e3bcfea137c80486`, reviewed candidate `d8dd608e000c259cf3115977fd206dabf063356f`, PR #31 review `6164535264`. Pinned upstream `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. Lean 4.19.0 and Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`.

## Lean

Recovered the final Round 137 clean-project output from the original isolated worktree. It ends with successful completion. Running the historical audit script there on that log checked 767 declarations, including 22 axiom-free declarations. The remaining 745 depend only on standard axioms.

For Round 138 the local project build was started in an isolated detached baseline worktree with no project `.lake/build` at launch and only the external dependency cache linked. The new target compiled after correcting an import path and the orientation of a finite sum rewrite. The final full invocation uses that worktree. The PR records the final completion outcome and GitHub checks.

    (cd "$work/lean" && PATH=/workspace/.riemann-lean-4.19.0/bin:$PATH lake build) > /tmp/round138-final-build.log 2>&1
    python scripts/audit_lean_axioms.py /tmp/round138-final-build.log

The Lean module covers exact joint kernels, diagonal lifting, termwise precision, wedge scaling and semilinear reindexing composition. The source tensor, admitted-frame and fixed Frobenius identities are documented mathematical proofs.

## Exact regressions

All 65 historical scripts plus the new script exited successfully in the isolated worktree. Command from its root:

    export PYTHONPATH=/tmp/round123-python
    printf '%s\n' scripts/round*.py scripts/nonmaximal_cm_theta_note.py scripts/test_audit_lean_axioms.py scripts/prime_circle_product_sieve.py |
      xargs -P 8 -I SCRIPT bash -c 'name=$(basename "$1"); if python "$1" > "/tmp/round138-regression-logs/$name.log" 2>&1; then printf "PASS %s\n" "$name"; else printf "FAIL %s\n" "$name"; exit 1; fi' _ SCRIPT

The new script tested 846 Cartesian products of integer coefficients over four tensor ranks at each of \(13,17,19\). It enumerated the exact joint image in the nonsurjective matrix control at depth two, with respective sizes 2197, 4913 and 6859. Pinned cyclotomic label orders are 4860, 810 and 1620, with full tested orbits for the selected monomial. The script also checked rotation with the odd partner indices and semilinear composition with conjugate scalar weights. These computations do not evaluate the pinned numerical standard vacuum.

## Protected content

`git diff --exit-code <baseline> -- data notes paper validation` succeeded against both the authorized baseline and v50 integration baseline `97dbb26`. SHA-256 matched for all 75 tracked protected files against the authorized baseline. The candidate stages only the named research reports, research registers, experimental script and new Lean target.
