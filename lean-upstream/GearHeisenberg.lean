/- The integral diagonal action on the actual signed rank-one vacuum orbit. -/
import New.Derivatives.Vacuum.JetIntegrality

namespace LeanUpstream.GearHeisenberg

open New New.Space New.Parameters New.stdLattice Matrix

noncomputable section

variable (P : Parameters) (s : ℕ)

local notation "E" => P.E s
local notation "V" => stdSpace E Unit

/-- The pinned commutator gives the exact eigenvalue of an integral translation on a
signed generator. The rank-one vacuum scalar stays in the expression. -/
theorem signedVacuum_eigen (x y : Unit → 𝔸f E) (hy : y ∈ stdLattice E Unit) :
    finHeisenbergOp V y (finHeisenbergOp V x (intVacuum V)) =
      selfDualAddChar E (star x ⬝ᵥ y) • finHeisenbergOp V x (intVacuum V) := by
  have hfix : finHeisenbergOp V y (intVacuum V) = intVacuum V := by
    rw [intVacuum, map_smul, finHeisenbergOp_vacElem hy]
  rw [finHeisenbergOp_comm, hfix]

end
end LeanUpstream.GearHeisenberg

#print axioms LeanUpstream.GearHeisenberg.signedVacuum_eigen
