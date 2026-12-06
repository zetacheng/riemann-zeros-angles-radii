# T1, step 2 (first results): small-weight models of the universal matrix 𝒦

*Exploratory computation by Claude (Tier 1 proposal). **It depends on the conditional framework of [T1 step 1](claude-t1-universal-kernel-matrix.md) (PR #55)**, i.e. Theorem K under its hypotheses (P1)–(P3) and H_A. It uses exact arithmetic on toy weights only. It does not change Count, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

## Model and its exact scope

**Space and matrix.**
- A Hom space with n = 1 and n′ = 2. The variables are x_b = z_{τ,b} and y_b = z_{gτ,b}, for b = 1, 2, at two places τ and gτ.
- Single-row (Sym) weights of profile k·(p, 1). The rows of 𝒦 are the monomials μ of that profile.
- 𝒦[μ, ν] = μ!·ϖ^{−|μ|}·[z^{μ−ν}]exp(c′C), where:
  - C = Σ_{j : (p+1)p^j ≤ k(p+1)} H^{p^j}, with H = x₁^p y₁ + x₂^p y₂ and characteristic-zero powers. The term H^p is present when k = p.
  - c′ = λ·ϖ^{p+1}/p, with ϖ^{p²−1} = −p.

**Support isolation on S = {τ, gτ}.** Two conditions are needed:
1. o = ord(−p) > 2. This removes the reverse e = 1 edge and the e = 1 loops.
2. k(p+1) < p³ + 1. This means no e ≥ 3 edge or loop fits inside the profile.

The tested profiles have k ≤ p, which satisfies both. **o > 2 alone is not sufficient for arbitrary k.**

**Three levels of validity.**
- **Exact for the selected model** with λ = ξ = 1. All tables below are of this kind.
- **Arbitrary admissible units.** Not established. An exploratory run with λ = 2 and λ = 7/4 gives the same elementary divisors in the cases tried; no unit-independence is claimed.
- **Actual admitted theta data.** Not addressed. Only the absolute lower bounds of Theorem K would transfer.

**Arithmetic.** Exact, in ℚ(ϖ). The extension is totally ramified, so valuations are exact. Elementary divisors are computed by least-valuation pivoting. The script asserts that:
- the pivot valuations are nondecreasing;
- every case has full row rank and the expected number of elementary divisors;
- all five relative gains equal the expected values;
- for k = 1 at p = 3 and p = 5, an **independent** exhaustive determinantal-ideal control holds: v(I₁) = s₁, v(I₂) = s₁ + s₂ and v(I_top) = Σ s_i, with the minors computed by a separate Gaussian elimination.

Script: [`scripts/claude_t1_small_kmatrix.py`](../scripts/claude_t1_small_kmatrix.py), deterministic, about 2 s. Full output, with breakpoint tables for every case and normalization: [`claude-t1-step2-small-models-output.txt`](claude-t1-step2-small-models-output.txt).

## Absolute valuations (λ = ξ = 1, monomial normalization, no gauge weight)

Notation: m_i are the absolute row minima, s_i the absolute elementary-divisor valuations, and "a (×n)" means multiplicity n. ε = 1 − 1/(p−1).

| p | k | dims | rank | row minima m_i | elementary divisors s_i | Σ(s−m) |
|---|---|---|---|---|---|---|
| 3 | 1 | 8×9 | 8 | −1/2 (×4), 0 (×2), 1/2 (×2) | −1/2 (×4), 0 (×1), 1/2 (×3) | ε |
| 3 | 2 | 21×30 | 21 | −1/2 (×8), 0 (×7), 1/2 (×4), 1 (×2) | −1/2 (×4), 0 (×9), 1/2 (×3), 1 (×5) | 9ε |
| 3 | 3 | 40×70 | 40 | −1/2 (×8), 0 (×6), 1/2 (×6), 1 (×6), 3/2 (×8), 2 (×4), 7/2 (×2) | −1/2 (×4), 0 (×9), 1/2 (×3), 3/2 (×12), 2 (×5), 5/2 (×4), 7/2 (×3) | 32ε |
| 5 | 1 | 12×13 | 12 | −1/4 (×8), 0 (×2), 3/4 (×2) | −1/4 (×8), 0 (×1), 3/4 (×3) | ε |
| 5 | 2 | 33×46 | 33 | −1/4 (×16), 0 (×3), 1/2 (×8), 3/4 (×4), 3/2 (×2) | −1/4 (×8), 0 (×1), 1/2 (×16), 3/4 (×3), 3/2 (×5) | 13ε |

Negative valuations occur. They come from c′ (valuation −ε) and the factor ϖ^{−|μ|}, and they are kept as absolute values.

## Layered rank and cost functions

Let r_𝒦(t) = #{i : s_i < t}. The costs are C_𝒦(h) = Σ_i (h − s_i)₊ and C_row(h) = Σ_i (h − m_i)₊, and ΔC_model(h) = C_row(h) − C_𝒦(h). Because negative valuations occur,

  C_𝒦(h) = C_𝒦(0) + ∫₀^h r_𝒦(t) dt  for h ≥ 0, with C_𝒦(0) ≠ 0 in general.

Example, p = 3 and k = 2:

| h | −1/2 | 0 | 1/2 | 1 | ≥ 1 |
|---|---|---|---|---|---|
| r_𝒦 just above h | 4 | 13 | 16 | 21 | 21 |
| C_𝒦(h) | 0 | 2 | 17/2 | 33/2 | 33/2 + 21(h−1) |
| C_row(h) | 0 | 4 | 23/2 | 21 | 21 + 21(h−1) |
| ΔC(h) | 0 | 2 | 3 | 9/2 | 9/2 |

In all fifteen computed runs, ΔC(h) is piecewise linear with breakpoints at the s_i and m_i, and nondecreasing (checked on the breakpoint tables). It reaches the relative gain Σ(s − m) once h ≥ max(s_i, m_i). Below that it is strictly smaller and threshold-dependent. Monotonicity of ΔC is observed in these runs, not proved in general. The breakpoint tables for all fifteen runs are in the output file.

## Row scalings: same relative gain, different absolute costs

The relative gain is unchanged under the diagonal row scalings tried: the toy gauge weight, which scales the b = 2 variables by p (w = 1), and the divided-power normalization of the Sym basis. The reason is that 𝒦 has full row rank, so Σ s_i and Σ m_i shift by the same amount.

The **absolute** costs do change, and the script asserts this in every case. For p = 3, k = 2:
- with w = 1, ΔC(h) = 0 for all h ≤ 4, and the saving starts only at h = 9/2;
- with w = 0, the saving starts at h = 0.

So whether a model saving is visible at a given target threshold depends on the scaling. Non-diagonal row transformations, as well as column scalings, can also change the row-minimum baseline itself. The relative gain is therefore not an invariant of the observation problem; it is a property of a chosen coordinate system.

## Limitations

These are toy single-row Schur models on a 2×1 Hom space. None of the following is claimed:
- that the observed growth (ε, 9ε, 32ε for p = 3; ε, 13ε for p = 5) holds for other weights;
- that relative determinant gains of 𝒦 transfer to compositeLift. Only s_i(T) ≥ s_i(I ⊗ 𝒦) + v_min(Y) + v_min(R) transfers, under PR #55's hypotheses;
- that the model costs C_𝒦 are source-lattice colengths or ColengthDvd savings;
- that a bound valid for each chain datum gives a common source submodule for all chain data;
- any change to Count or M3.

## Next (separate PRs)

- **T1.3.** Weights with height-two columns, i.e. products of 2×2 minors, on a 2×2 Hom space, with controls where the predicted gain should vanish.
- **T1.4.** Derive the gauge action from the pinned definitions, to decide whether 𝒦 ↦ D₁𝒦D₂ is exact, conditional or wrong.
- **T1.5.** Integral invariant filtrations from the Frobenius–Hermitian invariance, without assuming semisimplicity.
