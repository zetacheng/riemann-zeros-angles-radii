import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Tactic

/-! The exact zero tests of the independent common-origin prime-circle sieve. -/

open scoped BigOperators

namespace RiemannPrimeCircleProduct

noncomputable def displacement (p n : ℕ) : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I / p) ^ n - 1

noncomputable def circleProduct (S : Finset ℕ) (n : ℕ) : ℂ :=
  ∏ p ∈ S, displacement p n

def primeCutoff (n : ℕ) : Finset ℕ :=
  (Finset.range (n + 1)).filter fun p => p.Prime ∧ p ^ 2 ≤ n

theorem displacement_zero_iff {p n : ℕ} (hp : p ≠ 0) :
    displacement p n = 0 ↔ p ∣ n := by
  rw [displacement, sub_eq_zero, (Complex.isPrimitiveRoot_exp p hp).pow_eq_one_iff_dvd]

theorem circleProduct_ne_zero_iff {S : Finset ℕ} {n : ℕ}
    (hS : ∀ p ∈ S, p ≠ 0) :
    circleProduct S n ≠ 0 ↔ ∀ p ∈ S, ¬p ∣ n := by
  rw [circleProduct, Finset.prod_ne_zero_iff]
  exact forall₂_congr fun p hp => not_congr (displacement_zero_iff (hS p hp))

theorem primality_iff_circleProduct_ne_zero {n : ℕ} (hn : 2 ≤ n) :
    n.Prime ↔ circleProduct (primeCutoff n) n ≠ 0 := by
  have hS : ∀ p ∈ primeCutoff n, p ≠ 0 := fun p hp =>
    (Finset.mem_filter.mp hp).2.1.ne_zero
  rw [circleProduct_ne_zero_iff hS]
  constructor
  · intro hprime p hp hdiv
    obtain ⟨hpPrime, hpSq⟩ := (Finset.mem_filter.mp hp).2
    rcases (Nat.dvd_prime hprime).1 hdiv with h | h
    · exact hpPrime.ne_one h
    · rw [h] at hpSq
      nlinarith
  · intro hNo
    by_contra hNot
    have hFactor := Nat.minFac_prime (by omega : n ≠ 1)
    have hBound := Nat.minFac_sq_le_self (by omega : 0 < n) hNot
    have hMem : n.minFac ∈ primeCutoff n := Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.minFac_le (by omega : 0 < n))),
        hFactor, hBound⟩
    exact hNo n.minFac hMem (Nat.minFac_dvd n)

theorem shifted_product_ne_zero_iff {S : Finset ℕ} {n h : ℕ}
    (hS : ∀ p ∈ S, p.Prime) :
    circleProduct S n * circleProduct S (n + h) ≠ 0 ↔
      ∀ p ∈ S, ¬p ∣ n * (n + h) := by
  have hNZ : ∀ p ∈ S, p ≠ 0 := fun p hp => (hS p hp).ne_zero
  simp only [mul_ne_zero_iff, circleProduct_ne_zero_iff hNZ]
  constructor
  · rintro ⟨ha, hb⟩ p hp hdiv
    exact ((hS p hp).dvd_mul.mp hdiv).elim (ha p hp) (hb p hp)
  · intro hAvoid
    exact ⟨fun p hp hdiv => hAvoid p hp ((hS p hp).dvd_mul.mpr (.inl hdiv)),
      fun p hp hdiv => hAvoid p hp ((hS p hp).dvd_mul.mpr (.inr hdiv))⟩

/-- If all primes through the previous cutoff are tested, the least survivor is prime. -/
theorem least_survivor_prime {S : Finset ℕ} {last n : ℕ} (hlast : 1 ≤ last)
    (hS : ∀ p, p ∈ S ↔ p.Prime ∧ p ≤ last) (hn : last < n)
    (hsurvives : circleProduct S n ≠ 0)
    (hleast : ∀ q, last < q → circleProduct S q ≠ 0 → n ≤ q) : n.Prime := by
  have hNZ : ∀ p ∈ S, p ≠ 0 := fun p hp => ((hS p).1 hp).1.ne_zero
  by_contra hNot
  have hPrime := Nat.minFac_prime (by omega : n ≠ 1)
  have hlt := (Nat.not_prime_iff_minFac_lt (by omega : 2 ≤ n)).1 hNot
  have hAbove : last < n.minFac := by
    by_contra! hBelow
    exact (circleProduct_ne_zero_iff hNZ).1 hsurvives n.minFac
      ((hS _).2 ⟨hPrime, hBelow⟩) (Nat.minFac_dvd n)
  have hFactorSurvives : circleProduct S n.minFac ≠ 0 := by
    apply (circleProduct_ne_zero_iff hNZ).2
    intro p hp hdiv
    rcases (Nat.dvd_prime hPrime).1 hdiv with hOne | hEq
    · exact ((hS p).1 hp).1.ne_one hOne
    · exact (not_le_of_gt hAbove) (hEq ▸ (hS p).1 hp).2
  exact (not_le_of_gt hlt) (hleast n.minFac hAbove hFactorSurvives)

#print axioms displacement_zero_iff
#print axioms circleProduct_ne_zero_iff
#print axioms primality_iff_circleProduct_ne_zero
#print axioms shifted_product_ne_zero_iff
#print axioms least_survivor_prime

end RiemannPrimeCircleProduct
