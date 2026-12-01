import Mathlib.Data.Int.CardIntervalMod
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Algebra.BigOperators.Associated
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

/-! Integer labels for the pure phase, and the floor counts behind its jumps. -/

open scoped BigOperators
open Finset

namespace RiemannPrimeCirclePhase

def label (S : Finset ℤ) (weight : ℤ → ℤ) (n : ℤ) : ℤ :=
  ∑ p ∈ S, weight p * (n % p)

def factorCount (S : Finset ℤ) (n : ℤ) : ℕ :=
  (S.filter fun p => p ∣ n).card

theorem label_linear_and_sign (S : Finset ℤ) (weight : ℤ → ℤ)
    (Q n : ℤ) (hWeight : ∀ p ∈ S, weight p * p = Q) :
    label S weight n = (∑ p ∈ S, weight p) * n - Q * ∑ p ∈ S, n / p := by
  rw [label, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro p hp
  have h := congrArg (weight p * ·) (Int.emod_add_ediv n p)
  change weight p * (n % p + p * (n / p)) = weight p * n at h
  rw [mul_add, ← mul_assoc, hWeight p hp] at h
  omega

theorem squared_label_modEq (S : Finset ℤ) (weight : ℤ → ℤ)
    (Q n : ℤ) (hWeight : ∀ p ∈ S, weight p * p = Q) :
    label S weight n ≡ (∑ p ∈ S, weight p) * n [ZMOD Q] := by
  rw [Int.modEq_iff_dvd, label_linear_and_sign S weight Q n hWeight]
  exact ⟨∑ p ∈ S, n / p, by ring⟩

theorem label_modEq_iff (S : Finset ℤ) (weight : ℤ → ℤ)
    {Q n m : ℤ} (hQ : 0 < Q) (hWeight : ∀ p ∈ S, weight p * p = Q)
    (hCoprime : Int.gcd Q (∑ p ∈ S, weight p) = 1) :
    label S weight n ≡ label S weight m [ZMOD Q] ↔ n ≡ m [ZMOD Q] := by
  have hn := squared_label_modEq S weight Q n hWeight
  have hm := squared_label_modEq S weight Q m hWeight
  constructor
  · intro h
    simpa [hCoprime] using Int.ModEq.cancel_left_div_gcd hQ (hn.symm.trans (h.trans hm))
  · intro h
    exact hn.trans ((h.mul_left _).trans hm.symm)

theorem floor_difference_count {p a b : ℤ} (hp : 0 < p) :
    ((Ioc a b).filter fun n => p ∣ n).card = (b / p - a / p).toNat := by
  rw [Int.Ioc_filter_dvd_eq _ _ hp, card_map, Int.card_Ioc]
  lift p to ℕ using hp.le
  simp only [Int.cast_natCast, Rat.floor_intCast_div_natCast]

theorem interval_factor_count (S : Finset ℤ) (hS : ∀ p ∈ S, 0 < p)
    (a b : ℤ) :
    (∑ p ∈ S, (b / p - a / p).toNat) = ∑ n ∈ Ioc a b, factorCount S n := by
  calc
    _ = ∑ p ∈ S, ((Ioc a b).filter fun n => p ∣ n).card :=
      Finset.sum_congr rfl fun p hp => (floor_difference_count (hS p hp)).symm
    _ = ∑ p ∈ S, ∑ n ∈ Ioc a b, if p ∣ n then 1 else 0 := by
      simp only [Finset.card_filter]
    _ = _ := by rw [Finset.sum_comm]; simp only [factorCount, Finset.card_filter]

theorem midpoint_factor_count (S : Finset ℤ) (hS : ∀ p ∈ S, 0 < p) (n : ℤ)
    (hEnd : ∀ p ∈ S, ¬p ∣ n + 2) :
    (∑ p ∈ S, ((n + 2) / p - n / p).toNat) = factorCount S (n + 1) := by
  rw [interval_factor_count S hS]
  have hI : Ioc n (n + 2) = {n + 1, n + 2} := by
    ext j
    simp only [Finset.mem_Ioc, Finset.mem_insert, Finset.mem_singleton]
    omega
  have hZero : factorCount S (n + 2) = 0 := by
    rw [factorCount, Finset.card_eq_zero]
    exact Finset.filter_eq_empty_iff.mpr hEnd
  rw [hI, Finset.sum_insert (by simp), Finset.sum_singleton, hZero, add_zero]

theorem wheel_coprime (S : Finset ℕ) (hS : ∀ p ∈ S, p.Prime) :
    ((∏ p ∈ S, p) : ℕ).Coprime (∑ p ∈ S, ∏ q ∈ S.erase p, q) := by
  rw [Nat.Coprime, Nat.eq_one_iff_not_exists_prime_dvd]
  intro p hp hdvd
  have hProd := hdvd.trans (Nat.gcd_dvd_left _ _)
  obtain ⟨q, hq, hpq⟩ := (hp.prime.dvd_finset_prod_iff id).1 hProd
  have hEq : p = q := (Nat.dvd_prime (hS q hq)).1 hpq |>.resolve_left hp.ne_one
  subst q
  have hSum := hdvd.trans (Nat.gcd_dvd_right _ _)
  rw [← Finset.sum_erase_add _ _ hq] at hSum
  have hErase : p ∣ ∑ r ∈ S.erase p, ∏ q ∈ S.erase r, q := by
    apply Finset.dvd_sum
    intro r hr
    have hr' := (Finset.mem_erase.mp hr).1
    exact Finset.dvd_prod_of_mem id (Finset.mem_erase.mpr ⟨Ne.symm hr', hq⟩)
  have hSelf := (Nat.dvd_add_iff_right hErase).2 hSum
  obtain ⟨r, hr, hpr⟩ := (hp.prime.dvd_finset_prod_iff id).1 hSelf
  have hEq : p = r :=
    (Nat.dvd_prime (hS r (Finset.mem_of_mem_erase hr))).1 hpr |>.resolve_left hp.ne_one
  exact (Finset.mem_erase.mp hr).1 hEq.symm

theorem prime_power_return_count {p n : ℕ} (hp : p.Prime) (hn : n ≠ 0) :
    ((range (padicValNat p n + 1)).filter fun j => j ≠ 0 ∧ p ^ j ∣ n).card =
      padicValNat p n := by
  letI : Fact p.Prime := ⟨hp⟩
  have hRange : ((range (padicValNat p n + 1)).filter fun j => j ≠ 0 ∧ p ^ j ∣ n) =
      (range (padicValNat p n + 1)).erase 0 := by
    ext j
    simp only [Finset.mem_filter, Finset.mem_erase, Finset.mem_range, padicValNat_dvd_iff_le hn]
    omega
  simp [hRange, Finset.card_erase_of_mem]

#print axioms label_linear_and_sign
#print axioms squared_label_modEq
#print axioms label_modEq_iff
#print axioms floor_difference_count
#print axioms interval_factor_count
#print axioms midpoint_factor_count
#print axioms wheel_coprime
#print axioms prime_power_return_count

end RiemannPrimeCirclePhase
