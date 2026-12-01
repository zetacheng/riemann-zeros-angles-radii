import RiemannCommonReturnSelector
import Mathlib.Data.ZMod.Basic

/-! Round 106. Real truncation, cyclotomic partner indexing, and the numerical
obstruction to recovering a model ramp from Frobenius orbit sums. -/

namespace RiemannResearch.CMPartnerRamp

theorem residual_after_cheaper_cap (a b : ℝ) :
    a - min a b = max (a - b) 0 := by
  by_cases h : a ≤ b
  · rw [min_eq_left h, max_eq_right (sub_nonpos.mpr h), sub_self]
  · have hba := le_of_not_ge h
    rw [min_eq_right hba, max_eq_left (sub_nonneg.mpr hba)]

theorem frobenius_commutes_conjugation (N : ℕ) (p a : ZMod N) (e : ℕ) :
    p ^ e * (-a) = -(p ^ e * a) := by ring

theorem quartic_partner_different :
    (- (7 : ZMod 12)) * 1 = 5 ∧ (- (11 : ZMod 12)) * 1 = 1 := by
  decide

theorem additive_weight_has_zero_mixed_difference {α β : Type*}
    (f : α → ℚ) (g : β → ℚ) (x x' : α) (y y' : β) :
    (f x' + g y') - (f x' + g y) - (f x + g y') + (f x + g y) = 0 := by
  ring

def orbitSum (a b c d : ℚ) : ℚ := a - b + c - d

private def layer (divisor a b c d : ℚ) : ℚ :=
  max (a / divisor - b) 0 + max (b / divisor - c) 0 +
    max (c / divisor - d) 0 + max (d / divisor - a) 0

/-- In the two examples all further odd layers vanish by the weight bounds. -/
private def modelRamp (a b c d : ℚ) : ℚ :=
  layer 3 a b c d + layer 27 a d c b

theorem equal_orbit_sum_different_ramp :
    orbitSum 200 20 40 80 = orbitSum 40 20 200 80 ∧
    modelRamp 200 20 40 80 = 140 / 3 ∧ modelRamp 40 20 200 80 = 0 := by
  norm_num [orbitSum, modelRamp, layer, max_def]

private def exampleInverseEulerCharge (a b c d : ℚ) : ℚ :=
  max (8 - orbitSum a b c d) 0

/-- Weights in positions zero and two are not linked by any allowed
odd-layer partner in this cycle. The orbit-sum threshold still couples them. -/
theorem nonpartner_mixed_difference :
    exampleInverseEulerCharge 40 40 40 20 - exampleInverseEulerCharge 40 40 20 20
      - exampleInverseEulerCharge 20 40 40 20 + exampleInverseEulerCharge 20 40 20 20 = 12 ∧
    modelRamp 40 40 40 20 - modelRamp 40 40 20 20
      - modelRamp 20 40 40 20 + modelRamp 20 40 20 20 = 0 := by
  norm_num [exampleInverseEulerCharge, orbitSum, modelRamp, layer, max_def]

#print axioms residual_after_cheaper_cap
#print axioms frobenius_commutes_conjugation
#print axioms quartic_partner_different
#print axioms additive_weight_has_zero_mixed_difference
#print axioms equal_orbit_sum_different_ramp
#print axioms nonpartner_mixed_difference

end RiemannResearch.CMPartnerRamp
