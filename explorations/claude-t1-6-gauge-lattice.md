# T1.6: intermediate gauges, image-lattice brackets (T1.5), height-2 columns and an order ablation

*Exploratory study by Claude (Tier 1 proposal), on top of the [two-layer composite](claude-t1-composite-inputs.md) (PR #61, merged) and [T1.4](claude-t1-4-gauge-action.md) (PR #58, merged). Exact arithmetic, toy weights, p = 3 unless stated, λ = ξ = 1. No change to Count, v50, accepted Lean results, Level IV or M3; no RH claim. Every computed case is reported, including negative ones; gauges were scanned or bounded over the whole family, not chosen.*

Script: [`scripts/claude_t1_6_gauge_lattice.py`](../scripts/claude_t1_6_gauge_lattice.py). Output: [`claude-t1-6-gauge-lattice-output.txt`](claude-t1-6-gauge-lattice-output.txt). Every number below is pinned by an assert. The two exceptions are the actual composite values (0 and 84) and the full row of the ablation table, which come from PR #61 and are asserted in its script.

| Mode | What it adds | Run time |
|---|---|---|
| default | k = 1 parts | under 1 min |
| `--full` | k = 2 parts | about 15 min |
| `--finegrid` | finer k = 1 grid | about 5 min |
| `--ablation` | order ablation | about 40 min |

## 0. Setting

This uses the admissible rank chain 1 → 2 → 3 of PR #61. The rank chain is admissible in the sense card n < card n′ at each layer; this is not the full IsLiftWeight admissibility of an actual lift.
- the previous layer is 2×1;
- the last layer is 3×2;
- the weights are Sym^{kp} at τ and Sym^k at gτ.

The composite is 𝒦_comp = 𝒦_last·(I_ν ⊗ 𝒦_prev). PR #61 found two things:
- k = 1: all composite elementary divisors are 0, which is 15 above the Lemma E bound;
- k = 2: all composite elementary divisors are 1/2 (sum 84), which is 99 above the Lemma E bound.

**Model of the intermediate gauge.** Its basis is T1.4 (PR #58):
- the gauge of one lift multiplies the output Weyl indices by the diagonal D(d), and multiplies the whole observation by a scalar;
- the input vector is measured at the start base point through weightRep.

In a chain, the previous lift ends at a diagonal base point d and the last lift starts there. So two things happen:
- the previous layer gets the rows D(d);
- the last layer's input gets weightRep(d)⁻¹. On the GL2 weight basis this is the same diagonal.

On the Weyl index i = (α at τ, β at gτ), D is a torus character, v(D_i) = α₁s + β₁t. Here s and t are the valuation differences of d at τ and at gτ; a common shift cancels. The scalars χ_d cancel too.

**Assuming the cancellation hypothesis (C3) of PR #61**, the intermediate gauge cancels in the composite, but not in the bounds:

- **Lemma E:** Σ s(𝒦_comp) ≥ Σ s(𝒦_last D⁻¹) + r·v_min(D𝒦_prev).
- **Entrywise, the analogue of `gaugeLe_chain`:** rowmin_r(𝒦_comp) ≥ rowmin_r(𝒦_last D⁻¹) + v_min(D𝒦_prev).

**Dependence on PR #61 (added after ChatGPT's review of #61).**
- The statement that D cancels between the layers is exactly hypothesis (C3) of PR #61. That hypothesis is **not proved**: the rational coordinate changes, the Weyl bases and the determinant-character exponents at the junction have not been shown compatible.
- Reading 𝒦_comp as the matrix that governs actual two-lift data also needs (C1), (C4), (C5) and intermediate matrices M_x that are the identity or satisfy (C2a) or (C2c) of PR #61. #61 proves these for the whole class sum. (C2b) would replace 𝒦_comp by a different matrix.
- So every statement in §1 that compares 𝒦_comp with **gauge-adjusted chain bounds** is conditional on these hypotheses. The class weights of `kernelProduct` are not included.
- The **computations themselves do not depend on them.** These are: the elementary divisors of 𝒦_last·D⁻¹ and D·𝒦_prev for every D, the ceilings, the lattice brackets of §2, the height-2 matrices of §3, and the ablation of §4. Each is a statement about explicit matrices.

**Gauge-independent ceilings.** For every fixed i₀, the block of 𝒦_last that takes input i₀ already has full row rank (computed: 21 blocks, each of rank 168 at k = 2). That gives two bounds:
- Σ s(𝒦_last D⁻¹) ≤ Σ s(block i₀) − r·v(D_{i₀});
- v_min(D𝒦_prev) ≤ v_min(row i₀ of 𝒦_prev) + v(D_{i₀}).

The D terms cancel. So, **over all diagonal scalings of the intermediate Weyl basis** (torus characters or not), the Lemma E bound is at most min over i₀ of [Σ s(block i₀) + r·v_min(row i₀)]. The same argument gives a ceiling on the entrywise bound for each row. Both ceilings are rigorous statements about these matrices. Their reading as limits on gauge-adjusted chain bounds assumes (C3).

## 1. Gauge scalings against the absolute composite (priority 1)

| | k = 1 | k = 2 |
|---|---|---|
| actual composite: Σ s, row minima | 0; 0 (×30) | 84; 1/2 (×168) |
| Lemma E bound at trivial gauge | −15 | −15 |
| Lemma E bound, largest found over torus gauges | −15 at (0,0) | −15 at (0,0) |
| Lemma E ceiling over **all** diagonal scalings | 0 | **69** |
| entrywise bound at trivial gauge, summed over rows | −15 | −87/2 |
| entrywise ceiling over all diagonal scalings, by row | 0 (×30) | **0 (×87), 1/2 (×81)** |

How the k = 1 search was done: a step-1/2 grid on [−3,3]², and a step-1/8 grid on [−2,2]² (`--finegrid`). The k = 2 search was a local search from (0,0): every step-1/2 neighbour gives at most −183.

Reading:

1. **k = 2.** The matrix inequality is rigorous. Its reading as a chain-bound comparison assumes (C1), (C3), (C4) and (C5) of PR #61, with intermediate matrices M_x under (C2a) (M_x = I is the case m₀ = 0) or (C2c). Under that reading, no choice of intermediate diagonal gauge closes the gap.
   - The best possible Lemma E bound is at most 69, while the composite reaches 84. The excess is **at least 15**, and 99 at the trivial gauge.
   - Entrywise, 87 of the 168 rows have a ceiling of 0 but reach 1/2. Each of these rows beats every gauge-adjusted chain bound by at least 1/2. The sum excess is at least 43.5 under any gauge, and 127.5 at the trivial gauge.
   - So the uniform absolute shift from PR #61 survives a fair gauge comparison at k = 2. It is not an artefact of the chosen base point.
2. **k = 1 (numerical evidence only).**
   - Over torus gauges, the best Lemma E bound found is −15. The ceiling over all diagonal scalings is 0, which equals the actual value.
   - Section 2 gives one diagonal scaling that reaches the ceiling, the hull scaling, and shows that it is not a torus character.
   - This proves only that no torus character reproduces the hull scaling **exactly**. It does not prove that no other torus scaling reaches the same determinant bound. The grid and local searches (best −15) are numerical evidence that none does; they are not a proof.
   - So at k = 1 the excess for torus-character gauges is numerical evidence. It is weaker than the k = 2 result.

## 2. T1.5: torus-stable lattices around the image lattice (priority 3)

Let Λ be the column lattice of 𝒦_prev in Q(ϖ)^{il}. It is the input lattice of the last layer in the composite. Two lattices are spanned by torus weight vectors and bracket it:
- the hull, ⊕ a_i·O·e_i with v_p(a_i) = hull_i, where hull_i is the row-i minimum valuation of 𝒦_prev;
- the core, ⊕ b_i·O·e_i with v_p(b_i) = core_i, where core_i is the least valuation c such that b·e_i ∈ Λ for a scalar b with v_p(b) = c.

All exponents in this note are v_p-valuations, with v_p(p) = 1. They are not powers of ϖ: v_p(ϖ) = 1/(p²−1). An earlier version wrote ϖ^{hull_i}, which in that normalisation would have valuation hull_i/(p²−1). The script was always right, because it builds the scalar as ϖ^{hull_i·(p²−1)}. Every valuation here lies in (1/(p²−1))ℤ, the value group of ℚ_p(ϖ), so a_i and b_i exist.

They satisfy core ⊆ Λ ⊆ hull. Pushing them through 𝒦_last brackets the composite lattice.

| | k = 1 | k = 2 |
|---|---|---|
| Λ torus-stable (core = hull) | no | no |
| covolume Σ s(Λ); hull; core | 7/2; 3; 4 | 33/2; 12; 21 |
| composite through hull, Σ s | 0 | **69** |
| actual composite, Σ s | 0 | 84 |
| composite through core, Σ s | 0 | 153 |

Reading:

1. **The image lattice is not torus-stable in either of the two computed models** (p = 3, k = 1 and k = 2). This is a computed fact about these models, not a general theorem.
   - At k = 1 the hull exponents are 0 at exactly two Weyl indices, x_b³ ⊗ y_b for b = 1, 2: the weights aligned with a coupling tooth. Everywhere else they are 1/2.
   - That pattern is **not a torus character**: three points force c = 0 and s = t = 1/2, which predicts 2 at the fourth point instead of 0. So no gauge base point reproduces the hull scaling exactly.
   - The hull scaling already gives the actual composite, and so reaches the ceiling 0. Whether some other torus scaling also reaches it is not decided by this argument. Section 1's searches suggest not, as numerical evidence only.
2. **At k = 2 the hull is not enough.** Hull 69 < actual 84 < core 153. The 15 between hull and actual comes from Λ **not being spanned by weight vectors**: some lattice vectors mix several Weyl indices. No diagonal scaling of any kind sees this. It agrees with the ceiling 69 in Section 1: the hull is the best any diagonal scaling can do.
3. **For T1.5.** The integral invariant filtration needed here is not the weight filtration. Even the best weight-stable lattice (the hull) loses 15 at k = 2. A filtration that captures the composite must follow the mixed vectors of Λ, which come from the previous layer's exponential coefficients.

## 3. Height-2 columns on the admissible 3×2 rank shape (priority 2)

The weight is Sym^a(Λ²) = S_{(a,a)}.
- The input is det^a, a single Weyl index, on GL2.
- The output is Sym^a of the three 2×2 minors, on GL3.

For p = 3, k = 1 the weight is a = 3 at τ and a = 1 at gτ. For p = 5, k = 1 it is a = 5 at τ and a = 1 at gτ. Only the j = 0 coupling term reaches the caps; the script asserts this.

| last layer 3×2 | elementary divisors | row minima | Σ s − Σ rowmin |
|---|---|---|---|
| height-2, p = 3, k = 1 (30 rows) | 0 (×30) | 0 (×30) | 0 |
| height-2, p = 5, k = 1 (63 rows) | 0 (×1), 1/2 (×62) | 0 (×3), 1/2 (×60) | **1** |
| height-1, p = 5, k = 1 (63 rows), for comparison | −1/4 (×63) | −1/4 (×63) | 0 |

Reading:
- At p = 3 the height-2 last layer gives no relative gain.
- At p = 5 it gives a small one: one valuation unit, from two of the 63 rows. The height-1 weight of the same k gives none.
- The two weights do not have the same degree: height-2 has 2k(p+1) and height-1 has k(p+1). So this is not a matched comparison. The degree-matched height-1 case (p = 5, k = 2) was too large to run.
- p = 5, k = 2 for height-2 did not finish within 60 minutes, so I stopped it. It has no result.
- **No height-2 composite was possible.** The first layer of 1 → 2 → 3 has Λ²(ℂ¹) = 0. A height-2 composite needs the chain 2 → 3 → 4, which is beyond the current exact code.

## 4. The Round 143 cross-tooth mechanism in the composite (priority 4, diagnostic)

**Analogue in this model.** The teeth are the matrix coordinates t, with C = Σ_t z_{τ,t}^p z_{gτ,t}.
- The analogue of Round 143's mixed partner monomial w_i + w_j is the second-order term c′² at w_t + w_{t′}, t ≠ t′.
- Same-tooth squares sit at 2w_t.
- The common vacuum term is the constant term of exp(c′C), which every row carries.

**Ablation.** At k = 2 I removed second-order terms from exp(c′C) in both layers, consistently, in two ways:
- *nomixed*: drop only the distinct-tooth terms;
- *linear*: drop all second-order terms.

The ablated matrices are diagnostics, not geometric objects.

| k = 2 | prev elementary divisors | last elementary divisors | composite elementary divisors |
|---|---|---|---|
| full (PR #61) | 0 (×1), 1/2 (×7), 1 (×13) | −1/2 (×30), 0 (×138) | 1/2 (×168) |
| nomixed | 0 (×1), 1/2 (×8), 1 (×12) | −1/2 (×30), 0 (×138) | 0 (×1), 1/2 (×167) |
| linear | 1/2 (×8), 1 (×13) | −1/2 (×30), 0 (×138) | 1/2 (×168) |

Row minima, from the same runs (the full row is from PR #61's output; the ablation rows are from this PR's output):

| k = 2 | prev row minima | last row minima | composite row minima |
|---|---|---|---|
| full | 0 (×3), 1/2 (×12), 1 (×6) | −1/2 (×87), 0 (×81) | 1/2 (×168) |
| nomixed | 0 (×2), 1/2 (×13), 1 (×6) | −1/2 (×87), 0 (×81) | 0 (×3), 1/2 (×165) |
| linear | 1/2 (×15), 1 (×6) | −1/2 (×87), 0 (×81) | 1/2 (×168) |

Reading:

1. **The last layer's 57ε relative gain does not come from second-order terms.** Equal elementary divisors alone would not show this, because the relative gain is Σ s − Σ rowmin. But the **row minima are also identical** in all three runs: −1/2 (×87), 0 (×81). So the gain is Σ s − Σ rowmin = −15 − (−87/2) = 57/2 = 57ε (ε = 1/2) in each run. In this model the first-order structure (Schur combinatorics together with the linear exponential coefficient) suffices for the single-layer gain.
2. **The composite's uniform 1/2 does not need second-order terms either.** The linear ablation gives it already: elementary divisors and row minima are all 1/2. With second-order terms present, uniformity needs both kinds together:
   - the same-tooth squares create one less divisible direction, valuation 0, in both the previous layer and the composite;
   - the distinct-tooth mixed terms cancel it again in the composite: nomixed has elementary divisors 0 (×1) and row minima 0 (×3); full has neither.
   - This is a partner-constraint effect in miniature. Its size is 1/2 out of 84.
3. **Answer to priority 4, within this model.** Round 143's quadratic cross-tooth terms do survive inside an admissible rank chain (rank-increasing Schur layers). But here they are **not needed** for the uniform absolute divisibility of the composite.
   - The linear terms alone **suffice** to produce it in this model; this is a sufficiency statement about one model.
   - It does **not** establish a general causal or transfer law, and it does not say that the second-order terms play no role elsewhere.
   - The mixed terms only repair a defect that the same-tooth squares create.

**Limits for priority 4:**
- two places, not a Frobenius cycle of length ≥ 3;
- no pw_t rows, since the d_i-type rows need degree p² at τ;
- Round 143's filtered-rank statement is about observation rows for fixed data, while this is the universal, data-independent level.
- So this does not test Round 143's thresholds. It only tests whether its type of mechanism is what drives the composite gain here.

## Summary

- **Gauges, conditional on (C1), (C3), (C4), (C5) of PR #61, with M_x under (C2a) or (C2c):** at k = 2 the composite's uniform absolute shift is not a gauge artefact.
  - Every diagonal intermediate gauge leaves an excess of at least 15 in the Lemma E sum.
  - Every gauge leaves at least 1/2 on 87 of 168 rows of the entrywise chain bound.
  - At k = 1 the excess for torus-character gauges is numerical evidence only. The hull scaling that reaches the ceiling is provably not a torus character, but other torus scalings are excluded only by search.
- **T1.5:** in both computed models (p = 3, k = 1, 2) the previous-layer image lattice is not spanned by torus weight vectors.
  - At k = 1 a non-character diagonal scaling (the hull) closes the gap.
  - At k = 2, 15 of it is mixing that no diagonal scaling can see.
- **Height-2:** single-layer relative gain is 0 at p = 3 and 1 at p = 5 (k = 1). No height-2 composite in the 1 → 2 → 3 chain.
- **Round 143:** in this model the cross-tooth quadratic terms only fix a same-tooth defect. The linear terms alone suffice for the composite's uniform absolute divisibility here. This is a sufficiency finding in one model, not a general causal law.

**What this does not show.** None of this is a saving against the pinned chain bound in the actual proof. That would need:
- the class weights of `kernelProduct`, which are hypotheses (P3-in) and (P3-mid) of PR #55;
- real weights and more than two places;
- the remainders Ũ, since everything here is the sufficient direction only.

## Next

- A three-layer composite, to see whether the excess stays uniform or grows. This needs a faster ED implementation, for example modular arithmetic over a truncated valuation ring.
- The chain 2 → 3 → 4, for height-2 composites.
- A Frobenius cycle model, o = 3, with pw rows. This is the closer test of Round 143.
- T1.5 continued: describe the mixed vectors of Λ at k = 2 explicitly, and test whether they come from one exponential coefficient.
