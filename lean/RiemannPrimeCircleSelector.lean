import RiemannHurwitzSharpness
import Mathlib.Algebra.Polynomial.Roots

/-! Round 104. Exact arithmetic consequences of cyclic reduction and the
polynomial obstruction to a restricted Fourier kernel. -/

namespace RiemannResearch.PrimeCircleSelector

/-- The additive character return is checked by its cyclic residue,
without evaluating a complex exponential. -/
theorem cyclic_return_iff_dvd (p k n : ℕ) :
    n % (p ^ k) = 0 ↔ p ^ k ∣ n :=
  Nat.dvd_iff_mod_eq_zero.symm

/-- Reducing a lifted residue to the previous layer commutes with
reduction from the original integer. -/
theorem compatible_return_layers (p k n : ℕ) :
    (n % p ^ (k + 1)) % p ^ k = n % p ^ k := by
  exact Nat.mod_mod_of_dvd n (pow_dvd_pow p (Nat.le_succ k))

/-- A nonconstant polynomial cannot be constant on a fiber containing
more distinct residue points than its degree. -/
theorem not_constant_on_large_fiber {K ι : Type*} [Field K] [Fintype ι]
    (P : Polynomial K) (c : K) (x : ι → K)
    (hP : P ≠ Polynomial.C c) (hx : Function.Injective x)
    (hcard : P.natDegree < Fintype.card ι) :
    ∃ i, P.eval (x i) ≠ c := by
  classical
  by_contra h
  push_neg at h
  apply hP
  apply sub_eq_zero.mp
  apply Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero (P - Polynomial.C c) hx
  · intro i
    simp [h i]
  · exact lt_of_le_of_lt
      ((Polynomial.natDegree_sub_le _ _).trans (by simp)) hcard

/-- The integral-forward and scaled-inverse Fourier identities give the two
ideal tests behind the minimum-valuation bound, without a discrete valuation. -/
theorem fourier_depth_tests {R A B : Type*} [CommRing R] [Fintype A] [Fintype B]
    (I : Ideal R) (C : A → R) (F : B → R) (weight : B → A → R)
    (reverseWeight : A → B → R) (scale : R)
    (forward : ∀ b, F b = ∑ a, weight b a * C a)
    (inverse : ∀ a, scale * C a = ∑ b, reverseWeight a b * F b) :
    ((∀ a, C a ∈ I) → ∀ b, F b ∈ I) ∧
      ((∀ b, F b ∈ I) → ∀ a, scale * C a ∈ I) := by
  constructor
  · intro h b
    rw [forward]
    exact I.sum_mem fun a _ => I.mul_mem_left _ (h a)
  · intro h a
    rw [inverse]
    exact I.sum_mem fun b _ => I.mul_mem_left _ (h b)

/-- Pointwise solvability of two conditions cannot replace a common choice. -/
theorem separate_choices_need_not_intersect :
    (∃ x : Bool, x = false) ∧ (∃ x : Bool, x = true) ∧
      ¬ (∃ x : Bool, x = false ∧ x = true) := by
  refine ⟨⟨false, rfl⟩, ⟨true, rfl⟩, ?_⟩
  rintro ⟨x, hl, hr⟩
  cases x <;> simp_all

#print axioms cyclic_return_iff_dvd
#print axioms compatible_return_layers
#print axioms not_constant_on_large_fiber
#print axioms fourier_depth_tests
#print axioms separate_choices_need_not_intersect

end RiemannResearch.PrimeCircleSelector
