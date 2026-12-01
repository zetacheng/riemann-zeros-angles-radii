# Phase jumps count factor incidences

Use the notation of the [CRT derivation](prime-circle-phase-square-crt.md). For each tested prime and integer displacement \(h\), let
\[
 w_p(n,h)=\lfloor(n+h)/p\rfloor-\lfloor n/p\rfloor,\qquad J_N(n,h)=\sum_p w_p(n,h).
\]
For two nonzero local endpoints, their phase ratio is \(e(h/(2p))(-1)^{w_p(n,h)}\). For \(h\ge0\), \(w_p\) counts multiples of \(p\) in \((n,n+h]\), by the parametrization \(p\ell\). For \(h<0\) it is minus the count in \((n+h,n]\). This includes negative starting points, since the quotients use floors. Interchanging finite sums gives \(J_N(n,h)=\sum_{j=1}^{h}\omega_N(n+j)\) for \(h\ge0\), where \(\omega_N(m)=\sum_{p\le N}1_{p\mid m}\). Even \(m=0\) is meaningful at finite cutoff.

Write \(U_h(n)=1_{(n(n+h),Q)=1}\). The relative phase is exactly
\[
 K_N(n,h)=\overline{F(n)}F(n+h)
         =U_h(n)e(hB/(2Q))(-1)^{J_N(n,h)}.
\]
Its modulus squared is \(U_h\). On the common support its two possible directions are opposite, and its square is \(e(hB/Q)\). If \(n,n+h_1,n+h_1+h_2\) all survive, the normalized ratios telescope to \(K_N(n,h_1+h_2)=K_N(n,h_1)K_N(n+h_1,h_2)\). On the entire integer domain the left side must instead be multiplied by \(|F(n+h_1)|^2\). Reversal gives \(K_N(n+h,-h)=\overline{K_N(n,h)}\).

Each tested prime contributes once at each multiple, regardless of multiplicity in the integer. Consequently this is truncated *distinct-factor* parity. Möbius vanishes on nonsquarefree positive integers, and Liouville records multiplicities. For example at \(m=4\) and \(N\ge2\) the truncated distinct-factor sign is \(-1\), whereas \(\mu(4)=0\) and \(\lambda(4)=1\).

[Midpoint identity](prime-circle-midpoint-factor-parity.md) · [Prime-power variant](prime-power-circles-liouville-parity.md)
