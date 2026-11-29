import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

namespace RiemannResearch.ExteriorCompression

open Matrix

variable {K : Type*} {d : Type*} [Field K] [Fintype d] [DecidableEq d]

/-- Relative to the lattice in the lift range, the two inclusion matrices into
the same projected lattice are A and B. Their determinant lines compare by C. -/
theorem det_from_common_lattice (A B C : Matrix d d K)
    (h : A * C = B) (hA : A.det ≠ 0) : C.det = B.det / A.det := by
  apply (eq_div_iff hA).2
  rw [mul_comm, ← Matrix.det_mul, h]

/-- Factoring the compressed image through its saturation gives two contributions
to the numerator inclusion matrix. -/
theorem det_from_saturated_image (A G J C : Matrix d d K)
    (h : A * C = G * J) (hA : A.det ≠ 0) :
    C.det = G.det * J.det / A.det := by
  rw [← Matrix.det_mul]
  exact det_from_common_lattice A (G * J) C h hA

/-- Exterior powers commute with the restriction followed by projection. -/
theorem exterior_comp {U V W : Type*} [AddCommGroup U] [Module K U]
    [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (n : ℕ) (T : U →ₗ[K] V) (P : V →ₗ[K] W) :
    exteriorPower.map n (P ∘ₗ T) =
      (exteriorPower.map n P) ∘ₗ (exteriorPower.map n T) := by
  exact exteriorPower.map_comp T P

/-- In any discrete valuation units the positive cost is bounded by the clearing
index, with a credit truncated at that index. -/
theorem net_cost_eq_clear_sub_credit {a b : ℝ} :
    max 0 (a - b) = a - min a b := by
  rcases le_total a b with hab | hba
  · rw [min_eq_left hab, max_eq_left (sub_nonpos.mpr hab), sub_self]
  · rw [min_eq_right hba, max_eq_right (sub_nonneg.mpr hba)]

/-- Removing the rank-one class allowance from the full lift projection leaves
room for its original appearance in the separate Hecke estimate. -/
theorem joint_budget {T arch arch' r B B' H Δ k save : ℝ}
    (hold : arch + r * B + H ≤ T)
    (harch : arch' ≤ arch - save) :
    arch' + r * B' + (H - k * Δ) + (k * Δ + save + r * (B - B')) ≤ T := by
  linarith only [hold, harch]

/-- Sum the saving without altering the reciprocal chain factor. -/
theorem sum_certificates {ι : Type*} (s : Finset ι) (H G : ι → ℝ) :
    (∑ i ∈ s, (H i - G i)) + (∑ i ∈ s, G i) = ∑ i ∈ s, H i := by
  rw [Finset.sum_sub_distrib, sub_add_cancel]

/-- A positive saving per dimension passes from the full volume to the
independent family in the main inequality. -/
theorem star_with_joint_saving {n d M R S I gain : ℝ}
    (hrank : n ≤ d) (hg : 0 ≤ gain) (hmain : 0 ≤ M + S)
    (h : d * (M - 3*S + gain) ≤ n * (M - R + S) + 2*d*I) :
    n * (R + gain) ≤ d * (4*S + 2*I) := by
  have h₁ := mul_le_mul_of_nonneg_right hrank hg
  have h₂ := mul_le_mul_of_nonneg_right hrank hmain
  nlinarith only [h, h₁, h₂]

end RiemannResearch.ExteriorCompression

#print axioms RiemannResearch.ExteriorCompression.det_from_common_lattice
#print axioms RiemannResearch.ExteriorCompression.det_from_saturated_image
#print axioms RiemannResearch.ExteriorCompression.exterior_comp
#print axioms RiemannResearch.ExteriorCompression.net_cost_eq_clear_sub_credit
#print axioms RiemannResearch.ExteriorCompression.joint_budget
#print axioms RiemannResearch.ExteriorCompression.sum_certificates
#print axioms RiemannResearch.ExteriorCompression.star_with_joint_saving
