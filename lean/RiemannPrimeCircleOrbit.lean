import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic

/-! Finite index and polynomial identities for the Prime Circles reformulation.
The upstream analytic theorem and the automorphic estimates are not inputs here. -/

open scoped BigOperators

namespace RiemannPrimeCircleOrbit

theorem mod_projection {n low high : ℕ} (h : low ∣ high) :
    (n % high) % low = n % low :=
  Nat.mod_mod_of_dvd n h

theorem even_cycle_odd_step {n j e : ℕ} (hn : 2 ∣ n) (he : e % 2 = 1) :
    ((j + e) % n) % 2 = 1 - j % 2 := by
  rw [Nat.mod_mod_of_dvd _ hn, Nat.add_mod _ _ 2, he]
  omega

/-- Odd shifts anticommute with multiplication by the parity sign on an even cycle. We index
the shift here by its forward displacement (the manuscript's inverse shift). -/
theorem odd_shift_parity {A : Type*} [Ring A] {n e : ℕ}
    (hn : 2 ∣ n) (he : e % 2 = 1) (f : ℕ → A) (j : ℕ) :
    (-1 : A) ^ (j % 2) * f ((j + e) % n) =
      -((-1 : A) ^ (((j + e) % n) % 2) * f ((j + e) % n)) := by
  rw [even_cycle_odd_step hn he]
  have h : j % 2 = 0 ∨ j % 2 = 1 := by omega
  rcases h with h | h <;> simp [h]

/-- The two supported parts of the actual two-endpoint polynomial keep the exponent on
the source coordinate. This lemma applies to each pair before summing over letters. -/
theorem odd_coupling_term {A : Type*} [Semiring A] (x y : A)
    (power : ℕ) (hpower : power ≠ 0) (colour : Bool) :
    x ^ power * y =
      (if colour then x else 0) ^ power * (if !colour then 0 else y) +
      (if colour then 0 else x) ^ power * (if !colour then y else 0) := by
  cases colour <;> simp [hpower]

#print axioms mod_projection
#print axioms even_cycle_odd_step
#print axioms odd_shift_parity
#print axioms odd_coupling_term

end RiemannPrimeCircleOrbit
