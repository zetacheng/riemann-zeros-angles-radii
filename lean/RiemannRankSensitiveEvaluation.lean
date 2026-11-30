import RiemannCoefficientCorrespondence
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-! Finite checks for marked line tests and paired carrying. The target-space
audit and the higher determinantal ideal comparisons are written deductions. -/

namespace RiemannResearch.RankSensitiveEvaluation

/-- Tests through a common line give an outer product on any family of columns. -/
theorem marked_line_minor_zero {R ι κ : Type*} [CommRing R]
    (a : ι → R) (b : κ → R) (i i' : ι) (j j' : κ) :
    (a i * b j) * (a i' * b j') - (a i * b j') * (a i' * b j) = 0 := by
  ring

/-- The left and right carrying costs enter the top minor independently. -/
theorem paired_carrying_det {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    (L E U : Matrix ι ι R) :
    (L * E * U).det = L.det * E.det * U.det := by
  simp only [Matrix.det_mul]

/-- The test Gram preserves its scale only in the appropriate pairing.
Here both rows contain a unit and every block has the same entry ideal,
yet the order-two minors can have distinct depths. -/
theorem two_by_two_sharp_entries_arbitrary_det (a : ℤ) :
    (Matrix.of ![![1, 1], ![1, 1 + a]] : Matrix (Fin 2) (Fin 2) ℤ).det = a := by
  simp [Matrix.det_fin_two, Matrix.of_apply]

#print axioms marked_line_minor_zero
#print axioms paired_carrying_det
#print axioms two_by_two_sharp_entries_arbitrary_det

end RiemannResearch.RankSensitiveEvaluation
