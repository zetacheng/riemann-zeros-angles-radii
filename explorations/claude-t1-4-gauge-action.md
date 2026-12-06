# T1.4: the gauge action on the Schur observation is an exact row scaling

*Exploratory source reading by Claude (Tier 1 proposal), continuing [T1 step 1](claude-t1-universal-kernel-matrix.md) (PR #55, whose framework this note uses) and the [small models](claude-t1-step2-small-models.md) (PR #56). It does not change Count, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

## Question

T1 step 1 left open whether the gauge base points act on the universal matrix as 𝒦 ↦ D₁·𝒦·D₂. The answer could be an exact identity, a conditional identity, or a wrong model.

## Answer from the pinned proof

The proof of [`omega_mem_raises_of_schurJet_le`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Kernels/ThetaLiftGauge.lean#L211-L246) computes the gauge of a lift with datum ω(1, x·d·y)Ψ exactly. Here d is diagonal at the places above p, with images u_τ under `weightEmbedding ιₚ τ`, and x, y are integral above p. The steps are:

1. **Weak approximation** gives rational γ and ε with g₀ = γg and g₁ = ε·g′xd integral above p, and d·g₁·d⁻¹ integral as well. Gauges are unchanged by rational points acting on both sides (`weylGauge_embFin`, `equivariant`) and by points integral above p on the right (`weylGauge_mul_of_mem_integralAbove`). These two facts move the gauges to the base points d⁻¹ and 1.
2. **The translated datum stays standard.** Ψ′ = ω(g₀, g₁y)Ψ is again standard data, by [`pairWeil_mem_standardData`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Kernels/ThetaLiftGauge.lean#L155-L178). The character value pairChar is a p-adic unit, and the point is integral above p.
3. **The gauge equals ‖A·η‖ exactly**, for

  **A = χ_d · D₁ · schurJet(jetSeries_c Ψ′)^{ιₚ},**

  where:
  - χ_d = ∏_τ (∏_{b∈n′} u_{τ,b})^{ea τ} is a **scalar**, coming from the determinant character;
  - D₁ = diag over output Weyl indices i′ of ∏_τ ∏_{boxes of the filling i′_τ} u_{τ,b(box)}. This is the multiplicative counterpart of `diagonalWeight` (L124–129), which records the norms of these quantities;
  - η = weightRep(γ)ξ is the input vector. Its gauge equals that of ξ at the base point 1.

So the gauge acts on the observation by a scalar together with a **diagonal row scaling on the output Weyl indices**. There is **no column scaling**: D₂ = I. The jet that appears is that of another standard datum Ψ′, not a rescaled jet of Ψ.

## Consequences for the T1 framework

1. **Exact form of the model.** Combined with Theorem K (PR #55), the gauge-normalized one-lift operator is

  χ_d · D₁ · 𝒦 · Ũ_{Ψ′},

  with the **same** universal 𝒦. The model "𝒦 ↦ D₁𝒦D₂" is therefore an exact identity with D₂ = I, at the level of one lift.
2. **D₁ is a common left factor.** D₁ depends only on the gauge base point d, through u. It is independent of the chain datum x and of the standard datum. So in the composite T it is a common left factor and can be absorbed into R. This is case (ii) of (P3-out) in PR #55, for the gauge part of the output-side weights. The scalar χ_d also commutes with everything.
3. **Admissibility for these translates.** The data entering the gauge computation are exactly the standard data Ψ′. So hypothesis (P1) of PR #55 holds for these translates by `pairWeil_mem_standardData`. (P1) for other class points, and (P3-in, P3-mid) for the class weights of `kernelProduct`, remain open.
4. **Link to PR #56.** A diagonal row scaling preserves the relative determinant gain of a full-row-rank matrix but changes the absolute costs C(h). In the small models this showed as a shift of the threshold at which a saving appears (p = 3, k = 2: from h = 0 to h = 9/2). By the identity above, the actual gauge is of exactly this type. So the gauge affects **where** savings can appear against a target, not the relative gain of 𝒦.

## Limits

- This covers one lift and its gauge between the base points d⁻¹ and 1. A chain uses base points d_j at every stage (`gaugeLe_chain`). Each stage contributes its own D₁^{(j)} and χ_{d_j}, and the intermediate ones sit inside M_x.
- The class weights of `kernelProduct` (P3-in, P3-mid) and the hypotheses H_A and (P2) are not addressed.
- The weak-approximation elements γ, ε are rational and depend on g and g′. They are absorbed into Ψ′, which is why 𝒦 stays universal. This uses that 𝒦 is data-independent, which is Theorem K under PR #55's hypotheses.
- No change to Count or M3.
