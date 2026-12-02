# Which arithmetic structures actually act

The [reconstruction](actual-standard-datum-reconstruction.md) distinguishes the admitted vector from its resolved sections and jet.

| Structure | Status at the actual interface |
| --- | --- |
| Finite Heisenberg translations, finite Weil action | Explicit. `JetIntegrality.finHeisenbergOp_mem_standardData` and `omega_mem_standardData` preserve the span under the respective local integrality hypotheses. |
| CM endomorphisms and ideal classes | Actual \(P.cmCurve\) and CM multiplication, used for the parameter and theta isogeny comparisons. Ideal transport to a normalized CM lattice is classical and pinned section pullback applies under its hypotheses. An ideal-class action preserving the actual admitted chain and its selected test is not established. |
| Galois and torsion | The source has semilinear Galois transport on finite parts (`Lib/Weil/DualPair/GaloisLaw.lean`, `ScalesTranslations.map_omega`), and theta translation via `ThetaDictionary.entireTheta_finHeisenbergOp`. An arbitrary field automorphism can move the \(p\)-adic comparison place and does not automatically preserve its coefficient ring. These actions supply the existing Frobenius partner arithmetic, not an eigensystem of the charged image. |
| Theta group, line bundles and modular actions | The twisted section and isogeny comparison is explicit on CM lattices. Turning it into a family of modular forms with a weight, level, and averaging law for the sections would require additional structure. |
| Automorphic representations and Hecke congruences | Explicit on other pinned carriers, including principal and good forms, and the patching spaces. There is also a justified supported split Hecke action on the spherical part of the actual Weil span. Neither statement alone identifies a congruence class or supplies a quotient action on the fixed charged jet. |

The usable family here is the local-integral adelic Weil family, and separate global automorphic families are available. The first unmatched object is an admitted path from one of their integral eigencongruences to the particular standard vector and its fixed charged image. [Domain audit](hecke-action-domain-audit.md) · [Integral module](hecke-stable-integral-module.md) · [Pinned congruences](hecke-residual-congruence-module.md)
