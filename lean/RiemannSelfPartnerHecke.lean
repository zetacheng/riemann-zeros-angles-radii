import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.Ring.Parity

/-! The group-theoretic distinction between a quotient collision and a fixed point.
The even full order in the application is the pinned upstream exceptional-prime bound. -/
namespace RiemannSelfPartnerHecke

theorem odd_step_ne_fixed {G : Type*} [Group G] (u x : G) {e : ℕ}
    (horder : 2 ∣ orderOf u) (he : Odd e) : u ^ e * x ≠ x := by
  intro h
  have hone : u ^ e = 1 := mul_right_cancel (h.trans (one_mul x).symm)
  have hdvd : 2 ∣ e := horder.trans (orderOf_dvd_of_pow_eq_one hone)
  obtain ⟨k, hk⟩ := hdvd
  obtain ⟨j, hj⟩ := he
  omega

#print axioms odd_step_ne_fixed

end RiemannSelfPartnerHecke
