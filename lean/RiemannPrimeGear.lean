import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

namespace RiemannPrimeGear

/-- Advancing a radix-p gear after e lower gears is iterated Euclidean division. -/
theorem carry_floor_iter (p n e : ℕ) :
    n / p ^ (e + 1) = (n / p ^ e) / p := by
  rw [pow_succ, Nat.div_div_eq_div_mul]

/-- Exact variable count in the directional Count chart, with f places and N rows. -/
theorem direction_variables_card (f N : ℕ) :
    Fintype.card ((Σ h : Fin N, Fin h.val) × Fin f × Fin N) =
      f * N * (N * (N - 1) / 2) := by
  rw [Fintype.card_prod, Fintype.card_prod, Fintype.card_sigma]
  simp only [Fintype.card_fin]
  have hs : (∑ i : Fin N, i.val) = N * (N - 1) / 2 := by
    simpa only [Finset.sum_range_id] using (Fin.sum_univ_eq_sum_range (fun i : ℕ => i) N)
  rw [hs]
  ac_rfl

/-- The integers above a partner capacity that can fit in the source degree. -/
theorem partner_capacity_count (a q capacity : ℕ) (hq : 0 < q) :
    ((Finset.Ioc capacity a).filter (fun j => q * j ≤ a)).card =
      a / q - capacity := by
  have hset :
      (Finset.Ioc capacity a).filter (fun j => q * j ≤ a) =
        Finset.Ioc capacity (a / q) := by
    ext j
    simp only [Finset.mem_filter, Finset.mem_Ioc]
    rw [mul_comm q j, ← Nat.le_div_iff_mul_le hq]
    have hja : a / q ≤ a := Nat.div_le_self a q
    omega
  rw [hset, Nat.card_Ioc]

end RiemannPrimeGear

#print axioms RiemannPrimeGear.carry_floor_iter
#print axioms RiemannPrimeGear.direction_variables_card
#print axioms RiemannPrimeGear.partner_capacity_count
