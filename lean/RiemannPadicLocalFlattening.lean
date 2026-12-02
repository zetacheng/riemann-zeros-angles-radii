import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Module.Submodule.Range
import Mathlib.Tactic

namespace RiemannPadicLocalFlattening

/-- A base change applied on both sides of a finite jet matrix preserves its determinant. -/
theorem det_conjugated {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]
    (A S SInv : Matrix ι ι R) (h : SInv * S = 1) :
    (S * A * SInv).det = A.det := by
  have hdet : SInv.det * S.det = 1 := by
    rw [← Matrix.det_mul, h, Matrix.det_one]
  rw [Matrix.det_mul, Matrix.det_mul]
  calc
    S.det * A.det * SInv.det = A.det * (SInv.det * S.det) := by ring
    _ = A.det := by rw [hdet, mul_one]

/-- The error term in the reserve is invisible in the sum of the image and the reserve. -/
theorem range_add_sup_eq {R V W : Type*} [Ring R] [AddCommGroup V] [AddCommGroup W]
    [Module R V] [Module R W] (A E : V →ₗ[R] W) (K : Submodule R W)
    (hE : LinearMap.range E ≤ K) : LinearMap.range (A + E) ⊔ K = LinearMap.range A ⊔ K := by
  have hK (v : V) : E v ∈ K := hE ⟨v, rfl⟩
  apply le_antisymm
  · refine sup_le ?_ le_sup_right
    rintro _ ⟨v, rfl⟩
    exact Submodule.mem_sup.mpr ⟨A v, LinearMap.mem_range_self _ _, E v, hK v, by simp⟩
  · refine sup_le ?_ le_sup_right
    rintro _ ⟨v, rfl⟩
    exact Submodule.mem_sup.mpr
      ⟨(A + E) v, LinearMap.mem_range_self _ _, -E v, K.neg_mem (hK v), by simp⟩

/-- For equal radii the change in the commutator coefficient is exactly reversed by recovery. -/
theorem defect_recovery (degree radius valuation : ℝ) :
    valuation + (degree - 1) * radius - degree * radius + radius = valuation := by
  ring

end RiemannPadicLocalFlattening

#print axioms RiemannPadicLocalFlattening.det_conjugated
#print axioms RiemannPadicLocalFlattening.range_add_sup_eq
#print axioms RiemannPadicLocalFlattening.defect_recovery
