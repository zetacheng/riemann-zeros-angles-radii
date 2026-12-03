import Mathlib

namespace RiemannThetaMomentIntertwiner

open scoped BigOperators

def moment {R J : Type*} [CommRing R] (s : Finset J)
    (m : J → ℕ) (L : J → R) (n : ℕ) : R :=
  ∑ j ∈ s, (m j : R) * L j ^ n

theorem moment_pow {R J : Type*} [CommRing R] (p : ℕ) [Fact p.Prime] [CharP R p]
    (s : Finset J) (m : J → ℕ) (L : J → R) (n : ℕ) :
    moment s m L n ^ p = moment s m L (p * n) := by
  rw [moment, sum_pow_char p]
  unfold moment
  apply Finset.sum_congr rfl
  intro j _
  rw [mul_pow, ← pow_mul, Nat.mul_comm n p]
  exact congrArg (fun x : R => x * L j ^ (p * n)) (frobenius_natCast R p (m j))

theorem moment_pow_squared {R J : Type*} [CommRing R] (p : ℕ)
    [Fact p.Prime] [CharP R p]
    (s : Finset J) (m : J → ℕ) (L : J → R) (n : ℕ) :
    moment s m L n ^ (p * p) = moment s m L (p * p * n) := by
  rw [pow_mul, moment_pow p, moment_pow p, mul_assoc]

theorem moment_coefficient_twist {R J : Type*} [CommRing R] (p : ℕ)
    [Fact p.Prime] [CharP R p]
    (s : Finset ℕ) (j : Finset J) (m : J → ℕ) (L : J → R) (a : ℕ → R) :
    (∑ n ∈ s, a n * moment j m L n) ^ p =
      ∑ n ∈ s, (a n)^p * moment j m L (p * n) := by
  rw [sum_pow_char p]
  apply Finset.sum_congr rfl
  intro n _
  rw [mul_pow, moment_pow p]

theorem substitution_observes_moment {R S J : Type*} [CommRing R] [CommRing S]
    (h : R →+* S) (s : Finset J) (m : J → ℕ) (L : J → R) (n : ℕ) :
    h (moment s m L n) = moment s m (h ∘ L) n := by
  simp [moment]

theorem independent_cutoff {R : Type*} [Zero R] (v : ℕ → R) (n N M : ℕ) (h : N ≤ M) :
    (if n < N then (if n < M then v n else 0) else 0) =
      (if n < N then v n else 0) := by
  by_cases hn : n < N
  · simp [hn, hn.trans_le h]
  · simp [hn]

/-- The normalized substitution fixes the chosen scalar and raises the scale by degree. -/
theorem normalized_generator {R : Type*} [CommRing R] (V : R →+* R)
    (lam alpha M next : R) (q n : ℕ)
    (hLam : V lam = lam) (hScale : V alpha = alpha) (hn : V M = alpha ^ ((q-1)*n) * next)
    (hq : 0 < q) :
    V (lam * alpha^n * M) = lam * alpha^(q*n) * next := by
  have hexp : n + (q - 1) * n = q * n := by
    have hh : 1 + (q - 1) = q := by omega
    calc
      _ = (1 + (q - 1)) * n := by rw [Nat.add_mul, one_mul]
      _ = _ := by rw [hh]
  rw [map_mul, map_mul, map_pow, hLam, hScale, hn]
  simp only [mul_assoc]
  rw [← mul_assoc (alpha^n), ← pow_add, hexp]

/-- A detected unit coefficient rules out annihilation of that moment by a scalar. -/
theorem unit_coordinate_faithful {R : Type*} [CommRing R] (a : R) (b : Rˣ) :
    (a * (b : R)) = 0 → a = 0 := by
  intro h
  calc
    a = (a * (b : R)) * ((↑(b⁻¹) : R)) := by simp [mul_assoc]
    _ = 0 := by rw [h, zero_mul]

#print axioms moment_pow
#print axioms moment_pow_squared
#print axioms moment_coefficient_twist
#print axioms substitution_observes_moment
#print axioms independent_cutoff
#print axioms normalized_generator
#print axioms unit_coordinate_faithful

end RiemannThetaMomentIntertwiner
