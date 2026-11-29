import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace RiemannResearch.SixRowGlobalSharpness

/-- Width calculus for a degree-indexed existential valuation witness.
The pinned `LeastValLE.add`, `leastValLE_zero` and `LeastValLE.mono`
supply these hypotheses. The CM estimates are separate inputs. -/
theorem assemble_six {A : Type*} [AddCommMonoid A]
    (V : ℕ → A → ℝ → Prop)
    (hadd : ∀ {n n' a a' b b'}, V n a b → V n' a' b' → V (n + n') (a + a') (b + b'))
    (hzero : ∀ n, V n 0 0)
    (hmono : ∀ {n a b b'}, V n a b → b ≤ b' → V n a b')
    {l : A} {B : ℝ}
    (hc : (∃ e, V 5 l e ∧ e ≤ B) ∨
      (∃ a a' e e', a + a' = l ∧ V 3 a e ∧ V 1 a' e' ∧ e + e' ≤ B) ∨
      (∃ a a' e e', a + a' = l ∧ V 3 a e ∧ V 3 a' e' ∧ e + e' ≤ B)) :
    V 6 l B := by
  rcases hc with ⟨e, he, hB⟩ | ⟨a, a', e, e', hl, he, he', hB⟩ |
    ⟨a, a', e, e', hl, he, he', hB⟩
  · exact hmono (by simpa using hadd he (hzero 1)) hB
  · exact hmono (by simpa [hl] using hadd (hadd he he') (hzero 2)) hB
  · exact hmono (by simpa [hl] using hadd he he') hB

/-- The three local cases with the actual factorial and loss budgets.
The one-curve, coupling, frame and near-pair estimates retain their status
as inputs to this assembly. -/
theorem local_budget_six {A : Type*} [AddCommMonoid A]
    (V : ℕ → A → ℝ → Prop)
    (hadd : ∀ {n n' a a' b b'}, V n a b → V n' a' b' → V (n + n') (a + a') (b + b'))
    (hzero : ∀ n, V n 0 0)
    (hmono : ∀ {n a b b'}, V n a b → b ≤ b' → V n a b')
    (vFact : A → ℝ) {l : A} {S loss : ℝ} (hLoss : 0 ≤ loss)
    (hc : (S = 0 ∧ V 5 l (-vFact l)) ∨
      (∃ a η J, a+η=l ∧ V 3 a (-J) ∧ V 1 η 0 ∧ vFact l-J ≤ S+2*loss) ∨
      (∃ a b η C K e, (a+b)+η=l ∧
        V 3 (a+b) (C-vFact a-vFact b) ∧ V 3 η (K-vFact η) ∧
        vFact l ≤ vFact a+vFact b+vFact η+e ∧ C+K+e ≤ S+loss)) :
    V 6 l (S+2*loss-vFact l) := by
  apply assemble_six V hadd hzero hmono
  rcases hc with ⟨hS, hV⟩ | ⟨a, η, J, hl, ha, hη, h⟩ |
    ⟨a, b, η, C, K, e, hl, hab, hη, hfact, h⟩
  · exact Or.inl ⟨_, hV, by linarith⟩
  · exact Or.inr (Or.inl ⟨a, η, -J, 0, hl, ha, hη, by linarith⟩)
  · exact Or.inr (Or.inr ⟨a+b, η, _, _, hl, hab, hη, by linarith⟩)

theorem reblocked_rank {z w : ℕ} (h : 2*z ≥ w+8) :
    (w+4+4)+(2*z-(w+8)) = 2*z := by omega

theorem multiplicity_of_allocation {k : ℕ} (n : Fin k → ℕ) (i : Fin k) {c : ℕ}
    (h : 3 * (∑ j, n j) ≤ c) :
    3 * n i ≤ c := by
  have hi : n i ≤ ∑ j, n j := Finset.single_le_sum (fun j _ => Nat.zero_le (n j))
    (Finset.mem_univ i)
  exact (Nat.mul_le_mul_left 3 hi).trans h

/-- The Weyl vector's ambient rank fixes the normalized vacuum exponent.
Moving rows to the complement leaves the combined scalar invariant. -/
theorem vacuum_split {K : Type*} [Monoid K] (v : K) (width total : ℕ)
    (h : width ≤ total) : v ^ width * v ^ (total-width) = v ^ total := by
  rw [← pow_add, Nat.add_sub_of_le h]

theorem paired_budget_saves {B x Q₁₂ Q₆ Δ d : ℝ}
    (h₁₂ : Q₁₂ ≤ B) (hx : x ≤ B) (hs : Δ = 2 * (Q₁₂-Q₆)) :
    B + B + 2*x + 2*Q₆ - d ≤ 6*B - d - Δ := by linarith

/-- The local reciprocal certificate enters the global comparison with one
factor per main pair and lift. This uses the same reciprocal scalar family. -/
theorem comparison_saves {dim m k Δ S b M c index completion : ℝ}
    (h : 0 ≤ c + 2*index + completion + dim*(b+S-M-m*k*Δ))
    (hc : completion ≤ dim*b) (hb : dim*b ≤ dim*S) :
    dim*(M-3*S+m*k*Δ) ≤ c+2*index := by
  nlinarith only [h, hc, hb]

theorem main_budget_saves {n dim m R M S I gain : ℝ}
    (hdim : n ≤ dim) (hsize : 0 ≤ M+S) (hg : 0 ≤ gain)
    (hvol : dim * (M-3*S+gain) ≤ n*(M-m*R+S)+2*(dim*I)) :
    n*(m*R+gain) ≤ dim*(4*S+2*I) := by
  have h₁ := mul_le_mul_of_nonneg_right hdim hsize
  have h₂ := mul_le_mul_of_nonneg_right hdim hg
  nlinarith only [hvol, h₁, h₂]

end RiemannResearch.SixRowGlobalSharpness

#print axioms RiemannResearch.SixRowGlobalSharpness.assemble_six
#print axioms RiemannResearch.SixRowGlobalSharpness.reblocked_rank
#print axioms RiemannResearch.SixRowGlobalSharpness.multiplicity_of_allocation
#print axioms RiemannResearch.SixRowGlobalSharpness.vacuum_split
#print axioms RiemannResearch.SixRowGlobalSharpness.paired_budget_saves
#print axioms RiemannResearch.SixRowGlobalSharpness.comparison_saves
#print axioms RiemannResearch.SixRowGlobalSharpness.main_budget_saves
#print axioms RiemannResearch.SixRowGlobalSharpness.local_budget_six
