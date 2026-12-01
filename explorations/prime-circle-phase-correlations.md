# Exact phase correlations on a wheel

With \(d=h\bmod p\) and \(0\le d<p\), write
\[
 c_p(h)=p^{-1}\sum_{r\bmod p}\overline{\widetilde\psi_p(r)}\widetilde\psi_p(r+h).
\]
At \(d=0\), \(c_p=1-1/p\). At \(d>0\) the residues \(0,p-d\) vanish, \(p-d-1\) nonwrapping residues contribute \(e(d/(2p))\), and \(d-1\) wrapping residues contribute its negative. Hence
\[
 c_p(h)=\frac{p-2d}{p}e(d/(2p))\quad(d>0).
\]
This uses reduced \(d\), including for negative \(h\). Conjugation under \(h\mapsto-h\) follows by reindexing, or substitution \(d\mapsto p-d\). At 2 the two cases are \(1/2\) for \(2\mid h\) and 0 otherwise.

CRT factorization gives \(\mathscr C_N(h)=\prod_{p\le N}c_p(h)\), with support density \(\Delta_N(h)=\prod_{p\le N}(1-\nu_p(h)/p)\), \(\nu_p(h)=1\) if \(p\mid h\) and 2 otherwise. Their quotient, when defined, is the conditional expectation of \(K_N(n,h)\) among supported pairs. In particular the demodulated sign probabilities are \((1\pm e(-hB/(2Q))\mathscr C_N(h)/\Delta_N(h))/2\). Round 116's amplitude correlation uses the local cosine second moment, a different average. [Amplitude comparison](prime-circle-twin-prime-correlation.md)

For fixed positive even \(h\), the only possible zero local phase factor would require \(2d=p\); among primes this is \(p=2,\ h\) odd. All finite small-prime factors are therefore nonzero. For \(p>2h\), the phase modulus is \(1-2h/p\), and the support factor is \(1-2/p\). Expanding \(\log(1-a/p)-a\log(1-1/p)=O_h(p^{-2})\) in this tail gives convergent positive products. In detail let
\[
 C_h=e^{-2h\gamma}\prod_p\frac{|c_p(h)|}{(1-1/p)^{2h}},\qquad
 E_h=e^{-2\gamma}\prod_p\frac{1-\nu_p(h)/p}{(1-1/p)^2}.
\]
Both constants are positive, and Mertens' product theorem implies
\[
 |\mathscr C_N(h)|\sim C_h(\log N)^{-2h},\qquad
 \Delta_N(h)\sim E_h(\log N)^{-2},\qquad
 |\mathscr C_N(h)/\Delta_N(h)|\sim (C_h/E_h)(\log N)^{-(2h-2)}.
\]
In particular \(h=2\) gives absolute exponents 4 and 2 for the unconditional and conditional phase correlations. The deterministic rotation is removed before interpreting the conditional midpoint sign bias. The same modulus asymptotics apply at fixed nonzero negative even \(h\) using \(|h|\). At \(h=0\) the means both equal \(\varphi(Q)/Q\) and the conditional expectation equals one. These statistics are for full wheel periods.

[Exact computations](../scripts/round117_prime_circle_phase.py) · [Prescribed interval bound](prime-circle-short-interval-estimates.md)
