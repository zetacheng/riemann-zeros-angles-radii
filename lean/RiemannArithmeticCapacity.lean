import RiemannAdelicMetricRigidity
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-! Finite identities for the Round 98 marked metric comparison. The automorphic
inputs and number-field height bounds are supplied in the written report. -/

namespace RiemannResearch.ArithmeticCapacity

theorem pairwise_scalar {ι : Type*} [Nonempty ι] (x : ι → ℝ)
    (hx : ∀ i, 0 < x i) :
    (∀ i j, x i / x j = 1) ↔ ∃ c, ∀ i, x i = c := by
  constructor
  · intro h
    obtain ⟨j⟩ := ‹Nonempty ι›
    exact ⟨x j, fun i => by simpa using (div_eq_iff (hx j).ne').mp (h i j)⟩
  · rintro ⟨c, hc⟩ i j
    rw [hc i, ← hc j, div_self (hx j).ne']

/-- A condition-number bound gives dimension-free control of every marked ratio. -/
theorem ratio_deviation {a b E : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hab : a ≤ E * b) (hba : b ≤ E * a) :
    |a / b - 1| ≤ E - 1 := by
  have hu := (div_le_iff₀ hb).mpr hab
  have hv := (div_le_iff₀ ha).mpr hba
  rw [abs_le]
  constructor
  · by_cases h : b ≤ a
    · have h₁ : 1 ≤ a / b := (le_div_iff₀ hb).mpr (by simpa using h)
      have h₂ : 1 ≤ E := h₁.trans hu
      linarith
    · have h₁ : (b - a) / b ≤ (b - a) / a :=
        div_le_div_of_nonneg_left (sub_nonneg.mpr (le_of_not_ge h)) ha (le_of_not_ge h)
      rw [sub_div, div_self hb.ne', sub_div, div_self ha.ne'] at h₁
      linarith
  · linarith

/-- Evaluating two marked lines cancels both comparison scalars. -/
theorem marked_ratio {a b c d : ℝ} (hb : b ≠ 0) (hc : c ≠ 0) (_hd : d ≠ 0) :
    (a / b) / (c / d) - 1 = (a * d - c * b) / (c * b) := by
  field_simp
  ring

theorem marked_ratio_rescale {a b c d s t : ℝ}
    (hb : b ≠ 0) (hc : c ≠ 0) (_hd : d ≠ 0) (hs : s ≠ 0) (ht : t ≠ 0) :
    ((s * a) / (t * b)) / ((s * c) / (t * d)) = (a / b) / (c / d) := by
  field_simp
  ring

theorem determinant_transport {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A B C : Matrix ι ι ℝ) (_hA : A.det ≠ 0) (hB : B.det ≠ 0) :
    C.det / A.det = (B.det / A.det) * (C.det / B.det) := by
  field_simp
  ring

theorem prefix_scalar_telescoping (s : ℕ → ℝ) (hs : ∀ j, s j ≠ 0) (m : ℕ) :
    (∏ j ∈ Finset.range m, s (j + 1) / s j) = s m / s 0 := by
  induction m with
  | zero => simp [hs]
  | succ m ih =>
    rw [Finset.prod_range_succ, ih]
    field_simp [hs]
    ring

/-- The paired diagonal rescaling preserves volume but changes marked divisibility. -/
theorem determinant_does_not_detect_marked_form (p : ℚ) (hp : 1 < p) :
    (Matrix.diagonal (![1, p ^ 4] : Fin 2 → ℚ)).det =
      (Matrix.diagonal (![p ^ 2, p ^ 2] : Fin 2 → ℚ)).det ∧
    (Matrix.diagonal (![1, p ^ 4] : Fin 2 → ℚ)) 0 0 ≠
      (Matrix.diagonal (![p ^ 2, p ^ 2] : Fin 2 → ℚ)) 0 0 := by
  simp only [Matrix.det_diagonal, Fin.prod_univ_two, Matrix.diagonal_apply_eq,
    Matrix.cons_val_zero, Matrix.cons_val_one, one_mul]
  constructor
  · ring
  · nlinarith

#print axioms pairwise_scalar
#print axioms ratio_deviation
#print axioms marked_ratio
#print axioms marked_ratio_rescale
#print axioms determinant_transport
#print axioms prefix_scalar_telescoping
#print axioms determinant_does_not_detect_marked_form

end RiemannResearch.ArithmeticCapacity
