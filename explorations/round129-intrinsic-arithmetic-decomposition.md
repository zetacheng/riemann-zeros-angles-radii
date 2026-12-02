# Round 129 · Intrinsic arithmetic channels

PR #18 was merged with the recorded author authorization at `f1176f3a3d610e0e751cf4b981bb76acbe6befb3`, following Claude's review `f36c8b0` and authorization `b045764` (entries 490–491). Upstream is pinned at `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`. The reviewed depth-two parameter bound and the genuine \(d=7\) theta remainder at depth one are retained. The research separates components as proposed by the author; the motivating physical analogy is not used as mathematics.

| Component | Result |
| --- | --- |
| Source and local budgets | Audited the actual local-to-global dependency chain and separated prime-local, degree, factorial, carry and determinant roles. [Dependency map](original-proof-dependency-decomposition.md) |
| Integral decompositions | Tame character and polynomial multidegree projections are integral on their indicated carriers. The full admitted image does not follow from these splittings; Frobenius eigenspace projection can require a denominator. [Admissibility](integral-decomposition-admissibility.md) · [CM scalar characters](cm-character-channel-decomposition.md) · [Frobenius](frobenius-component-decomposition.md) |
| Exact log split | Extracted \(V\) from the pinned theta-log equation and solved the two terms independently. Both are even and have the same tame character. [Log channels](theta-logarithmic-channel-decomposition.md) · [Symmetries](theta-symmetry-projections.md) · [Differential](theta-differential-jet-formulation.md) |
| \(p=17\) | Reproduced all five Round 128 rows. Exact residue equality at \(17^2\) explains the extra first-log step; the next coefficient also exhibits certified cancellation. [Exact experiment](exceptional-prime17-divisibility.md) |
| Partner and test | The actual resolution gives \(p\eta\Gamma_1^p\bmod p^2\) in the first log layer. Charged directions kill this class; factorial pairing sees exactly one group multidegree. [Partners](frobenius-partner-channel-coupling.md) · [Block matrix](charged-determinant-channel-matrix.md) · [Selection](charged-pairing-selection-rules.md) |
| Reconstruction | The first log layer can be omitted with error at least \(b_*+1+1/(p-1)\) in the fixed representative. This also controls omission of the full log channel while no later layer occurs. Higher layers and the full admitted image give no improved Count bound. [Reconstruction](nonlinear-channel-reconstruction.md) · [M3 scope](m3-decomposition-constraints.md) |

## Classical comparison

The author's observation \(\Theta_{E_8}=E_4=1+240\sum_{n\ge1}\sigma_3(n)q^n\) exemplifies recovery of a scalar modular series from arithmetic coefficients. Absolute convergence at \(\Re(s)>4\) permits interchanging \(n=ab\), giving \(\sum_n\sigma_3(n)n^{-s}=\zeta(s)\zeta(s-3)\). This concerns a weight-four Eisenstein series. The CM modular form is generally a weight-two cusp form, and the pinned local theta is a theta section with its own line bundle. Round 129 gives no map among these objects. This comparison is classical and does not propose an E8 or spectral replacement for the proof.

[Decisions and independent review checklist](round129-research-decision.md)
