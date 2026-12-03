import Mathlib

namespace RiemannPrimeChannelSelector

theorem affine_order_difference {R : Type*} [CommRing R] (a b c d x : R) :
    (a * (c * x + d) + b) - (c * (a * x + b) + d) =
      (a - 1) * d - (c - 1) * b := by ring

theorem affine_commute_iff {R : Type*} [CommRing R] (a b c d : R) :
    (∀ x, a * (c * x + d) + b = c * (a * x + b) + d) ↔
      (a - 1) * d = (c - 1) * b := by
  constructor
  · intro h
    exact sub_eq_zero.mp ((affine_order_difference a b c d 0).symm.trans
      (sub_eq_zero.mpr (h 0)))
  · intro h x
    apply sub_eq_zero.mp
    rw [affine_order_difference, h, sub_self]

theorem twisted_pow {R : Type*} [Monoid R] (u t ω : R)
    (hω : Commute t ω) (h : u * t = ω * t * u) (n : ℕ) :
    u * t ^ n = ω ^ n * t ^ n * u := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      u * t ^ (n + 1) = ω ^ n * t ^ n * (u * t) := by rw [pow_succ, ← mul_assoc, ih, mul_assoc]
      _ = ω ^ (n + 1) * t ^ (n + 1) * u := by
        rw [h, pow_succ ω, pow_succ t]
        have hc := (hω.pow_left n).eq
        simp only [mul_assoc] at hc ⊢
        rw [← mul_assoc (t ^ n) ω, hc, mul_assoc]

theorem odd_order_anti {R : Type*} [Ring R] (u t : R)
    (h : u * t = -(t * u)) (n : ℕ) (hn : Odd n) (ht : t ^ n = 1) :
    u = -u := by
  have hω : Commute t (-1 : R) := by simp [Commute, SemiconjBy]
  have hh : u * t = (-1) * t * u := by simpa using h
  simpa [ht, hn.neg_one_pow] using twisted_pow u t (-1) hω hh n

theorem unnormalized_selectors {R : Type*} [Ring R] (u : R) (hu : u * u = 1) :
    (1 + u) * (1 - u) = 0 ∧ (1 - u) * (1 + u) = 0 ∧
    (1 + u) * (1 + u) = 2 * (1 + u) ∧
    (1 - u) * (1 - u) = 2 * (1 - u) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc
      _ = 1 - u * u := by noncomm_ring
      _ = 0 := by rw [hu, sub_self]
  · calc
      _ = 1 - u * u := by noncomm_ring
      _ = 0 := by rw [hu, sub_self]
  · calc
      _ = 2 * (1 + u) + (u * u - 1) := by noncomm_ring
      _ = _ := by rw [hu, sub_self, add_zero]
  · calc
      _ = 2 * (1 - u) + (u * u - 1) := by noncomm_ring
      _ = _ := by rw [hu, sub_self, add_zero]

theorem normalized_selector_square {R : Type*} [Ring R] (h q : R)
    (h2 : h * 2 = 1) (hc : Commute q h) (hq : q * q = 2 * q) :
    (h * q) * (h * q) = h * q := by
  calc
    _ = h * (h * (q * q)) := by
      simp only [mul_assoc]
      rw [← mul_assoc q h q, hc.eq, mul_assoc]
    _ = _ := by rw [hq, ← mul_assoc h 2 q, h2, one_mul]

theorem normalized_selector_cross {R : Type*} [Ring R] (h q r : R)
    (hc : Commute q h) (hq : q * r = 0) :
    (h * q) * (h * r) = 0 := by
  calc
    _ = h * (h * (q * r)) := by
      simp only [mul_assoc]
      rw [← mul_assoc q h r, hc.eq, mul_assoc]
    _ = 0 := by rw [hq, mul_zero, mul_zero]

theorem graded_product {R : Type*} [Ring R] (u a b ε δ : R)
    (hu : u * u = 1) (hδ : Commute a δ)
    (ha : u * a * u = ε * a) (hb : u * b * u = δ * b) :
    u * (a * b) * u = (ε * δ) * (a * b) := by
  calc
    _ = (u * a * u) * (u * b * u) := by
      simp only [mul_assoc]
      rw [← mul_assoc u u (b * u), hu, one_mul]
    _ = _ := by rw [ha, hb]; simp only [mul_assoc]; rw [← mul_assoc a δ b, hδ.eq, mul_assoc]

theorem orthogonal_cross_block {R : Type*} [MonoidWithZero R] (e f a : R)
    (he : e * f = 0) (ha : Commute a f) : e * a * f = 0 := by
  rw [mul_assoc, ha.eq, ← mul_assoc, he, zero_mul]

theorem prime_channel_orthogonal {R : Type*} [MonoidWithZero R] {I C : Type*}
    (e : I → R) (p : C → R) (hep : ∀ i c, Commute (p c) (e i))
    (he : ∀ i j, i ≠ j → e i * e j = 0)
    (hp : ∀ c d, c ≠ d → p c * p d = 0)
    {i j : I} {c d : C} (h : i ≠ j ∨ c ≠ d) :
    (e i * p c) * (e j * p d) = 0 := by
  have hprod : (e i * p c) * (e j * p d) = (e i * e j) * (p c * p d) := by
    simp only [mul_assoc]
    rw [← mul_assoc (p c), (hep j c).eq, mul_assoc]
  rw [hprod]
  rcases h with h | h
  · rw [he i j h, zero_mul]
  · rw [hp c d h, mul_zero]

theorem affine_reduction {R S : Type*} [Semiring R] [Semiring S]
    (f : R →+* S) (a b x : R) : f (a * x + b) = f a * f x + f b := by simp

#print axioms affine_order_difference
#print axioms affine_commute_iff
#print axioms twisted_pow
#print axioms odd_order_anti
#print axioms unnormalized_selectors
#print axioms normalized_selector_square
#print axioms normalized_selector_cross
#print axioms graded_product
#print axioms orthogonal_cross_block
#print axioms prime_channel_orthogonal
#print axioms affine_reduction

end RiemannPrimeChannelSelector
