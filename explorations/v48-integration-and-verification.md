# v48 integration, verification and Claude handoff

The current [LaTeX source](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) and [PDF](../paper/Angles_and_Radii_of_the_Riemann_Zeros.pdf) use the repository's canonical paper names. The added chapter is assembled from [arithmetic anatomy](../paper/sections/arithmetic_anatomy_v48.tex), [Prime Circles](../paper/sections/prime_circle_orbits_v48.tex) and [diagram definitions](../paper/sections/arithmetic_anatomy_figures_v48.tex). The v47 source and PDF are preserved in the [version history](../paper/VERSION_HISTORY.md). v48 is a review candidate.

## Verification boundaries

- Upstream arithmetic and analytic inputs are cited at commit 5b395ffb49b628e2f373f664a8160f4fbfb7e88c and TauCeti 2a9233e5be32675476ae438bef6f6dd4ba93eb64. The chapter reconstructs how their hypotheses and normalizations fit together.
- The written proofs derive the covering phase, fixed orbit step, cyclic shift and Fourier spectrum, compatibility with a single full mark, and weighted polynomial formulas.
- Lean 4.19.0 compiles the four new finite-index and termwise results in RiemannPrimeCircleOrbit, with a full local build and 624 printed axiom audits. These cover modular projection, odd shifts of even cycles, anticommutation at coordinates and the supported two-term polynomial identity. They do not certify the full manuscript or reprove the upstream analytic result.
- The exact Python script enumerates nested modular phases and orders, cyclic permutations, parity and reorientation, and compares polynomial dictionaries for multiple orbit lengths and independent coordinates. It checks integer residues of Fourier exponents without floating-point phases.
- pdfLaTeX was run in three passes from the paper directory. The final log was checked for unresolved references, citation warnings and overfull boxes. The rendered title page, new chapter and all five diagrams were inspected, after moving the figures to their related sections. The examples illustrate the formulas without specifying admissible lattice dimensions.

## Reproduction

```sh
python3 scripts/round115_prime_circle_orbits.py
cd lean
lake build
cd ../paper
mkdir -p /tmp/v48-review
for pass in 1 2 3; do
  pdflatex -halt-on-error -interaction=nonstopmode -output-directory=/tmp/v48-review Angles_and_Radii_of_the_Riemann_Zeros.tex
done
```

## Independent review checks

1. Confirm the quotient versus full-order correction against the pinned exceptional-prime theorem and the marked-pair orbit lemma. In the multi-orbit representation verify that the orientation of each orbit induces the same chosen prime for the pair.
2. Check the shift direction with point masses, the sign of the Fourier character, the transpose and the support-mask polynomial identity. Check the full sum inside each \(p^j\)-th power and the separate ramified partner rule.
3. Track normalization and signed information through the local common submodule, the same paired twist, and dimensional completion. Check \(-\delta M_{\rm dir}\), the residue sign in the Mellin formula, and the eventual quantifiers.
4. Check the difference between orbit projections and the integral Hecke correspondence. No rank, colength, matrix-jet or spectral theorem is claimed from the finite operator formulas.
5. Check attribution against entry 412 and the review baseline, and keep v48 a review candidate until the independent review is complete.

[Original attribution](../CONTRIBUTIONS_LOG.md) · [Arithmetic source ledger](verified-proof-arithmetic-information-flow.md) · [Outstanding dependencies](unresolved-research-register.md)
