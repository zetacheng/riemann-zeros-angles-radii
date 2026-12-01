# The actual local colength theorem

Fix the pinned data \(D\), a rational prime \(p\) and an instance \(\iota:\mathbb C\to\mathbb C_p\) of \(\mathrm{PadicPlace}\ p\). Use \(R=\{z\in\mathbb C:|\iota z|_p\le1\}\), the upstream valuation subring \(\mathrm{embValRing}\). Normalize \(v_p(p)=1\), so \(|p|_p=p^{-1}\). This ring is not a DVR: \(p\) has complex \(n\)-th roots, whose mapped valuations are \(1/n\), so its value group is nondiscrete. The field is \(\mathbb C\), acted on by its valuation subring, with no additional localization or finite-number-field descent in the theorem. Write \(V=D.\mathrm{SourceForm}\) for the algebraic forms of the prescribed Schur weight and determinant exponent at \(D.\mathrm{levelX}\ 0\), \(L=D.\mathrm{integralSourceForms}\) for the comap of \(\mathrm{integralFormsAt}\ V\ 1\), and \(V_{\rm ram}=D.\mathrm{ramifiedSourceForms}\) for the subspace specified by the ramifying central-place conditions. The gauge condition \(\mathrm{GaugeLe}\ d\ c\) is a bound for **every** finite adelic point \(g\), testing the Weyl coordinates of the form at \(g\) with the lattice at \(gd\). At \(d=1\), the matrices transporting the Weyl coordinates and determinant factors use \(g^{-1}\). Its scalar law is multiplication by \(|\iota z|_p\).
[Valuation ring](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/General/Algebra/AdicCompletion.lean#L94) · [Gauge and integral forms](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/Lib/Adelic/AutomorphicForms/PAdicGauge.lean#L149) · [Source module](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/MarkedPrimes.lean#L78)

Set \(n=\dim_\mathbb C V\), \(g_p^{\rm real}=D.\mathrm{gain}(p)\), and \(B_p=D.\mathrm{allowedLoss}(p)\). The theorem \(\mathrm{exists\_colengthDvd\_gaugeLe\_compositeLift}\) chooses \(j\in\mathbb N\) and \(S\subset V\) an \(R\)-submodule, with \(j\le B_p n\) and \(\mathrm{ColengthDvd}(L,S,p^j)\). For **every** \(D.\mathrm{Twist}\) \(\theta\), every \(\Psi:D.\mathrm{Translations}\to_0\mathbb C\) satisfying \(\mathrm{IsChainDatum}(\theta,\Psi)\), with \(p\) coprime to \(\theta.\mathrm{normQ}\), and every \(\phi\in S\cap V_{\rm ram}\), it gives
\[
\mathrm{GaugeLe}\ 1\ p^{B_p-g_p^{\rm real}}\bigl(\mathrm{compositeLift}(\theta,\Psi,\phi)\bigr).
\]
The lift is complex linear in the form, by the tensor chain with glued datum and the linear restriction \(X_m\to Y_m\). The actual composite lift lands in algebraic forms on \(Y_m\) with the prescribed weight and determinant exponent. The existential quantifiers precede the choices of \(\theta,\Psi,\phi\); the embedding is an input. The statement does not require \(S\subset L\), but replacing \(S\) by \(S\cap L\) preserves it because all the tested combinations start in \(L\).
[Composite lift and chain data](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Objects/Columns.lean#L989) · [Exact theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/LocalDivisibility.lean#L416)

\(\mathrm{ColengthDvd}(L,S,z)\) asks for each finite tuple \((v_i)_{i=1}^h\) in \(L\) for a square matrix \(B\in M_h(R)\) with \(\det B\mid z\) and \(\sum_i B_{\ell i}v_i\in S\) for all \(\ell\). In the present valuation ring divisibility tests \(v_p(\det B)\le v_p(z)\) for nonzero \(z\). This is a determinant-carrier condition, not cardinality of a quotient or module length over \(R\).
[Definition and basic transport lemmas](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Lattices/Colength.lean#L35)

## Local branches

Write \(\lambda_p=D.\mathrm{loss}(p)=fa(\log b)^2/p\) times \(m\) if \(p\equiv\pm1\bmod m\), with \(B_p=2\lambda_p\) for the small nonsplit primes. The exceptional condition is inert, \(p\not\equiv\pm1\bmod m\), and \(o=\mathrm{ord}_{q_0}(-p)\) odd with \(o\le\lceil\log_p m\rceil\). It is used in the exceptional branch only with \(p<x_1\).

| Case | Gain and budget | Common submodule and estimates |
| --- | --- | --- |
| \(p\ne N\) and either split or \(p\ge x_1\) | \(g_p^{\rm real}=B_p=0\). | \(S=L\), \(j=0\). Weak-data expansion and integrality of the restricted chain without nonsplit gain. |
| \(p=d\) | Small ramified, with \(v_p(\pi_p)=1/2\); \(B_p=2\lambda_p\). | \(S=L\), \(j=0\). Positive ramified layers enter the gain but there are no long-place collisions. The unmarked jet bound and chain estimate apply. |
| Small inert, nonexceptional | Both long and short gains, \(B_p=2\lambda_p\). | \(S=L\), \(j=0\). Unmarked collisions satisfy \(mC_p\le\lambda_p\), so the full gauge follows from the unmarked bound. |
| Small inert, exceptional | Both gains, \(B_p=2\lambda_p\). | Choose a full mark \(\Lambda\), \(Y=\prod_{\mathfrak l\in\Lambda}T_{\mathfrak l}^{\rm scaled}\), and \(J=\lceil2mfa/p\rceil\). Use \(S=Y^m L+p^J L\). The Hecke colength theorem gives \(j\le\lambda_p n\). The marked weak chain has zero residual collision sum on \(Y^mL\), the scalar arm pays the crude collision cost, and ultrametricity controls their sum. |
| \(p=N\) | \(g_N^{\rm real}=0\), \(B_N=2mfb\). | Pull back \(\mathrm{upIntegralForms}\) along source inclusion. \(\mathrm{exists\_colengthDvd\_upIntegralForms\_pow}\) gives \(j\le mfbn\). \(\mathrm{gaugeLe\_compositeLift\_at\_N}\) uses the ramified-source condition explicitly. The unmarked nonsplit argument does not cover this branch. |

The source's \(d<x_1\) and the splitting of \(N\) exclude overlap in this table. Away from \(N\) the proof uses the weak-chain expansion as an identity for every source form. In the first four branches the resulting argument works before imposing ramification. A full mark contains exactly one prime from each induced conjugate pair over the \(a\)-places. On it, odd partner steps enter the opposite marking, which kills the residual collision sum. The local Hecke factor is \(p^{a|\{\tau\in\Phi_a:\operatorname{inducedPlace}(\tau)=\mathfrak l\}|}\) times the split Hecke operator of index \(\lceil\log_p m\rceil\); the level is spherical there as \(\mathfrak l\nmid MN\). Integral stability and individual colength bounds on the actual coordinates come from the Hecke edge calculation. Composition adds upper bounds on determinant carriers modulo \(p^J\), with no equality of Smith spectra. The power \(m\) supplies an operator for transfer across each of the \(m\) lifts. The operative colength concerns \(Y^mL+p^J L\), so the theorem needs no nonsingular determinant or separately bounded kernel of \(Y\).
[Mark and Hecke operator](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/MarkedPrimes.lean#L422) · [Hecke colength](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/LocalDivisibility.lean#L331)

## Small dependency ledger

| Input | Output used here |
| --- | --- |
| \(\mathrm{le\_divisibilityBound}\) | Stepwise jet exponent with collision and marked-place corrections. \(\mathrm{mem\_raises\_neg\_divisibilityBound}\) turns it into an operator bound on standard data. |
| \(\mathrm{exists\_isWeakChainDatum\_compositeLift\_eq}\) | Common source for size and integrality, with estimates for all chain data through an expansion. |
| \(\mathrm{gaugeLe\_restrictedChain\_collisionSum}\) | For all integral sources, gauge exponent \(\lambda_p+mC_p-g_p^{\rm real}\). |
| \(\mathrm{collisionExponent}\) | Makes the scalar arm pay the full unmarked collision cost, without asserting a small colength for this arm alone. |
| Marked-place transfer and \(Y^m\) | Removes uncovered collisions for the marked arm, with cost in transfer and low columns. |
| \(\mathrm{IsOntoUpToColength.prod}\) | Carries every finite tuple into the sum of the marked and scalar images with a bounded determinant, independent of the twist. |
| \(\mathrm{upIntegralForms}\) and ramification at \(N\) | Supplies a separate local module and bound at the actual level. |

The proof uses these as directional bounds. In particular the upper bounds for the marked operator are not necessary lower bounds on the actual common colength.
