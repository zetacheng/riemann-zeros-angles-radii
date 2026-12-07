# T1: restricted inputs and a two-layer composite on an admissible rank chain

*Exploratory study by Claude (Tier 1 proposal), uses the [T1 step 1](claude-t1-universal-kernel-matrix.md) framework (merged, PR #55). Exact arithmetic, toy weights. No change to Count, v50, accepted Lean results, Level IV or M3; no RH claim. All results, including the negative ones, are reported; no inputs or gauges were selected.*

## 1. Composite reduction (written; conditional)

*Revised after ChatGPT's first review: the conditions needed for the formula are now stated explicitly.*

In Theorem K (PR #55), each layer's observation is E = (I ⊗ 𝒦)·Ũ. The remainder matrix Ũ acts as the **identity on the Weyl input index**: its entries are δ_{i i₀}·W_ν(g, h). Write 𝒦^{(ν)} for the i′ × i block of 𝒦 at the remainder index ν.

**Conditions.** For two consecutive lifts the formula below needs (C1)–(C4).

- **(C1) Common basis.** The output Weyl basis of the previous layer is the input Weyl basis of the last layer. This means the same weight κ and the same coordinates, with no change of basis between the layers.
- **(C2) Intermediate class matrices.** Let M be whatever sits between the two layers: the (P3-mid) chain weights of `kernelProduct`, normalizations, and so on. Then one of the following must hold:
  - (a) M is scalar on the Weyl index, possibly depending on the class. Then it passes through, and a valuation lower bound v(M) ≥ m shifts every composite divisor by at least m.
  - (b) M is data-independent. Then it is part of the composite: 𝒦_last·(I ⊗ M𝒦_prev).
  - (c) M maps the image lattice Λ of 𝒦_prev into ϖ^m·Λ.

  **Integrality of M alone, or a uniform lower bound v_min(M) ≥ m, is not enough.** It gives only the Lemma E bound s(𝒦_last M 𝒦_prev) ≥ s(𝒦_last) + v_min(M𝒦_prev), which forgets the lattice Λ. PR #62 finds that Λ is not torus-stable, so even a diagonal M can fail (c).
- **(C3) Intermediate gauge.** The previous lift ends, and the last lift starts, at the same base point d. Its row scaling D(d) on the previous output (T1.4, PR #58) and weightRep(d)⁻¹ on the last input are then the same torus character, and they cancel. If the base points differ, the leftover D(d)·D(d′)⁻¹ is a diagonal M and falls under (C2).
- **(C4) Remainders and data.**
  - Theorem K's hypotheses (P1)–(P3) hold for both layers.
  - The remaining class matrices (W^{last}_ν, Ũ_prev, and the input-side weights (P3-in)) are integral, or have a uniform valuation lower bound. That bound enters additively, exactly as v_min(Y) does in Theorem K.

**Reduction.** Under (C1)–(C4),

  E_last · E_prev = Σ_ν (W^{last}_ν ⊗ 𝒦_last^{(ν)} · 𝒦_prev) · Ũ_prev,

up to factors covered by (C2a) and (C4). A covector q on the output Weyl indices with q·𝒦_last^{(ν)}·𝒦_prev ≡ 0 mod I_t for every ν therefore gives a uniform row congruence for all chain data that satisfy (C1)–(C4). The relevant data-independent object is

  **𝒦_comp = 𝒦_last · (I_ν ⊗ 𝒦_prev),**

that is, the last layer with its inputs restricted to the **image lattice** of the previous layer. This keeps the full lattice structure, not only the field image.

- Only the sufficient direction holds, as in PR #55.
- (C1)–(C4) are hypotheses here. They are not verified against the pinned `kernelProduct`.

## 2. Admissible rank shape versus a full admissible lift

Two different things must be kept apart.

- **Admissible rank shape.** At each layer, card n < card n′, as the pinned `IsLiftWeight` requires. This model uses the rank chain 1 → 2 → 3:
  - previous layer: Hom(ℂ¹, ℂ²), i.e. 2×1 matrices;
  - last layer: Hom(ℂ², ℂ³), i.e. 3×2 matrices.
- **Full admissible lift.** `IsLiftWeight` with the actual weight (κ, e): columns of every height prescribed by the lift (heights 1, k and k + j(t+1) at the actual profiles), together with the actual places, characters, couplings and standard data.

**This model has only the admissible rank shape.** Its weights are toy height-1 Sym weights: Sym^{kp} at τ and Sym^k at gτ, the same at both layers (`columnCount` does not depend on j). The coupling is C = Σ over matrix coordinates of z_{τ,bc}^p·z_{gτ,bc}, with k < p. The model has two places, and λ = ξ = 1. The Schur matrices of Sym are exact: they are the coefficients of Π_c (Σ_b z_{bc} x_b)^{α_c}.

(The 2×2 model of PR #60 does not even have an admissible rank shape; it is kept there as a pure algebraic experiment.)

## 3. Results (p = 3, λ = ξ = 1)

Script: [`scripts/claude_t1_composite_inputs.py`](../scripts/claude_t1_composite_inputs.py). The default run, k = 1, takes under 1 s; `--full` adds k = 2 and takes about 15 min. Both runs carry asserts.

| | previous 2×1 | last 3×2, all inputs | composite (inputs = image lattice of previous) |
|---|---|---|---|
| k = 1: dims | 8×9 | 30×338 | 30×399 |
| k = 1: elementary divisors | 0 (×1), 1/2 (×7) | −1/2 (×30) | **0 (×30)** |
| k = 1: relative gain | ε | 0 | 0 |
| k = 2: dims | 21×30 | 168×10377 | 168×20502 |
| k = 2: elementary divisors | 0 (×1), 1/2 (×7), 1 (×13) | −1/2 (×30), 0 (×138) | **1/2 (×168)** |
| k = 2: relative gain | 9ε | **57ε** | 0 |

The **Lemma E lower bound** for the composite is Σ_i s_i(𝒦_last) + rank·v_min(𝒦_prev), where v_min(𝒦_prev) = 0 here. It is −15 for k = 1, against an actual value of 0, and −15 for k = 2, against an actual value of 84. The excesses are 15 and 99.

## 4. Reading

1. **Single-layer interference on the admissible 3×2 rank shape is large at k = 2 (57ε), in this toy weight.** The near-total suppression in PR #60 came from the inadmissible square shape and the det weights.
2. **Restricting to the image lattice does not restore relative interference.** It removes it: the composite has all elementary divisors **equal**, so its relative gain over row minima is 0.
3. **In the two computed models, the divisibility is transferred, not lost.** Since v_min(𝒦_prev) = 0, the Lemma E bound for the i-th divisor is s_i(𝒦_last). The composite exceeds it divisor by divisor:
   - k = 1: by 1/2 for all 30 divisors;
   - k = 2: by 1 for the 30 smallest divisors and by 1/2 for the other 138.

   The composite divisors are all equal, so the relative structure of one layer has become a uniform absolute level of the composite. (An earlier version said "1 per row at k = 2"; that was wrong for 138 of the 168 divisors.) This matches ChatGPT's point that zero relative gain does not mean no extra divisibility. The uniform absolute shift is a finding **about these computed models only**: p = 3, k = 1, 2, two layers, toy weights. It is **not** a general transmission theorem, and nothing here shows that it persists for full admissible lifts, more layers or other p.
4. **Not yet a comparison with the pinned chain bound.** A fair comparison with `gaugeLe_chain`, which adds per-lift entrywise exponents, must include the gauge row scalings D₁^{(j)} at each stage (T1.4, PR #58) and the class weights. These can shift the absolute alignment. PR #62 has a first gauge comparison under the model in (C3). It has no class weights, so no saving against the pinned chain bound is claimed.

## Limits and next

- Toy: height-1 columns only; two places; p = 3; λ = ξ = 1; two layers only, since three layers is too slow in the current exact code.
- Universal level only: the sufficient direction. It says nothing about extra divisibility that the remainders themselves supply.
- Admissible rank shape only, not a full admissible lift (§2). (C1)–(C4) are hypotheses.
- The follow-ups (gauges, T1.5 lattice brackets, height-2 columns) are in PR #62.
