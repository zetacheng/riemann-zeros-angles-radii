import RiemannNormalJetComparison
import Lean.Elab.Tactic.Omega

/-! Round 109. Finite algebra for the rank audit and marked formal coefficient section.
The identification with the pinned Schur entry is a written deduction. -/

namespace RiemannMultiplicativeRankLifting

theorem firstRankBounds (k r m : ℕ) (hm : 1 ≤ m) (hsize : 100 * m ≤ k)
    (hr : r + 1 = k + m) : 6 * k < k + 5 * r + 1 ∧ k + 5 * r + 1 < 7 * k := by
  omega

theorem mixedRankRoom (k n copies : ℕ) (h : copies ≤ k) :
    12 * copies + (k - copies) ≤ n ↔ k + 11 * copies ≤ n := by
  omega

theorem replicatedDet {R n : Type*} [CommRing R] [Fintype n] [DecidableEq n]
    (copies : ℕ) (A : Matrix n n R) :
    (Matrix.blockDiagonal (fun _ : Fin copies => A)).det = A.det ^ copies := by
  rw [Matrix.det_blockDiagonal]
  simp

theorem unitCompletionDet {R n s : Type*} [CommRing R] [Fintype n] [DecidableEq n]
    [Fintype s] [DecidableEq s] (A : Matrix n n R) :
    (Matrix.fromBlocks A 0 0 (1 : Matrix s s R)).det = A.det := by
  rw [Matrix.det_fromBlocks_zero₂₁, Matrix.det_one, mul_one]

/-- A fixed monomial offset leaves distinct coefficient labels distinct. -/
theorem markedPadding_injective {ι α : Type*} (encode : α → ι → ℕ)
    (hencode : Function.Injective encode) (offset : ι → ℕ) :
    Function.Injective (fun label i => offset i + encode label i) := by
  intro a b hab
  apply hencode
  funext i
  exact Nat.add_left_cancel (congrFun hab i)

theorem markedSupport_pairing {R α : Type*} [CommRing R] [DecidableEq α]
    (s : Finset α) (mark : α) (hm : mark ∈ s) (jet weight : α → R) (c : R) :
    (∑ label ∈ s, (if label = mark then c else 0) * weight label * jet label) =
      c * weight mark * jet mark := by
  rw [Finset.sum_eq_single_of_mem mark hm]
  · simp
  · intro label _ hne
    simp [hne]

#print axioms firstRankBounds
#print axioms mixedRankRoom
#print axioms replicatedDet
#print axioms unitCompletionDet
#print axioms markedPadding_injective
#print axioms markedSupport_pairing

end RiemannMultiplicativeRankLifting
