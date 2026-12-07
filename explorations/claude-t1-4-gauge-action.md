# T1.4: the gauge of one lift as a row scaling, in transformed coordinates

*Exploratory source reading by Claude (Tier 1 proposal). It continues [T1 step 1](claude-t1-universal-kernel-matrix.md) (PR #55, whose framework this note uses) and the [small models](claude-t1-step2-small-models.md) (PR #56). It does not change Count, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

*Revised after ChatGPT's first review. The changes:*
- *the norm equality is now kept apart from an identity of operators in a fixed basis;*
- *D₂ = I is restricted to the transformed input coordinates η;*
- *the dependence of γ, ε and Ψ′ on the gauge parameters is stated;*
- *the conditions under which D₁ is a common left factor are stated.*

## Question

T1 step 1 left open whether the gauge base points act on the universal matrix as 𝒦 ↦ D₁·𝒦·D₂.

## What the pinned proof computes

The proof of [`omega_mem_raises_of_schurJet_le`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Kernels/ThetaLiftGauge.lean#L211-L246) bounds the gauge of a lift with datum ω(1, x·d·y)Ψ.
- d is diagonal at the places above p, and its images under `weightEmbedding ιₚ τ` are the diagonal matrices u_τ (hypothesis `hu`).
- x and y are integral above p.
- g is the input point and g′ the output point, and ξ is the input vector.

The calc chain has three stages.

1. **Weak approximation (L229–231).**
   - γ comes from `exists_mul_mem_integralAbove p g 1`. It is rational, and **it depends on g only**, not on d, x, y or g′.
   - ε comes from `exists_mul_mem_integralAbove p (g′xd) d`. It **depends on g′, x and d**.
   - They give g₀ = γg and g₁ = ε·g′xd, both integral above p, and d·g₁·d⁻¹ integral as well.
2. **Transformed objects (L232–235).**
   - The datum becomes Ψ′ = ω(g₀, g₁y)Ψ. It is standard (`pairWeil_mem_standardData`). It **depends on g, g′, x, y and d**, through γ, ε and g₁.
   - The input vector becomes η = weightRep(γ)ξ. It depends on g and ξ only.
3. **The calc chain (L246 onwards).** It consists of:
   - **two gauge equalities**: rational points acting on both the point and the vector (`weylGauge_embFin`, `equivariant`), and points integral above p on the right (`weylGauge_mul_of_mem_integralAbove`);
   - **one computation**: weylGauge at d⁻¹ of jetMap Ψ′ η equals ‖A·(ιₚ∘η)‖;
   - **a final gauge equality** that returns η to ξ.

   Here

   **A = χ_d · D₁ · schurJet(jetSeries_c Ψ′)^{ιₚ},**

   where:
   - χ_d = ∏_τ (∏_{b∈n′} u_{τ,b})^{ea τ} is a scalar;
   - D₁ = diag over output Weyl indices i′ of ∏_τ ∏_{boxes of i′_τ} u_{τ,b(box)}. This is the multiplicative counterpart of `diagonalWeight`.

## Norm equality versus operator identity

There are three distinct statements here.

- **(a) Norm equality, for the original objects.** The gauge of the original output equals ‖A·(ιₚ∘η)‖. This is an equality of **numbers**. Each gauge-invariance step changes the vector: a rational point moves it, and an integral point multiplies it by a matrix that is integral in both directions. Each step keeps only the norm. So (a) does **not** say that the original jet operator of ω(g, g′)ω(1, xdy)Ψ, written in fixed weight bases, equals χ_d·D₁·schurJet(jet Ψ)·(something diagonal).
- **(b) Operator identity, for the transformed objects.** Fix the base points d⁻¹ (output) and 1 (input). In the weight bases, weylRep at d⁻¹ composed with jetMap Ψ′ is the matrix A, acting on η. This is an identity of matrices. It holds for Ψ′ and η, not for Ψ and ξ.
- **(c) D₂ = I.** A has no column factor **in the coordinates η**. In the coordinates of ξ, the input map is η = weightRep(γ)ξ. This is a rational matrix and in general not diagonal. It is removed only at the level of norms, by the last gauge equality. So "D₂ = I" means: after passing to η, the base point 1 introduces no column scaling. It is not a statement about ξ.

The earlier wording, "𝒦 ↦ D₁𝒦D₂ is an exact identity with D₂ = I", meant (b) together with (c) in the coordinates η. It is now stated in that restricted form.

## Consequences for the T1 framework

1. **Form of the model.** Theorem K (PR #55) applies, under its hypotheses, to the standard datum Ψ′. Combined with (b), the gauge-normalized one-lift matrix is

   χ_d · D₁ · 𝒦 · Ũ_{Ψ′}, acting on η,

   with the same universal 𝒦. This is an identity for (Ψ′, η) at the base points (d⁻¹, 1). For the original (Ψ, ξ) only the norm equality (a) holds. The remainder Ũ_{Ψ′} depends on d, through ε and g₁.
2. **When D₁ is a common left factor.** D₁ is a function of u alone, that is, of the images of d. The other factors, schurJet(jet Ψ′) and Ũ_{Ψ′}, depend on d too. So D₁ is a common left factor of a family of observations exactly when all of the following hold:
   - (i) every member uses **the same output base point d**, or at least the same u;
   - (ii) the matrices are written in **the weight basis in which every u_τ is diagonal**. This is the basis fixed by `hu`, and D₁ is a torus character in it;
   - (iii) the comparison is at the level of (b): for the transformed data Ψ′ of each member, not as a fixed-basis identity for the original data.

   Under (i)–(iii), D₁ is independent of x, y, g, g′ and Ψ, and can be absorbed into R. This is (P3-out) case (ii) of PR #55. Data with different base points d do **not** share a D₁. In a chain, each stage j has its own D₁^{(j)}, and the intermediate ones sit inside M_x.
3. **(P1) for these translates.** The data that enter the computation are the Ψ′, and they are standard by `pairWeil_mem_standardData`. (P1) for other class points, and (P3-in) and (P3-mid) for the class weights of `kernelProduct`, remain open.
4. **Link to PR #56.** A diagonal row scaling keeps the relative determinant gain of a full-row-rank matrix but changes the absolute costs C(h). In the small models this showed as a shift of the threshold at which a saving appears (p = 3, k = 2: from h = 0 to h = 9/2). Under (i)–(iii) the gauge is of this type. So, at that level, the gauge changes **where** savings can appear against a target, not the relative gain of 𝒦.

## Limits

- One lift only, between the base points d⁻¹ and 1. Stages of `gaugeLe_chain` with base points d_j are not treated.
- γ and ε are rational. They are absorbed into Ψ′ and η, which is why 𝒦 stays universal. This uses that 𝒦 is data-independent, which is Theorem K under the hypotheses of PR #55.
- The class weights of `kernelProduct` (P3-in, P3-mid), H_A and (P2) are not addressed.
- No change to Count or M3.
