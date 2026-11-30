import RiemannArithmeticCapacity

/-! Round 101 checks the scalar bookkeeping for the endpoint measure and
the retained comparison factor. The boundary input is the cleared rank-two
determinant period, and the inverse-volume input uses the compression on the
good-lift image. These upstream inputs and the CM special-value theorems are
documented in the Round 101 report. -/

namespace RiemannResearch.CMIndependentHeight

/-- The two gamma arguments for a weight-zero character of type
(c,-c) are positive at all the integers used by the proof. -/
theorem critical_gamma_arguments {c z : ℤ} (hz : 1 ≤ z) (hc : z ≤ c) :
    0 < z + c ∧ 0 < 1 - z + c := by
  omega

/-- Comparing the two measure identities at the boundary only needs
the squared ratio and the conductor factor. -/
theorem boundary_ratio_sq {K : Type*} [Field K] {F F₁ Q R : K}
    (hF₁ : F₁ ≠ 0) (hQ : Q ≠ 0) (h : F = F₁ * Q * R ^ 2) :
    F / (F₁ * Q) = R ^ 2 := by
  rw [h, mul_comm (F₁ * Q), mul_div_cancel_right₀ _ (mul_ne_zero hF₁ hQ)]

/-- The special-value factors leave a comparison determinant in the inverse
volume ratio. All terms use the same twist. -/
theorem inverse_volume_retains_compression {K : Type*} [Field K]
    {Z₁ Z Δ₁ Δ C R : K} {d : ℕ}
    (hZ : Z ≠ 0) (hΔ₁ : Δ₁ ≠ 0) (hR : R ≠ 0)
    (h₁ : Z₁ * Δ₁ = C) (h : Z * Δ = C * R ^ d) :
    Z₁ / Z = Δ / Δ₁ * (R⁻¹) ^ d := by
  rw [inv_pow]
  field_simp [hZ, hΔ₁, hR]
  calc
    Z₁ * (Δ₁ * R ^ d) = (Z₁ * Δ₁) * R ^ d := (mul_assoc _ _ _).symm
    _ = C * R ^ d := congrArg (fun t => t * R ^ d) h₁
    _ = Z * Δ := h.symm
    _ = Δ * Z := mul_comm _ _

#print axioms critical_gamma_arguments
#print axioms boundary_ratio_sq
#print axioms inverse_volume_retains_compression

end RiemannResearch.CMIndependentHeight
