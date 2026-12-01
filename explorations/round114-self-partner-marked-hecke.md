# Round 114 — Quotient Collisions, Frobenius Parity Covering and the Marked Hecke Mechanism

*Planned as "Self-Partner Frobenius Loops and the Marked Hecke Mechanism"; renamed after the self-partner premise was corrected.*

**The exceptional partners are distinct on the full place set.** Correcting the structural observation in Claude's Round 113 review, order one is a fixed label only modulo \(q_0\). On the full cyclotomic place group the order of \(-p\) is a multiple of the even integer \(m\). Every odd layer pairs distinct embeddings with conjugate induced primes. A full mark covers an endpoint of every such \(a\)-place collision at once.

**Actual operator mechanism.** The source operator is the scaled split double-coset sum \(p^{A_{\mathfrak l}}T_{\mathfrak l,r_p}\). On the actual Weyl coordinates the edge action contains a diagonal of depth weights between basis changes, with different selected coordinates for the alternating letters of a full orbit. The edge pairing bounds the colength of the integral image plus scalar reserve. Transfer moves one copy of the fixed product of marked operators into each lift's datum. The marked-place term helps cover transfer and low-column costs in the charged matrix-jet inequality. This keeps the gain and the signed long remainder intact. Direct coefficient annihilation was not established.

Baseline is Round 113 implementation f397ebe4cb7c93759fce70be121177cad31276c8 and Claude review a24827b. The Alpöge commit is 5b395ffb49b628e2f373f664a8160f4fbfb7e88c and TauCeti is pinned at 2a9233e5be32675476ae438bef6f6dd4ba93eb64. Round 113 remains a scalar exponent optimization with partial coverage.

- [Full orbit and collision reconstruction](self-partner-frobenius-loop-reconstruction.md) · [Single marked operator](marked-hecke-single-step-mechanism.md)
- [Four-mechanism audit](marked-hecke-four-mechanism-audit.md) · [Composition and all-layer control](m-fold-marked-hecke-composition.md)
- [Common-generator test](self-loop-common-generator-assessment.md) · [Prime remainder preservation](marked-hecke-long-order-information-preservation.md)
- [Research decision](marked-hecke-research-decision.md) · [Tutorial](tutorial-self-partner-loops-and-marked-hecke.md)

| Gate | Result |
| --- | --- |
| 1–2 | Complete. Reconstructed the full exceptional conditions and ruled out fixed full places for odd partner steps. |
| 3–4 | Complete. The actual matrix exponent couples distinct letters. The single-loop price \(1/(p^e+1)\) is an isolated capacity identity. |
| 5–6 | Complete. Exact untruncated collision sum and its scalar-budget limit at a fixed order-one prime. |
| 7–11 | Complete. Split neighbor sum, edge coordinate action, integral carrier, charged marked surplus, and central ramification compatibility. |
| 12 | Residual collisions eliminated in the bound. Direct coefficient elimination unresolved. |
| 13 | Changing the prescribed derivative profile is ruled out as an explanation of the pinned construction. The proof changes the charged comparison diagram. |
| 14 | Transfer and marked surplus give explicit aggregate compensation. A jet-independent divisibility proof remains unresolved. |
| 15 | Selective integral restriction established in actual edge coordinates with a bounded carrier. Exact image basis and rank unresolved. |
| 16–19 | Complete. The fixed product acts \(m\) times, one per lift by prefix transfer. The image plus reserve gives the original cumulative gauge, colength, and common quantifiers. |
| 20 | Exact representative and diagonal factorization. Actual coordinatewise factorization of the normalized exponent fails already in degree \(p+1\). |
| 21–22 | Quadratic finite-field norm identity verified as a proxy. Actual common-generator compatibility not established. |
| 23–24 | Complete. Parity covers every odd layer at once and the original signed long remainder is preserved. |
| 25 | Exact operator and orbit explanation upstream of the gauge estimate. Final coefficient control still depends on the matrix-jet theorem. |
| 26 | Close this direction. No new independent mechanism beyond the recovered pinned operator and its bounds. |

## Exact tests and scope

The script checks the actual tower-modulus arithmetic at \(q_0=18480,d=9239,p=535919,m=2^{14}\). It computes the full order by modular exponentiation and verifies the quotient congruence and even full orbit. This is a check of the arithmetic parameters, not an evaluation of admissible automorphic forms or a Hecke matrix. Separate finite proxies check polynomial degree support, odd-layer parity, factorial carry, the collision series and the quadratic finite-field norm. The actual edge formula and its carrier are verified from source; their matrices at admissible dimensions were not enumerated. [Exact script](../scripts/round114_self_partner_marked_hecke.py)

## Claude independent review handoff

Check the parity distinction by applying the pinned \(\mathrm{IsExceptional.m\_dvd\_orderOf}\) at \(q_1\), and compare with reduction at \(q_0\). Check the order-one kernel specialization, the actual edge matrix and the transfer exponents. Verify that the field norm comparison uses the residue degree of the full cycle, and that the degree-\(p+1\) obstruction concerns the normalized exponent. Reproduce the arithmetic tests and Lean build. Lean formalizes only the odd-step obstruction, with the pinned full-order theorem used as input to the written argument. v47 and spectral bridge S2 remain unchanged.
