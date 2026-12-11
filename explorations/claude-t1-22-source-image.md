# T1.22 — Source form image and arithmetic admissibility

Claude, independent research round, stacked on PR #78 (T1.21). Pinned upstream:
`leanprover-community/riemann-hypothesis@5b395ff`. No Lean, Count, M3 or v50 file is
modified. No RH progress is claimed. Status tags:

- **[P]** read off the pinned definitions or lemmas (file and declaration cited);
- **[P\*]** proved here on paper from pinned lemmas, not formalized;
- **[K]** exact computation (`scripts/claude_t1_22_source_image.py`, output in
  `claude-t1-22-source-image-output.txt`, deterministic, no randomness);
- **[C]** conditional or speculative.

**Decision: D at the source layer, C at layers ≥ 2.** At the source layer the actual source image
is the whole admissible lattice. Actual admissible witnesses reach every first-layer Weyl
direction **as input coordinates** with no extra divisibility (§3.1; attainment of low-valuation
output jet coefficients is a separate question, T1.23 §3), so the suppression mechanism "im A avoids
the bad input directions" cannot improve any bound there. At the intermediate layers the interface is
reconstructed, but no constraint is established. Natural source-image constraints give no strict
improvement of the pinned budget.

> **Corrections (T1.23 brief, applied after review).**
> 1. §4: the original rank-1 example ("a non-attained infimum gives {v(a) > t}, which is not
>    finitely generated") was wrong. A non-attained infimum still gives the closed condition
>    v(a) ≥ c − inf. The module fails to be finitely generated exactly when that threshold is
>    **irrational**. Corrected in §4.
> 2. §3.1: "accessible" means **Weyl-coordinate accessibility of the input**. It does not mean
>    that low-valuation **jet coefficients** of the output are attained. That distinction is now
>    explicit in §3.1. The criterion for jet accessibility of ramified witnesses is in T1.23 §3.
> 3. §2.1 and §3.1: "index 1" is replaced by the precise statement. R(M_full) = M. M is a direct
>    summand of M_full (M_full/M is free, hence torsion-free). The nonzero Smith invariants of R
>    are all units.

---

## 0. Two remarks that frame the round

1. **[P]** In the pin, the "source" *is defined as* a lattice, not as an image. The source is
   `src = ramifiedSourceForms` (ShortColumns.lean, `ramifiedSourceForms`). Its integral structure
   at ι is `M = integralSourceForms ∩ src` (ShortAndEnough.lean, in
   `indexLe_of_mem_image_normalizedPoincare`). So the question "is im(A) constrained?" has two
   readings:
   - (a) whether `M` itself is a constrained sublattice of the natural coordinate lattice;
   - (b) whether the images of `M` at the intermediate stages X_1, …, X_m avoid the inputs on
     which the per-lift bounds are worst.

   §2–§3 settle (a). (b) is §3.3.
2. **[P]** The statement of `exists_colengthDvd_gaugeLe_compositeLift` quantifies only over
   **ramified** φ ∈ S, at every p. Its *proof* uses the ramification hypothesis only at p = N
   (`gaugeLe_compositeLift_at_N` uses `h_ram`); for p ≠ N the argument would apply to all
   integral source forms in S. *(Wording corrected in consolidation: the earlier text said the
   bound is "given" on all integral forms for p ≠ N, which conflated statement and proof.)* So
   only ramified φ need high valuation, and the witnesses below are ramified.

## 1. (A) The source-to-jet interface, as pinned

| step | object | pinned declaration | linear / integral |
|---|---|---|---|
| source | `SourceForm = levelSpace (algFormRep columnCount (lastEntry 0)) (levelX 0)` | Columns.lean `SourceForm` | ℂ-space |
| ramified | `⨅_w ker Σ_{i<N−1} z_w^i` = range of `ramifyingOp univ = ∏_w (1 − z_w)` | ShortColumns.lean `ramifiedSourceForms`, `ramifiedSourceForms_eq_range` | ℂ-subspace |
| integral | gauge ≤ 1 at base point 1, over `embValRing` | MarkedPrimes.lean `integralSourceForms`; PAdicGauge.lean `integralFormsAt`, `GaugeLe` | 𝒪-submodule |
| coordinates | `M_full ≅ ⊕_{classes x} 𝒪^{WeylIndex(X_0, columnCount)}` via values at representatives integral above p | HeckeEdges.lean `sourceFormOfValues`, `range_sourceFormOfValues` | 𝒪-isomorphism |
| free level | `classAut stdRatPoints (levelX j) g = ⊥` for every stage with `card X_j ≤ 2 n_m` | LiftChains.lean `classAut_eq_bot_of_le_chosenLevel`; Columns.lean `classAut_levelX_zero_eq_bot` | — |
| scaling | `scaledInclusion = c_ss⁻¹ · subtype` | ShortAndEnough.lean | ℂ-linear, c_ss ∈ ℂˣ unspecified |
| seesaw | `ι_ϑ(c_ss⁻¹ 𝒫 φ) = compositeLift ϑ Ψ φ`, for some chain datum Ψ = Ψ(ϑ) | SeesawIdentity.lean `seesaw_identity`; ShortAndEnough.lean `exists_lowerChain_poincare_eq` | existential in Ψ |
| composite | `restrictToYOfEq ∘ chainOfTensor ϑ φ (gluedTensor Ψ)` | Columns.lean `compositeLift` | ℂ-linear in φ |
| expansion | `= restrictedChain ϑ Ψ'` for a weak chain datum Ψ' | `IsChainDatum.exists_isWeakChainDatum_compositeLift_eq` | — |
| chain | `restrictToY ∘ Σ_x Ψ'(x) · chain(liftKernel ϑ, translateDatum x) m` | Columns.lean `restrictedChain`, `chainCombination` | per-lift bounds `raises 1 1 c` |
| lift kernel | theta kernel, derivative scale `π̄_M · jetScale towerExp` | Columns.lean `liftKernel` | integral up to `raises` |
| restriction | `diag(h,1)` points, integer branching matrix, scalar `∏_τ Φ_τ(π̄)^{−n_τ}` | Columns.lean `restrictToY`, `branching` | scalar is a unit away from N |
| observation | `GaugeLe 1 c`: sup over all g of `weylGauge` of the value on Y_m | PAdicGauge.lean | Weyl coordinates on Y_m |
| target | `normalizedPoincare s = c_B · #Ḡ e₀ s 𝒫 c_ss⁻¹` | ShortAndEnough.lean | integrality via `normalizedPoincare_mem_integralVectors` |

Dependencies:
- **ϑ:** all twists with level prime to p; infinitely many.
- **Ψ:** only existentially, through the seesaw identity; there is no explicit formula.
- **Class points:** every g appears, through `GaugeLe`'s sup.
- **s ∈ chosenGL:** enters only after integrality, at the target.

**Linearity and integrality [P].**
- For fixed (ϑ, Ψ), every map in the table is ℂ-linear.
- On integral inputs, integrality is controlled lift by lift by `raises` (`gaugeLe_chain`). That
  bound is uniform over all integral inputs on X_j and over all standard data.

**Compatibility with the PGA coordinates [P].**
- The Weyl coordinates are the dual basis of the minor-product basis `nablaBasis`
  (SchurModule/Basic.lean).
- Integral matrices act integrally (`weylRep_entry_mem`).
- The T1.12 PGA coordinates differ from these by the diagonal factors d_ν (divided powers versus
  monomials), which are unchanged. The jet observation on Y_m uses the same kind of basis.

## 2. (B) Arithmetic admissibility of the source lattice

### 2.1 Theorem R (ramified integral lattice) [P\*], checked [K]

Let C′ be the group of class translations generated by the scalings z_w, w | π
(`scalingGenerator`), and let s = #{w | π}.

**(i) C′ ≅ (ℤ/(N−1))^s acts freely on the classes of X_0.**
- Suppose x·c = x. Then g c = γ g k with γ rational and k ∈ levelX 0, so g⁻¹γg = c k⁻¹ ∈ chosenLevel.
  - c ∈ chosenLevel by `scalarFin_scalingGenerator_mem_chosenLevel`.
  - levelX 0 ≤ chosenLevel by the definition of `levelX`.
- Therefore γ ∈ classAut(chosenLevel, g) = ⊥, so c = k ∈ levelX 0.
- The level is a congruence condition at each w | π separately. By
  `scalarFin_scalingGenerator_pow_mem_levelX_iff` this forces every exponent to be ≡ 0 mod N−1.

**(ii) Choice of representatives.** Choose representatives along each orbit: ρ(x c) := ρ(x) c.
- These are integral above every p, including p = N, because z_w is an integral idele unit.
- Hence `range_sourceFormOfValues` applies.
- In these coordinates z_w acts by a pure permutation, with no weight factor. When the exponent
  wraps around, z_w^{N−1} ∈ levelX 0 is absorbed by right invariance.

**(iii) Orbit decomposition.** Orbitwise,
  (SourceForm, M_full) ≅ ⊕_orbits (W, W_𝒪) ⊗ (ℂ[C′], 𝒪[C′]).
The ramified lattice M = M_full ∩ src is
  ⊕_orbits W_𝒪 ⊗ A,  with A = ∏_w (1 − z_w) 𝒪[C′] = ⊗_w Aug(𝒪[ℤ/(N−1)]).

**The four checked facts:**
- **R1 [K]:** All nonzero Smith invariants of ∏_w(1−z_w) on ℤ[C′] equal 1. So the saturated
  lattice ker(all N_w) ∩ ℤ[C′] equals A, at **every** prime, including p | N−1.
  - Equivalently M = ramifyingOp(M_full): the ramified condition imposes no divisibility.
  - Checked for (N−1, s) ∈ {(2,1), (3,1), (4,1), (6,1), (2,2), (3,2), (4,2), (2,3)}. The
    general case is the tensor product of the s = 1 case, where Aug = (1−z)ℤ[C] holds
    identically.
- **R2:** rank M / rank M_full = ((N−2)/(N−1))^s ≥ 1 − s/(N−1), by Bernoulli. This is consistent
  with the pinned `le_finrank_ramifiedSourceForms` (with s ≤ f).
- **R3:** Evaluation at a single class is onto W_𝒪. The witness is
  φ_{x,v} = ∏_w(1−z_w)·δ_{x,v}: it is integral and ramified, and its value at ρ(x) is v.
- **R4:** Joint evaluation on the box B = ∏_w{0,…,N−3} of (N−2)^s classes per orbit is an
  isomorphism A ≅ 𝒪^B.
  - So a fraction ((N−2)/(N−1))^s of all classes carry *independent, arbitrary* integral values.
  - For s ≥ 2 the minimal non-surjective coordinate sets are not only the z_w-lines. The output
    lists them (24 minimal sets for (3,2)).

### 2.2 Constraint table

| proposed constraint | status | effect on M |
|---|---|---|
| Γ-equivariance (automorphy) | [P] absorbed by the free level | none: values at representatives are free |
| Schur weight | [P] `range_sourceFormOfValues` | none: full Weyl lattice at each class |
| ramification | [P\*] Theorem R | rank condition only: R(M_full) = M, M a direct summand, M_full/M free |
| Hecke relations | [P] M is stable under the scaled Hecke operators (`IsOntoUpToColength` keeps M) | none on M; the pinned use `Y^m M + p^{j_p} M` is the existing selective restriction, already counted in T1.21 and not recounted |
| CM / Frobenius | [P] `GaugeLe` is per ι; `integralRamified` requires every ι separately | relates different ι, never constrains M at a fixed ι, which is already full |
| global (theta image at X_{j+1}: Howe duality, Rallis, dichotomy) | [C] results over ℂ, not in the pin, with no integral (elementary-divisor) form available | — (see §3.3) |
| low rank of intermediate images | [P] for fixed (ϑ, Ψ), the image of M in the forms on X_{j+1} has rank ≤ D_X | rank does not control valuations |

So the only proved nontrivial constraint on the source is ramification, and it costs no colength.

## 3. (C) Elementary divisors of KA

### 3.1 Layer 1: fully accessible [P\*]

On M the source-to-first-layer map is A = (evaluation at the representatives). By R3–R4, for any
linear observation K on the first-layer Weyl coordinates at a class x, the elementary divisors of
K∘ev_x on M are exactly those of K on W_𝒪.

Against the four cases in the brief:
1. *absent from im A*: **refuted**;
2. *present only with extra divisibility*: **refuted** at the level of input coordinates, since
   ev_x(M) = W_𝒪 (surjective);
3. *a small number of congruence conditions*: the only conditions are the augmentation relations.
   They carry no divisibility and leave the box coordinates free;
4. *fully accessible*: **yes**, with the witness φ_{x,v}.

*Scope (corrected):* this is accessibility of the **input Weyl coordinates**. Whether a
low-valuation **jet coefficient** of the output is attained by an admissible ramified input is a
separate question. For a class-supported δ_{x,v} the lift at h is a single jet-matrix column
combination. For a ramified witness it is a signed sum over translated class points; T1.23 §3
gives the exact criterion. The low-valuation directions of T1.18–T1.21 are first-layer Weyl
directions, so as inputs they are all
reachable by actual admissible (integral, ramified) source forms.

### 3.2 What the witnesses do not show

Accessibility at the source is not the same as the composite attaining the pinned lower bound:
  L₁(φ_{x,v}) = Σ_{S ⊆ {w}} (−1)^{|S|} L₁(δ_{x z_S, v}).

Whether the lowest kernel valuation survives depends on the actual theta-kernel values at the
translated class pairs, and these cannot be computed here.

[C] Suppose the lift intertwines central translations up to a character χ (not checked in the
pin). Then L₁(φ_{x,v}) = ∏_w(1 − χ(z_w)T′_w)·L₁(δ_{x,v}), where T′ acts freely on the classes of
X_1 by the same argument as (i). Because T′ is integral, this can only *raise* the valuation. So the
witness bound is "≥ the kernel bound", with equality not established. No claim is made here that
the existing lowest bound is attained.

### 3.3 Layers ≥ 2: undetermined (C)

**[P]** The input to lift j+1 is the image of the earlier lifts. The pinned bound `raises` is
uniform over **all** integral inputs on X_{j+1}, and all of these exist as forms because levelX
(j+1) is free. So the pin uses no image constraint at the intermediate stages.

An improvement there would need the actual elementary divisors of
K_{j+1}∘L_j∘⋯∘L_1 on M (§3.1 makes M explicit). These are theta lifts between definite unitary
groups of rank ≈ x⁵ with astronomically many classes. No pinned lemma constrains them, and no
faithful finite model of them was built.

The only proved relation remains the T1.21 transport bound
C_joint ≤ C₁(max(h₁, h₂ − λ)). Its common source lattice is now identified as
⊕_orbits W_𝒪 ⊗ A.

## 4. (D) The uniform observation module

Define
  O_c(ι) = ⋂_{ϑ ⊥ p} ⋂_{Ψ chain datum} {φ ∈ M : GaugeLe 1 (p^{−c}) (compositeLift ϑ Ψ φ)}.

**[P] Properties:**
- O_c is an embValRing-submodule with S_pinned ∩ M ⊆ O_{gain−allowedLoss} ⊆ M. *(Corrected in consolidation: S_pinned itself need not lie in M; the pinned requirement is imposed only on its ramified members.)*
- The family is infinite: all ϑ and all Ψ.
- Uniform congruence control is supplied by the per-lift `raises` bounds, which are uniform in
  the standard data and in ϑ. That is the existing control; no new Hecke or Frobenius uniformity
  is established.

**[P] No finite generation.**
- `embValRing` is the valuation ring of ι : ℂ ≅ ℂ_p. Its value group is ℚ, so it is not
  noetherian.
- An intersection of infinitely many lattices need not be finitely generated. Rank-1 example
  (corrected):
  ⋂_k {a : v(a) + v(λ_k) ≥ c} = {a : v(a) ≥ r},  r = c − inf_k v(λ_k).
  *Assumption (made explicit in consolidation):* the threshold r is **finite and positive**, i.e.
  inf_k v(λ_k) is finite and < c. (If inf = −∞ the intersection is 0; if r ≤ 0 it is all of 𝒪.)
  This holds whether or not the inf is attained: v(a) ≥ every c − v(λ_k) iff v(a) ≥ their sup.
  - If r ∈ ℚ (the value group), the module is principal, generated by any element of
    valuation r.
  - If r ∉ ℚ, it equals {v(a) > r} and has no element of minimal valuation, so it is not
    finitely generated. For example, take v(λ_k) rational and decreasing to c − √2.
  - So non-finite-generation needs an irrational accumulation threshold. If the observation
    valuations along a family lie in a discrete set, every threshold is attained and the rank-1
    module is principal.
- The pin's `ColengthDvd` (Colength.lean) is defined through finite families and determinants
  dividing z. So it never needs O_c to be finitely generated, and none was assumed.

Deciding whether colength(O_{gain−allowedLoss}) < colength(S_pinned) is the §3.3 question.

## 5. (E) Pinned budget assessment

1. **Source-image constraints: no gain [P\*].** M is the full ramified lattice with index-1
   ramification (R1). No additional divisibility arises without ColengthDvd cost at layer 1, and
   none is established at layers ≥ 2.
2. **Cost of selective restriction on the actual lattice.** M is free with explicit coordinates
   (box ⊗ Weyl), and ramification costs nothing. The T1.21 formula C_K(h) = Σ_i (h − s_i)₊ is a statement about **one finite matrix** K
   on a finite free lattice, with elementary divisors s_i and the normalized colength ℓ_v of T1.21.
   It applies on M only **under the hypothesis** that the observation in question has such a
   finite-matrix representation. *(Consolidation qualification.)* Fixing (ϑ, Ψ) does **not** by
   itself give one: the GaugeLe observation is a sup over all class points g of Weyl gauges at
   g·d, so even for fixed (ϑ, Ψ) it is a family of linear observations, and a finite matrix
   representing it (e.g. by finitely many points that realize the sup, together with a choice of
   coordinates) is not constructed here. Nor is the ordinary lattice colength of such a
   restriction identified with the pinned `ColengthDvd` predicate (index of finite families via
   determinants dividing p^l) without a separate argument. For the intersection over the infinite
   family (§4) no such formula is available at all: the intersection need not be the restriction
   of any single operator and need not be finitely generated. In every case the inputs s_i
   (elementary divisors of the actual composite on M) are unknown, so no number is claimed.
3. **Re-read of the pinned accounting (not a source-image effect; reported, not claimed).** The
   colength table below is read off the pin [P]. The consequence drawn from it is an
   **unverified candidate for T3.1** [C] (consolidation qualification): it is not implemented, not
   Lean-checked, and no Count statement is made.
   - **Colength actually used in `exists_colengthDvd_gaugeLe_compositeLift`:**

     | prime | colength used | allowance in `indexLe_of_colengthDvd` |
     |---|---|---|
     | non-exceptional small | 0 | e(l) = D_X · allowedLoss(l) |
     | exceptional | ≤ loss · D_X = allowedLoss · D_X / 2 | e(l) = D_X · allowedLoss(l) |
     | N | ≤ m f b · D_X = allowedLoss · D_X / 2 | e(l) = D_X · allowedLoss(l) |

   - **Valuation side:** the valuation deficit at exceptional primes uses the full allowedLoss.
   - **Consequence:** the index term has a factor-2 bookkeeping slack.
     - Taking e(l) = D_X · allowedLoss(l)/2 would halve Theorem A(b)'s δ and
       `indexBudgetPerDim`.
     - With log(1+2b²) ≈ 2 log b, `totalErrorPerDim` would drop from about (4 + 40) to (4 + 20)
       in units of f a log⁴ b.
   - **Status of the estimate [C].** The propagation was checked on paper only against the
     pinned calc in MainInequality.lean, where indexBudgetPerDim = 5·log(1+2b²)·(2·errorUnit) is
     linear in the per-dimension index factor of `indexLe_of_mem_image_normalizedPoincare`. Using it
     would require restating the colength exponent bound with allowedLoss/2 in
     `exists_colengthDvd_gaugeLe_compositeLift` and rechecking `sum_allowedLoss_mul_log_le` and
     every downstream use. The **valuation budget is unaffected**: allowedLoss is still used in
     full as the valuation slack, so this is a colength-budget change made independently of the
     valuation budget.
   - **Scope:** this changes a constant in an error term that is already of the same order as
     `sizeError`. It changes no exponent, no gain, and no Count bound. It is existing slack, not
     new divisibility, and using it would require a Lean edit, which this round does not make.
   - It falls under ChatGPT's threshold-cost ↔ ColengthDvd interface.

**Answer:** natural source-image constraints do not give a strict pinned budget improvement.

## 6. Negative results kept

- Source-side suppression is impossible at layer 1: the witnesses φ_{x,v} reach every Weyl
  direction.
- Ramification gives a rank condition only; its index is 1 at every prime, including p | N−1.
- Hecke, CM and Frobenius give no constraint on M at a fixed ι.
- The low rank of intermediate images gives no valuation information.
- The uniform observation module need not be finitely generated.
- All T1.12–T1.21 counterexamples, including the zero-saving Sym (3,2) at t = 1/2, are untouched.

## 7. Reproduce

```
python3 scripts/claude_t1_22_source_image.py            # all cases
python3 scripts/claude_t1_22_source_image.py 4,2 3,2    # selected (N-1, s)
```
Run it in a scratch directory; it writes nothing.
