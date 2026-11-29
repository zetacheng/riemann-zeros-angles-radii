# Arithmetic ledger research map

The formal baseline for Rounds 69–70 is v25 at `9642a41`. The target remains the original Riemann zeta function, including when auxiliary Dirichlet characters are used for detection.

| Module | Status | Required input or remaining work |
|---|---|---|
| 1a. Global smoothed prime-sum detection | Both orientations proved in Lean for $1/2\le\theta<1$ | The stronger endpoint $O(x^\theta)$ contour bound remains a written result. |
| 1b. Localized smoothed prime-sum detection | Both full-window orientations proved in writing | Complete the Lean formalization of the Kaczorowski–Pintz argument. The arithmetic premise uses a common constant for arbitrarily late complete windows. |
| Finite-window Chebyshev input | Tail estimate open | A finite-window bound for $R$ controls the truncated part only. The contribution beyond the window needs separate control if the ledger works directly with $R$. |
| Positive Galois weights and pole preservation | Partial | Exact finite obstruction, full-tower preservation for all nonidentity indicators and a source-audited good-twist criterion. The ledger still needs a capacity bound for an effective family and a full Lean weighted detector. |
| Global lattice projection and arithmetic capacity | Deferred | The ledger would need to produce one of the global or full-window inequalities in module 1. Resume after the zero-detection formalization reaches the required level and Zeta sets the direction. |

[Round 69 proof and verification boundary](v25-smoothed-prime-sum-window-criterion.md) · [Round 70 weighted detector](round70-galois-weights-pole-preservation.md) · [Proof dependencies](v22-proof-audit.md)
