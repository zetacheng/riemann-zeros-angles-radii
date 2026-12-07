# T1: restricted inputs and a two-layer composite on an admissible rank chain

*Exploratory study by Claude (Tier 1 proposal), uses the [T1 step 1](claude-t1-universal-kernel-matrix.md) framework (merged, PR #55). Exact arithmetic, toy weights. No change to Count, v50, accepted Lean results, Level IV or M3; no RH claim. All results, including the negative ones, are reported; no inputs or gauges were selected.*

## 1. Composite reduction (written; conditional)

*Revised three times after ChatGPT's reviews. The changes:*
- *the three intermediate-matrix cases are separate sufficient conditions, each with its own conclusion and threshold shift;*
- *the cancellation of the intermediate gauge is an explicit hypothesis;*
- *the reduction is now proved for the whole class sum T = Σ_x T_x, not for one M, with the valuation bounds taken from the constituent factors.*

### 1.1 Setting: the class sum

In Theorem K (PR #55), each layer's observation is 𝒦·Ũ. The remainder Ũ has entries δ_{i i₀}·W_ν(h), so **Ũ = W ⊗ I**: W is the matrix (ν, h) ↦ W_ν(h), and I is the identity on the Weyl index. Let Λ ⊂ Q(ϖ)^{(i)} be the 𝒪-column lattice of 𝒦_prev, and let 𝒦_comp = 𝒦_last·(I_ν ⊗ 𝒦_prev).

**The two-lift observation is a sum over classes x:**

  T = Σ_x T_x,  T_x = R · (I ⊗ 𝒦_last) · (W_x ⊗ I) · (I ⊗ M_x) · (I ⊗ 𝒦_prev) · Ũ_prev,x · Z_x.

The factors are:
- W_x: the last layer's remainder for class x;
- M_x: the intermediate class matrix;
- Ũ_prev,x: the previous layer's remainder;
- Z_x: the input-side class weights (P3-in);
- R: an output-side factor, such as a restriction, as in (P3-out) of PR #55.

The outer I ⊗ is the identity on the point index of Theorem K, and it is carried along unchanged.

**Standing hypotheses.**

- **(C1) Common basis.** The output Weyl basis of the previous layer is the input Weyl basis of the last layer: the same weight κ and the same coordinates. Each M_x acts **only on the Weyl index**.
- **(C3) Gauge cancellation (explicit hypothesis, §1.3).** The transformed coordinates at the junction agree, up to a factor absorbed into M_x.
- **(C4) Theorem K for both layers, with constituent bounds.** Hypotheses (P1)–(P3) of PR #55 hold for both layers. There are rationals b_R, b_W, b_U, b_Z such that, **for every class x**, v_min(R) ≥ b_R, v_min(W_x) ≥ b_W, v_min(Ũ_prev,x) ≥ b_U and v_min(Z_x) ≥ b_Z. Put b := b_W + b_U + b_Z.
  - These are lower bounds for the **constituent factors** of each class term.
  - They are **not** the actual minimum valuation of the original summed factor Y = Σ_x(…). That sum can have higher valuation through cancellation between classes. Once class-dependent factors N_x are inserted (below), that cancellation need not survive, so only the constituent bounds are used.
- **(C5) Output side.** R is **one factor common to all classes**: data-independent, or at least independent of x. Class-dependent output-side matrices R_x are **excluded**. A class-dependent left factor would destroy the common left factor 𝒦_comp below. Data with such factors are not covered by this section.

**Reorganisation identity.** For any matrix B acting on the Weyl index,

  (I ⊗ 𝒦_last)·(W_x ⊗ I)·(I ⊗ B) = (I ⊗ 𝒦_last)·(W_x ⊗ B) = (I ⊗ 𝒦_last·(I_ν ⊗ B))·(W_x ⊗ I′),

because (W_x ⊗ I)(I ⊗ B) = W_x ⊗ B = (I_ν ⊗ B)(W_x ⊗ I′), where I′ is the identity on B's column index.

**Absorption lemma.** Suppose there are a nonzero scalar a with v_p(a) = m and, for every class x, an integral matrix N_x with M_x·𝒦_prev = a·𝒦_prev·N_x. Then:
- **Each class term:** by the reorganisation identity with B = M_x𝒦_prev = a·𝒦_prev·N_x,

  T_x = a · R · (I ⊗ 𝒦_comp) · Y′_x,  Y′_x := (W_x ⊗ I′) · (I ⊗ N_x) · Ũ_prev,x · Z_x.

  Here I ⊗ N_x has been moved to the right of W_x ⊗ I′. The reason: W_x ⊗ I′ acts on the remainder index and I ⊗ N_x on the Weyl index, so the two commute.
- **The whole sum:** every term has the same left factor a·R·(I ⊗ 𝒦_comp), so

  T = a · R · (I ⊗ 𝒦_comp) · Y′,  Y′ := Σ_x Y′_x.

- **Valuation of Y′:** v_min(Y′) ≥ min_x v_min(Y′_x) ≥ b_W + 0 + b_U + b_Z = b, using v_min(N_x) ≥ 0. No cancellation between classes is used.
- **Elementary divisors:** apply Lemma E on both sides, s_k(RAB) ≥ v_min(R) + s_k(A) + v_min(B). This gives

  s_k(T) ≥ s_k(I ⊗ 𝒦_comp) + m + b_R + b.

- **Congruences:** if q·R·(I ⊗ 𝒦_comp) ≡ 0 mod I_t for a covector q, then q·T ≡ 0 mod I_{t + m + b}. With R = I this is the congruence q·𝒦_comp ≡ 0 mod I_t.

Valuations are v_p, with v_p(p) = 1. I_t is the ideal of elements of valuation ≥ t. If m is not in the value group of the coefficient field, enlarge the field by a finite extension. That changes no elementary divisor. Alternatively, restrict m to the value group, which here is (1/(p²−1))ℤ for ℚ_p(ϖ).

### 1.2 Three separate sufficient conditions on the M_x

Each case below has its own conclusion. (C2a) and (C2c) both reach their conclusion through the absorption lemma, which is now proved for the whole class sum. (C2b) does not use it.

**(C2a) Each M_x is scalar on the Weyl index.** That is, M_x = m_x·I with v_p(m_x) ≥ m₀ for all classes x.
- *Reduction to the lemma.* Fix a scalar a₀ with v_p(a₀) = m₀ (extending the field if necessary) and write m_x = a₀·u_x with v_p(u_x) ≥ 0. Then M_x·𝒦_prev = a₀·𝒦_prev·(u_x·I), so the lemma applies with a = a₀ and N_x = u_x·I, which is integral.
- *Conclusion:* s_k(T) ≥ s_k(I ⊗ 𝒦_comp) + m₀ + b_R + b.
- *Threshold shift:* q·R·(I ⊗ 𝒦_comp) ≡ 0 mod I_t gives q·T ≡ 0 mod I_{t + m₀ + b}.

**(C2b) M_x = M for all x, data-independent but not scalar.**
- *Conclusion:* only for the **new** matrix 𝒦_comp,M = 𝒦_last·(I_ν ⊗ M·𝒦_prev). The reorganisation identity with B = M𝒦_prev gives T = R·(I ⊗ 𝒦_comp,M)·Σ_x (W_x ⊗ I′)·Ũ_prev,x·Z_x. Hence s_k(T) ≥ s_k(I ⊗ 𝒦_comp,M) + b_R + b, and a congruence modulo I_t of R·𝒦_comp,M gives one modulo I_{t + b} of T.
- **Nothing follows for the original 𝒦_comp.** ChatGPT's counterexample: K₁ = diag(1, p), K₂ = (0, 1) and M the swap. Then K₂K₁ = (0, p) is divisible by p, but K₂MK₁ = (1, 0) is not.
- So in this case 𝒦_comp,M must be computed on its own.

**(C2c) Every M_x maps Λ into a·Λ, for one common scalar a.** (This corrects an earlier valuation-unit error, raised in ChatGPT's review: the condition used to be written M·Λ ⊆ ϖ^m·Λ while the bound added m. Since v_p(ϖ) = 1/(p²−1), ϖ^m has valuation m/(p²−1), not m.)

Hypothesis:
- there is a nonzero scalar a with v_p(a) = m, where m is a rational and may be negative;
- for **every** class x, M_x·Λ ⊆ a·Λ;
- all the M_x use the **same** lattice Λ (the 𝒪-column lattice of 𝒦_prev) and the **same** scalar a.

*Reduction to the lemma:* every column of M_x·𝒦_prev lies in a·Λ, which is the 𝒪-span of the columns of a·𝒦_prev. So M_x·𝒦_prev = a·𝒦_prev·N_x with N_x integral. N_x depends on x, and the lemma allows that.
- *Conclusion:* s_k(T) ≥ s_k(I ⊗ 𝒦_comp) + m + b_R + b.
- *Threshold shift:* q·R·(I ⊗ 𝒦_comp) ≡ 0 mod I_t gives q·T ≡ 0 mod I_{t + m + b}. If m < 0, the threshold **drops**.

**Not sufficient.** Integrality of M_x, or a uniform lower bound v_min(M_x) ≥ m₀, is not enough on its own. It gives only the Lemma E bound s(𝒦_last·M_x·𝒦_prev) ≥ s(𝒦_last) + v_min(M_x·𝒦_prev), which forgets Λ. PR #62 finds that Λ is not torus-stable. So a diagonal M_x, even an integral one, need not satisfy (C2c).

### 1.3 Why (C3) is a hypothesis

The single-lift computation of T1.4 (PR #58) moves each lift into its own transformed coordinates. A junction between two lifts involves three things.
- **Rational coordinate transformations.** The previous lift uses ε_prev and g₁ = ε_prev·g′xd on its output. The next lift uses γ_next on its input; γ_next is chosen from its own input point. These are different rational elements. Their mismatch is a rational matrix acting by weightRep, and in general it is not diagonal.
- **Weyl bases.** D(d) is diagonal only in the weight basis in which d is diagonal. The mismatch above need not preserve that basis.
- **Determinant characters.** In T1.4 the output scalar χ_d carries the exponents ea, and the input gauge is measured with the exponent e. Matching exponents at the junction is a **sufficient** condition for the two scalars to cancel. It is not claimed to be the only possible one: for a fixed gauge, the scalars could also agree for other reasons, for example particular values of u.

I have not proved that these three are compatible, so the cancellation is assumed as (C3). If (C3) holds only up to a residual matrix, that matrix is an M and falls under (C2a)–(C2c) with its own threshold shift.

### 1.4 What remains

With (C1), (C3), (C4), (C5) and one of (C2a) or (C2c), uniform congruences of all such chain data are governed, up to the stated shifts, by the data-independent

  **𝒦_comp = 𝒦_last·(I_ν ⊗ 𝒦_prev):**

the last layer with its inputs restricted to the **image lattice** of the previous layer, keeping the lattice structure.
- Only the sufficient direction holds, as in PR #55.
- (C1)–(C5) are hypotheses. They are not verified against the pinned `kernelProduct`.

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
3. **In the two computed models, the composite has extra absolute divisibility relative to the Lemma E baseline.** This is a comparison with that bound. It is **not** a proven conservation of divisibility and not a causal transfer law between layers. Since v_min(𝒦_prev) = 0, the Lemma E bound for the i-th divisor is s_i(𝒦_last). The composite exceeds it divisor by divisor:
   - k = 1: by 1/2 for all 30 divisors;
   - k = 2: by 1 for the 30 smallest divisors and by 1/2 for the other 138.

   The composite divisors are all equal, so in these models the composite sits at a uniform absolute level, while the single layer has relative structure. (An earlier version said "1 per row at k = 2"; that was wrong for 138 of the 168 divisors.) This matches ChatGPT's point that zero relative gain does not mean no extra divisibility. The uniform absolute shift is a finding **about these computed models only**: p = 3, k = 1, 2, two layers, toy weights. It is **not** a general transmission theorem, and nothing here shows that it persists for full admissible lifts, more layers or other p.
4. **Not yet a comparison with the pinned chain bound.** A fair comparison with `gaugeLe_chain`, which adds per-lift entrywise exponents, must include the gauge row scalings D₁^{(j)} at each stage (T1.4, PR #58) and the class weights. These can shift the absolute alignment. PR #62 has a first gauge comparison. It assumes the cancellation hypothesis (C3). It has no class weights, so no saving against the pinned chain bound is claimed.

## Limits and next

- Toy: height-1 columns only; two places; p = 3; λ = ξ = 1; two layers only, since three layers is too slow in the current exact code.
- Universal level only: the sufficient direction. It says nothing about extra divisibility that the remainders themselves supply.
- Admissible rank shape only, not a full admissible lift (§2). (C1)–(C5) are hypotheses.
- The follow-ups (gauges, T1.5 lattice brackets, height-2 columns) are in PR #62.
