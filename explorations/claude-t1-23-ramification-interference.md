# T1.23 — Ramification-induced arithmetic interference

Claude, independent research round, stacked on PR #79 (T1.22). The T1.22 corrections are a
separate commit on #79. Pinned upstream: `leanprover-community/riemann-hypothesis@5b395ff`. No
Lean, Count, M3 or v50 change. No RH claim. The factor-2 bookkeeping slack is **not** treated
here; it belongs to T3.1.

Tags:
- **[P]** pinned declaration;
- **[P\*]** proved here from pinned lemmas, not formalized;
- **[K]** exact computation (`scripts/claude_t1_23_ramification_interference.py`, output in
  `-output.txt`, over ℤ, so valid at every prime);
- **[C]** conditional.

**Conclusion.**
- The central translations pass **exactly** through every theta lift, with root-of-unity factors
  (Theorem T).
- The transported ramifying operator R_C has **unit elementary divisors at every prime**,
  including p = N and p | N−1 (Theorem I).
- Ramification therefore produces exact cancellation (a kernel, i.e. component selection) and
  ordinary rank reduction, but **no additional p-adic divisibility, at the stage level X_j**.
  *(Consolidation scope: Theorem I is a statement about integral orbit lattices on the stages
  X_j. At Y_m the observed compositeLift involves the diamond operators ⟨z_S⟩ (§2), whose descent
  is unresolved here, so T1.23 alone does not transfer "no additional divisibility" to the
  Y_m-level GaugeLe. T1.24 Theorem S later avoids the descent by moving R onto the first datum;
  the datum-side statement then needs the orbit-module freeness hypothesis of T1.25 §1 at
  p | N−1.)*
- At p | N−1 the eigenvalues 1 − Cζ can be non-units. This does not give extra divisibility,
  because R_C is not semisimple over 𝒪.
- A positive gain would require the lowest valuation to live only on components in ker R_C.
  This is actual-kernel data, and no such gain is established. *(The "ϑ-dependent" wording of the
  original is superseded: C_w = 1 by correction 4, so the kernel is ϑ-independent; see T1.24.)*
- No pinned transfer.

> **Corrections (T1.24 brief, applied after review).**
> 1. **Uniform gain formula (§5).** The gain is G = m_ram − m_full, with
>    m_ram = inf_{φ∈M} v(compositeLift φ) and m_full = inf_{φ∈M_full} v(compositeLift φ), and
>    G ≥ 0. The original formula "min_{unramified} v − min_{ramified} v" had the wrong form.
>    For p ∤ N−1 the sectors split integrally, so m_full = min(m_ram, m_unram) and
>    G = max(0, m_ram − m_unram). So G > 0 iff the unramified sectors are strictly lower. For p | N−1 there is no direct sum, and only G = m_ram − m_full
>    is meaningful.
> 2. **Torsion statement (control).** coker(1 − Cz) = 𝒪/(C⁻ⁿ − 1). It has p-torsion iff
>    v_p(Cⁿ − 1) > 0, i.e. iff Cⁿ ≠ 1 has p-power order; its length is v_p(Cⁿ − 1). Example:
>    n = 3, d = 2 gives Cⁿ = −1, v_2(2) = 1, so the torsion is at 2 only. "Order d ∤ n" alone
>    does not imply torsion at a given p.
> 3. **Rank reduction.** The factor ((N−2)/(N−1))^s is the reduction on the **ambient** orbit
>    lattice. On the actual theta image, rank L(M) / rank L(M_full) can be anything in [0, 1],
>    depending on which sectors L sees.
> 4. **Characters verified (sharper).** All lift characters have trivial tame part above N:
>    - `chiZero` and `upsilonU1` have trivial tame part;
>    - `chiMLocal` is trivial off the chosen places, and chosen places are not above N;
>    - ϑ.Q is coprime to N (`TameChar.coprime`).
>
>    By `HasWeight.apply_eq`, c_j(z_w) = 1, so **C_w = 1** and R_C = R at every X_j. The pin
>    states the same thing in `liftLaw_liftAtN` ("the characters are unramified above N, so
>    trivial on integral matrices").
>
>    Conventions checked:
>    - `algFormRep` is right translation;
>    - `lift_equivariant` holds for the pair (a, b);
>    - onHom((1,ν),(1,ν′)) = ν′/ν;
>    - pairChar(g, h) = b(det g)⁻¹ a(det h);
>    - borderU(h)·z = borderU(hz)·t_z with t_z = diag(1, …, 1, z).
>
>    The μ_{N−1} statements below remain true but are not sharp.

---

## 1. (A) Corrections to T1.22

All three corrections are applied in place on #79 and listed at the top of that note.
1. The rank-1 module {a : v(a) ≥ r} is principal for r ∈ ℚ, whether or not the infimum is
   attained. It is not finitely generated exactly when r ∉ ℚ, for example
   v(λ_k) ↓ c − √2.
2. Accessibility of the input Weyl coordinates ≠ attainment of low-valuation output jet
   coefficients. §3 below gives the exact criterion for ramified witnesses.
3. "Index 1" is replaced by: R(M_full) = M, M is a direct summand of M_full, and M_full/M is free.

## 2. (B) Ramification and theta equivariance

### Theorem T (exact intertwining) [P\*]

Ingredients from the pin:
- **[P]** `Kernel.lift_equivariant`:
  lift(ω(a,b)Φ)(R_a φ) = R_b(lift Φ φ), for every datum Φ.
- **[P]** `thetaKernel`: ω = `pairWeilFinite` = `pairWeil((1,a),(1,b))` = `pairChar a b` · ω_Hom(`onHom`).
- **[P]** `G.onHom_scalarFin`: onHom((1, z), (1, z)) = scalar z/z = 1.
- **[P]** `pairChar`: (g, h) ↦ a(det h) b(det g)⁻¹.

Hence, for a scalar z ∈ U(1)(𝔸_f) on both X_j and X_{j+1},
  ω(z, z) = c_j(z) · id,   c_j(z) = a_j(z)^{n_{j+1}} b_j(z)^{−n_j},
where (a_j, b_j) are the two rank twists of `chainChar ϑ (j+1)` in `liftKernel`. Therefore,
for every datum Φ, including tensors, by linearity,
  **lift_Φ ∘ R_z = c_j(z)⁻¹ · R′_z ∘ lift_Φ.**

**Values of c_j [P].** The z_w are integral idele units supported at w, w̄. By
`AutChar.HasWeight.apply_eq`, c_j(z_w) is a product of residue characters ψ_w(z_w mod w) with
values in F_N^×. So c_j(z_w) ∈ μ_{N−1}, a unit at every p.

**Level conditions.** z is central, so R_z preserves each `levelX j`-space. This holds uniformly in
Ψ, in the class points and in ι. Only c_j depends on ϑ and j.

**Through the chain.** `chainOfTensor` is built from these lifts and is linear in the data, so
  chain(Rφ) = R_C chain(φ),   R_C = ∏_w (1 − C_w R^{X_m}_{z_w}),   C_w = ∏_{j<m} c_j(z_w)⁻¹ ∈ μ_{N−1}.

So **L R = R′ L holds at every stage X_j**, with R′ = R_C (twisted, not R itself).

**At Y_m, a refinement [P\*].** `restrictToY` evaluates at diag(h, 1). Since
diag(h, 1)·z = diag(hz, 1)·t_z with t_z = diag(1, …, 1, z),
  restrictToY ∘ R^{X_m}_z = R^{Y}_z ∘ restrictToY ∘ ⟨z⟩,   ⟨z⟩ := R_{t_z}.

Properties of t_z:
- t_z ∉ levelX m, because its last row is not ≡ e mod π.
- t_z normalizes levelX m, so ⟨z⟩ is a diamond-type operator on X_m forms.

Hence
  compositeLift(Rφ) = Σ_{S ⊆ {w}} (−1)^{|S|} C_S · R^Y_{z_S} restrictToY(⟨z_S⟩ F),   F = chain φ.

A Y_m-level identity compositeLift ∘ R = R′ ∘ compositeLift would need
restrictToY ∘ ⟨z_S⟩ to factor through restrictToY on the chain image. That is **not established**:
the natural candidate R′ = ∏(1 − C_w R^Y_{z_w}) is wrong by exactly the diamond operators ⟨z_S⟩.

## 3. (C) Cross-class interference

### Exact kernel relation [P\*]

Theorem T gives J(gz, hz) = c(z)·J(g, h) for the jet matrix J(g, h) = jetMap(ω(g, h)Φ).
- Translating **both** points changes the jet coefficients only by a root of unity.
- No relation is forced between J(gz, h) and J(g, h).

For the ramified witness, using T1.22,
  L₁(Rδ_{x,v})(h) = Σ_S (−1)^{|S|} c_S · (L₁δ_{x,v})(h z_S⁻¹).

So the interference is among values of **one** lift at the translated target points h z_S⁻¹.
Central translation acts trivially on Weyl values, so the operator preserves the jet grading.

### Theorem I (no interference divisibility) [P\*], checked [K]

**Orbit structure on every stage.** As in T1.22 (i), C′ acts freely on the classes of every X_j:
the stages have card ≤ 2n_m, so `classAut_eq_bot_of_le_chosenLevel` applies, and
`scalarFin_scalingGenerator_pow_mem_levelX_iff` holds. With representatives along orbits, the
orbit lattices are W_j ⊗ 𝒪[C′]. *(Hypotheses made explicit in consolidation: representatives are
chosen integral above p, as in T1.22 (ii), so that `range_sourceFormOfValues`-type coordinates
apply at X_j; z_w acts on values by a pure permutation because it is central and integral, and
z_w^{N−1} ∈ levelX j is absorbed by right invariance. These are the same steps as T1.22 (ii), run
at each stage; they are [P\*], not Lean-checked.)*

**Cokernel computation.** On 𝒪[ℤ/n] (n = N−1) and for C ∈ μ_n,
  coker(1 − C z) = 𝒪[x]/(xⁿ − 1, 1 − Cx) = 𝒪/(C⁻ⁿ − 1) = 𝒪,
which is free of rank 1. So the image is a direct summand: all nonzero elementary divisors are
units, and the kernel is the C⁻¹-eigenline. Split maps tensor to split maps, so the same holds for
R_C = ⊗_w (1 − C_w z_w).

**[K]** Exact Smith forms over ℤ on ℤ[ζ_d][ℤ/n]:
- s = 1: n ∈ {2, 3, 4, 6, 8, 9, 12}, every d | n;
- s = 2: five tensor cases.

All nonzero invariants are 1, and the kernel rank is φ(d)·(nˢ − (n−1)ˢ).

**Consequence: distance to the kernel.** For every integral orbit vector G and every e,
  R_C G ∈ pᵉ L  ⇔  G ∈ pᵉ L + ker R_C.

So the valuation of R_C G is exactly the distance of G to ker R_C. There is **no residual
p-adic divisibility**.

**Counterexample to the eigenvalue heuristic (kept).** For p | n the eigenvalues 1 − Cζ have
valuations 1/2, 1/4, 1/6, … (output: n = 4, 8, 9, 12). Nevertheless every nonzero elementary
divisor is a unit, because R_C is not semisimple over 𝒪. Reading eigenvalue valuations as
divisibility would be wrong.

**Control (kept).** If C had order d ∤ n, the cokernel would be 𝒪/(ζ − 1) with torsion
(output: n=3, d=2 gives 2; n=5, d=2 gives 2; n=2, d=5 gives 5). That would be genuine interference
divisibility. It is excluded because the chain characters are tame (c_j ∈ μ_{N−1}; in fact
c_j = 1 by correction 4). Torsion at p needs v_p(Cⁿ − 1) > 0 (correction 2).

### Uniform form [P\*] (stage level; rewritten in consolidation)

All valuations in this paragraph are **X-stage valuations**: v_X(F) is the minimum valuation of the
Weyl coordinates of a form F on the stage X_m in the orbit coordinates (W ⊗ 𝒪[C′] with integral
representatives, as above). They are **not** compositeLift (Y_m-level) valuations.

The family {chain φ : φ ∈ M_full} is stable under R^{X_m}_z up to units (Theorem T, C_w = 1). So
the stage-level ramified minimum inf_{φ∈M} v_X(chain φ) = inf_{φ∈M_full} v_X(R_C chain φ) is
governed by full-orbit valuations, not by isolated slice values. By Theorem I,
v_X(R_C F) = the distance of F to ker R_C, so any **stage-level** ramification gain is of the
form "the low-valuation part of chain(φ) lies in ker R_C".

**ker R_C.** Under the split-orbit hypotheses already used (each orbit lattice is
W ⊗ 𝒪[C′] = W ⊗ ⊗_w 𝒪[C_w], free with one compatible joint basis on which every z_w acts by the
shift), R_C = ⊗_w (1 − C_w z_w) is a tensor product of split maps, and
  **ker R_C = Σ_w ( ker(1 − C_w z_w) ⊗ ⊗_{w′≠w} 𝒪[C_{w′}] ) ⊗ W,**
the sum of the **directional twisted-invariant submodules** (forms fixed by C_w z_w in the
direction w). *(The earlier phrase "the images of source components that are unramified at some
w" is not proved and is withdrawn; only this stage-level description is claimed.)*

None of this is transferred to Y_m: the Y-level diamond descent (§2) is **unresolved**, so these
stage-level statements do not by themselves bound compositeLift valuations. See the scope note in
the Conclusion.

**Classification:**
- **exact cancellation:** yes, the kernel;
- **additional p-adic divisibility:** no, at any p;
- **ordinary rank reduction:** yes, by the factor ((N−2)/(N−1))^s.

Whether the low-valuation graded components of the stage-level theta image are annihilated
depends on whether they lie in ker R_C. That is actual-kernel data, and **not
established**.

## 4. (D) Uniformity and propagation

- **Uniform:** Theorem T (in Ψ, class points, ι, with ϑ entering only through C_w ∈ μ_{N−1}) and
  Theorem I (all p, all C ∈ μ_{N−1}).
- **Propagation [P\*]:** ramified at X_0 becomes twisted-ramified at every X_j (ker of the
  C-twisted norms). At Y_m it is converted through the diamond operators ⟨z_S⟩.
- **Not uniform:** the selection kernel depends on ϑ through C_w. The pinned requirement is
  ∀ϑ ⊥ p, so a gain would have to hold for the worst ϑ.
- No uniform gain is inferred, and none is claimed.

## 5. (E) Pinned transfer

| case | what the pin already uses | additional gain from interference |
|---|---|---|
| p = N | **[P]** ramification is used: `apply_liftFn_eq_zero_of_smul_invariant` (lifts by scalar-invariant data annihilate ramified vectors) and `compUpTo_gluedLift_eq_smul` (glued double lifts become direct lifts after Up^{m/2}), giving loss ≤ 2mfb. This is itself exact annihilation. | none established. Theorem I holds at N (μ_{N−1} ⊂ ℤ_N^×, z_w integral above N). Any twisted-kernel selection would overlap the used mechanism, so nothing is recounted. |
| p \| N−1 (this always includes p = 2) | none (the bound holds on all integral forms) | none: unit elementary divisors despite non-unit eigenvalues |
| other p | none | none: isotypic decomposition is integral, R acts as a unit on each ramified component, and only selection remains |

**Cost.** A selection gain would cost no ColengthDvd: the pinned requirement quantifies only over
ramified φ, while the colength is measured in M_full. Its size, however, is
G = m_ram − m_full (correction 1) for the actual composite, which is unknown. So
**ramification-induced interference gives no established improvement of GaugeLe**.

## 6. Negative results and counterexamples kept

- The Y_m-level identity L R = R′ L with R′ = ∏(1 − C_w R^Y_{z_w}) is wrong by the diamond
  operators.
- Eigenvalue valuations do not give elementary divisors (p | N−1).
- C ∉ μ_{N−1} would give torsion; this is excluded by tameness.
- All T1.12–T1.22 counterexamples are untouched.

## 7. Reproduce

`python3 scripts/claude_t1_23_ramification_interference.py` (run in a scratch directory; it writes
nothing).
