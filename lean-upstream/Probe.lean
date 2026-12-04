/-
Upstream-compatibility probe, step 1: import closure.

This file is compiled against the pinned upstream
leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c
with `lake env lean` from inside the upstream checkout. Nothing is added to the
upstream sources. It checks only that the modules needed for the Round 136D and
Round 138 formalization targets can be imported.
-/
import New.Derivatives.Vacuum.IntegralVacuum
import New.Derivatives.Vacuum.JetIntegrality
import New.UpperBound.Kernels.JetConjugatesAndBounds
import New.Derivatives.Divisibility.Count
import Lib.Weil.DualPair.GaloisLaw
import Lib.CM.ChowlaSelberg

theorem lean_upstream_probe_imports : True := trivial
