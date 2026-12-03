import Mathlib

namespace RiemannIntrinsicGearbox

theorem rotation_scale {R : Type*} [Semiring R] (p b x : R) (r : ℕ) :
    p ^ r * (x + b) = p ^ r * x + p ^ r * b := mul_add ..

theorem affine_from_factors {R : Type*} [Semiring R]
    (a p u b x : R) (r : ℕ) (h : a = p ^ r * u) :
    a * x + b = p ^ r * (u * x) + b := by rw [h, mul_assoc]

theorem unit_conjugates_rotation {R : Type*} [Ring R] (u : Rˣ) (x : R) :
    (u : R) * (((u⁻¹ : Rˣ) : R) * x + 1) = x + (u : R) := by
  rw [mul_add, ← mul_assoc]
  simp

theorem homogeneous_rotation_difference {R : Type*} [Ring R] :
    (!![(1 : R), 1; 0, 1] : Matrix (Fin 2) (Fin 2) R) - 1 =
      !![0, 1; 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.one_apply]

theorem homogeneous_scale_difference {R : Type*} [Ring R] (a : R) :
    (!![a, 0; 0, 1] : Matrix (Fin 2) (Fin 2) R) - 1 =
      !![a - 1, 0; 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.one_apply]

theorem augmentation_mapDomain {X Y R : Type*} [AddCommMonoid R]
    (f : X → Y) (v : X →₀ R) :
    (v.mapDomain f).sum (fun _ r => r) = v.sum (fun _ r => r) := by
  rw [Finsupp.sum_mapDomain_index] <;> intros <;> rfl

theorem depth_intertwining {X X' Y Y' R : Type*} [AddCommMonoid R]
    (f : X → Y) (g : X' → Y') (px : X → X') (py : Y → Y')
    (h : py ∘ f = g ∘ px) (v : X →₀ R) :
    (v.mapDomain f).mapDomain py = (v.mapDomain px).mapDomain g := by
  rw [← Finsupp.mapDomain_comp, h, Finsupp.mapDomain_comp]

theorem rotation_difference_nilpotent {R : Type*} [Ring R]
    (p k : ℕ) [Fact p.Prime] [CharP R p] (c : R) (h : c ^ p ^ k = 1) :
    (c - 1) ^ p ^ k = 0 := by
  rw [sub_pow_char_pow_of_commute p k (Commute.one_right c), h, one_pow, sub_self]

theorem scale_rotation_difference {R : Type*} [Ring R]
    (p : ℕ) [Fact p.Prime] [CharP R p] (c d : R) (h : d * c = c ^ p * d) :
    d * (c - 1) = (c - 1) ^ p * d := by
  rw [sub_pow_char_of_commute p (Commute.one_right c), mul_sub, sub_mul, h, mul_one, one_pow, one_mul]

theorem scale_filtration_powers {R : Type*} [Monoid R] (p r : ℕ) (t d : R)
    (h : d * t = t ^ p * d) :
    d * t ^ r = t ^ (p * r) * d := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [pow_succ, ← mul_assoc, ih, mul_assoc, h, ← mul_assoc, ← pow_add, Nat.mul_succ]

#print axioms rotation_scale
#print axioms affine_from_factors
#print axioms unit_conjugates_rotation
#print axioms homogeneous_rotation_difference
#print axioms homogeneous_scale_difference
#print axioms augmentation_mapDomain
#print axioms depth_intertwining
#print axioms rotation_difference_nilpotent
#print axioms scale_rotation_difference
#print axioms scale_filtration_powers

end RiemannIntrinsicGearbox
