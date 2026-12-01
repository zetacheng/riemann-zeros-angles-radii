# Two routes from parity to quaternions

Picture an even cycle with alternating labels \(+\) and \(-\). A one-step shift \(U\) changes the label, so applying the sign \(P\) after shifting reverses the result of applying it first. In the actual order-one branch the fine orbit still moves even when its quotient place is fixed. A full mark chooses one of the two finite conjugate fibres and thereby tells you which sign to write first.

\[
 (\tau_0,+)\ \xrightarrow{\,U\,}\ (\tau_1,-)\ \xrightarrow{\,U\,}\
 (\tau_2,+)\ \xrightarrow{\,U\,}\ \cdots\ \xrightarrow{\,U\,}\ (\tau_0,+).
\]

On a Fourier line the same shift is multiplication by a unit-circle phase \(\lambda\). The sign sends that line to the antipodal phase \(-\lambda\). Squaring the shift forgets which antipode was chosen, leaving a two-dimensional block. Pick a square root of its central phase and turn \(U\) into an involution \(S\). Now \(iP,iS,-PS\) are three quaternion units. Conjugation by unit quaternions rotates their real span. A half turn of that three-dimensional space has two opposite spin matrices, which act differently on the two-dimensional block.

The arithmetic route begins elsewhere. At a good inert CM prime a supersingular special fibre has a division quaternion algebra at \(p\). A quadratic coefficient field and a uniformizer satisfy
\[
 a\ \xrightarrow{\ \sigma\ }\ \bar a,\qquad
 \Pi a=\bar a\Pi,\qquad
 \Pi^2=-p .
\]
The extra \(p\) has positive valuation. This makes the uniformizer shrink a \(p\)-adic lattice, while an original orbit shift returns exactly to its starting basis vector after a finite number of steps. Any intertwiner respecting those unrescaled shifts is zero. After adjoining scalars one can write both as companion matrices, but the requisite lattice change has determinant with valuation \(1/2\).

In the theta calculation, parity still helps track which conjugate letter meets its partner at an odd layer. One variable occurs to the power \(p^e\) and the other to the first power. That monomial weight and the marked Hecke depth, which reverses under odd relabeling with a fixed mark, are needed for the actual integral bound. The spin and rotation constructions capture the relative placement of the labels. They do not supply those weights or a spectral model for Riemann zeros.

[Orbit and spin proofs](frobenius-spin-su2-so3.md) · [Arithmetic proof](supersingular-quaternion-comparison.md) · [Marked chart](quaternion-marked-hecke-intertwiner.md)
