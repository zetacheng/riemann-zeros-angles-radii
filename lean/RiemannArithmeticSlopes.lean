import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

namespace RiemannResearch.ArithmeticSlopes

/-- A log Gram determinant is twice the log determinant norm. An index
of a sublattice subtracts its full logarithm from the degree. -/
noncomputable def degree (logGram logIndex : ℝ) : ℝ := -(logGram / 2) - logIndex

theorem degree_lower {g i c δ : ℝ} (hg : g ≤ c) (hi : i ≤ δ) :
    -(c + 2 * δ) / 2 ≤ degree g i := by
  unfold degree
  linarith

theorem degree_subindex (g i j : ℝ) :
    degree g (i + j) = degree g i - j := by
  unfold degree
  ring

theorem slope_subindex (g i j n : ℝ) :
    degree g (i + j) / n = degree g i / n - j / n := by
  rw [degree_subindex, sub_div]

/-- Logarithmic operator bounds add on composition. Equality need not hold. -/
theorem log_operator_comp {u v w : ℝ} (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
    (hcomp : w ≤ v * u) : Real.log w ≤ Real.log v + Real.log u := by
  rw [← Real.log_mul hv.ne' hu.ne']
  exact Real.strictMonoOn_log.monotoneOn hw (mul_pos hv hu) hcomp

/-- Determinant valuations add when the maps have the same full rank. -/
theorem determinant_valuation_comp {K n : Type*} [Field K] [Fintype n] [DecidableEq n]
    (val : K → ℤ) (hmul : ∀ a b, a ≠ 0 → b ≠ 0 → val (a*b) = val a + val b)
    (A B : Matrix n n K) (hA : A.det ≠ 0) (hB : B.det ≠ 0) :
    val ((B * A).det) = val B.det + val A.det := by
  rw [Matrix.det_mul, hmul _ _ hB hA]

/-- The intermediate metric scaling cancels in the sum of two log
determinant bounds. Scaling the endpoints changes only the endpoint term. -/
theorem renormalize_chain (h₁ h₂ n a b c : ℝ) :
    (h₁ + n * (b-a)) + (h₂ + n * (c-b)) = h₁ + h₂ + n * (c-a) := by ring

theorem relative_determinant_invariant (h₁ h₂ n a b : ℝ) :
    (h₁ + n * (b-a)) - (h₂ + n * (b-a)) = h₁-h₂ := by ring

/-- The number of divisor carries in one layer is at most the number of
summands minus one, and also at most the total quotient. -/
theorem floor_carry_bound (k : ℕ) (hk : 0 < k) (a : List ℕ) :
    a.sum / k - (a.map (· / k)).sum ≤ min (a.length - 1) (a.sum / k) := by
  apply le_min
  · induction a with
    | nil => simp
    | cons x xs ih =>
      cases xs with
      | nil => simp
      | cons y ys =>
        have hdiv : (x + (y :: ys).sum) / k ≤ x / k + (y :: ys).sum / k + 1 := by
          rw [Nat.add_div hk]
          split <;> omega
        simp only [List.sum_cons, List.map_cons, List.length_cons] at hdiv ih ⊢
        omega
  · exact Nat.sub_le _ _

/-- A bound relative to the maximal slope still leaves the initial
Harder--Narasimhan spread in a comparison relative to the mean. -/
theorem mean_relative_bound {selected mean top cost m : ℝ}
    (h : selected ≤ m * top + cost) :
    selected - m * mean ≤ m * (top - mean) + cost := by
  linarith

/-- The rank-deficit term is retained exactly before the error is rounded. -/
theorem selected_capacity {n d M R S I C : ℝ}
    (h : d*(M-C) ≤ n*(M-R+S)+2*d*I) :
    n*R ≤ (n-d)*M+n*S+d*(C+2*I) := by linarith

end RiemannResearch.ArithmeticSlopes

#print axioms RiemannResearch.ArithmeticSlopes.degree_lower
#print axioms RiemannResearch.ArithmeticSlopes.degree_subindex
#print axioms RiemannResearch.ArithmeticSlopes.slope_subindex
#print axioms RiemannResearch.ArithmeticSlopes.log_operator_comp
#print axioms RiemannResearch.ArithmeticSlopes.determinant_valuation_comp
#print axioms RiemannResearch.ArithmeticSlopes.renormalize_chain
#print axioms RiemannResearch.ArithmeticSlopes.relative_determinant_invariant
#print axioms RiemannResearch.ArithmeticSlopes.floor_carry_bound
#print axioms RiemannResearch.ArithmeticSlopes.mean_relative_bound
#print axioms RiemannResearch.ArithmeticSlopes.selected_capacity
