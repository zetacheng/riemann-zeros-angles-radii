# Split anticommutation, blocks and grading

For \(U=\operatorname{diag}(1,-1)\), \(T=\bigl(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\bigr)\) and \(W=UT\), multiplication in that order gives:

| left × right | \(I\) | \(U\) | \(T\) | \(W\) |
| --- | --- | --- | --- | --- |
| \(I\) | \(I\) | \(U\) | \(T\) | \(W\) |
| \(U\) | \(U\) | \(I\) | \(W\) | \(T\) |
| \(T\) | \(T\) | \(-W\) | \(I\) | \(-U\) |
| \(W\) | \(W\) | \(-T\) | \(U\) | \(-I\) |

When 2 is a unit in the commutative coefficient ring, the four matrices form a basis of \(M_2(R)\), giving the usual split rank-two Clifford presentation with generators of square \(+1\). Over a field this differs from a division quaternion algebra: \(E_{11}E_{22}=0\). The centre and ambient commutant are the scalar matrices (commute with both diagonal and off-diagonal matrix units). Units are those with unit determinant. Over a field idempotents are precisely projections onto a subspace along a complement, up to basis change \(0,I,\operatorname{diag}(1,0)\), and nonzero singular matrices are precisely the nonzero zero divisors. Over a product of local finite rings use each factor. Idempotents correspond to complementary direct summands; over a local ring these summands of a free finite module are free. Over finite rings a nonunit square matrix is not bijective on the state module, so has a nonzero null vector and is a zero divisor in the matrix algebra. Over domains with nonunits this conclusion requires singularity over the field. No identification with Hamilton or the arithmetic supersingular quaternion division algebra follows from the sign relation.

For a general involution and 2 invertible, \(P_\pm=(1\pm U)/2\) are orthogonal projectors summing to the identity by \(U^2=1\). If \(UT=-TU\) then \(TP_\pm=P_\mp T\). The four blocks \(P_i A P_j\) give the input and output channel components. Diagonal operators preserve both channels under addition and composition. Pure switches are closed under addition and their pairwise products preserve channels. Operators killing a specified input channel form an additive class closed under composition; operators with image in a fixed output channel also are closed under addition and composition. General mixtures have no analogous fixed zero pattern. Given an allowed \(A\), the word \(P_i A P_j\) yields just that corner, subject to the integrality and availability of both projectors.

Conjugation by \(U\) is an involutive algebra automorphism. Its eigenspace decomposition is \(A_{\mathrm{even},\mathrm{odd}}=(A\pm UAU)/2\), equivalently diagonal/off-diagonal for the channel blocks. Even–even and odd–odd multiply to even, while mixed grades multiply to odd. Reversing a homogeneous pair leaves the grade the same, but can change or annihilate its value. The historical orbit parity gives this grading on its own endomorphism algebra wherever 2 is invertible. It supplies no arithmetic theta-channel intertwiner. At 2 the even/odd eigenspace decomposition of the algebra may fail; see the precision report.
