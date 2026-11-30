import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Matrix.Kronecker
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic

namespace RiemannResearch.AlternativeMultiplicity

open scoped BigOperators

/-- The monomial-coordinate matrix in a rank-two eigenbasis. -/
def symDiag {K : Type*} [Semiring K] (m : ℕ) (a b : K) :
    Matrix (Fin (m + 1)) (Fin (m + 1)) K :=
  Matrix.diagonal fun j ↦ a ^ (m - j.val) * b ^ j.val

theorem monomial_eigenvalue {K : Type*} [CommSemiring K] (m : ℕ) (a b : K)
    (j : Fin (m + 1)) :
    (symDiag m a b).mulVec (Pi.single j (1 : K) : Fin (m + 1) → K) =
      (a ^ (m - j.val) * b ^ j.val) • (Pi.single j (1 : K) : Fin (m + 1) → K) := by
  classical
  ext i
  by_cases h : i = j
  · subst i
    simp [symDiag, Matrix.mulVec_diagonal]
  · simp [symDiag, Matrix.mulVec_diagonal, Pi.single_eq_of_ne h]

/-- Each normalized monomial eigenvalue has modulus one. -/
theorem normalized_eigenvalue_norm (m : ℕ) (a b : ℂ)
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (j : Fin (m + 1)) :
    ‖a ^ (m - j.val) * b ^ j.val‖ = 1 := by
  rw [norm_mul, norm_pow, norm_pow, ha, hb, one_pow, one_pow, one_mul]

theorem symmetric_det {K : Type*} [CommRing K] (m : ℕ) (a b : K) :
    (symDiag m a b).det = (a * b) ^ (m * (m + 1) / 2) := by
  have hsum : (∑ j : Fin (m + 1), (m - j.val)) = (∑ j : Fin (m + 1), j.val) := by
    have h := Finset.sum_range_reflect (fun j : ℕ ↦ j) (m + 1)
    simpa only [← Fin.sum_univ_eq_sum_range, Nat.add_sub_cancel] using h
  have hn : (∑ j : Fin (m + 1), j.val) = m * (m + 1) / 2 := by
    simpa only [Nat.add_sub_cancel, Nat.mul_comm] using
      (Fin.sum_univ_eq_sum_range (fun j : ℕ ↦ j) (m + 1)).trans (Finset.sum_range_id (m + 1))
  simp only [symDiag, Matrix.det_diagonal, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum]
  rw [hsum, hn, mul_pow]

theorem inert_eigenvalue {K : Type*} [CommRing K] (m : ℕ) (a : K)
    (j : Fin (m + 1)) :
    a ^ (m - j.val) * (-a) ^ j.val = a ^ m * (-1) ^ j.val := by
  have h : m - j.val + j.val = m := by omega
  calc
    _ = (a ^ (m - j.val) * a ^ j.val) * (-1) ^ j.val := by
      rw [show -a = a * (-1 : K) by ring, mul_pow, mul_assoc]
    _ = _ := by rw [← pow_add, h]

/-- Evens precede odds in a basis ordered by the two inert eigenvalues.
The two cardinalities are the multiplicities in characteristic zero. -/
noncomputable def inertParityBasis (m : ℕ) :
    Fin (m / 2 + 1) ⊕ Fin ((m + 1) / 2) ≃ Fin (m + 1) :=
  Equiv.ofBijective
    (fun i ↦ match i with
      | .inl j => ⟨2 * j.val, by omega⟩
      | .inr j => ⟨2 * j.val + 1, by omega⟩)
    (by
      constructor
      · intro a b h
        cases a <;> cases b
        all_goals first
          | (congr 1
             apply Fin.ext
             have hv := congrArg Fin.val h
             simp at hv
             omega)
          | have hv := congrArg Fin.val h; simp at hv; omega
      · intro j
        by_cases h : j.val % 2 = 0
        · exact ⟨.inl ⟨j.val / 2, by omega⟩, Fin.ext (by change 2 * (j.val / 2) = j.val; omega)⟩
        · exact ⟨.inr ⟨j.val / 2, by omega⟩, Fin.ext (by change 2 * (j.val / 2) + 1 = j.val; omega)⟩)

theorem dimension_sym_model (m : ℕ) :
    Module.finrank ℂ (Fin (m + 1) → ℂ) = m + 1 := by simp

/-- The word coordinates of the tensor power of a plane have dimension 2^m. -/
theorem dimension_tensor_words (m : ℕ) :
    Module.finrank ℂ ((Fin m → Fin 2) → ℂ) = 2 ^ m := by
  simp [Fintype.card_fun]

theorem gram_tensor_det {R d e : Type*} [CommRing R] [Fintype d] [Fintype e]
    [DecidableEq d] [DecidableEq e] (G : Matrix d d R) (H : Matrix e e R) :
    (Matrix.kroneckerMap (· * ·) G H).det =
      G.det ^ Fintype.card e * H.det ^ Fintype.card d :=
  Matrix.det_kronecker G H

/-- Each diagonal entry of a Smith presentation has its corresponding
monomial in the integral symmetric power. -/
theorem symmetric_smith_entry {R : Type*} [CommSemiring R] (π : R)
    (a b m : ℕ) (j : Fin (m + 1)) :
    (symDiag m (π ^ a) (π ^ b)) j j = π ^ (a * (m - j.val) + b * j.val) := by
  simp [symDiag, pow_mul, pow_add]

/-- Positive homogeneity of an inherited capacity comparison. -/
theorem scaled_gap_iff {q V S E : ℝ} (hq : 0 < q) :
    q * V ≤ q * S + q * E ↔ V ≤ S + E := by
  rw [← mul_add]
  exact ⟨fun h ↦ le_of_mul_le_mul_left h hq, fun h ↦ mul_le_mul_of_nonneg_left h hq.le⟩

end RiemannResearch.AlternativeMultiplicity

#print axioms RiemannResearch.AlternativeMultiplicity.monomial_eigenvalue
#print axioms RiemannResearch.AlternativeMultiplicity.normalized_eigenvalue_norm
#print axioms RiemannResearch.AlternativeMultiplicity.symmetric_det
#print axioms RiemannResearch.AlternativeMultiplicity.inert_eigenvalue
#print axioms RiemannResearch.AlternativeMultiplicity.inertParityBasis
#print axioms RiemannResearch.AlternativeMultiplicity.dimension_sym_model
#print axioms RiemannResearch.AlternativeMultiplicity.dimension_tensor_words
#print axioms RiemannResearch.AlternativeMultiplicity.gram_tensor_det
#print axioms RiemannResearch.AlternativeMultiplicity.symmetric_smith_entry
#print axioms RiemannResearch.AlternativeMultiplicity.scaled_gap_iff
