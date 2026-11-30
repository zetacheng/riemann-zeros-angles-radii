import RiemannCMIndependentHeight

/-! Round 102's normalization and budget identities. The finite-character and
automorphic arguments are given separately in the written report. -/

namespace RiemannResearch.PairedNonvanishingCompression

/-- If the value is written as an integral numerator divided by the fixed
untwisted scale, the old multiplier is the new clearing scalar divided by
that scale. -/
theorem multiplier_transport {F : Type*} [Field F] {a a₀ c : F}
    (ha₀ : a₀ ≠ 0) :
    (c / a₀) * (a / a₀)⁻¹ = c / a := by
  by_cases ha : a = 0
  · simp [ha]
  · field_simp

/-- A product estimate at the original gauge bounds both slots once
the opposite lower bounds are available. -/
theorem paired_valuation_from_sum {v w loV loW upper : ℝ}
    (hv : loV ≤ v) (hw : loW ≤ w) (h : v + w ≤ upper) :
    v ≤ upper - loW ∧ w ≤ upper - loV := by
  constructor <;> linarith

/-- B + B + 2 B accounts for the norm, the line projection, and the
common multiplier in the paired test; the auxiliary ratios cost 2 x₁. -/
theorem rank_one_budget {B x₁ J P : ℝ} (hx : x₁ ≤ B) :
    (B - J) + B + 2 * x₁ + (2 * B + P) ≤ 6 * B - (J - P) := by
  linarith

/-- The actual lower bound on the main amount exceeds the six error
allowances, before the jet comparison has been charged. -/
theorem negative_rank_one_budget {mk fa B direction cutoff growth : ℝ}
    (hmk : 0 < mk) (hfa : 0 < fa)
    (hB : mk * B = fa * cutoff)
    (hdir : fa * growth ≤ mk * direction)
    (hscale : 6 * cutoff < growth) :
    6 * B - direction < 0 := by
  have hgap : fa * (6 * cutoff) < fa * growth :=
    mul_lt_mul_of_pos_left hscale hfa
  have hproduct : mk * (6 * B) < mk * direction := by
    calc
      mk * (6 * B) = 6 * (mk * B) := by ring
      _ = fa * (6 * cutoff) := by rw [hB]; ring
      _ < fa * growth := hgap
      _ ≤ mk * direction := hdir
  linarith [(mul_lt_mul_left hmk).mp hproduct]

#print axioms multiplier_transport
#print axioms paired_valuation_from_sum
#print axioms rank_one_budget
#print axioms negative_rank_one_budget

end RiemannResearch.PairedNonvanishingCompression
