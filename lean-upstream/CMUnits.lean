/-
Round 136D: stage B of the period-unit theorem and the joint statement with the vacuum-unit
theorem, formalized against the pinned upstream
leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c.

Main result: `exists_joint_units`. At a prime `p` inert in `K`, one jet conjugation `L` (scale `t`,
translation scale `finAdeleIncl K E β`) satisfies both `‖ιₚ (t / jetScale)‖ = 1` and the
vacuum-unit statement `‖ιₚ (σ(v) c / v)‖ = 1`, given a compatible isometric `τ` on `ℂ_p`.

* `exists_multiplier`: for `𝔠 = (p)ᵏ 𝔠'` with `(p) ∤ 𝔠'`, the integer `m = N(𝔠')` is prime to `p`,
  `m N(𝔠) ∈ 𝔠²` and `m 𝔠² ⊆ N(𝔠) 𝓞_K`.
* `complex_multiplication_theta_lattice`, `exists_isJetConjugate_translates_cm`,
  `exists_isJetConjugation_cm`: verbatim copies of the pinned proofs of
  `CMLattice.complex_multiplication_theta`, `exists_isJetConjugate_translates` and
  `exists_isJetConjugation`. Only the statements change: they record the ideal `𝔠`, the period `Ω`,
  the description `Λ_D = {Ω a / N(𝔠) : a ∈ 𝔠²}`, the formula `t = σ(PF) / Ω * areaScale`, and
  `b = finAdeleIncl K E β`.
* `lattice_maps`: the two lattice maps that stage A assumed, with multiplier `m`.
-/
import LeanUpstream.VacuumUnit
import LeanUpstream.PeriodUnit

namespace LeanUpstream.CMUnits

open New

section Arithmetic

open Ideal NumberField

/-- Let `P = (p)` be a prime ideal of `𝓞 K` of norm `p²` and `𝔠` a nonzero ideal. Then there is
`m` prime to `p` with `m N(𝔠) ∈ 𝔠²` and `m 𝔠² ⊆ N(𝔠) 𝓞 K`. Write `𝔠 = Pᵏ 𝔠'` with `P ∤ 𝔠'`
and take `m = N(𝔠')`. -/
lemma exists_multiplier {K : Type*} [Field K] [NumberField K] {p : ℕ} [hp : Fact p.Prime]
    (hP : (span {(p : 𝓞 K)}).IsPrime) (hN : absNorm (span {(p : 𝓞 K)}) = p ^ 2)
    {𝔠 : Ideal (𝓞 K)} (h𝔠 : 𝔠 ≠ ⊥) :
    ∃ m : ℕ, ¬ p ∣ m ∧ ((m * absNorm 𝔠 : ℕ) : 𝓞 K) ∈ 𝔠 ^ 2 ∧
      ∀ a ∈ 𝔠 ^ 2, ∃ y : 𝓞 K, (m : 𝓞 K) * a = (absNorm 𝔠 : 𝓞 K) * y := by
  obtain ⟨P, hP_def⟩ : ∃ P : Ideal (𝓞 K), P = span {(p : 𝓞 K)} := ⟨_, rfl⟩
  rw [← hP_def] at hP hN
  have hP0 : P ≠ ⊥ := by
    intro h
    rw [h, absNorm_bot] at hN
    exact pow_ne_zero 2 hp.out.ne_zero hN.symm
  have hPmax : P.IsMaximal := hP.isMaximal hP0
  obtain ⟨k, 𝔠', h_ndvd, rfl⟩ := WfDvdMonoid.max_power_factor h𝔠 (prime_of_isPrime hP0 hP).irreducible
  have h𝔠' : 𝔠' ≠ ⊥ := by
    rintro rfl
    exact h𝔠 (by rw [mul_bot])
  -- `𝔠'` is coprime to `P`.
  have hcop : 𝔠' ⊔ P = ⊤ := by
    by_contra h
    have h_eq : P = 𝔠' ⊔ P := hPmax.eq_of_le h le_sup_right
    exact h_ndvd (dvd_iff_le.2 (h_eq ▸ le_sup_left))
  -- `p ∤ N(𝔠')`: an element of order `p` in `𝓞 K / 𝔠'` would lie in `𝔠'`.
  have h_coprime : ¬ p ∣ absNorm 𝔠' := by
    intro hdvd
    have h_ne : absNorm 𝔠' ≠ 0 := by rwa [Ne, absNorm_eq_zero_iff]
    have h_card : Nat.card (𝓞 K ⧸ 𝔠') = absNorm 𝔠' := by
      rw [absNorm_apply, Submodule.cardQuot_apply]
    have : Finite (𝓞 K ⧸ 𝔠') := Nat.finite_of_card_ne_zero (h_card ▸ h_ne)
    obtain ⟨g, hg⟩ := exists_prime_addOrderOf_dvd_card' p (h_card ▸ hdvd)
    obtain ⟨z, rfl⟩ := Ideal.Quotient.mk_surjective g
    have hpz : (p : 𝓞 K) * z ∈ 𝔠' := by
      rw [← Ideal.Quotient.eq_zero_iff_mem, map_mul, map_natCast, ← nsmul_eq_mul, ← hg,
        addOrderOf_nsmul_eq_zero]
    have hz : z ∈ 𝔠' := by
      obtain ⟨i, hi, j, hj, hij⟩ := Submodule.mem_sup.1 (hcop ▸ Submodule.mem_top : (1 : 𝓞 K) ∈ 𝔠' ⊔ P)
      rw [hP_def] at hj
      obtain ⟨r, rfl⟩ := mem_span_singleton'.1 hj
      have : z = z * i + r * ((p : 𝓞 K) * z) := by
        linear_combination (-z) * hij
      rw [this]
      exact add_mem (mul_mem_left _ _ hi) (mul_mem_left _ _ hpz)
    have h0 : Ideal.Quotient.mk 𝔠' z = 0 := Ideal.Quotient.eq_zero_iff_mem.2 hz
    rw [h0, addOrderOf_zero] at hg
    exact hp.out.one_lt.ne hg
  have h_sq : (P ^ k * 𝔠') ^ 2 = P ^ (2 * k) * 𝔠' ^ 2 := by
    rw [mul_pow, ← pow_mul, mul_comm k 2]
  have h_norm : absNorm (P ^ k * 𝔠') = p ^ (2 * k) * absNorm 𝔠' := by
    rw [map_mul, map_pow, hN, ← pow_mul]
  refine ⟨absNorm 𝔠', h_coprime, ?_, fun a ha ↦ ?_⟩
  · have hpow : ((p : 𝓞 K) ^ (2 * k)) ∈ P ^ (2 * k) := by
      rw [hP_def]
      exact pow_mem_pow (mem_span_singleton_self _) _
    have hm : (absNorm 𝔠' : 𝓞 K) ^ 2 ∈ 𝔠' ^ 2 := pow_mem_pow (absNorm_mem 𝔠') 2
    have h_val : ((absNorm 𝔠' * absNorm (P ^ k * 𝔠') : ℕ) : 𝓞 K) =
        (p : 𝓞 K) ^ (2 * k) * (absNorm 𝔠' : 𝓞 K) ^ 2 := by
      rw [h_norm]
      push_cast
      ring
    rw [h_sq, h_val]
    exact mul_mem_mul hpow hm
  · rw [h_sq] at ha
    have ha' : a ∈ span {(p : 𝓞 K) ^ (2 * k)} := by
      rw [← span_singleton_pow, ← hP_def]
      exact Ideal.mul_le_right (I := 𝔠' ^ 2) (J := P ^ (2 * k)) (by rwa [mul_comm])
    obtain ⟨y, hy⟩ := mem_span_singleton'.1 ha'
    refine ⟨y, ?_⟩
    rw [← hy, h_norm]
    push_cast
    ring

/-- In an imaginary quadratic field, `(p)` has norm `p²`. -/
lemma absNorm_span_natCast {d : ℕ} [PrimeSevenModEight d] (p : ℕ) :
    absNorm (span {(p : 𝓞 (QuadField d))}) = p ^ 2 := by
  rw [absNorm_span_singleton, ← map_natCast (algebraMap ℤ (𝓞 (QuadField d))), Algebra.norm_algebraMap,
    RingOfIntegers.rank, QuadField.finrank_eq_two]
  simp

end Arithmetic

section CMCopy

open Complex NumberField Real FractionalIdeal Finset Prod QuadField ClassGroup IsAlgClosed Nat

variable {d : ℕ} [PrimeSevenModEight d]

/-- Copy of the pinned `New.CMLattice.complex_multiplication_theta`, recording the ideal `𝔠` and
the description of the conjugate lattice: `z ∈ Λ_D ↔ z = Ω a / N(𝔠)` for some `a ∈ 𝔠²`. -/
lemma complex_multiplication_theta_lattice (C : CMLattice d) (σ : Gal(ℂ/QuadField d)) {Ω₀ : ℂˣ}
    (h₀ : C.latticeModule = scaledIdeal d (Ω₀, 1)) :
    ∃ (Ω : ℂˣ) (β : 𝔸f (QuadField d)) (𝔠 : Ideal (𝓞 (QuadField d))), 𝔠.absNorm ≠ 0 ∧
      C.IsComplexMultiplicationData σ Ω₀ Ω β ∧
      ∀ z : ℂ, z ∈ (C.galConjugate σ).Λ ↔
        ∃ a ∈ 𝔠 ^ 2, Ω.val * ((a : QuadField d) / 𝔠.absNorm : QuadField d) = z := by
  -- The lattice of the conjugate curve `D` is `w 𝔠²`; with `n = N(𝔠)` take `Ω = w n` and `e = n`.
  let D : CMLattice d := C.galConjugate σ
  obtain ⟨w, ⟨𝔠, h𝔠⟩, hw : D.latticeModule =
      scaledIdeal d (w, FractionalIdeal.mk0 (QuadField d) ⟨𝔠, h𝔠⟩ ^ 2)⟩ :=
    D.exists_latticeModule_eq_scaledIdeal_sq
  have hn : 𝔠.absNorm ≠ 0 := Ideal.absNorm_ne_zero_of_nonZeroDivisors ⟨𝔠, h𝔠⟩
  let Ω : ℂˣ := w * Units.mk0 (𝔠.absNorm : ℂ) (mod_cast hn)
  have h_lattice (z : ℂ) :
      z ∈ D.Λ ↔ ∃ a ∈ 𝔠 ^ 2, Ω.val * ((a : QuadField d) / 𝔠.absNorm : QuadField d) = z := by
    have h_mem : z ∈ D.Λ ↔ ∃ a ∈ 𝔠 ^ 2, (w : ℂ) * (a : QuadField d) = z := by
      change z ∈ D.latticeModule ↔ _
      simp [hw, mem_scaledIdeal, ← coeIdeal_pow]
    simpa [Ω, mul_assoc, mul_div_cancel₀, hn] using h_mem
  have h_multiple : Ω.val * 𝔠.absNorm ∈ D.Λ :=
    (h_lattice _).2 ⟨_, Ideal.pow_mem_pow 𝔠.absNorm_mem 2, by simp [sq, hn]⟩
  have h_le (v : ℂ) (hv : v ∈ D.Λ) :
      ∃ a : 𝓞 (QuadField d), Ω.val * ((a : QuadField d) / 𝔠.absNorm : QuadField d) = v :=
    ((h_lattice v).1 hv).imp fun a ↦ And.right
  obtain ⟨β, hβ⟩ := C.exists_finAdele_taylorVia_twistedTranslate_theta σ h₀ hn h_multiple h_le
  -- The area of `w 𝔠²` is `|w|² N(𝔠)² √d / 2`.
  have h_area : D.area = ‖Ω.val‖ ^ 2 * √d / 2 := by
    simp [area_eq_of_eq_scaledIdeal hw, Ω, field, coeIdeal_absNorm]
  exact ⟨Ω, β, 𝔠, hn,
    { area_eq := h_area
      exists_mul_mem_latticeModule := ⟨⟨𝔠.absNorm, Nat.pos_of_ne_zero hn⟩, h_multiple⟩
      taylorVia_twistedTranslate_theta := hβ }, h_lattice⟩

end CMCopy

section Lattice

open NumberField QuadField

variable {d : ℕ} [PrimeSevenModEight d]

/-- The two lattice maps of the period-unit theorem, from the description of the conjugate lattice
and the arithmetic of `exists_multiplier`. -/
lemma lattice_maps (C D : CMLattice d) {Ω₀ Ω : ℂˣ} (h₀ : C.latticeModule = scaledIdeal d (Ω₀, 1))
    {𝔠 : Ideal (𝓞 (QuadField d))} (hn : 𝔠.absNorm ≠ 0)
    (hlat : ∀ z : ℂ, z ∈ D.Λ ↔
      ∃ a ∈ 𝔠 ^ 2, Ω.val * ((a : QuadField d) / 𝔠.absNorm : QuadField d) = z)
    {m : ℕ} (hm1 : ((m * 𝔠.absNorm : ℕ) : 𝓞 (QuadField d)) ∈ 𝔠 ^ 2)
    (hm2 : ∀ a ∈ 𝔠 ^ 2, ∃ y : 𝓞 (QuadField d), (m : 𝓞 (QuadField d)) * a = (𝔠.absNorm : 𝓞 (QuadField d)) * y) :
    (∀ x ∈ C.Λ, (m : ℂ) * (Ω / Ω₀ : ℂ) * x ∈ D.Λ) ∧
      (∀ x ∈ D.Λ, (m : ℂ) * (Ω₀ / Ω : ℂ) * x ∈ C.Λ) := by
  have hC (z : ℂ) : z ∈ C.Λ ↔ ∃ r : 𝓞 (QuadField d), (Ω₀ : ℂ) * ((r : QuadField d) : ℂ) = z := by
    change z ∈ C.latticeModule ↔ _
    rw [h₀, mem_scaledIdeal]
    constructor
    · rintro ⟨y, hy, rfl⟩
      obtain ⟨r, rfl⟩ := (FractionalIdeal.mem_one_iff _).1 hy
      exact ⟨r, rfl⟩
    · rintro ⟨r, rfl⟩
      exact ⟨_, (FractionalIdeal.mem_one_iff _).2 ⟨r, rfl⟩, rfl⟩
  have hN : ((𝔠.absNorm : ℕ) : ℂ) ≠ 0 := by exact_mod_cast hn
  have hΩ₀ : (Ω₀ : ℂ) ≠ 0 := Units.ne_zero _
  have hΩ : (Ω : ℂ) ≠ 0 := Units.ne_zero _
  constructor
  · intro x hx
    obtain ⟨r, rfl⟩ := (hC x).1 hx
    refine (hlat _).2 ⟨_, Ideal.mul_mem_right r _ hm1, ?_⟩
    push_cast
    field_simp
  · intro x hx
    obtain ⟨a, ha, rfl⟩ := (hlat x).1 hx
    obtain ⟨y, hy⟩ := hm2 a ha
    have hy' : (m : ℂ) * ((a : QuadField d) : ℂ) = (𝔠.absNorm : ℂ) * ((y : QuadField d) : ℂ) := by
      have := congrArg (fun t : 𝓞 (QuadField d) ↦ ((t : QuadField d) : ℂ)) hy
      push_cast at this
      exact this
    refine (hC _).2 ⟨y, ?_⟩
    push_cast
    field_simp
    linear_combination hy'.symm

end Lattice

section CMChain

open New.Parameters New.Space Submodule NumberField Real NeZero CMLattice MvPowerSeries
  Pointwise LinearMap Function Subtype New.stdLattice New.WeilData
open Fintype Finset Set Set.Notation

/-- Copy of the pinned `New.Parameters.exists_isJetConjugate_translates`, recording that the
scale is `finAdeleIncl K E (β σ)`, that `t = σ(PF) / Ω σ * areaScale`, and the description of the
conjugate lattice by `Ω σ` and `𝔠 σ`. -/
lemma exists_isJetConjugate_translates_cm (P : Parameters) (s : ℕ) :
    ∃ (β : Gal(ℂ/K P) → 𝔸f P.K) (Ω : Gal(ℂ/K P) → ℂˣ)
      (𝔠 : Gal(ℂ/K P) → Ideal (𝓞 (QuadField P.d))),
    (∀ σ, (𝔠 σ).absNorm ≠ 0 ∧ ∀ z : ℂ, z ∈ (P.cmCurve.galConjugate σ).Λ ↔
        ∃ a ∈ 𝔠 σ ^ 2, (Ω σ).val * ((a : QuadField P.d) / (𝔠 σ).absNorm : QuadField P.d) = z) ∧
    ∀ {n : Type} [Fintype n] [DecidableEq n] {ε : n → ℤˣ} (V : Space (P.E s) n ε) [V.IsStd],
      ∃ F ∈ V.finitePart, V.θ F = 1 ∧
        V.finitePart ≤ span ℂ (Set.range fun x : n → 𝔸f (P.E s) ↦ V.ϱ (finVec x) F) ∧
        ∀ σ : Gal(ℂ/K P), ∃ t : ℂ, t = σ (P.periodFactor s) / Ω σ * P.areaScale ∧ ∃ F' ∈ V.finitePart, ‖t‖ ^ 2 = (P.bigOmega s)⁻¹ ∧
          ∀ x : n → 𝔸f (P.E s), IsJetConjugate σ (placePerm s σ) (P.jetScale s) t
            (V.ϱ (finVec x) F) (V.ϱ (finVec (finAdeleIncl P.K (P.E s) (β σ) • x)) F') := by
  -- Complex multiplication gives, for each `σ`, a number `Ω σ` with a multiple `Ω σ * e` in the
  -- conjugate lattice and an adele `β σ`: for `x'` in a neighbourhood `U σ x` of `β σ * x`, `σ`
  -- maps the Taylor series of `θ` translated by `x cmPeriod` to that of its conjugate translated by
  -- `x' * Ω σ`. The vectors `F`, `F'` are the theta products for the two lattices.
  let C (σ : Gal(ℂ/K P)) : CMLattice P.d := P.cmCurve.galConjugate σ
  choose Ω β' 𝔠 hn h_cm h_lat using fun σ ↦
    complex_multiplication_theta_lattice P.cmCurve σ latticeModule_cmCurve
  choose U hU h_translate using fun σ ↦ (h_cm σ).taylorVia_twistedTranslate_theta
  refine ⟨β', Ω, 𝔠, fun σ ↦ ⟨hn σ, h_lat σ⟩, fun {n _ _ ε} V _ ↦ ?_⟩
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
  refine ⟨t, rfl, F', hF'.mem_finitePart,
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


/-- Copy of the pinned `New.Parameters.exists_isJetConjugation`, recording the CM data of its
scale `t` and of its translation scale `finAdeleIncl K E β`. -/
theorem exists_isJetConjugation_cm {P : Parameters} {s : ℕ} {n : Type}
    [Fintype n] [DecidableEq n] {ε : n → ℤˣ} (V : Space (E P s) n ε) [hV : V.IsStd]
    (σ : Gal(ℂ/K P)) :
    ∃ (t : ℂ) (β : 𝔸f (K P)) (L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V) (Ω : ℂˣ)
      (𝔠 : Ideal (𝓞 (QuadField P.d))),
      IsJetConjugation V σ t (finAdeleIncl (K P) (E P s) β) L ∧
      t = σ (P.periodFactor s) / Ω * P.areaScale ∧ 𝔠.absNorm ≠ 0 ∧
      ∀ z : ℂ, z ∈ (P.cmCurve.galConjugate σ).Λ ↔
        ∃ a ∈ 𝔠 ^ 2, Ω.val * ((a : QuadField P.d) / 𝔠.absNorm : QuadField P.d) = z := by
  obtain rfl : ε = 1 := hV.signs_eq_one
  -- `exists_isJetConjugate_translates` gives `F`, whose translates span `V.finitePart`, an adele
  -- `B σ` and `F'` such that `ϱ x F` and `ϱ (finAdeleIncl P.K (P.E s) (β σ) • x) F'` have conjugate jets. The map `L` sends
  -- `f ∈ V.finitePart` to the vector whose jets are the conjugates of those of `f`.
  obtain ⟨β, Ω, 𝔠, h_cmdata, hB⟩ := exists_isJetConjugate_translates_cm P s
  obtain ⟨F, -, -, h_span, hσ⟩ := hB V
  obtain ⟨t, ht_eq, F', hF', ht, hJ⟩ := hσ σ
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
  obtain ⟨_, -, _, hF₁', -, hJ₁⟩ := hσ₁ σ
  have hχ := map_selfDualAddChar_of_isJetConjugate hF₁ hF₁' (fun h ↦ by simp [h] at hθ)
    jetScale_ne_zero hJ₁
  -- The next two laws hold on translates of `F`, hence on their span.
  refine ⟨t, β σ, V.finitePart.subtype ∘ₛₗ L, Ω σ, 𝔠 σ, ⟨ht,
    { map_selfDualAddChar := hχ, map_mem := fun _ ↦ (L _).property, map_rho := ?_ }, ?_⟩,
    ht_eq, (h_cmdata σ).1, (h_cmdata σ).2⟩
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

end CMChain

section Joint

open New.Parameters New.Space NumberField LeanUpstream.VacuumUnit LeanUpstream.VacuumUnitInert
  LeanUpstream.PeriodUnit

/-- **Round 136D joint unit theorem.** Let `p` be inert in `K` (the ideal `(p)` of `𝓞 K` is prime)
and let every finite place of `K` above `p` be self-conjugate. Let `σ` be compatible through `ιₚ`
with an isometric automorphism `τ` of `ℂ_p`. Then one jet conjugation `L`, with scale `t` and
translation scale `finAdeleIncl K E β`, satisfies both `‖ιₚ (t / J)‖ = 1`, where
`J = jetScale`, and, for some `c ≠ 0` and `u` with `L vacElem = c • ω(u) vacElem`,
`‖ιₚ (σ(v) c / v)‖ = 1`, where `v = vacuumScale ^ rank`. -/
theorem exists_joint_units {P : New.Parameters} {s : ℕ} {n : Type} [Fintype n] [DecidableEq n]
    {ε : n → ℤˣ} (V : Space (P.E s) n ε) [V.IsStd] (σ : Gal(ℂ/K P))
    {p : ℕ} [Fact p.Prime] [PadicPlace p]
    (τ : ℂ_[p] →+* ℂ_[p]) (hτ_norm : ∀ x, ‖τ x‖ = ‖x‖) (hτ : ∀ z : ℂ, ιₚ (σ z) = τ (ιₚ z))
    (hp : (Ideal.span {(p : 𝓞 (K P))}).IsPrime)
    (hpK : ∀ u : FinPlace (K P), (p : 𝓞 (K P)) ∈ u.asIdeal → star u = u) :
    ∃ (t : ℂ) (β : 𝔸f (K P)) (L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V),
      IsJetConjugation V σ t (finAdeleIncl (K P) (E P s) β) L ∧
      ‖ιₚ (t / P.jetScale s)‖ = 1 ∧
      ∃ c ≠ (0 : ℂ), ∃ u : unitary (𝔸f (P.E s)),
        L V.vacElem = c • V.ω (1, scalarFin n u) V.vacElem ∧
        ‖ιₚ (σ (P.vacuumScale s ^ Fintype.card n) * c / P.vacuumScale s ^ Fintype.card n)‖ = 1 := by
  obtain ⟨t, β, L, Ω, 𝔠, hL, ht, hn, hlat⟩ := exists_isJetConjugation_cm V σ
  have hσ : ∀ z : ℂ, ‖ιₚ (σ z)‖ = ‖ιₚ z‖ := fun z ↦ by rw [hτ, hτ_norm]
  have h𝔠 : 𝔠 ≠ ⊥ := fun h ↦ hn (by rw [h, Ideal.absNorm_bot])
  obtain ⟨m, hm_p, hm1, hm2⟩ :=
    exists_multiplier (K := QuadField P.d) hp (absNorm_span_natCast p) h𝔠
  have hm : ‖ιₚ (m : ℂ)‖ = 1 := by
    rw [map_natCast]
    exact ((Nat.Prime.coprime_iff_not_dvd Fact.out).2 hm_p).norm_natCast_eq_one ℂ_[p]
  obtain ⟨h_to, h_from⟩ :=
    lattice_maps P.cmCurve (P.cmCurve.galConjugate σ) latticeModule_cmCurve hn hlat hm1 hm2
  refine ⟨t, β, L, hL, ?_, ?_⟩
  · rw [ht]
    exact norm_scale_ratio_eq_one P s σ _ (Units.ne_zero _) hσ hm hm h_to h_from
  · exact exists_norm_vacuumRatio_eq_one hL τ hτ_norm hτ fun w hw ↦
      v_finAdeleIncl_eq_one (hpK _ (natCast_mem_comap hw))
        (v_eq_one_of_map_selfDualAddChar hL.scalesTranslations.map_selfDualAddChar w)

end Joint

section Inert

open New.Parameters New.Space NumberField

/-- If `(p)` is a prime ideal of `𝓞 K`, every finite place of `K` above `p` is self-conjugate:
both it and its conjugate contain the maximal ideal `(p)`, so both equal it. -/
lemma star_eq_of_isPrime_span {P : New.Parameters} {p : ℕ} (hp0 : p ≠ 0)
    (hp : (Ideal.span {(p : 𝓞 (K P))}).IsPrime) {u : FinPlace (K P)}
    (hu : (p : 𝓞 (K P)) ∈ u.asIdeal) : star u = u := by
  have hP0 : Ideal.span {(p : 𝓞 (K P))} ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]
    exact_mod_cast hp0
  have hmax := hp.isMaximal hP0
  have h1 : Ideal.span {(p : 𝓞 (K P))} = u.asIdeal :=
    hmax.eq_of_le u.isPrime.ne_top ((Ideal.span_singleton_le_iff_mem _).2 hu)
  have hu' : (p : 𝓞 (K P)) ∈ (star u).asIdeal := by
    rw [mem_star_place, star_natCast]
    exact hu
  have h2 : Ideal.span {(p : 𝓞 (K P))} = (star u).asIdeal :=
    hmax.eq_of_le (star u).isPrime.ne_top ((Ideal.span_singleton_le_iff_mem _).2 hu')
  exact IsDedekindDomain.HeightOneSpectrum.ext (h2.symm.trans h1)

/-- **Round 136D joint unit theorem, inert form.** The same as `exists_joint_units`, with the
self-conjugacy of the places of `K` above `p` derived from `(p)` being prime in `𝓞 K`. -/
theorem exists_joint_units_of_inert {P : New.Parameters} {s : ℕ} {n : Type} [Fintype n]
    [DecidableEq n] {ε : n → ℤˣ} (V : Space (P.E s) n ε) [V.IsStd] (σ : Gal(ℂ/K P))
    {p : ℕ} [Fact p.Prime] [PadicPlace p]
    (τ : ℂ_[p] →+* ℂ_[p]) (hτ_norm : ∀ x, ‖τ x‖ = ‖x‖) (hτ : ∀ z : ℂ, ιₚ (σ z) = τ (ιₚ z))
    (hp : (Ideal.span {(p : 𝓞 (K P))}).IsPrime) :
    ∃ (t : ℂ) (β : 𝔸f (K P)) (L : 𝒮 V →ₛₗ[(σ : ℂ →+* ℂ)] 𝒮 V),
      IsJetConjugation V σ t (finAdeleIncl (K P) (E P s) β) L ∧
      ‖ιₚ (t / P.jetScale s)‖ = 1 ∧
      ∃ c ≠ (0 : ℂ), ∃ u : unitary (𝔸f (P.E s)),
        L V.vacElem = c • V.ω (1, scalarFin n u) V.vacElem ∧
        ‖ιₚ (σ (P.vacuumScale s ^ Fintype.card n) * c / P.vacuumScale s ^ Fintype.card n)‖ = 1 :=
  exists_joint_units V σ τ hτ_norm hτ hp fun _ hu ↦
    star_eq_of_isPrime_span (Fact.out : p.Prime).ne_zero hp hu

end Inert

end LeanUpstream.CMUnits

#print axioms LeanUpstream.CMUnits.exists_multiplier
#print axioms LeanUpstream.CMUnits.absNorm_span_natCast
#print axioms LeanUpstream.CMUnits.complex_multiplication_theta_lattice
#print axioms LeanUpstream.CMUnits.lattice_maps
#print axioms LeanUpstream.CMUnits.exists_joint_units
#print axioms LeanUpstream.CMUnits.star_eq_of_isPrime_span
#print axioms LeanUpstream.CMUnits.exists_joint_units_of_inert
