/-
Upstream-compatibility probe, step 2: the pinned declarations that the first
formalization targets use (Round 136D vacuum-unit and period-unit theorems).
A failure here with step 1 passing means only that a name or namespace below
needs correcting.
-/
import New.Derivatives.Vacuum.IntegralVacuum
import New.UpperBound.Kernels.JetConjugatesAndBounds
import New.Derivatives.Divisibility.Count

#check @New.Parameters.exists_isJetConjugation
#check @New.Parameters.IsJetConjugation.map_apply_finVec
#check @New.Parameters.exists_intVacuum_ne_zero
#check @New.Parameters.norm_jet_minorProd_le_of_isChargeExponent
