import Mathlib.Algebra.Quaternion
import Mathlib.Data.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.NumberTheory.Padics.Hensel
import Mathlib.Tactic

open scoped Quaternion Padic

namespace RiemannResearch.QuaternionE8

section Quaternion

variable {R : Type*} [CommRing R]

/-- The arithmetic normal form with the CM generator squaring to `-d`
and the Frobenius generator squaring to `-p`. -/
abbrev ArithmeticQuaternion (R : Type*) [CommRing R] (d p : R) :=
  ℍ[R,-d,0,-p]

def frobenius (d p : R) : ArithmeticQuaternion R d p := ⟨0, 0, 1, 0⟩

def cmScalar (d p u v : R) : ArithmeticQuaternion R d p := ⟨u, v, 0, 0⟩

theorem frobenius_sq (d p : R) :
    frobenius d p * frobenius d p = ((-p : R) : ArithmeticQuaternion R d p) := by
  ext <;> simp [frobenius]

theorem frobenius_cm (d p u v : R) :
    frobenius d p * cmScalar d p u v = cmScalar d p u (-v) * frobenius d p := by
  ext <;> simp [frobenius, cmScalar]

/-- The two quadratic values in the quaternion norm. -/
def reducedNorm (d p : R) (a : ArithmeticQuaternion R d p) : R :=
  (a * star a).re

theorem reducedNorm_formula (d p : R) (a : ArithmeticQuaternion R d p) :
    reducedNorm d p a =
      (a.re ^ 2 + d * a.imI ^ 2) + p * (a.imJ ^ 2 + d * a.imK ^ 2) := by
  simp [reducedNorm]
  ring

theorem reducedNorm_mul (d p : R) (x y : ArithmeticQuaternion R d p) :
    reducedNorm d p (x * y) = reducedNorm d p x * reducedNorm d p y := by
  have h :
      (x * y) * star (x * y) =
        (↑(reducedNorm d p x * reducedNorm d p y) : ArithmeticQuaternion R d p) := by
    calc
      _ = x * (y * star y) * star x := by rw [star_mul]; simp [mul_assoc]
      _ = (x * star x) * ↑(reducedNorm d p y) := by
        rw [QuaternionAlgebra.mul_star_eq_coe y, mul_assoc,
          QuaternionAlgebra.coe_commutes _ (star x), ← mul_assoc]
        rfl
      _ = _ := by
        rw [QuaternionAlgebra.mul_star_eq_coe x, ← QuaternionAlgebra.coe_mul]
        rfl
  exact congrArg QuaternionAlgebra.re h

/-- Conjugation splitting the CM eigenlines and the arithmetic Frobenius block. -/
def signBlock (R : Type*) [CommRing R] : Matrix (Fin 2) (Fin 2) R :=
  !![1, 0; 0, -1]

def frobeniusBlock (p : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, -p; 1, 0]

theorem block_relations (p : R) :
    frobeniusBlock p * frobeniusBlock p = (-p) • (1 : Matrix (Fin 2) (Fin 2) R) ∧
    signBlock R * signBlock R = 1 ∧
    signBlock R * frobeniusBlock p = -(frobeniusBlock p * signBlock R) := by
  refine ⟨?_, ?_, ?_⟩ <;>
    (ext i j; fin_cases i <;> fin_cases j <;>
      simp [frobeniusBlock, signBlock, Matrix.mul_apply, Fin.sum_univ_two])

/-- The normalization is real and divides the block by the positive square root. -/
theorem normalized_block_sq (p : ℝ) (hp : 0 < p) :
    ((Real.sqrt p)⁻¹ • frobeniusBlock p) * ((Real.sqrt p)⁻¹ • frobeniusBlock p) =
      -(1 : Matrix (Fin 2) (Fin 2) ℝ) := by
  rw [Matrix.smul_mul, Matrix.mul_smul, (block_relations p).1, smul_smul, smul_smul]
  have h : (Real.sqrt p)⁻¹ * (Real.sqrt p)⁻¹ * -p = -1 := by
    rw [← Real.sq_sqrt hp.le]
    field_simp [Real.sqrt_ne_zero'.2 hp, pow_two]
  rw [h, neg_smul, one_smul]

def doubleNorm (d p c : R) (x y : ArithmeticQuaternion R d p) : R :=
  reducedNorm d p x + c * reducedNorm d p y

/-- Cayley–Dickson multiplication for the doubling parameter `-c`. -/
def doubleProduct (d p c : R) (x y z w : ArithmeticQuaternion R d p) :
    ArithmeticQuaternion R d p × ArithmeticQuaternion R d p :=
  (x * z - c • (star w * y), w * x + y * star z)

set_option maxHeartbeats 2000000 in
theorem doubleNorm_mul (d p c : R) (x y z w : ArithmeticQuaternion R d p) :
    doubleNorm d p c (doubleProduct d p c x y z w).1 (doubleProduct d p c x y z w).2 =
      doubleNorm d p c x y * doubleNorm d p c z w := by
  simp [doubleNorm, doubleProduct, reducedNorm_formula]
  ring

/-- Exact isotropy test from a preimage of the opposite parameter under the norm. -/
theorem doubleNorm_isotropic_of_represents_neg (d p c : R)
    (x : ArithmeticQuaternion R d p) (h : reducedNorm d p x = -c) :
    doubleNorm d p c x 1 = 0 := by
  have hOne : reducedNorm d p 1 = 1 := by simp [reducedNorm]; rfl
  simp [doubleNorm, h, hOne]

end Quaternion

section Valuation

variable {F : Type*} [Field F]

/-- Norms of an element and its conjugate have even valuation when conjugation
preserves an integer-normalized valuation. The valuation includes infinity. -/
theorem conjugate_norm_valuation (v : AddValuation F (WithTop ℤ)) (a aBar : F)
    (h : v aBar = v a) : v (a * aBar) = v a + v a := by
  rw [AddValuation.map_mul, h]

/-- The unramified norm interface. The two inputs have depths `2u` and `2w`
in base-field units. The uniformizer produces an odd depth in the second term. -/
theorem quaternion_norm_valuation (v : AddValuation F (WithTop ℤ)) (p a b : F) (u w : ℤ)
    (hp : v p = 1) (ha : v a = ((2 * u : ℤ) : WithTop ℤ))
    (hb : v b = ((2 * w : ℤ) : WithTop ℤ)) :
    v (a + p * b) = (min (2 * u) (1 + 2 * w) : ℤ) := by
  have hpB : v (p * b) = ((1 + 2 * w : ℤ) : WithTop ℤ) := by
    rw [AddValuation.map_mul, hp, hb]
    rfl
  have hne : v a ≠ v (p * b) := by
    intro heq
    rw [ha, hpB, WithTop.coe_eq_coe] at heq
    omega
  rw [v.map_add_of_distinct_val hne, ha, hpB, WithTop.coe_min]

/-- The valuation theorem on Mathlib's completed p-adic field. -/
theorem padic_quaternion_norm_valuation {p : ℕ} [Fact p.Prime] (a b : ℚ_[p]) (u w : ℤ)
    (ha : Padic.addValuation a = ((2 * u : ℤ) : WithTop ℤ))
    (hb : Padic.addValuation b = ((2 * w : ℤ) : WithTop ℤ)) :
    Padic.addValuation (a + (p : ℚ_[p]) * b) = (min (2 * u) (1 + 2 * w) : ℤ) := by
  apply quaternion_norm_valuation _ _ _ _ _ _ _ ha hb
  have hp : (p : ℚ_[p]) ≠ 0 := Nat.cast_ne_zero.mpr (Fact.out : p.Prime).ne_zero
  rw [Padic.addValuation.apply hp, Padic.valuation_p]
  rfl

/-- Instantiation for the two CM coordinate norms of an arithmetic quaternion. -/
theorem padic_quaternion_coordinate_depth {p : ℕ} [Fact p.Prime] (d : ℚ_[p])
    (x : ArithmeticQuaternion ℚ_[p] d p) (u w : ℤ)
    (ha : Padic.addValuation (x.re ^ 2 + d * x.imI ^ 2) = ((2 * u : ℤ) : WithTop ℤ))
    (hb : Padic.addValuation (x.imJ ^ 2 + d * x.imK ^ 2) = ((2 * w : ℤ) : WithTop ℤ)) :
    Padic.addValuation (reducedNorm d p x) = (min (2 * u) (1 + 2 * w) : ℤ) := by
  rw [reducedNorm_formula]
  exact padic_quaternion_norm_valuation _ _ u w ha hb

end Valuation

/-- In the inert Gaussian model at three, both unit-norm summands of the double
can cancel in the residue field. The second summand is `1`. -/
theorem inert_three_residue_counterexample :
    doubleNorm (1 : ZMod 3) 0 1 ⟨1, 1, 0, 0⟩ 1 = 0 ∧
    reducedNorm (1 : ZMod 3) 0 ⟨1, 1, 0, 0⟩ ≠ 0 := by
  constructor <;> decide

/-- The raw diagonal basis of the double has Gram determinant `(d p c)^4`. -/
theorem diagonal_gram_det {R : Type*} [CommRing R] (d p c : R) :
    (Matrix.diagonal (![1, d, p, d * p, c, c * d, c * p, c * d * p] : Fin 8 → R)).det =
      (d * p * c) ^ 4 := by
  rw [Matrix.det_diagonal]
  simp [Fin.prod_univ_succ]
  ring

open Polynomial in
/-- A positive real doubling parameter already gives an exact null vector
over the completed inert field at three, by Hensel lifting. -/
theorem inert_three_padic_isotropy [Fact (Nat.Prime 3)] :
    ∃ x : ArithmeticQuaternion ℚ_[3] 1 3,
      reducedNorm 1 3 x = -1 ∧ doubleNorm 1 3 1 x 1 = 0 := by
  let f : Polynomial ℤ_[3] := X ^ 2 + C 2
  have hEval : f.eval 1 = 3 := by norm_num [f]
  have hDeriv : f.derivative.eval 1 = 2 := by norm_num [f, derivative_pow]
  have h3 : ‖(3 : ℤ_[3])‖ < 1 := by
    simpa using (PadicInt.norm_int_lt_one_iff_dvd (p := 3) (3 : ℤ)).2 (dvd_refl _)
  have h2 : ‖(2 : ℤ_[3])‖ = 1 := by
    refine le_antisymm (PadicInt.norm_le_one _) (le_of_not_gt ?_)
    intro h
    have hh : (3 : ℤ) ∣ 2 := (PadicInt.norm_int_lt_one_iff_dvd (p := 3) (2 : ℤ)).1 (by simpa using h)
    norm_num at hh
  obtain ⟨z, hz, -⟩ := hensels_lemma (F := f) (a := 1) (by rw [hEval, hDeriv, h2, one_pow]; exact h3)
  have hz' : z ^ 2 + 2 = 0 := by simpa [f] using hz
  have hzQ : (z : ℚ_[3]) ^ 2 + 2 = 0 := by
    have h := congrArg (fun x : ℤ_[3] => (x : ℚ_[3])) hz'
    simpa only [PadicInt.coe_add, PadicInt.coe_pow, PadicInt.coe_zero] using h
  let x : ArithmeticQuaternion ℚ_[3] 1 3 := ⟨1, z, 0, 0⟩
  have hx : reducedNorm 1 3 x = -1 := by
    rw [reducedNorm_formula]
    change (1 : ℚ_[3]) ^ 2 + 1 * (z : ℚ_[3]) ^ 2 + 3 * (0 ^ 2 + 1 * 0 ^ 2) = -1
    simp
    linear_combination hzQ
  exact ⟨x, hx, doubleNorm_isotropic_of_represents_neg _ _ _ _ hx⟩

/-- A nonzero element of the actual eight-dimensional local model has zero norm. -/
theorem inert_three_nonzero_null_vector [Fact (Nat.Prime 3)] :
    ∃ v : ArithmeticQuaternion ℚ_[3] 1 3 × ArithmeticQuaternion ℚ_[3] 1 3,
      v ≠ 0 ∧ doubleNorm 1 3 1 v.1 v.2 = 0 := by
  obtain ⟨x, -, h⟩ := inert_three_padic_isotropy
  refine ⟨(x, 1), ?_, h⟩
  intro heq
  have hone : (1 : ℚ_[3]) = 0 := congrArg (fun v => (Prod.snd v).re) heq
  exact one_ne_zero hone

end RiemannResearch.QuaternionE8

#print axioms RiemannResearch.QuaternionE8.frobenius_sq
#print axioms RiemannResearch.QuaternionE8.frobenius_cm
#print axioms RiemannResearch.QuaternionE8.reducedNorm_formula
#print axioms RiemannResearch.QuaternionE8.reducedNorm_mul
#print axioms RiemannResearch.QuaternionE8.block_relations
#print axioms RiemannResearch.QuaternionE8.normalized_block_sq
#print axioms RiemannResearch.QuaternionE8.doubleNorm_mul
#print axioms RiemannResearch.QuaternionE8.doubleNorm_isotropic_of_represents_neg
#print axioms RiemannResearch.QuaternionE8.conjugate_norm_valuation
#print axioms RiemannResearch.QuaternionE8.quaternion_norm_valuation
#print axioms RiemannResearch.QuaternionE8.padic_quaternion_norm_valuation
#print axioms RiemannResearch.QuaternionE8.inert_three_residue_counterexample
#print axioms RiemannResearch.QuaternionE8.diagonal_gram_det
#print axioms RiemannResearch.QuaternionE8.inert_three_padic_isotropy
#print axioms RiemannResearch.QuaternionE8.padic_quaternion_coordinate_depth
#print axioms RiemannResearch.QuaternionE8.inert_three_nonzero_null_vector
