/- The integral diagonal action on the actual signed rank-one vacuum orbit. -/
import New.Derivatives.Vacuum.JetIntegrality
import Lib.Weil.Construction.ThetaJets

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

/-- The very same signed generator tests the finite vacuum value by its zero Taylor row. -/
theorem signedVacuum_constant (J : ℂ) (x : Unit → 𝔸f E) :
    MvPowerSeries.constantCoeff
      (New.Space.jetSeries V J (finHeisenbergOp V x (intVacuum V))) =
        semichar x * (intVacuum V) (finVec x) := by
  have hI : intVacuum V ∈ (stdSpace E Unit).finitePart := by
    exact Submodule.smul_mem _ _ vacElem_mem_finitePart
  have hx := finHeisenbergOp_mem_finitePart x hI
  rw [constantCoeff_jetSeries, projReal_eq_self_of_mem_finitePart hx]
  simp [finHeisenbergOp, theta_rho]

end
end LeanUpstream.GearHeisenberg

#print axioms LeanUpstream.GearHeisenberg.signedVacuum_eigen
#print axioms LeanUpstream.GearHeisenberg.signedVacuum_constant
