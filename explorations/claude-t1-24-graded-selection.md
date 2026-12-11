# T1.24 — Graded component selection and uniform divisibility

Claude, independent research round, stacked on PR #80 (T1.23). The T1.23 corrections (A) are a
separate commit on #80 (a4cf178). Pinned upstream: `leanprover-community/riemann-hypothesis@5b395ff`.
No Lean, Count, M3 or v50 change. No RH claim. The factor-2 slack is left to T3.1.

Tags: **[P]** pinned declaration; **[P\*]** proved here from pinned lemmas, not formalized;
**[C]** conditional. No new toy computation is needed. The two algebraic facts used are T1.23
Theorem I, whose output covers the case C = 1 (rows with d = 1), and the pinned lemmas cited.

**Decision: C (revised; originally stated as B, see the correction box below).** There is a
nontrivial, **uniform** component-selection theorem:
- ramification acts on the composite exactly as removal of the Σ_N-invariant sector of the
  first lift datum (Theorems S and A);
- the selection kernel does not depend on ϑ, Ψ, class points or ι;
- ~~the pinned sharpness witnesses lie entirely in the removed sector~~ **[withdrawn:
  category error, correction 1 below]**.

The pinned transfer is incomplete. No valuation gain is proved, because that would require knowing
whether the lowest valuation is attained by Σ_N-non-invariant data, and this is not decided.

> **Corrections (T1.25 brief, applied after review).**
> 1. **Scope of the pinned sharpness (§4, §7 and Decision).** The sentence "the pinned
>    sharpness witnesses lie entirely in the removed sector" is **withdrawn as a category
>    error**.
>    - `exists_rpow_neg_localPrimeSumTotal_le_norm_coeff` is a statement about a **local jet
>      coefficient** of `indicatorDatum` on the rank-one twelve-copy space Hom(E, E¹²).
>    - It is used on the **lower-bound / height side**: `exists_isTestForm_le_norm_inner_trivialLift`
>      in TwistedValueHeights.lean.
>    - It is not a statement about `liftKernel` data on Hom(X_j, X_{j+1}), nor about
>      compositeLift or GaugeLe.
>    - The Σ_N-sector notion does not apply to it. That it is the vacuum above N is true but
>      irrelevant to ramified sources. See T1.25 §2.
> 2. **Character-projection coefficients (§4).** The sector projection is
>    e_χ = (N−1)⁻¹ Σ_i χ̄(z^i) ω(z^i, 1). Its coefficients are (N−1)⁻¹ · μ_{N−1}. They are
>    p-integral exactly when p ∤ N−1, which includes p = N. The claim "standard with unit
>    coefficients" holds only there.
> 3. **Pole-orbit module (§2).** A free scalar orbit gives an 𝒪[C_w]-free module only after
>    trivializing its monodromy μ = (product of the ω-multipliers around the orbit). T1.25 §1
>    (as corrected after review of #82) proves freeness only when μ = 1 on the datum module itself.
>    On the quotient seen by lifts of level forms it proves only that each orbit image is
>    **cyclic**; a non-free cyclic quotient can give non-unit elementary divisors at p | N−1.
>    Otherwise the module is 𝒪[x]/(x^{N−1} − μ), and R^∨ has cokernel 𝒪/(1 − μ) (T1.23
>    correction 2). **So the displayed equivalence in §2 ("R^∨G ∈ pᵗ Std ⇔ …") holds only for free
>    orbit modules; at p | N−1 it is a hypothesis, not a theorem.** At p ∤ N−1 it holds by the
>    integral sector decomposition.
> 4. **`restrictToY` (§5).** It has three separate parts; see T1.25 §1.
>
> **Decision after correction:** C (the selection theorem stands, but the "sharpness lies in the
> removed sector" evidence is withdrawn). The PR title and body are updated to C.

---

## 1. (A) Corrections to T1.23 (on #80)

1. The gain is G = m_ram − m_full ≥ 0. For p ∤ N−1, G = max(0, m_ram − m_unram).
2. coker(1 − Cz) = 𝒪/(C⁻ⁿ − 1) has p-torsion iff v_p(Cⁿ − 1) > 0.
3. ((N−2)/(N−1))^s is the reduction of the ambient rank. Rank reduction on the actual image is not
   determined.
4. **C_w = 1.** All lift characters have trivial tame part above N:
   - `chiZero` and `upsilonU1` have trivial tame part;
   - `chiMLocal` is trivial off the chosen places, which are not above N;
   - ϑ.Q is coprime to N.

   This agrees with the comment in `liftLaw_liftAtN`. Conventions verified (right translation;
   onHom((1,ν),(1,ν′)) = ν′/ν; pairChar(g, h) = b(det g)⁻¹ a(det h); borderU(h)·z = borderU(hz)·t_z).

   Consequence: T1.23's "ϑ-dependent kernel" is wrong. The kernel is ϑ-independent (§5).

## 2. Moving ramification onto the datum (no descent problem)

**Theorem S [P\*].** Apply `Kernel.lift_equivariant` with (a, b) = (z, 1). The factor is
pairChar((1,z),(1,1)) = b(det z)⁻¹ = 1 (correction 4). Then
  lift_Φ(R_z φ) = lift_{ω(z,1)⁻¹Φ}(φ),
so
  **lift_Φ ∘ R = lift_{R^∨Φ},   R^∨ = ∏_{w|π} (1 − ω(z_w, 1)⁻¹)   (an operator on data).**

Applied to the first lift of `chainOfTensor`, R^∨ acts on the first tensor factor
Hom(X_0, X_1) of the glued tensor. This gives
  compositeLift ϑ Ψ (Rφ) = restrictToY ∘ chainOfTensor ϑ φ ((R^∨ ⊗ 1) gluedTensor Ψ).

Consequences:
- **No transport to the target is needed.** The diamond operators of T1.23 (§2 there) are an
  artifact of moving R to the target side.
- **`restrictToY` is untouched.** It is applied to the same chain with a modified first datum, so
  the descent question disappears (see D).
- Since M = R(M_full) (T1.22 R1),
  **m_ram(ϑ, Ψ) = inf_{φ∈M_full} v(compositeLift with datum (R^∨⊗1)G_Ψ, applied to φ).**

**Theorem A (annihilated sector) [P\*].** R^∨Φ = 0 whenever ω(z_w, 1)Φ = Φ for some w. In the
pin's Σ_N formalism this is exactly `apply_liftFn_eq_zero_of_smul_invariant`: a lift law
(`liftLaw_liftAtN`) whose datum at Σ_N is invariant under source-side unit scalars at a place
annihilates Λ-ramified vectors.

Data that are integral or vacuum at a place of Σ_N belong to this sector. Here "vacuum at Σ_N"
means `liftFn` of a constant. The identification with `schrodingerOpAt (liftFn 1)` is [P\*]: the
vacuum is the indicator of the integral lattice, and integral Heisenberg translates fix it.

**Datum module [P\*].** At the place w, write the translations of the expanded datum as x′:
- **integral part:** x′_w ≡ 0 mod 𝒪. These data are fixed by ω(z_w, 1) and are killed by R^∨.
- **pole part:** x′_w ∈ N⁻¹𝒪 \ 𝒪 (weak chain datum, `IsWeakChainDatum`; the gluing has simple
  poles at w | π). The scalar z_w generates F_N^× and acts freely on the nonzero residues, so
  these orbits are free **as sets**. *(Consolidation: freeness of the orbit **module** over
  𝒪[C_w] is the hypothesis (F) below; T1.25 §1 proves it when the monodromy μ = 1 on the datum
  module, and only cyclicity on the level quotient.)*
- **Hypothesis (F)** *(strengthened in the final review)*: the pole-data module admits a
  **compatible joint free-orbit decomposition over the product group C′ = ∏_{w|π} C_w**: it is a
  direct sum of modules, each free of rank one over 𝒪[C′] with a single basis on which **all** the
  z_w act simultaneously by the shift (monodromy trivialized jointly). Freeness over each 𝒪[C_w]
  separately is **not sufficient**: the tensor-product argument below needs the joint basis. Under
  (F), R^∨ = ∏_w(1 − shift_w⁻¹) on each joint orbit (the convention of §2, R^∨ = ∏(1 − ω(z_w,1)⁻¹); see T1.25 §3.3 for the equivalent ∏(1 − shift_w) convention) and, by T1.23 Theorem I with C = 1 (tensor
  product of split maps), has unit elementary divisors there. At
  p ∤ N−1, (F) is not needed (integral sector decomposition).
- Hence, for the standard-data lattice Std at p,
  R^∨G ∈ pᵗ Std  ⇔  G ∈ pᵗ Std + (Σ_N-invariant data).
  *(At p | N−1 this holds under the joint hypothesis (F). At p ∤ N−1 it holds via the integral
  sector decomposition **together with (Std)** (§4), without (F). See correction 3.)*

## 3. (B) The graded criterion

Fix (ϑ, Ψ). The composite on M_full is one finite matrix, so m_full is attained. Normalize
m_full = 0, and let ‾ denote reduction mod the maximal ideal 𝔪 of `embValRing`.

**Criterion [P\*].** G(L) > 0  ⇔  L̄ ∘ R̄ = 0 on M_full ⊗ 𝔽̄_p
⇔  the reduction of compositeLift with datum (R^∨⊗1)G_Ψ vanishes.

At X-stages, Theorem T gives L R = R L with C = 1. So the target form of the criterion is
R̄ L̄ = 0, with R the untwisted operator on the C′-orbit lattices.

**Higher thresholds [P\*].** At X-stages (stage lattices, integral representatives as in T1.23), by T1.23 Theorem I (C = 1):
  G_X(L) ≥ t  ⇔  L(M_full) ⊆ ker R + pᵗΛ.
So the gain equals the distance from the image of L to the C′-unramified-at-some-w part.

On the datum side *(corrected in the final review)*: let b be the established per-lift
valuation lower bound for standard data, so m_full ≥ b. If (R^∨⊗1)G_Ψ has content ≥ t relative
to Std (equivalently G_Ψ ∈ pᵗ Std + invariant data: under (F) at p | N−1, and under (Std) via
the sector decomposition at p ∤ N−1), then
  **m_ram ≥ b + t, hence G = m_ram − m_full ≥ b + t − m_full.**
If moreover **m_full = b** (the per-lift bound is attained on the full lattice, a sharpness
statement that is **not** established), the displayed bound gives G ≥ t. Attainment m_full = b is
**sufficient** for deducing G ≥ t from the displayed lower bound; it is **not** claimed to be
necessary for G ≥ t itself. Without it the conclusion is only the displayed inequality. *(The earlier text concluded G(L) ≥ t directly; that needed this
normalization.)* The condition is sufficient for that inequality, not shown necessary.

At Y_m the criterion is the same statement after `restrictToY` (§5). Theorem I does not apply
there, because restriction is not injective.

**When a fixed-L criterion gives a uniform gain [P\*].** Let
  G_unif = inf_{ϑ,Ψ} m_ram − inf_{ϑ,Ψ} m_full.

If every (ϑ, Ψ) with m_full < inf + ε satisfies the threshold criterion with a common margin
ε > 0, then G_unif ≥ ε.

Without a common margin, G_unif can be 0 even when each G(L) > 0 (an inf of positive numbers).
The family of twists is infinite. Isolated cancellation is not used to infer anything.

## 4. (C) Character and modular structure

**p ∤ N−1 [P\*], with hypothesis (Std) for the last bullet.**
- 𝒪 ⊇ μ_{N−1} and |C′| ∈ 𝒪^×, so source forms, targets and data all split integrally into
  C′-sectors.
- With C = 1, the lift maps source sector χ into target sector χ, and only the datum sector paired
  with χ contributes: by Theorem S, L_{Φ_λ} is supported on a single source sector.
- M is the sum of the sectors with χ_w ≠ 1 for every w. Equivalently, the datum sectors that are
  non-invariant at every w.
- Which sectors carry the lowest valuation is **not determined by the pin**.
- **(Std), a hypothesis (consolidation):** the pinned per-lift bounds (`raises`, standard data)
  apply to the translates ω(z_w^i, 1)Φ of a standard datum Φ. Under (Std), and since the
  projection coefficients (N−1)⁻¹·μ_{N−1} are units for p ∤ N−1 (correction 2), the bounds hold
  for every sector projection. Closure of the pinned class of standard data under these
  translates is **not** verified here.

**p | N−1 [P\*] under hypothesis (F).** Here p = 2 always qualifies. There is no integral sector
decomposition, so eigenvalues are not used.
- **Invariant data:** the C_w-fixed sublattice, killed by R^∨.
- **Pole data:** jointly free over 𝒪[C′] **by hypothesis (F)** (one compatible joint orbit basis; directional freeness alone does not suffice). Without (F), a non-free cyclic orbit
  quotient can give non-unit elementary divisors (T1.25 §1 counterexample, 𝒪[ℤ/2]/(1+z)), and the
  "no fractional gain" conclusion below is not established.
- On the pole data the image of R^∨ is the augmentation part ∏_w I_w, a direct summand (unit
  elementary divisors, T1.23 Theorem I with C = 1).
- So, under (F), the integral filtration by powers of the augmentation ideal gives **no
  fractional gain**.
  The only effect is to remove the invariant part. The non-unit eigenvalue valuations 1/φ(pᵏ)
  do not appear as divisibility (counterexample kept from T1.23).

**Where the lowest valuations live: the pinned evidence [P\*] — WITHDRAWN, see correction 1.** The pin's sharpness theorem
(`exists_rpow_neg_localPrimeSumTotal_le_norm_coeff`, BoundAttained.lean) attains S_p with
`indicatorDatum 𝔪 y₀`, 𝔪 = (π_M).
- That datum is the **vacuum at every finite place not dividing 𝔪**, in particular at all places
  above N.
- Lift data with this local structure lie in the Σ_N-invariant sector, which Theorem A annihilates
  on M.
- So **the pinned sharpness certifies the lower bound only in the sector that ramification
  removes**.
- Whether S_p is also attained by Σ_N-non-invariant (pole, ψ_N-type) data is **open**. If it is,
  G = 0. If it is not, uniformly, there is a gain.

~~This is the precise remaining question.~~ *(Consolidation: the question just stated is itself
part of the withdrawn category error, because S_p here is the height-side twelve-copy quantity, not
a per-lift bound on chain data. The correct remaining question is the one in §6 "Other p": whether
the per-lift lower bound is attained, with a uniform margin, on Σ_N-non-invariant chain data.)* No
actual pole-datum jet valuations are available in the pin.

## 5. (D) Diamond operators and `restrictToY`

**Target-side picture (T1.23) [P\*].** restrictToY ∘ R^X_z = R^Y_z ∘ restrictToY ∘ ⟨z⟩, with
⟨z⟩ = R_{diag(1,…,1,z)}.
- t_z ∉ levelX m.
- t_z normalizes levelX m: for the last row, (t k t⁻¹)_{n,b} = z k_{n,b} for b < n and k_{nn} for
  b = n, and the chosen places are untouched.

**Datum-side picture (Theorem S).** The same composite is restrictToY applied to the chain with
datum (R^∨⊗1)G. The two pictures agree. The datum-side one shows that **R does not need to
descend to Y_m**: no R′ on Y_m forms is required.

**Effect of `restrictToY` [P\*].** restrictToY is a fixed linear map applied after the chain.
- It preserves selection at the level of data: the annihilated sector contributes zero both before
  and after restriction.
- It neither strengthens nor destroys the *valuation* gain in general. G_Y = m_ram,Y − m_full,Y
  and G_X are different infima. Restriction can lower the full minimum on the slice or leave it
  unchanged.
- The criterion at Y is the reduction of restrictToY ∘ chain with datum (R^∨⊗1)G.
- No descent of R is assumed.

## 6. (E) Uniformity and pinned transfer

**Uniform [P\*].**
- R^∨, the annihilated sector (Σ_N-invariant data) and Theorems S and A are independent of ϑ
  (C = 1), Ψ, the class points and ι.
- The selection *kernel* is therefore uniform.
- Correction to T1.23: the kernel is not ϑ-dependent.

**p = N [P].** The pin already uses exactly Theorem A:
- `apply_liftFn_eq_zero_of_smul_invariant` and `apply_liftFn_indicator_eq_zero` kill the
  non-primitive glued terms;
- this yields `compUpTo_gluedLift_eq_smul` (glued becomes direct after Up^{m/2}).

The remaining N-adic loss has two parts:
- **(i)** the exact scalar c of `doubleLiftChain_gluedDoubleLiftDatum_eq_smul_chain`, with
  ‖c‖ ≤ N^{mfb}. It is sector-blind: a scalar multiple of the whole operator. **Selection cannot
  improve it [P\*].**
- **(ii)** the direct-lift bound N^{fb} per lift (`schrodingerOpAt_directDatum_mem_raises`). It is
  an a priori bound from datum normalization (Fourier expansion modulo N), and its sharpness on the
  surviving sector is unknown.

So the pin exhausts the annihilation mechanism at N. It does not necessarily exhaust the valuation
analysis of the surviving sector. Nothing is recounted.

**Other p.**
- A new uniform gain needs: the per-lift lower bound is not attained, with a uniform margin, on
  Σ_N-non-invariant data.
- If such a gain exists, it costs no ColengthDvd: the requirement quantifies over ramified φ, and
  the colength is measured in M_full.
- It is **not established**.
- ~~The pinned sharpness witnesses lie in the removed sector, so they neither refute the selection
  mechanism nor confirm a gain.~~ **[withdrawn, correction 1: the pinned sharpness theorem is a
  level-1 twelve-copy statement on the height side and says nothing about chain data.]**

## 7. Negative results and counterexamples kept

- No fractional gain from R or R^∨ at any p. The non-unit eigenvalue valuations at p | N−1 are a
  counterexample to the eigenvalue heuristic.
- The target-side twisted operator does not descend to Y_m. This is now superseded by the datum-side
  identity, and is not refuted.
- The pinned sharpness does not transfer to the ramified source.
- The exact N-adic scalar loss (‖c‖ ≤ N^{mfb}) cannot be improved by selection.
- All T1.12–T1.23 counterexamples are untouched.
