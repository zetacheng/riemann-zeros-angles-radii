/-
Round 136D: stage B of the period-unit theorem and the joint statement with the vacuum-unit
theorem, formalized against the pinned upstream
leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c.

Work in progress.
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
    haveI : Finite (𝓞 K ⧸ 𝔠') := Nat.finite_of_card_ne_zero (h_card ▸ h_ne)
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

end LeanUpstream.CMUnits

#print axioms LeanUpstream.CMUnits.exists_multiplier
#print axioms LeanUpstream.CMUnits.absNorm_span_natCast
#print axioms LeanUpstream.CMUnits.complex_multiplication_theta_lattice
