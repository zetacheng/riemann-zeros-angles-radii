import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

namespace RiemannResidualFourier

theorem allOnes_sq_of_card_zero {R ι : Type*} [CommSemiring R] [Fintype ι] [DecidableEq ι]
    (h : (Fintype.card ι : R) = 0) :
    (Matrix.of fun _ _ : ι => (1 : R)) ^ 2 = 0 := by
  ext i j
  rw [pow_two, Matrix.mul_apply]
  simpa using h

theorem residual_inverse_of_sq_zero {R : Type*} [Ring R] (X : R) (h : X ^ 2 = 0) :
    (1 + X) * (1 - X) = 1 ∧ (1 - X) * (1 + X) = 1 := by
  constructor
  · calc
      _ = 1 - X ^ 2 := by noncomm_ring
      _ = 1 := by rw [h, sub_zero]
  · calc
      _ = 1 - X ^ 2 := by noncomm_ring
      _ = 1 := by rw [h, sub_zero]

theorem residual_geometric_product {R : Type*} [Ring R] (X : R) :
    (1 + X) * (1 - X + X ^ 2 - X ^ 3) = 1 - X ^ 4 ∧
    (1 - X + X ^ 2 - X ^ 3) * (1 + X) = 1 - X ^ 4 := by
  constructor <;> noncomm_ring

theorem residual_isUnit_of_fourth {R : Type*} [Ring R] (X : R)
    (h : IsUnit (1 - X ^ 4)) : IsUnit (1 + X) := by
  obtain ⟨u, hu⟩ := h
  obtain ⟨hr, hl⟩ := residual_geometric_product X
  rw [← hu] at hr hl
  apply isUnit_iff_exists_and_exists.mpr
  exact ⟨⟨_, by rw [← mul_assoc, hr, Units.mul_inv]⟩,
    ⟨_, by rw [mul_assoc, hl, Units.inv_mul]⟩⟩

theorem residual_intertwining_defect {R : Type*} [Ring R] (X T T' : R)
    (h : X * T = T' * X) : (1 + X) * T - T' * (1 + X) = T - T' := by
  rw [add_mul, mul_add, one_mul, mul_one, h, add_sub_add_right_eq_sub]

/-- Reversible transport with an independent bypass channel. -/
def graphShear {V W : Type*} [AddGroup W] (f : V → W) : (V × W) ≃ (V × W) where
  toFun x := (x.1, f x.1 + x.2)
  invFun y := (y.1, -f y.1 + y.2)
  left_inv x := by simp
  right_inv x := by simp

theorem paired_graph_action {V W : Type*} (f : V → W) (T : V → V) (T' : W → W)
    (h : ∀ x, f (T x) = T' (f x)) (x : V) :
    (T x, T' (f x)) = (T x, f (T x)) := by rw [h]

/-- A reversible encoding cannot factor through an observation with a
nontrivial fibre, including after passing to a fixed precision quotient. -/
theorem observation_injective_of_reversible_factor
    {X Y Z : Type*} (observe : X → Y) (recover : Y → Z)
    (encode : X → Z) (hinj : Function.Injective encode)
    (hfactor : ∀ x, recover (observe x) = encode x) :
    Function.Injective observe := by
  intro x y hxy
  apply hinj
  rw [← hfactor x, ← hfactor y, hxy]

#print axioms allOnes_sq_of_card_zero
#print axioms residual_inverse_of_sq_zero
#print axioms residual_geometric_product
#print axioms residual_isUnit_of_fourth
#print axioms residual_intertwining_defect
#print axioms graphShear
#print axioms paired_graph_action
#print axioms observation_injective_of_reversible_factor

end RiemannResidualFourier
