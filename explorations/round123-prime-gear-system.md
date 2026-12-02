# Round 123 — Prime Gear System and Frobenius carry algebra

Reviewed baseline `34898f6`, including [Round 122 independent review](review-round122.md). Primary mathematical source [Alpöge development at 5b395ffb](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c). This round returns to the inert maximal-CM branch of Theorem A. See the [full decision and reproducibility instructions](round123-research-decision.md).

## Independent circles and serial gears

Zeta Cheng's original Prime Circles have one parallel coordinate \(C_p(n)=\exp(2\pi i n/p)-1\) for each prime \(p\). A return to zero means \(p\mid n\). For \(54=2\cdot3^3\), precisely the prime circles 2 and 3 return to zero. Serial transmission is the author's new proposal. Composite moduli and prime-power divisibility are auxiliary arithmetic derived from serial transmission.

For ordered prime radices \(p_1,\ldots,p_r\), put \(Q_0=1\) and \(Q_i=\prod_{j\le i}p_j\). The serial gear \(i\) has digit \(d_i(n)=\lfloor n/Q_{i-1}\rfloor\bmod p_i\) and cumulative advance \(\lfloor n/Q_{i-1}\rfloor\). Euclidean division gives
\[
 n = Q_r\lfloor n/Q_r\rfloor+\sum_{i=1}^r Q_{i-1}d_i(n).
\]
Each digit tuple is uniquely attained modulo \(Q_r\). Hence the tuple's least positive period is \(Q_r\). For distinct primes its identification with CRT residues factors through \(n\bmod Q_r\), but \(d_i\) itself is generally different from \(n\bmod p_i\). At radices \((2,3)\), the second digit is 0 at \(n=1\), while it is 1 at \(n=3\). For \(r\) repeats of the same \(p\), the period is \(p^r\), and for \(n>0\), having the first \(e\le r\) digits all zero is equivalent to \(p^e\mid n\). Counting trailing zeros of \(n\) recovers \(v_p(n)\); counting advances as \(n\) increases recovers factorial valuations.

## Exact carries

Write \(T_e=\lfloor n/p^e\rfloor\). The recurrence \(T_{e+1}=\lfloor T_e/p\rfloor\) follows from nested Euclidean division. Each multiple of \(p^e\) between 1 and \(n\) contributes one to the \(e\)-th layer of \(v_p(n!)\). Summing gives \(v_p(n!)=\sum_{e\ge1}T_e\). If \(s_q\) denotes base-\(q\) digit sum, rearranging the digit expansion gives \(\sum_{e\ge1}\lfloor n/q^e\rfloor=(n-s_q(n))/(q-1)\) for any integer \(q\ge2\). In particular
\[
 D_p^{\rm even}=\frac{n-s_{p^2}(n)}{p^2-1},\qquad
 D_p^{\rm odd}=\frac{pn+s_{p^2}(n)-(p+1)s_p(n)}{p^2-1}.
\]
With \(\rho_p=1/(p^2-1)\) at the inert maximal-CM prime,
\[
 D_p^{\rm odd}-(v_p(n!)-n\rho_p)=\frac{s_{p^2}(n)}{p^2-1}.
\]
The discrepancy is exact and positive for \(n>0\). The actual scaling cost is \(n\rho_p\), while the even count is smaller by \(s_{p^2}(n)\rho_p\).

For the sum \(n=\sum_i n_i\), write digits \(d_{ij}\) of \(n_i\), \(d_j\) of \(n\), and carries \(c_j\) into column \(j\), \(c_0=0\). Then \(\sum_i d_{ij}+c_j=d_j+pc_{j+1}\). Sum over all columns (eventually zero) to obtain \((p-1)\sum_{j\ge1}c_j=\sum_i s_p(n_i)-s_p(n)\). Legendre's formula therefore gives
\[
 v_p\binom{n}{n_1,\ldots,n_t}=\sum_{j\ge1}c_j .
\]
For two summands the outgoing carry is 0 or 1, giving Kummer's ordinary count. With more summands the multiplicities matter. These are classical (P0), with an explicit carry interpretation (P1); see the verified Mathlib proof `sub_one_mul_padicValNat_choose_eq_sub_sum_digits` in `Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`. They apply to the coefficient accounting below but do not independently prove the Frobenius congruences.

- [Frobenius orbit and coefficient information](frobenius-carry-algebra.md)
- [Charged partner carries and rounding](charged-partner-carry-count.md)
- [Actual Count bound and exponential valuations](theta-exponential-carry-valuation.md)
- [Scope of sharpness](long-order-carry-sharpness-audit.md)
