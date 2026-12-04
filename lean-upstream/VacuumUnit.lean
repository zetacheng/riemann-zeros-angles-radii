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

namespace LeanUpstream.VacuumUnit

open New New.Parameters New.Space Submodule Fintype NumberField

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

variable [V.IsStd]

/-- The integral vacuum is standard data of level one. -/
lemma intVacuum_mem_standardData : intVacuum V ∈ standardData (p := p) V (1 : 𝓞 P.K) := by
  have h := finHeisenbergOp_intVacuum_mem_standardData (V := V) (p := p) (δ := (1 : 𝓞 P.K))
    (x := 0) (zero_mem _)
  rw [V.finHeisenbergOp_eq_rho_of_dotProduct_self_eq_zero (y := 0) (by simp)] at h
  simpa [finVec_zero] using h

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

end LeanUpstream.VacuumUnit

#print axioms LeanUpstream.VacuumUnit.norm_vacuumRatio_eq_one
