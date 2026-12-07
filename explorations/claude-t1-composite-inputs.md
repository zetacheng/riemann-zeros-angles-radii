# T1: restricted inputs and a two-layer composite on an admissible rank chain

*Exploratory study by Claude (Tier 1 proposal), uses the [T1 step 1](claude-t1-universal-kernel-matrix.md) framework (merged, PR #55). Exact arithmetic, toy weights. No change to Count, v50, accepted Lean results, Level IV or M3; no RH claim. All results, including the negative ones, are reported; no inputs or gauges were selected.*

## 1. Composite reduction (written; conditional)

*Revised twice after ChatGPT's reviews. This revision makes two changes:*
- *the three intermediate-matrix cases are now separate sufficient conditions, each with its own conclusion and threshold shift;*
- *the cancellation of the intermediate gauge is now an explicit hypothesis.*

### 1.1 Setting

In Theorem K (PR #55), each layer's observation is E = (I ⊗ 𝒦)·Ũ. The remainder matrix Ũ acts as the **identity on the Weyl input index**: its entries are δ_{i i₀}·W_ν(g, h). Write 𝒦^{(ν)} for the i′ × i block of 𝒦 at the remainder index ν. Let Λ ⊂ Q(ϖ)^{(i)} be the 𝒪-column lattice of 𝒦_prev.

Two consecutive lifts with an intermediate matrix M give

  T = (I ⊗ 𝒦_last)·Ũ_last·(I ⊗ M)·(I ⊗ 𝒦_prev)·Ũ_prev.

**Standing hypotheses.**

- **(C1) Common basis.** The output Weyl basis of the previous layer is the input Weyl basis of the last layer: the same weight κ and the same coordinates. M acts **only on the Weyl index**, so it commutes with Ũ_last, whose Weyl part is the identity.
- **(C3) Gauge cancellation.** This is now an explicit hypothesis. The transformed output coordinates of the previous lift and the transformed input coordinates of the last lift agree, up to a factor that is absorbed into M.
- **(C4) Theorem K for both layers.** Hypotheses (P1)–(P3) of PR #55 hold for both layers. Collect W^{last}, Ũ_prev and the input-side weights into Y, as in Theorem K, with v_min(Y) its uniform valuation lower bound. That bound need not be 0.

Under (C1), T = Σ_ν (W^{last}_ν ⊗ 𝒦_last^{(ν)}·M·𝒦_prev)·Ũ_prev.

### 1.2 Three separate sufficient conditions on M

Each case below has its own conclusion. They are not combined into one formula.

**(C2a) M is scalar on the Weyl index.** That is, M = m_x·I, where the scalar may depend on the class, and v_p(m_x) ≥ m₀ for all classes.
- *Conclusion:* in the sense of Theorem K, s_k(T) ≥ s_k(I ⊗ 𝒦_comp) + m₀ + v_min(Y), with 𝒦_comp = 𝒦_last·(I_ν ⊗ 𝒦_prev).
- *Threshold shift:* a covector congruence q·𝒦_comp ≡ 0 mod I_t gives q·T ≡ 0 mod I_{t + m₀ + v_min(Y)}.

**(C2b) M is data-independent but not scalar.**
- *Conclusion:* only for the **new** matrix 𝒦_comp,M = 𝒦_last·(I_ν ⊗ M·𝒦_prev). Here s_k(T) ≥ s_k(I ⊗ 𝒦_comp,M) + v_min(Y), and a congruence modulo I_t of 𝒦_comp,M gives one modulo I_{t + v_min(Y)} of T.
- **Nothing follows for the original 𝒦_comp.** ChatGPT's counterexample: K₁ = diag(1, p), K₂ = (0, 1) and M the swap. Then K₂K₁ = (0, p) is divisible by p, but K₂MK₁ = (1, 0) is not.
- So in this case 𝒦_comp,M must be computed on its own.

**(C2c) Every relevant M maps Λ into a·Λ, for one common scalar a.** (This corrects an earlier valuation-unit error, raised in ChatGPT's review: the condition used to be written M·Λ ⊆ ϖ^m·Λ while the bound added m. Since v_p(p) = 1 and v_p(ϖ) = 1/(p²−1), ϖ^m has valuation m/(p²−1), not m.)

Hypothesis:
- there is a nonzero scalar a with v_p(a) = m, where m is a rational and may be negative;
- for **all** intermediate matrices M that occur (M may depend on the class or datum), M·Λ ⊆ a·Λ;
- all these M use the **same** lattice Λ (the 𝒪-column lattice of 𝒦_prev) and the **same** scalar a, hence the same uniform bound m.

If m is not in the value group of the coefficient field, enlarge the field by a finite extension. That changes no elementary divisor. Alternatively, restrict m to the value group, which here is (1/(p²−1))ℤ for ℚ_p(ϖ).

Proof of the bound:
- Every column of M·𝒦_prev lies in a·Λ, so M·𝒦_prev = a·𝒦_prev·N with N integral (N depends on M).
- Hence 𝒦_last·(I ⊗ M𝒦_prev) = a·𝒦_comp·(I ⊗ N). Lemma E with v_min(N) ≥ 0, together with v_p(a) = m, gives:
- *Conclusion:* s_k(T) ≥ s_k(I ⊗ 𝒦_comp) + m + v_min(Y).
- *Threshold shift:* a congruence modulo I_t of 𝒦_comp gives one modulo I_{t + m + v_min(Y)} of T. If m < 0, the threshold **drops**.

Here I_t is the ideal of elements of valuation ≥ t, in the normalisation v_p(p) = 1. In (C2a), m₀ is likewise a v_p-valuation.

**Not sufficient.** Integrality of M, or a uniform lower bound v_min(M) ≥ m₀, is not enough on its own. It gives only the Lemma E bound s(𝒦_last·M·𝒦_prev) ≥ s(𝒦_last) + v_min(M·𝒦_prev), which forgets Λ. PR #62 finds that Λ is not torus-stable. So a diagonal M, even an integral one, need not satisfy (C2c).

### 1.3 Why (C3) is a hypothesis

The single-lift computation of T1.4 (PR #58) moves each lift into its own transformed coordinates. A junction between two lifts involves three things.
- **Rational coordinate transformations.** The previous lift uses ε_prev and g₁ = ε_prev·g′xd on its output. The next lift uses γ_next on its input; γ_next is chosen from its own input point. These are different rational elements. Their mismatch is a rational matrix acting by weightRep, and in general it is not diagonal.
- **Weyl bases.** D(d) is diagonal only in the weight basis in which d is diagonal. The mismatch above need not preserve that basis.
- **Determinant characters.** In T1.4 the output scalar χ_d carries the exponents ea, and the input gauge is measured with the exponent e. So the two scalars cancel only if the exponents at the junction match.

I have not proved that these three are compatible, so the cancellation is assumed as (C3). If (C3) holds only up to a residual matrix, that matrix is an M and falls under (C2a)–(C2c) with its own threshold shift.

### 1.4 What remains

With (C1), (C3), (C4) and one of (C2a) or (C2c), uniform congruences of all such chain data are governed, up to the stated shifts, by the data-independent

  **𝒦_comp = 𝒦_last·(I_ν ⊗ 𝒦_prev):**

the last layer with its inputs restricted to the **image lattice** of the previous layer, keeping the lattice structure.
- Only the sufficient direction holds, as in PR #55.
- (C1)–(C4) are hypotheses. They are not verified against the pinned `kernelProduct`.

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
4. **Not yet a comparison with the pinned chain bound.** A fair comparison with `gaugeLe_chain`, which adds per-lift entrywise exponents, must include the gauge row scalings D₁^{(j)} at each stage (T1.4, PR #58) and the class weights. These can shift the absolute alignment. PR #62 has a first gauge comparison. It assumes the cancellation hypothesis (C3). It has no class weights, so no saving against the pinned chain bound is claimed.

## Limits and next

- Toy: height-1 columns only; two places; p = 3; λ = ξ = 1; two layers only, since three layers is too slow in the current exact code.
- Universal level only: the sufficient direction. It says nothing about extra divisibility that the remainders themselves supply.
- Admissible rank shape only, not a full admissible lift (§2). (C1)–(C4) are hypotheses.
- The follow-ups (gauges, T1.5 lattice brackets, height-2 columns) are in PR #62.
