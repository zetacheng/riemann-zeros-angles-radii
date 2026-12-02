# Round 124 — Prime Gear congruence vectors and alternating Theta pairings

Reviewed baseline `6a05795` and [Round 123 review](review-round123.md). [Primary source pin 5b395ffb](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c).

## The author's example

At \(p=3\), the first gear for 12 completes four revolutions. Its second gear advances four positions, one full revolution and one step. For 3 the first gear completes one revolution, taking the second gear one step. Both second gears therefore occupy position 1. In least-significant-digit-first order,
\[
 V_3(12)=(0,1,1),\qquad V_3(3)=(0,1,0),
 \qquad V_3(12-3)=(0,0,1).
\]
Subtracting equal prefixes exposes the higher valuation of 9. This is Zeta Cheng's proposed residue-sensitive extension of his serial Prime Gear System. The original parallel circles remain indexed by primes only.

## Exact finite gear arithmetic

For \(M\ge0\), \(V_{p,M}(n)\) has digit \(d_j=\lfloor n/p^j\rfloor\bmod p\) in position \(0\le j<M\), using Euclidean remainder even for negative \(n\). Iterating Euclidean division gives \(n=\sum_{j<M}d_j p^j+p^M\lfloor n/p^M\rfloor\); the displayed digit sum is in \([0,p^M)\). Conversely each tuple decodes by this sum, so the tuple ring is canonically \(\mathbb Z/p^M\mathbb Z\).

For a signed linear combination, at column \(j\) form \(t=c_j+\sum_i\epsilon_i d_{ij}\), with \(c_0=0\). Output \(t\bmod p\) and pass \(c_{j+1}=\lfloor t/p\rfloor\); a negative carry is a borrow. For multiplication use \(t=c_j+\sum_{r=0}^j a_r b_{j-r}\). Summing the recurrence against \(p^j\) cancels each carried term with the next column, proving the operations modulo \(p^M\). Truncation commutes with them because lower positions depend only on lower inputs. Multiplication by \(p\) shifts the tuple one place and supplies a zero first digit. These operations are those of a residue ring, with carries; the tuples do not use the coordinatewise operations of an \(\mathbb F_p\)-vector space.

Equality of the first \(k\) digits is equivalent to equality of the remainders modulo \(p^k\). Thus for distinct integers \(a,b\), the longest equal prefix has length \(v_p(a-b)\), and the first differing digit has that index. Equal \(a,b\) have all digits equal and valuation \(+\infty\). Given only \(M\) digits, the common prefix has length \(\min(v_p(a-b),M)\); an all-zero difference modulo \(p^M\) certifies only valuation at least \(M\). A common initial zero prefix can be removed by dividing by the associated power of \(p\), reducing the remaining precision accordingly.

For a finite nonzero family of signed terms \(t_i\), let \(\lambda=\min_i v_p(t_i)\), ignoring zero terms. In the integer-valued case divide by \(p^\lambda\). A sum gains at least \(k\) further positions precisely when the normalized truncated sum is zero modulo \(p^k\); the first normalized digit tests strict improvement. When all terms are zero, the sum is zero and the normalized test is unnecessary. See [valuation rings](prime-gear-valued-ring-arithmetic.md) for fractional valuations.

The arithmetic theorems here are classical (P0), with the gear presentation P1. The application is separated into the [pre-registered models](faithful-charged-pairing-model.md), [Frobenius audit](frobenius-gear-residue-compatibility.md), [pairing test](alternating-theta-pairing-cancellation.md), [precision for the integral factor](integral-factor-residue-pairing.md), and [sharpening and sharpness decision](round124-research-decision.md).
