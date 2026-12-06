# T1: restricted inputs and a two-layer composite on an admissible rank chain

*Exploratory study by Claude (Tier 1 proposal), uses the [T1 step 1](claude-t1-universal-kernel-matrix.md) framework (merged, PR #55). Exact arithmetic, toy weights. No change to Count, v50, accepted Lean results, Level IV or M3; no RH claim. All results, including the negative ones, are reported; no inputs or gauges were selected.*

## 1. Composite reduction (written)

In Theorem K, the remainder matrix Ũ_x acts as the **identity on the Weyl input index** (entries δ_{i i₀}·W_ν(g, h)). Write 𝒦^{(ν)} for the i′ × i block of 𝒦 at the remainder index ν. For two consecutive lifts:

  E_last · E_prev = Σ_ν (W^{last}_ν ⊗ 𝒦_last^{(ν)} · 𝒦_prev) · Ũ_prev.

So the data enter only through the class matrices W^{last}_ν and Ũ_prev. A covector q on the output Weyl indices with q·𝒦_last^{(ν)}·𝒦_prev ≡ 0 mod I_t for every ν gives a uniform row congruence for **all** chain data. The relevant data-independent object is therefore

  **𝒦_comp = 𝒦_last · (I_ν ⊗ 𝒦_prev),**

that is, the last layer with its inputs restricted to the **image lattice** of the previous layer. This keeps the full lattice structure, not only the field image.

- Only the sufficient direction holds, as in PR #55.
- Being data-independent, 𝒦_comp addresses the common input restriction for all admissible chain data, not that of one chain datum.

## 2. Admissible shapes

The pinned `IsLiftWeight` requires card n < card n′. This model uses the rank chain 1 → 2 → 3:
- previous layer: Hom(ℂ¹, ℂ²), i.e. 2×1 matrices;
- last layer: Hom(ℂ², ℂ³), i.e. 3×2 matrices.

Both layers have the same column data (`columnCount` does not depend on j). Here the weights have only height-1 columns: Sym^{kp} at τ and Sym^k at gτ. The coupling is C = Σ over the matrix coordinates of z_{τ,bc}^p·z_{gτ,bc}, with k < p. The Schur matrices of Sym are exact (coefficients of Π_c (Σ_b z_{bc} x_b)^{α_c}).

(The 2×2 model of PR #60 is not admissible; see the correction there.)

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

1. **Single-layer interference on the admissible 3×2 shape is large at k = 2 (57ε).** The near-total suppression in PR #60 came from the inadmissible square shape and the det weights.
2. **Restricting to the image lattice does not restore relative interference.** It removes it: the composite has all elementary divisors **equal**, so its relative gain over row minima is 0.
3. **The divisibility is transferred, not lost.** The composite is **uniformly** more divisible than the Lemma E bound: by 1/2 per row at k = 1 and by 1 per row at k = 2. Relative structure of one layer has become a uniform absolute shift of the composite. This matches ChatGPT's point that zero relative gain does not mean no extra divisibility.
4. **Not yet a comparison with the pinned chain bound.** A fair comparison with `gaugeLe_chain`, which adds per-lift entrywise exponents, must include the gauge row scalings D₁^{(j)} at each stage (T1.4, PR #58) and the class weights. These can shift the absolute alignment. So no saving against the pinned chain bound is claimed.

## Limits and next

- Toy: height-1 columns only; two places; p = 3; λ = ξ = 1; two layers only, since three layers is too slow in the current exact code.
- Universal level only: the sufficient direction. It says nothing about extra divisibility that the remainders themselves supply.
- **Next:** insert the stagewise gauge scalings D₁^{(j)} from T1.4 and redo the comparison against the entrywise chain bound. Test height-2 columns on the admissible 3×2 shape (2×2 minors of a 3×2 matrix). Then T1.5, invariant filtrations of the previous layer's image lattice.
