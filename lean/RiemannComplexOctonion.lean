import RiemannQuaternionE8
import Mathlib.Data.Complex.Norm

open scoped BigOperators Quaternion

namespace RiemannResearch.ComplexOctonion

open QuaternionE8

abbrev Oct (R : Type*) [CommRing R] :=
  ArithmeticQuaternion R 1 1 × ArithmeticQuaternion R 1 1

def octMul {R : Type*} [CommRing R] (u v : Oct R) : Oct R :=
  doubleProduct 1 1 1 u.1 u.2 v.1 v.2

def octNorm {R : Type*} [CommRing R] (u : Oct R) : R :=
  doubleNorm 1 1 1 u.1 u.2

def octConj {R : Type*} [CommRing R] (u : Oct R) : Oct R := (star u.1, -u.2)

def scalar {R : Type*} [CommRing R] (a : R) : Oct R := (⟨a, 0, 0, 0⟩, 0)

theorem octNorm_mul {R : Type*} [CommRing R] (u v : Oct R) :
    octNorm (octMul u v) = octNorm u * octNorm v :=
  doubleNorm_mul 1 1 1 _ _ _ _

theorem oct_scalar_central {R : Type*} [CommRing R] (a : R) (u : Oct R) :
    octMul (scalar a) u = octMul u (scalar a) := by
  apply Prod.ext <;> apply QuaternionAlgebra.ext <;>
    simp [scalar, octMul, doubleProduct, mul_comm]

set_option maxHeartbeats 3000000 in
theorem oct_alternative {R : Type*} [CommRing R] (u v : Oct R) :
    octMul (octMul u u) v = octMul u (octMul u v) ∧
    octMul v (octMul u u) = octMul (octMul v u) u := by
  constructor <;> apply Prod.ext <;> apply QuaternionAlgebra.ext <;>
    simp [octMul, doubleProduct] <;> ring

def externalQuatConj (x : ArithmeticQuaternion ℂ 1 1) :
    ArithmeticQuaternion ℂ 1 1 :=
  ⟨star x.re, star x.imI, star x.imJ, star x.imK⟩

def externalConj (u : Oct ℂ) : Oct ℂ := (externalQuatConj u.1, externalQuatConj u.2)

theorem conjugations_commute (u : Oct ℂ) :
    octConj (externalConj u) = externalConj (octConj u) := by
  apply Prod.ext <;> apply QuaternionAlgebra.ext <;>
    simp [octConj, externalConj, externalQuatConj]

/-- The external imaginary scalar is fixed by octonion conjugation and
negated by complex conjugation. -/
theorem conjugations_on_I :
    octConj (scalar Complex.I) = scalar Complex.I ∧
    externalConj (scalar Complex.I) = scalar (-Complex.I) := by
  constructor <;> apply Prod.ext <;> apply QuaternionAlgebra.ext <;>
    simp [scalar, octConj, externalConj, externalQuatConj]

theorem oct_conj_mul {R : Type*} [CommRing R] (u v : Oct R) :
    octConj (octMul u v) = octMul (octConj v) (octConj u) := by
  apply Prod.ext
  · change star (u.1 * v.1 - (1 : R) • (star v.2 * u.2)) =
      star v.1 * star u.1 - (1 : R) • (star (-u.2) * (-v.2))
    simp
  · change -(v.2 * u.1 + u.2 * star v.1) = (-u.2) * star v.1 + (-v.2) * star (star u.1)
    simp [add_comm]

def nullPlus : Oct ℂ := (⟨1, Complex.I, 0, 0⟩, 0)

def nullMinus : Oct ℂ := (⟨1, -Complex.I, 0, 0⟩, 0)

theorem complex_null_pair :
    nullPlus ≠ 0 ∧ nullMinus ≠ 0 ∧
      octNorm nullPlus = 0 ∧ octNorm nullMinus = 0 ∧ octMul nullPlus nullMinus = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro h
    exact one_ne_zero (congrArg (fun u : Oct ℂ => u.1.re) h)
  · intro h
    exact one_ne_zero (congrArg (fun u : Oct ℂ => u.1.re) h)
  · norm_num [octNorm, doubleNorm, reducedNorm_formula, nullPlus, Complex.I_sq]
  · norm_num [octNorm, doubleNorm, reducedNorm_formula, nullMinus, Complex.I_sq, neg_sq]
  · apply Prod.ext <;> apply QuaternionAlgebra.ext <;>
      simp [nullPlus, nullMinus, octMul, doubleProduct, ← pow_two, Complex.I_sq]

def coords {R : Type*} [CommRing R] (u : Oct R) : Fin 8 → R :=
  ![u.1.re, u.1.imI, u.1.imJ, u.1.imK, u.2.re, u.2.imI, u.2.imJ, u.2.imK]

theorem octNorm_coordinates {R : Type*} [CommRing R] (u : Oct R) :
    octNorm u = ∑ i, coords u i ^ 2 := by
  simp [octNorm, doubleNorm, reducedNorm_formula, coords, Fin.sum_univ_succ]
  ring

theorem no_additive_p_torsion_into_complex {A : Type*} [AddMonoid A]
    (p : ℕ) (hp : p ≠ 0) (h : ∀ x : A, p • x = 0) (f : A →+ ℂ) (x : A) :
    f x = 0 := by
  have hm := congrArg f (h x)
  rw [map_nsmul, map_zero, nsmul_eq_mul] at hm
  exact (mul_eq_zero.mp hm).resolve_left (Nat.cast_ne_zero.mpr hp)

section DualNorm

variable {ι : Type*} [Fintype ι]

def energy (x : ι → ℝ) : ℝ := ∑ i, (x i) ^ 2

def dot (x y : ι → ℝ) : ℝ := ∑ i, x i * y i

noncomputable def quadratic (z : ι → ℂ) : ℂ := ∑ i, (z i) ^ 2

def hermitian (z : ι → ℂ) : ℝ := ∑ i, Complex.normSq (z i)

noncomputable def defect (z : ι → ℂ) : ℝ := hermitian z ^ 2 - Complex.normSq (quadratic z)

def complexify (x y : ι → ℝ) : ι → ℂ := fun i => ⟨x i, y i⟩

theorem hermitian_complexify (x y : ι → ℝ) :
    hermitian (complexify x y) = energy x + energy y := by
  simp [hermitian, complexify, Complex.normSq_apply, energy, pow_two, Finset.sum_add_distrib]

theorem quadratic_components (x y : ι → ℝ) :
    (quadratic (complexify x y)).re = energy x - energy y ∧
    (quadratic (complexify x y)).im = 2 * dot x y := by
  constructor
  · change Complex.reAddGroupHom (∑ i, (complexify x y i) ^ 2) = _
    rw [map_sum]
    simp [complexify, pow_two, Complex.mul_re, energy, Finset.sum_sub_distrib]
  · change Complex.imAddGroupHom (∑ i, (complexify x y i) ^ 2) = _
    rw [map_sum, dot, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    simp [complexify, pow_two, Complex.mul_im]
    ring

theorem defect_gram (x y : ι → ℝ) :
    defect (complexify x y) = 4 * (energy x * energy y - dot x y ^ 2) := by
  obtain ⟨hr, hi⟩ := quadratic_components x y
  rw [defect, hermitian_complexify, Complex.normSq_apply, hr, hi]
  ring

theorem defect_sum_minors (x y : ι → ℝ) :
    defect (complexify x y) = 2 * ∑ i, ∑ j, (x i * y j - x j * y i) ^ 2 := by
  have he (i j : ι) : (x i * y j - x j * y i) ^ 2 =
      (x i) ^ 2 * (y j) ^ 2 + (y i) ^ 2 * (x j) ^ 2 - (2 * (x i * y i)) * (x j * y j) := by
    ring
  rw [defect_gram]
  simp_rw [he, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.sum_mul, energy, dot]
  rw [← Finset.mul_sum]
  ring

theorem defect_nonneg (z : ι → ℂ) : 0 ≤ defect z := by
  have hz : z = complexify (fun i => (z i).re) (fun i => (z i).im) := by
    funext i
    exact Complex.ext rfl rfl
  rw [hz, defect_sum_minors]
  positivity

theorem defect_le_hermitian_sq (z : ι → ℂ) : defect z ≤ hermitian z ^ 2 := by
  exact sub_le_self _ (Complex.normSq_nonneg _)

theorem defect_eq_top_iff (z : ι → ℂ) :
    defect z = hermitian z ^ 2 ↔ quadratic z = 0 := by
  rw [defect, sub_eq_self, Complex.normSq_eq_zero]

theorem quadratic_zero_iff (x y : ι → ℝ) :
    quadratic (complexify x y) = 0 ↔ energy x = energy y ∧ dot x y = 0 := by
  obtain ⟨hr, hi⟩ := quadratic_components x y
  rw [Complex.ext_iff, hr, hi]
  simp [sub_eq_zero]

theorem defect_eq_zero_iff_minors (x y : ι → ℝ) :
    defect (complexify x y) = 0 ↔ ∀ i j, x i * y j = x j * y i := by
  rw [defect_sum_minors, mul_eq_zero]
  simp only [OfNat.ofNat_ne_zero, false_or]
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _)]
  simp only [Finset.mem_univ, true_implies]
  constructor
  · intro h i j
    have hj := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg _)).mp (h i)
    exact sub_eq_zero.mp (pow_eq_zero (hj j (Finset.mem_univ j)))
  · intro h i
    simp [h i]

theorem phase_defect (u : ℂ) (hu : Complex.normSq u = 1) (z : ι → ℂ) :
    defect (fun i => u * z i) = defect z := by
  have hN : quadratic (fun i => u * z i) = u ^ 2 * quadratic z := by
    simp [quadratic, mul_pow, Finset.mul_sum]
  have hH : hermitian (fun i => u * z i) = hermitian z := by
    simp [hermitian, Complex.normSq_mul, hu]
  rw [defect, hN, hH, Complex.normSq_mul, map_pow, hu, one_pow, one_mul]
  rfl

theorem normalized_defect_bounds (z : ι → ℂ) (hz : z ≠ 0) :
    0 ≤ defect z / hermitian z ^ 2 ∧ defect z / hermitian z ^ 2 ≤ 1 := by
  have hp : 0 < hermitian z := by
    obtain ⟨i, hi⟩ : ∃ i, z i ≠ 0 := by
      by_contra hn
      push_neg at hn
      exact hz (funext hn)
    exact Finset.sum_pos' (fun j _ => Complex.normSq_nonneg (z j))
      ⟨i, Finset.mem_univ _, Complex.normSq_pos.2 hi⟩
  exact ⟨div_nonneg (defect_nonneg z) (sq_nonneg _),
    (div_le_one (by positivity)).2 (defect_le_hermitian_sq z)⟩

theorem hermitian_not_multiplicative :
    hermitian (coords (octMul nullPlus nullMinus)) ≠
      hermitian (coords nullPlus) * hermitian (coords nullMinus) := by
  rw [complex_null_pair.2.2.2.2]
  norm_num [hermitian, coords, nullPlus, nullMinus, Fin.sum_univ_succ, Complex.normSq_apply]

/-- Scalar log identity driving the log-curvature comparison on the nonnull set. -/
theorem log_defect_relation {H N η : ℝ} (hH : 0 < H) (hN : 0 < N)
    (h : N ^ 2 = H ^ 2 * (1 - η)) :
    Real.log N = Real.log H + (1 / 2) * Real.log (1 - η) := by
  have hp : 0 < 1 - η := by
    by_contra hn
    push_neg at hn
    have hh := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg H) hn
    nlinarith [sq_pos_of_pos hN]
  have hh := congrArg Real.log h
  rw [Real.log_mul (pow_ne_zero _ hH.ne') hp.ne', Real.log_pow, Real.log_pow] at hh
  norm_num at hh
  linarith only [hh]

end DualNorm

end RiemannResearch.ComplexOctonion

#print axioms RiemannResearch.ComplexOctonion.octNorm_mul
#print axioms RiemannResearch.ComplexOctonion.oct_scalar_central
#print axioms RiemannResearch.ComplexOctonion.oct_alternative
#print axioms RiemannResearch.ComplexOctonion.conjugations_commute
#print axioms RiemannResearch.ComplexOctonion.conjugations_on_I
#print axioms RiemannResearch.ComplexOctonion.hermitian_complexify
#print axioms RiemannResearch.ComplexOctonion.quadratic_components
#print axioms RiemannResearch.ComplexOctonion.defect_gram
#print axioms RiemannResearch.ComplexOctonion.defect_sum_minors
#print axioms RiemannResearch.ComplexOctonion.defect_nonneg
#print axioms RiemannResearch.ComplexOctonion.defect_le_hermitian_sq
#print axioms RiemannResearch.ComplexOctonion.defect_eq_top_iff
#print axioms RiemannResearch.ComplexOctonion.quadratic_zero_iff
#print axioms RiemannResearch.ComplexOctonion.defect_eq_zero_iff_minors
#print axioms RiemannResearch.ComplexOctonion.phase_defect
#print axioms RiemannResearch.ComplexOctonion.oct_conj_mul
#print axioms RiemannResearch.ComplexOctonion.complex_null_pair
#print axioms RiemannResearch.ComplexOctonion.octNorm_coordinates
#print axioms RiemannResearch.ComplexOctonion.no_additive_p_torsion_into_complex
#print axioms RiemannResearch.ComplexOctonion.normalized_defect_bounds
#print axioms RiemannResearch.ComplexOctonion.hermitian_not_multiplicative
#print axioms RiemannResearch.ComplexOctonion.log_defect_relation
