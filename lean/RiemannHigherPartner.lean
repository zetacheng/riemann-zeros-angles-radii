import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.RingTheory.Valuation.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace RiemannHigherPartner

/-- In multiplicative valuation notation, a rowwise bound multiplies across a
determinant. The proof uses no discrete value group or finite generation of an ideal. -/
theorem det_row_bound {K G n : Type*} [Field K] [LinearOrderedCommGroupWithZero G]
    [Fintype n] [DecidableEq n] (v : Valuation K G) (A : Matrix n n K) (s : n → G)
    (h : ∀ i j, v (A i j) ≤ s i) : v A.det ≤ ∏ i, s i := by
  classical
  rw [Matrix.det_apply']
  apply v.map_sum_le
  intro σ _
  have hsign : v ((↑(Equiv.Perm.sign σ) : ℤ) : K) = 1 := by
    rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with he | he <;> simp [he, v.map_neg]
  change v (((↑(Equiv.Perm.sign σ) : ℤ) : K) *
     (∏ i, A (σ i) i)) ≤ ∏ i, s i
  rw [v.map_mul, hsign, one_mul, map_prod]
  calc
    (∏ i, v (A (σ i) i)) ≤ ∏ i, s (σ i) :=
      Finset.prod_le_prod' fun i _ => h (σ i) i
    _ = ∏ i, s i := Equiv.prod_comp σ s

/-- Eliminate the first two shared remainder coefficients of three observation
rows. The multipliers are chosen from their coefficients before observing inputs. -/
theorem shared_remainders_cancel {K : Type*} [Field K]
    (a x y rp rq h₁ h₂ h₃ k₂ k₃ : K)
    (h₁nz : h₁ ≠ 0) (k₂nz : k₂ ≠ 0) :
    (a + h₃ * x + k₃ * y + rq) - a - h₃ / h₁ * ((a + h₁ * x) - a) -
      k₃ / k₂ * ((a + h₂ * x + k₂ * y + rp) - a -
        h₂ / h₁ * ((a + h₁ * x) - a)) = rq - k₃ / k₂ * rp := by
  field_simp
  ring

/-- The powered coupling in characteristic p is a sum of individual powered edges. -/
theorem frobenius_edge_sum {R ι : Type*} [CommSemiring R] (p j : ℕ)
    [Fact p.Prime] [CharP R p] (s : Finset ι) (edge : ι → R) :
    (∑ i ∈ s, edge i) ^ p ^ j = ∑ i ∈ s, (edge i) ^ p ^ j :=
  map_sum (iterateFrobenius R p j) edge s

#print axioms frobenius_edge_sum
#print axioms det_row_bound
#print axioms shared_remainders_cancel

end RiemannHigherPartner
