# A common scalar replacement on an actual exceptional-prime subclass

The replacement bypasses \(Y^m\) in the exceptional branch under an explicit collision condition. It retains the matrix-jet input through the unmarked chain bound. It is a **partial replacement** of the marked Hecke construction; the full exceptional set remains open by this method.

## Local theorem

Fix actual \(D,p,\iota\), with \(p<x_1\) small and nonsplit. Put \(\lambda=D.\mathrm{loss}(p)\), \(C=D.\mathrm{collisionSum}(p,\varnothing)\), \(c=mC\), and
\[
t=\left\lceil\max(0,c-\lambda)\right\rceil,\qquad
S=p^tL,\qquad j=t\dim_{\mathbb C}V.
\]
If \(t\le2\lambda\), this \(S,j\) gives **all** conclusions of the pinned local colength theorem at \(p,\iota\). A convenient sufficient check is \(c+1\le3\lambda,\ 1\le2\lambda\). Also, \(c\le\lambda\) gives \(t=0\).

**Proof.** Select \(S\) before any twist or chain datum. Its integrality follows from \(t\ge0\). On the actual finite free \(L\), the determinant of the diagonal scalar carrier is \(p^{t\dim_{\mathbf C}V}\); the carrier argument gives \(\mathrm{ColengthDvd}(L,S,p^j)\). The bound on \(t\) gives \(j\le\mathrm{allowedLoss}(p)\dim_{\mathbb C}V\). For any eligible twist and chain datum, \(p\ne N\) permits the pinned weak-chain expansion. The unmarked theorem gives \(\mathrm{GaugeLe}\ 1\ p^{c+\lambda-g_p^{\rm real}}\) on \(L\). Writing \(\phi=p^t v\), linearity of the weak chain and the gauge scalar law replace this exponent by \(c+\lambda-g_p^{\rm real}-t\le2\lambda-g_p^{\rm real}\). The implication holds on all of \(S\), hence on \(S\cap V_{\rm ram}\). This proof uses the actual chain, gauge and normalization. The only use of the Hecke-edges file is its source coordinate chart, whose proof is free-level evaluation and integrality of representatives. No mark, marked operator, power, Hecke elementary-divisor estimate or estimate on the old exceptional submodule is invoked.
[Unmarked chain bound and weak expansion](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/LocalDivisibility.lean#L195) · [Actual source chart](common-submodule-colength-audit.md)

The pinned scalar arm \(p^J L\), \(J=\lceil2mfa/p\rceil\), pays the **full crude** collision bound, and serves as one summand of the original exceptional construction. The argument above pays only the excess \(c-\lambda\) over the available gauge allowance and checks the exact carrier bound for that smaller module. This is the distinction from reusing the pinned scalar arm with its original exponent.

## Exact collision evaluation

For inert \(p\), let \(o=\operatorname{ord}_{q_0}(-p)\). Among \(\tau\in\Phi_a\), each collision occurs precisely at an odd multiple of \(o\), independently of \(\tau\), by \(\mathrm{placeOfInt\_mul\_mem\_aPlaces\_iff}\). There are no positive layers for split \(p\) and no collisions at \(p=d\). Therefore, for inert \(p\) and an empty mark,
\[
C=
\begin{cases}
0,&o\text{ even},\\[2pt]
|\Phi_a|a\,p^{-o}/(1-p^{-2o}),&o\text{ odd}.
\end{cases}
\]
The unmarked collision sum in the source has **no additional cutoff at \(x_1\)**. This geometric series computes that sum, not the long-order gain. Using \(f=|\Phi_a|\varphi(q_0)\), for exceptional \(p\)
\[
\frac{c}{\lambda}=\frac{m}{\varphi(q_0)p^{o-1}(1-p^{-2o})(\log b)^2}.
\]
The condition is a test involving actual admissible parameters and the rational collision value. It never replaces the partner-truncated gain by a geometric series.
[Collision predicate and odd exponents](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/JetExponent.lean#L135) · [Cardinality](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/PrimeSums.lean#L82)

## Nonvacuity and failure of the sufficient test

**Exact written consequence for actual admissible data.** Fix \(P\) and \(0<\epsilon<1/100\). The unit group modulo \(q_0\) contains an element \(u\) of order three: use the factor at 7 (its unit group has order \(6\cdot7^{v_7(q_0)-1}\)) and identity at the other prime-power factors. Choose \(p\equiv-u\bmod q_0\) and \(p\) in a nonzero quadratic nonresidue class mod \(d\). The moduli are coprime and the residue is a unit, so Dirichlet's theorem gives arbitrarily large primes satisfying both. Then \(p\) is inert and \(o=3\).

For each such prime, take \(m\) the least power of two at least \(((5/4)\varphi(q_0)p^2)^{1/(1-4\epsilon)}\) and \(x=m^2\). Use the pinned eventual data theorem at these integers \(x\). Its chosen \(m\) is exactly this dyadic integer. Eventually \(p^2<m<p^3\), \(p+1<m\), and \(p<x_1\) since \(x_1\ge x^{10^6}\). Thus \(\lceil\log_p m\rceil=3\) and the prime is exceptional. Also,
\[
\frac54\le \frac{m^{1-4\epsilon}}{\varphi(q_0)p^2}<\frac52,\qquad
m^{2\epsilon}\le\log b\le m^{2\epsilon}+1 .
\]
The correction factors \(1-p^{-6}\) and \((\log b)^2/m^{4\epsilon}\) tend to one. Consequently \(6/5\le c/\lambda\le13/5\) eventually. With \(\lambda\to\infty\) this gives a genuinely positive \(t\) within the required budget. This proves nonvacuity through the original existential data choices, without enumerating an explicit admissible automorphic lattice or addressing every admissible \(D\).
[Dirichlet infinitude in pinned Mathlib](https://github.com/leanprover-community/mathlib4/blob/31ce06eaadf4a200c0e1407c5f10953cf606b8f8/Mathlib/NumberTheory/LSeries/PrimesInAP.lean) · [Canonical data theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/Existence.lean#L823)

Conversely choose a fixed prime \(p\equiv-1\bmod q_0\) in an inert residue mod \(d\) by the same theorem. Then \(o=1\) and the prime is exceptional for all sufficiently large canonical data with fixed \(\epsilon\). The ratio \(c/\lambda=m/(\varphi(q_0)(1-p^{-2})(\log b)^2)\) tends to infinity. Here the proposed scalar test fails. Its failure means that the available unmarked upper bound and a scalar of allowable determinant cost cannot certify the estimate by this argument. It gives no lower bound on true composite-lift gains or the minimum common colength.

For order one, if a future construction removes the first \(J\) odd layers and leaves the same unmarked bound on the rest, the remaining collision-to-loss ratio is exactly the original ratio times \(p^{-2J}\). To make it at most 3 requires
\[
2J\log p\ \ge\ \log m-2\log\log b-\log(3\varphi(q_0)(1-p^{-2})).
\]
For fixed \(p\) on the canonical family, this requires \(J\) to grow at least as \(((1-4\epsilon)\log m)/(2\log p)-O_{P,p}(1)\). In particular removing only the first collision layer cannot by itself make the remaining unmarked scalar certificate fit. This is a constraint on a future layer-by-layer use of the unmarked estimate, not on the actual composite lift.

## Independence decision

The proof genuinely avoids the \(m\)-fold marked Hecke construction on the proved subclass, with the same long and short gains. The use of \(\mathrm{gaugeLe\_restrictedChain\_collisionSum}\) retains \(\mathrm{le\_divisibilityBound}\). For the order-one obstruction and uncovered primes, neither a smaller effective collision estimate on an actual common submodule nor an independent matrix-jet estimate has been found. A proof using the formal-group expansion alone would still need an integral map on the actual minor/jet coordinates with the same marked-place and collision bounds. No such comparison follows from the Smith formula.
