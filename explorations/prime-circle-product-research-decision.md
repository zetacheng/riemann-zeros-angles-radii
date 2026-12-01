# Independent review handoff

**Classification.** The common-origin displacement product is Zeta Cheng's geometric construction, with exact classical sieve and finite Fourier representations. It recovers the twin singular series as a local support-density computation. The weight correlation product, phase injectivity, translated-interval variance and conditional concentration are rigorous properties of this weight. They do not establish a new bound for prime distribution, twins or a zero-sensitive remainder.

The central open question is whether the explicit Fourier coefficients can furnish cancellation in an individual interval at a cutoff growing like \(\sqrt x\), and whether such an estimate can be transferred to the *unweighted* support. A positive answer needs a uniform quantitative bound at that scale and justified transfer across weights that can be tiny. Complete-period identities alone supply neither. No further exploration is presumed from the finite spectrum.

## Checks for independent review

1. Check the CRT phase-injectivity proof and the minimal-period argument, including the empty wheel and \(p=2\).
2. Compare the support singular product with the weighted local correlation. Check the common twin cutoff and the counterexample to a common cutoff at general \(h\).
3. Verify the half-moment estimate after conditioning on supported residues, including the finite initial factors in \(D_\rho\).
4. Verify the interval discrepancy identity, the distinction between a translated average and a prescribed interval, and the fixed-cutoff Hurwitz series.
5. Reproduce the exact arithmetic script and Lean 4.19.0 build. Lean covers the zero, product, primality, least-survivor and shifted criteria over natural numbers. The geometric, Fourier and analytic findings are written proofs, with small exact tests.
6. Confirm the attribution entries and the separate research review branch. No independent reviewer is represented as having signed off.

[Mathematical starting point](prime-circle-product-sieve.md) · [Attribution](../CONTRIBUTIONS_LOG.md) · [Lean](../lean/RiemannPrimeCircleProduct.lean) · [Exact checks](../scripts/prime_circle_product_sieve.py)

Round 115 and v48 retain their existing status. Spectral bridge S2.
