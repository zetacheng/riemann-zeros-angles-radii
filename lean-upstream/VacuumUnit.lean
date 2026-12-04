/-
Round 136D vacuum-unit theorem, formalized against the pinned upstream
leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c.

Statement (explorations/level-one-vacuum-galois-audit.md, "The scalar is a unit").
Let `L` conjugate jets on a standard space `V` (`New.Parameters.IsJetConjugation`) and write
`L vacElem = c • ω(u) vacElem` as in `IsJetConjugation.exists_map_schrodingerOp`. Put
`v = vacuumScale ^ rank` and `λ = σ(v) c / v`, so that `L (intVacuum) = λ • ω(u) (intVacuum)`.
Assume
* `hσ`: `σ` is an isometry for the `p`-adic absolute value `‖ιₚ ·‖` (compatible embedding), and
* `hu`: the scalar point `ω(u)` is integral above `p`.
Then `‖ιₚ λ‖ = 1`.

The proof is the sup-norm argument of the audit: `M f = sup_x ‖ιₚ (f (finVec x))‖` is not
increased by integral spans of signed translates, so `M (ω(u) I) = M I`; the evaluation law of `L`
and bijectivity of `x ↦ b x` give `M I = ‖ιₚ λ‖ M (ω(u) I)`; and `M I > 0`.

Scope. The hypotheses `hσ` and `hu` are taken as inputs. Deriving them from the inert-prime and
fixed-embedding conditions of the domain audit is a separate step and is not claimed here.
-/
import New.Derivatives.Vacuum.JetIntegrality
import New.UpperBound.Kernels.JetConjugatesAndBounds
import Lib.Weil.DualPair.GaloisLaw
import Lib.Weil.Construction.FourierInversion
import New.Derivatives.Vacuum.IntegralVacuum
import New.Derivatives.Vacuum.ShortVectors
import Lib.CM.ChowlaSelberg
import Lib.CM.FiniteLattices
import Lib.Adelic.Adeles.StrongApproximation
import Lib.Adelic.Unitary.RationalPoints
import Lib.Weil.Construction.CanonicalTheta
import Lib.Weil.CompactLift.ThetaKernelDefs
import New.UpperBound.Seesaw.AdmissibleCombinations

namespace LeanUpstream.VacuumUnit

open New New.Parameters New.Space Submodule Fintype NumberField Matrix

variable {P : New.Parameters} {s : ℕ} {n : Type} [Fintype n] [DecidableEq n] {ε : n → ℤˣ}
  {V : Space (P.E s) n ε} {p : ℕ} [Fact p.Prime] [PadicPlace p]

/-- A uniform bound on the `p`-adic absolute values of the finite values of `f`. -/
def ValBound (f : 𝒮 V) (m : ℝ) : Prop := ∀ x : n → 𝔸f (P.E s), ‖ιₚ (f (finVec x))‖ ≤ m

/-- Signed translation does not change the set of `p`-adic absolute values of finite values. -/
lemma norm_finHeisenbergOp_apply (x y : n → 𝔸f (P.E s)) (J : 𝒮 V) :
    ‖ιₚ (V.finHeisenbergOp x J (finVec y))‖ = ‖ιₚ (J (finVec (y + x)))‖ := by
  have h := V.norm_map_finHeisenbergOp_rho_finVec_apply (ιₚ : ℂ →+* ℂ_[p]) x 0 y J
  simpa [finVec_zero] using h

/-- Ultrametric bound: every `embValRing`-combination of signed translates of `J` obeys the
bounds that `J` obeys. -/
lemma valBound_of_mem_span {J : 𝒮 V} {m : ℝ} (hm : 0 ≤ m) (hJ : ValBound (p := p) J m)
    {f : 𝒮 V} (hf : f ∈ span embValRing (Set.range fun x : n → 𝔸f (P.E s) ↦
      V.finHeisenbergOp x J)) : ValBound (p := p) f m := by
  induction hf using span_induction with
  | mem _ h =>
    obtain ⟨x, rfl⟩ := h
    intro y
    rw [norm_finHeisenbergOp_apply]
    exact hJ _
  | zero =>
    intro y
    simp [Space.zero_apply, hm]
  | add f g _ _ hf hg =>
    intro y
    rw [Space.add_apply, map_add]
    exact (IsUltrametricDist.norm_add_le_max _ _).trans (max_le (hf y) (hg y))
  | smul c f _ hf =>
    intro y
    have hc : ‖ιₚ (c : ℂ)‖ ≤ 1 := c.2
    change ‖ιₚ (((c : ℂ) • f) (finVec y))‖ ≤ m
    rw [Space.smul_apply, map_mul, norm_mul]
    calc ‖ιₚ (c : ℂ)‖ * ‖ιₚ (f (finVec y))‖ ≤ 1 * m :=
          mul_le_mul hc (hf y) (norm_nonneg _) zero_le_one
      _ = m := one_mul m

/-- Standard data of level one lie in the span of the signed translates of the integral vacuum. -/
lemma standardData_le_span :
    (standardData (p := p) V (1 : 𝓞 P.K) : Set (𝒮 V)) ⊆
      span embValRing (Set.range fun x : n → 𝔸f (P.E s) ↦ V.finHeisenbergOp x (intVacuum V)) := by
  rw [standardData]
  refine span_mono ?_
  rintro _ ⟨x, -, rfl⟩
  exact ⟨x, rfl⟩

/-- The integral vacuum is standard data of level one. -/
lemma intVacuum_mem_standardData : intVacuum V ∈ standardData (p := p) V (1 : 𝓞 P.K) := by
  have h := finHeisenbergOp_intVacuum_mem_standardData (V := V) (p := p) (δ := (1 : 𝓞 P.K))
    (x := 0) (zero_mem _)
  rw [V.finHeisenbergOp_eq_rho_of_dotProduct_self_eq_zero (y := 0) (by simp)] at h
  simpa [finVec_zero] using h

variable [V.IsStd]

/-- **Round 136D vacuum-unit theorem.** -/
theorem norm_vacuumRatio_eq_one {σ : Gal(ℂ/K P)} {t : ℂ} {b : 𝔸f (E P s)}
    {L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V} (hL : IsJetConjugation V σ t b L)
    (hσ : ∀ z : ℂ, ‖ιₚ (σ z)‖ = ‖ιₚ z‖)
    {c : ℂ} {u : unitary (𝔸f (P.E s))}
    (hc : L V.vacElem = c • V.ω (1, scalarFin n u) V.vacElem)
    (hu : scalarFin n u ∈ integralAbove n p) :
    ‖ιₚ (σ (P.vacuumScale s ^ card n) * c / P.vacuumScale s ^ card n)‖ = 1 := by
  obtain ⟨v, hv_eq⟩ : ∃ v : ℂ, v = P.vacuumScale s ^ card n := ⟨_, rfl⟩
  rw [← hv_eq]
  obtain ⟨lam, hlam⟩ : ∃ lam : ℂ, lam = σ v * c / v := ⟨_, rfl⟩
  rw [← hlam]
  obtain ⟨I, hI⟩ : ∃ I : 𝒮 V, I = intVacuum V := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W : 𝒮 V, W = V.ω (1, scalarFin n u) I := ⟨_, rfl⟩
  have hv : v ≠ 0 := hv_eq ▸ pow_ne_zero _ (P.isVacuumScale_vacuumScale s).ne_zero
  -- `L I = λ • W`.
  have hLI : L I = lam • W := by
    have h1 : L I = (σ v * c) • V.ω (1, scalarFin n u) V.vacElem := by
      rw [hI, intVacuum, ← hv_eq]
      simp only [map_smulₛₗ, hc, smul_smul, RingHom.coe_coe]
    have h2 : W = v • V.ω (1, scalarFin n u) V.vacElem := by
      rw [hW, hI, intVacuum, ← hv_eq, map_smul]
    rw [h1, h2, smul_smul, hlam, div_mul_cancel₀ _ hv]
  -- Bounds on the finite values of `I` and `W`.
  have hI_le : ValBound (p := p) I 1 := fun x ↦ by rw [hI]; exact norm_intVacuum_le_one
  have hI_SD : I ∈ standardData (p := p) V (1 : 𝓞 P.K) := by
    rw [hI]; exact intVacuum_mem_standardData
  have hW_SD : W ∈ standardData (p := p) V (1 : 𝓞 P.K) := by
    rw [hW]; exact omega_mem_standardData hu hI_SD
  have hW_span : W ∈ span embValRing (Set.range fun x : n → 𝔸f (P.E s) ↦
      V.finHeisenbergOp x I) := by
    have h := standardData_le_span hW_SD
    rw [← hI] at h
    exact h
  have hW_le : ValBound (p := p) W 1 := valBound_of_mem_span zero_le_one hI_le hW_span
  have hI_bdd : BddAbove (Set.range fun x : n → 𝔸f (P.E s) ↦ ‖ιₚ (I (finVec x))‖) :=
    ⟨1, by rintro _ ⟨x, rfl⟩; exact hI_le x⟩
  have hW_bdd : BddAbove (Set.range fun x : n → 𝔸f (P.E s) ↦ ‖ιₚ (W (finVec x))‖) :=
    ⟨1, by rintro _ ⟨x, rfl⟩; exact hW_le x⟩
  set MI : ℝ := ⨆ x : n → 𝔸f (P.E s), ‖ιₚ (I (finVec x))‖ with hMI
  set MW : ℝ := ⨆ x : n → 𝔸f (P.E s), ‖ιₚ (W (finVec x))‖ with hMW
  have hMI_nonneg : 0 ≤ MI := (norm_nonneg _).trans (le_ciSup hI_bdd 0)
  have hMW_nonneg : 0 ≤ MW := (norm_nonneg _).trans (le_ciSup hW_bdd 0)
  -- `M I > 0`.
  have hMI_pos : 0 < MI := by
    obtain ⟨x₀, hx₀⟩ := exists_intVacuum_ne_zero (V := V)
    have h0 : 0 < ‖ιₚ (I (finVec x₀))‖ := by
      rw [hI]; exact norm_pos_iff.2 ((map_ne_zero ιₚ).2 hx₀)
    exact h0.trans_le (le_ciSup hI_bdd x₀)
  -- `M W ≤ M I`: `W` is an integral span of translates of `I`.
  have hMW_le : MW ≤ MI := by
    refine ciSup_le fun y ↦ ?_
    exact valBound_of_mem_span hMI_nonneg (fun x ↦ le_ciSup hI_bdd x) hW_span y
  -- `M I ≤ M W`: `I = ω(u) (ω(u⁻¹) I)` and `ω(u)` carries translates of `I` to those of `W`.
  have hI_span : I ∈ span embValRing (Set.range fun x : n → 𝔸f (P.E s) ↦
      V.finHeisenbergOp x W) := by
    have hinv : scalarFin n u⁻¹ ∈ integralAbove n p := by
      rw [map_inv]; exact inv_mem hu
    have hI' : V.ω (1, scalarFin n u⁻¹) I ∈ standardData (p := p) V (1 : 𝓞 P.K) :=
      omega_mem_standardData hinv hI_SD
    have h_back : V.ω (1, scalarFin n u) (V.ω (1, scalarFin n u⁻¹) I) = I := by
      rw [← ContinuousLinearMap.mul_apply, ← map_mul, Prod.mk_mul_mk, one_mul, ← map_mul,
        mul_inv_cancel, map_one, Prod.mk_one_one, map_one, ContinuousLinearMap.one_apply]
    rw [← h_back]
    have key : ∀ f ∈ span embValRing (Set.range fun x : n → 𝔸f (P.E s) ↦
        V.finHeisenbergOp x I), V.ω (1, scalarFin n u) f ∈
          span embValRing (Set.range fun x : n → 𝔸f (P.E s) ↦ V.finHeisenbergOp x W) := by
      intro f hf
      induction hf using span_induction with
      | mem _ h =>
        obtain ⟨x, rfl⟩ := h
        rw [V.omega_finHeisenbergOp, ← hW]
        exact subset_span ⟨_, rfl⟩
      | zero => simp
      | add f g _ _ hf hg => simpa using add_mem hf hg
      | smul a f _ hf =>
        have : V.ω (1, scalarFin n u) (a • f) = a • V.ω (1, scalarFin n u) f :=
          (V.ω (1, scalarFin n u)).map_smul_of_tower a f
        rw [this]
        exact smul_mem _ a hf
    have h := standardData_le_span hI'
    rw [← hI] at h
    exact key _ h
  have hMI_le : MI ≤ MW := by
    refine ciSup_le fun y ↦ ?_
    exact valBound_of_mem_span hMW_nonneg (fun x ↦ le_ciSup hW_bdd x) hI_span y
  have hMeq : MI = MW := le_antisymm hMI_le hMW_le
  -- The evaluation law: `‖ιₚ (I (finVec x))‖ = ‖ιₚ λ‖ ‖ιₚ (W (finVec (b x)))‖`.
  have hI_fin : I ∈ V.finitePart := by
    rw [hI, intVacuum]; exact smul_mem _ _ vacElem_mem_finitePart
  have h_eval (x : n → 𝔸f (P.E s)) :
      ‖ιₚ (I (finVec x))‖ = ‖ιₚ lam‖ * ‖ιₚ (W (finVec (b • x)))‖ := by
    rw [← hσ, hL.map_apply_finVec hI_fin x, hLI, Space.smul_apply, map_mul, norm_mul]
  obtain ⟨bu, hbu⟩ := hL.scalesTranslations.isUnit
  -- `M I = ‖ιₚ λ‖ M W`.
  have h_scale : MI = ‖ιₚ lam‖ * MW := by
    rw [hMW, Real.mul_iSup_of_nonneg (norm_nonneg _)]
    apply le_antisymm
    · refine ciSup_le fun x ↦ ?_
      show ‖ιₚ (I (finVec x))‖ ≤ _
      rw [h_eval x]
      refine le_ciSup (f := fun y ↦ ‖ιₚ lam‖ * ‖ιₚ (W (finVec y))‖) ?_ (b • x)
      obtain ⟨B, hB⟩ := hW_bdd
      refine ⟨‖ιₚ lam‖ * B, ?_⟩
      rintro _ ⟨y, rfl⟩
      exact mul_le_mul_of_nonneg_left (hB ⟨y, rfl⟩) (norm_nonneg _)
    · refine ciSup_le fun y ↦ ?_
      show ‖ιₚ lam‖ * ‖ιₚ (W (finVec y))‖ ≤ MI
      have hy : b • ((↑bu⁻¹ : 𝔸f (P.E s)) • y) = y := by
        rw [← hbu, smul_smul, Units.mul_inv, one_smul]
      rw [← hy, ← h_eval]
      exact le_ciSup hI_bdd _
  -- Conclude.
  have h1 : MI * 1 = MI * ‖ιₚ lam‖ := by
    rw [mul_one]
    calc MI = ‖ιₚ lam‖ * MW := h_scale
      _ = MI * ‖ιₚ lam‖ := by rw [← hMeq, mul_comm]
  exact (mul_left_cancel₀ hMI_pos.ne' h1).symm

/-! ## Deriving the integrality and isometry inputs

`exists_vacElem_eq_smul_omega_integral` produces `c, u` with `ω(u)` integral above `p` from the
condition that the scale `b` is a unit at every place above `p`, using the same decomposition
`b = u a` as the pinned `ScalesTranslations.exists_map_schrodingerOp`.
`v_scale_eq_one_of_selfConj` gives that condition at every self-conjugate place.
`exists_norm_vacuumRatio_eq_one` replaces the isometry input by a compatible local automorphism
`τ` of `ℂ_p` that is isometric, `ιₚ ∘ σ = τ ∘ ιₚ` (the compatible pair of the domain audit). -/

/-- In a linearly ordered commutative group with zero, `x * x = 1` forces `x = 1`. -/
lemma eq_one_of_mul_self_eq_one {Γ : Type*} [LinearOrderedCommGroupWithZero Γ] {x : Γ}
    (h : x * x = 1) : x = 1 := by
  rcases lt_trichotomy x 1 with hx | hx | hx
  · exfalso
    have h1 : x * x ≤ x * 1 := by gcongr
    rw [mul_one] at h1
    have h2 := h1.trans_lt hx
    rw [h] at h2
    exact lt_irrefl _ h2
  · exact hx
  · exfalso
    have h1 : x * 1 ≤ x * x := by gcongr
    rw [mul_one, h] at h1
    exact lt_irrefl _ (hx.trans_le h1)

/-- At a self-conjugate finite place, if `b b̄` is a unit then so is `b`. -/
lemma v_eq_one_of_selfConj {b : 𝔸f (P.E s)} {w : FinPlace (P.E s)} (hw : star w = w)
    (hbb : Valued.v ((b * star b) w) = 1) : Valued.v (b w) = 1 := by
  have h_star : Valued.v ((star b) w) = Valued.v (b w) := by
    rw [finAdele_star_apply, v_conjLoc]
    rw [hw]
  have hmul : (b * star b) w = b w * (star b) w := rfl
  rw [hmul, map_mul, h_star] at hbb
  exact eq_one_of_mul_self_eq_one hbb

omit [V.IsStd] in
/-- The scale of a jet conjugation is a unit at every self-conjugate finite place. -/
lemma v_scale_eq_one_of_selfConj {σ : Gal(ℂ/K P)} {t : ℂ} {b : 𝔸f (E P s)}
    {L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V} (hL : IsJetConjugation V σ t b L)
    {w : FinPlace (P.E s)} (hw : star w = w) : Valued.v (b w) = 1 :=
  v_eq_one_of_selfConj hw
    (v_eq_one_of_map_selfDualAddChar hL.scalesTranslations.map_selfDualAddChar w)

/-- If the scale `b` is a unit at every place above `p`, then `L vacElem = c • ω(u) vacElem` with
`c ≠ 0` and `ω(u)` integral above `p`. -/
theorem exists_vacElem_eq_smul_omega_integral {σ : Gal(ℂ/K P)} {t : ℂ} {b : 𝔸f (E P s)}
    {L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V} (hL : IsJetConjugation V σ t b L)
    (hb : ∀ w : FinPlace (P.E s), (p : 𝓞 (P.E s)) ∈ w.asIdeal → Valued.v (b w) = 1) :
    ∃ c ≠ (0 : ℂ), ∃ u : unitary (𝔸f (P.E s)),
      L V.vacElem = c • V.ω (1, scalarFin n u) V.vacElem ∧ scalarFin n u ∈ integralAbove n p := by
  have hS := hL.scalesTranslations
  obtain ⟨u, a, hba, -⟩ := hS.exists_eq_unitary_mul_unit (R := ∅) disjoint_bot_left
  subst hba
  obtain ⟨c, hc⟩ := hS.omega_inv_comp.exists_map_vacElem_of_unit
  have hc' : V.ω (1, (scalarFin n u)⁻¹) (L V.vacElem) = c • V.vacElem := hc
  have h_vac : L V.vacElem = c • V.ω (1, scalarFin n u) V.vacElem := by
    have h := congrArg (V.ω (1, scalarFin n u)) hc'
    rw [map_smul, ← ContinuousLinearMap.mul_apply, ← map_mul, Prod.mk_mul_mk, one_mul,
      mul_inv_cancel, Prod.mk_one_one, map_one, ContinuousLinearMap.one_apply] at h
    exact h
  refine ⟨c, fun h0 ↦ ?_, u, h_vac, ?_⟩
  · have h_zero : V.vacElem = 0 :=
      hL.eq_zero_of_map_eq_zero vacElem_mem_finitePart (by rw [h_vac, h0, zero_smul])
    simpa [h_zero] using V.dataInner_vacElem_vacElem
  -- `u = b a⁻¹` is a unit above `p`, and so is `u⁻¹`.
  have hv : ∀ w : FinPlace (P.E s), (p : 𝓞 (P.E s)) ∈ w.asIdeal →
      Valued.v (u.val w) = 1 := by
    intro w hw
    have h1 := hb w hw
    have hmul : (u.val * a.val.val) w = u.val w * a.val.val w := rfl
    rw [hmul, map_mul, isUnit_Ô.1 a.isUnit w, mul_one] at h1
    exact h1
  have hv' : ∀ w : FinPlace (P.E s), (p : 𝓞 (P.E s)) ∈ w.asIdeal →
      Valued.v ((u⁻¹ : unitary (𝔸f (P.E s))).val w) = 1 := by
    intro w hw
    have h1 : ((u * u⁻¹ : unitary (𝔸f (P.E s))) : 𝔸f (P.E s)) = 1 := by
      rw [mul_inv_cancel]; rfl
    have h2 : u.val w * (u⁻¹ : unitary (𝔸f (P.E s))).val w = 1 :=
      congrArg (fun x : 𝔸f (P.E s) ↦ x w) h1
    have h3 := congrArg Valued.v h2
    rw [map_mul, hv w hw, one_mul, map_one] at h3
    exact h3
  have hdiag : ∀ (ν : unitary (𝔸f (P.E s))) (w : FinPlace (P.E s)),
      ((scalarFin n ν).atPlace w).val = diagonal fun _ : n ↦ ν.val w :=
    fun _ _ ↦ diagonal_map rfl
  have h_entry : ∀ (ν : unitary (𝔸f (P.E s))) (w : FinPlace (P.E s)),
      Valued.v (ν.val w) = 1 → ∀ i j : n,
        ((scalarFin n ν).atPlace w).val i j ∈ (LocInt w).toSubring := by
    intro ν w hνw i j
    rw [hdiag, diagonal_apply]
    split_ifs
    · exact (IsDedekindDomain.HeightOneSpectrum.mem_adicCompletionIntegers _ _ _).2 hνw.le
    · exact zero_mem _
  refine mem_localLevel.2 fun w hw ↦ mem_intGL.2 ⟨h_entry u w (hv w hw), fun i j ↦ ?_⟩
  rw [← map_inv, ← map_inv]
  exact h_entry u⁻¹ w (hv' w hw) i j

/-- **Vacuum-unit theorem from the compatible pair.** If the scale `b` is a unit above `p`, and
`σ` is compatible with an isometric automorphism `τ` of `ℂ_p` through `ιₚ`, then there are `c ≠ 0`
and `u` with `L vacElem = c • ω(u) vacElem` and `‖ιₚ (σ(v) c / v)‖ = 1`. -/
theorem exists_norm_vacuumRatio_eq_one {σ : Gal(ℂ/K P)} {t : ℂ} {b : 𝔸f (E P s)}
    {L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V} (hL : IsJetConjugation V σ t b L)
    (τ : ℂ_[p] →+* ℂ_[p]) (hτ_norm : ∀ x, ‖τ x‖ = ‖x‖) (hτ : ∀ z : ℂ, ιₚ (σ z) = τ (ιₚ z))
    (hb : ∀ w : FinPlace (P.E s), (p : 𝓞 (P.E s)) ∈ w.asIdeal → Valued.v (b w) = 1) :
    ∃ c ≠ (0 : ℂ), ∃ u : unitary (𝔸f (P.E s)),
      L V.vacElem = c • V.ω (1, scalarFin n u) V.vacElem ∧
      ‖ιₚ (σ (P.vacuumScale s ^ card n) * c / P.vacuumScale s ^ card n)‖ = 1 := by
  obtain ⟨c, hc0, u, hc, hu⟩ := exists_vacElem_eq_smul_omega_integral (p := p) hL hb
  exact ⟨c, hc0, u, hc, norm_vacuumRatio_eq_one hL (fun z ↦ by rw [hτ, hτ_norm]) hc hu⟩

/-- The same when every finite place above `p` is self-conjugate: the unit condition on `b` then
follows from the pinned Galois law of `selfDualAddChar`. -/
theorem exists_norm_vacuumRatio_eq_one_of_selfConj {σ : Gal(ℂ/K P)} {t : ℂ} {b : 𝔸f (E P s)}
    {L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V} (hL : IsJetConjugation V σ t b L)
    (τ : ℂ_[p] →+* ℂ_[p]) (hτ_norm : ∀ x, ‖τ x‖ = ‖x‖) (hτ : ∀ z : ℂ, ιₚ (σ z) = τ (ιₚ z))
    (hp : ∀ w : FinPlace (P.E s), (p : 𝓞 (P.E s)) ∈ w.asIdeal → star w = w) :
    ∃ c ≠ (0 : ℂ), ∃ u : unitary (𝔸f (P.E s)),
      L V.vacElem = c • V.ω (1, scalarFin n u) V.vacElem ∧
      ‖ιₚ (σ (P.vacuumScale s ^ card n) * c / P.vacuumScale s ^ card n)‖ = 1 :=
  exists_norm_vacuumRatio_eq_one hL τ hτ_norm hτ fun w hw ↦ v_scale_eq_one_of_selfConj hL (hp w hw)

end LeanUpstream.VacuumUnit

/-! ## The general inert case: the `K`-adelic origin of the scale

The pinned `exists_isJetConjugate_translates` and `exists_isJetConjugation` construct the scale as
`finAdeleIncl K E (β σ)` for a finite adele `β σ` of `K`, but their statements do not record this.
The two declarations below repeat the pinned proofs verbatim with the statements strengthened to
record it. Then at a place of `E` above `p` whose restriction to `K` is self-conjugate (as for an
inert or ramified `p`) the scale is a unit, which removes the unit hypothesis on `b`. -/

namespace LeanUpstream.VacuumUnitInert

open New New.Parameters New.Space Submodule NumberField Real NeZero CMLattice MvPowerSeries
  Pointwise LinearMap Function Subtype New.stdLattice New.WeilData LeanUpstream.VacuumUnit

section Copied

open Fintype Finset Set Set.Notation

/-- Copy of the pinned `New.Parameters.exists_isJetConjugate_translates`, recording that the
scale is the image of a finite adele of `K`. -/
lemma exists_isJetConjugate_translates_incl (P : Parameters) (s : ℕ) :
    ∃ β : Gal(ℂ/K P) → 𝔸f P.K,
    ∀ {n : Type} [Fintype n] [DecidableEq n] {ε : n → ℤˣ} (V : Space (P.E s) n ε) [V.IsStd],
      ∃ F ∈ V.finitePart, V.θ F = 1 ∧
        V.finitePart ≤ span ℂ (Set.range fun x : n → 𝔸f (P.E s) ↦ V.ϱ (finVec x) F) ∧
        ∀ σ : Gal(ℂ/K P), ∃ t : ℂ, ∃ F' ∈ V.finitePart, ‖t‖ ^ 2 = (P.bigOmega s)⁻¹ ∧
          ∀ x : n → 𝔸f (P.E s), IsJetConjugate σ (placePerm s σ) (P.jetScale s) t
            (V.ϱ (finVec x) F) (V.ϱ (finVec (finAdeleIncl P.K (P.E s) (β σ) • x)) F') := by
  -- Complex multiplication gives, for each `σ`, a number `Ω σ` with a multiple `Ω σ * e` in the
  -- conjugate lattice and an adele `β σ`: for `x'` in a neighbourhood `U σ x` of `β σ * x`, `σ`
  -- maps the Taylor series of `θ` translated by `x cmPeriod` to that of its conjugate translated by
  -- `x' * Ω σ`. The vectors `F`, `F'` are the theta products for the two lattices.
  let C (σ : Gal(ℂ/K P)) : CMLattice P.d := P.cmCurve.galConjugate σ
  choose Ω β' h_cm using fun σ ↦ complex_multiplication_theta P.cmCurve σ latticeModule_cmCurve
  choose U hU h_translate using fun σ ↦ (h_cm σ).taylorVia_twistedTranslate_theta
  refine ⟨β', fun {n _ _ ε} V _ ↦ ?_⟩
  obtain ⟨F, hF⟩ : ∃ F : 𝒮 V, IsThetaProduct V P.cmCurve P.cmPeriod 1 F :=
    exists_isThetaProduct_cmCurve V
  refine ⟨F, hF.mem_finitePart, hF.theta_eq_one, ?_, fun σ ↦ ?_⟩
  · -- The vacuum is a combination of translates of `F`, and so are its translates.
    obtain ⟨c, hc_ne, Γ, _, a, b, -, hc⟩ := hF.exists_smul_vacElem_eq_sum
    exact finitePart_le_span_translates hc_ne hc
  obtain ⟨e, he⟩ := (h_cm σ).exists_mul_mem_latticeModule
  obtain ⟨F', hF'⟩ : ∃ F' : 𝒮 V, IsThetaProduct V (C σ) (Ω σ) e F' :=
    exists_isThetaProduct V he (h_cm σ).area_eq
  let B : 𝔸f (P.E s) := finAdeleIncl P.K (P.E s) (β' σ)
  let t : ℂ := σ (P.periodFactor s) / Ω σ * P.areaScale
  refine ⟨t, F', hF'.mem_finitePart,
    P.norm_gal_periodFactor_div_mul_areaScale_sq s (h_cm σ).area_eq, fun y ↦ ?_⟩
  -- Both sides are locally constant in `y` and the rational points are dense, so let `y` be a
  -- rational point `γ`.
  have h_lc : IsLocallyConstant
      fun y : n → 𝔸f (P.E s) ↦ (V.ϱ (finVec y) F, V.ϱ (finVec (B • y)) F') :=
    (isLocallyConstant_rho_finVec hF.mem_finitePart).prodMk
      ((isLocallyConstant_rho_finVec hF'.mem_finitePart).comp_continuous (continuous_const_smul B))
  refine denseRange_finiteImage.induction_on y
    ⟨h_lc {f | ¬IsJetConjugate σ (placePerm s σ) (P.jetScale s) t f.1 f.2}⟩ fun γ ↦ ?_
  -- Take `x₀ ∈ K` so near to `β σ` that translating `F'` by `B γ` or by `x₀ γ` is the same, and
  -- that `x₀ * x` lies in `U σ x` for each coordinate `x` of `γ`.
  obtain ⟨x₀, h_rational, h_coord⟩ : ∃ x₀ : P.K,
      V.ϱ (finVec (B • finiteImage γ)) F' = V.ϱ (finVec (finiteImage (x₀ • γ))) F' ∧
      ∀ (k : Fin (P.q₁ s)) (i : n), ↑(x₀ * P.zetaCoord s k (γ i)) ∈ U σ (P.zetaCoord s k (γ i)) :=
    exists_rational_translate_eq hF'.mem_finitePart (hU σ) γ
  -- Both translates are now rational, and their factors correspond by complex multiplication.
  suffices IsJetConjugate σ (placePerm s σ) (P.jetScale s) t (V.ϱ (finVec (finiteImage γ)) F)
    (V.ϱ (finVec (finiteImage (x₀ • γ))) F') by rwa [h_rational]
  refine hF.isJetConjugate_of_map_taylorAtZero_eq hF' fun k j ↦ ?_
  rw [zetaCoordThetaTranslate, zetaCoordThetaTranslate, Pi.smul_apply, zetaCoord_smul]
  exact h_translate σ _ _ (h_coord k j)


/-- Copy of the pinned `New.Parameters.exists_isJetConjugation`, recording that the scale is the
image `finAdeleIncl K E β` of a finite adele `β` of `K`. -/
theorem exists_isJetConjugation_incl {P : Parameters} {s : ℕ} {n : Type}
    [Fintype n] [DecidableEq n] {ε : n → ℤˣ} (V : Space (E P s) n ε) [hV : V.IsStd]
    (σ : Gal(ℂ/K P)) :
    ∃ (t : ℂ) (β : 𝔸f (K P)) (L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V),
      IsJetConjugation V σ t (finAdeleIncl (K P) (E P s) β) L := by
  obtain rfl : ε = 1 := hV.signs_eq_one
  -- `exists_isJetConjugate_translates` gives `F`, whose translates span `V.finitePart`, an adele
  -- `B σ` and `F'` such that `ϱ x F` and `ϱ (finAdeleIncl P.K (P.E s) (β σ) • x) F'` have conjugate jets. The map `L` sends
  -- `f ∈ V.finitePart` to the vector whose jets are the conjugates of those of `f`.
  obtain ⟨β, hB⟩ := exists_isJetConjugate_translates_incl P s
  obtain ⟨F, -, -, h_span, hσ⟩ := hB V
  obtain ⟨t, F', hF', ht, hJ⟩ := hσ σ
  let renamedJet : V.finitePart →ₗ[ℂ] MvPowerSeries (P.Φ s × n) ℂ := domRestrict
    ((rename ((placePerm s σ).symm.prodCongr (.refl n))).toLinearMap ∘ₗ V.jetSeries t) V.finitePart
  let conjJet : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] MvPowerSeries (P.Φ s × n) ℂ :=
    { toFun := fun f ↦ MvPowerSeries.map σ (V.jetSeries (P.jetScale s) f)
      map_add' := by simp, map_smul' := by simp [smul_eq_C_mul] }
  let L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] V.finitePart := renamedJet.leftInverse ∘ₛₗ conjJet
  -- A vector of `V.finitePart` is determined by its jets, since `t ≠ 0`.
  have h_inj : ker renamedJet = ⊥ := ker_eq_bot'.2 fun f hf ↦ Subtype.ext <|
    eq_zero_of_jetSeries_eq_zero f.property (fun h ↦ by simpa [h, bigOmega_pos.ne'] using ht.symm)
      ((renameEquiv ..).map_eq_zero_iff.1 hf)
  have hL (x : n → 𝔸f (E P s)) : L (V.ϱ (finVec x) F) = V.ϱ (finVec (finAdeleIncl P.K (P.E s) (β σ) • x)) F' := by
    have h_jet : conjJet (V.ϱ (finVec x) F) =
        renamedJet ⟨_, rho_finVec_mem_finitePart (finAdeleIncl P.K (P.E s) (β σ) • x) hF'⟩ := by
      simpa [conjJet, renamedJet, IsJetConjugate] using hJ x
    simp [L, h_jet, leftInverse_apply_of_inj h_inj]
  -- The law for `selfDualAddChar` comes from the generator in rank one.
  obtain ⟨F₁, hF₁, hθ, -, hσ₁⟩ := hB (stdSpace _ Unit)
  obtain ⟨_, _, hF₁', -, hJ₁⟩ := hσ₁ σ
  have hχ := map_selfDualAddChar_of_isJetConjugate hF₁ hF₁' (fun h ↦ by simp [h] at hθ)
    jetScale_ne_zero hJ₁
  -- The next two laws hold on translates of `F`, hence on their span.
  refine ⟨t, β σ, V.finitePart.subtype ∘ₛₗ L, ht,
    { map_selfDualAddChar := hχ, map_mem := fun _ ↦ (L _).property, map_rho := ?_ }, ?_⟩
  · intro f hf
    refine Submodule.span_induction ?_ (by simp) (by simp +contextual) (by simp +contextual)
      (h_span hf)
    rintro _ ⟨w, rfl⟩ x
    simp [hL, hχ, rho_finVec_rho_finVec, mul_left_comm stdLattice.half, mul_assoc]
  · intro f hf
    refine Submodule.span_induction ?_ (by simp [IsJetConjugate])
      (by simp +contextual [IsJetConjugate])
      (by simp +contextual [IsJetConjugate, smul_eq_C_mul]) (h_span hf)
    rintro _ ⟨w, rfl⟩
    simpa [hL] using hJ w

end Copied

/-- In a linearly ordered commutative group with zero, `x ^ e = 1` with `e ≠ 0` forces `x = 1`. -/
lemma eq_one_of_pow_eq_one {Γ : Type*} [LinearOrderedCommGroupWithZero Γ] {x : Γ} {e : ℕ}
    (he : e ≠ 0) (h : x ^ e = 1) : x = 1 :=
  le_antisymm ((pow_le_one_iff he).1 h.le) ((one_le_pow_iff he).1 h.ge)

/-- At a finite place `w` of `E` whose restriction `u` to `K` is self-conjugate, the image of a
finite adele `β` of `K` is a unit as soon as `incl β · (incl β)‾` is. -/
lemma v_finAdeleIncl_eq_one {P : New.Parameters} {s : ℕ} {β : 𝔸f (K P)} {w : FinPlace (P.E s)}
    (hu : star (w.comap (algebraMap (K P) (P.E s))) = w.comap (algebraMap (K P) (P.E s)))
    (hbb : Valued.v ((finAdeleIncl (K P) (P.E s) β * star (finAdeleIncl (K P) (P.E s) β)) w) = 1) :
    Valued.v (finAdeleIncl (K P) (P.E s) β w) = 1 := by
  obtain ⟨e, he, h_pow⟩ := exists_v_locMap_eq_pow (f := algebraMap (K P) (P.E s)) (w := w) rfl
  simp only [finAdeleIncl] at hbb ⊢
  rw [← adeleMap_star, ← map_mul, adeleMap_apply (f := algebraMap (K P) (P.E s)) rfl, h_pow] at hbb
  rw [adeleMap_apply (f := algebraMap (K P) (P.E s)) rfl, h_pow]
  have hbb' := eq_one_of_pow_eq_one he hbb
  have hmul : (β * star β) (w.comap (algebraMap (K P) (P.E s))) =
      β (w.comap (algebraMap (K P) (P.E s))) * (star β) (w.comap (algebraMap (K P) (P.E s))) := rfl
  rw [hmul, map_mul, finAdele_star_apply, v_conjLoc, hu] at hbb'
  rw [eq_one_of_mul_self_eq_one hbb', one_pow]

/-- A place of `E` above `p` restricts to a place of `K` above `p`. -/
lemma natCast_mem_comap {P : New.Parameters} {s : ℕ} {p : ℕ} {w : FinPlace (P.E s)}
    (hw : (p : 𝓞 (P.E s)) ∈ w.asIdeal) :
    (p : 𝓞 (K P)) ∈ (w.comap (algebraMap (K P) (P.E s))).asIdeal := by
  change (algebraMap (𝓞 (K P)) (𝓞 (P.E s)) (p : 𝓞 (K P))) ∈ w.asIdeal
  rwa [map_natCast]

/-- **Vacuum-unit theorem, general inert case.** Let every finite place of `K` above `p` be
self-conjugate (true for `p` inert or ramified in `K`), and let `σ` be compatible through `ιₚ` with
an isometric automorphism `τ` of `ℂ_p`. Then there is a jet conjugation `L` with scale
`finAdeleIncl K E β`, and `c ≠ 0`, `u` with `L vacElem = c • ω(u) vacElem` and
`‖ιₚ (σ(v) c / v)‖ = 1`, where `v = vacuumScale ^ rank`. -/
theorem exists_norm_vacuumRatio_eq_one_of_inert {P : New.Parameters} {s : ℕ} {n : Type}
    [Fintype n] [DecidableEq n] {ε : n → ℤˣ} (V : Space (P.E s) n ε) [V.IsStd]
    (σ : Gal(ℂ/K P)) {p : ℕ} [Fact p.Prime] [PadicPlace p]
    (τ : ℂ_[p] →+* ℂ_[p]) (hτ_norm : ∀ x, ‖τ x‖ = ‖x‖) (hτ : ∀ z : ℂ, ιₚ (σ z) = τ (ιₚ z))
    (hpK : ∀ u : FinPlace (K P), (p : 𝓞 (K P)) ∈ u.asIdeal → star u = u) :
    ∃ (t : ℂ) (β : 𝔸f (K P)) (L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V),
      IsJetConjugation V σ t (finAdeleIncl (K P) (E P s) β) L ∧
      ∃ c ≠ (0 : ℂ), ∃ u : unitary (𝔸f (P.E s)),
        L V.vacElem = c • V.ω (1, scalarFin n u) V.vacElem ∧
        ‖ιₚ (σ (P.vacuumScale s ^ Fintype.card n) * c / P.vacuumScale s ^ Fintype.card n)‖ = 1 := by
  obtain ⟨t, β, L, hL⟩ := exists_isJetConjugation_incl V σ
  refine ⟨t, β, L, hL, exists_norm_vacuumRatio_eq_one hL τ hτ_norm hτ fun w hw ↦ ?_⟩
  exact v_finAdeleIncl_eq_one (hpK _ (natCast_mem_comap hw))
    (v_eq_one_of_map_selfDualAddChar hL.scalesTranslations.map_selfDualAddChar w)

end LeanUpstream.VacuumUnitInert

#print axioms LeanUpstream.VacuumUnit.norm_vacuumRatio_eq_one
#print axioms LeanUpstream.VacuumUnit.exists_norm_vacuumRatio_eq_one
#print axioms LeanUpstream.VacuumUnit.exists_norm_vacuumRatio_eq_one_of_selfConj
#print axioms LeanUpstream.VacuumUnitInert.exists_norm_vacuumRatio_eq_one_of_inert
