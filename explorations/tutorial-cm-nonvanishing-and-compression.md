# Why a nonvanishing theorem alone does not give Theorem C

Theorem C compares one volume to another for a twist selected at each prime and embedding. Its inverse bound uses two different arithmetic facts. The first controls the inverse of a ratio of CM special values. The second controls a determinant in the space of the lifted good forms. The two bounds concern the same twist.

## From integrality to the inverse problem

Write the main ratio as \(R=A_\eta/A_1\), where \(A_\eta\) is a squared norm of the rank-one lift after the conductor correction and a common clearing scalar. The integral construction gives \(v_\ell(A_\eta)\ge0\) under the allowed maps. An inverse becomes large when the value has **high positive** valuation. For example \(\ell^{100}\) is integral and nonzero. Its inverse has valuation \(-100\). A unit result for a specified normalization supplies the right direction, but the inverse ratio also has the fixed untwisted part and the choice of multiplier. In the actual proof \(H/R=c/A_\eta\) with \(H=c/A_1\). The bound on complex conjugates applies to \(H\), and the finite bound applies to \(A_\eta/c\).

The original common multiplier has archimedean budget \(3B-J\) with \(J\) the sum of jet sizes. The finite budget includes precisely two copies of the local sharpness depth. The sum of these two contributions is at most the partner-subtracted prime sum \(P_*\). Keeping \(J-P_*=\mathrm{directionAmount}\) is what permits the cancellation against the companion bound from Theorem A. The required budget is negative on the actual scales. Even unit values at every selected comparison place cannot give that certificate with multiplier 1. The proof needs the strictly negative archimedean contribution of the multiplier. A change of periods can lose this contribution. [Exact factor and budget calculation](round102-paired-nonvanishing-compression.md#2-exact-common-multiplier-requirement)

## Two primes and two different uses of “self-dual”

Hida studies reductions of Hecke values through Eisenstein series at ordinary comparison primes. Hsieh treats a central self-dual case with additional local and conductor conditions. Finis computes valuations for central values over an imaginary quadratic field in a tower at a split prime, and has a minimal-weight case allowing an inert **comparison** prime. The recent general CM theorem of Burungale, He, Tian and Ye has an ordinary-comparison valuation theorem and a different result for complex nonvanishing. Their two prime roles should be read separately.

Changing the tower prime does not make a comparison prime ordinary. In the pinned CM type derived from \(K\subset E\), inert comparison primes of \(K\) are nonordinary for this type. The actual characters have weight zero and their integer critical arguments are outside the centre \(1/2\). In the central-value literature a self-dual algebraic character is normalized with a quadratic restriction on the real-subfield ideles. A norm twist shifts the point of evaluation and centre together. It cannot move an off-centre value to the centre. The original family also varies over several tame places instead of increasing a power of one tower prime. Even a qualifying valuation equality outside finitely many tower characters would need an actual bound for exceptions or the chosen finite character. [Literature matrix](cm-nonvanishing-applicability-matrix.md)

## Fourier inversion at the actual modulus

For each fixed tame modulus \(Q\) the normalized values are evaluations of a finite measure on a \(U(1)\) class quotient. The coefficients at \(z\ge2\) come from Gram pairings of theta point kernels. At \(z=1\) a rank-two determinant period is squared. Orthogonality gives the inverse Fourier transform with divisor \(|G_Q|\). If \(|G_Q|\) is a unit, the least depth of the values is the least depth of the coefficients. The chosen modulus being prime to \(\ell\) does not imply this unit condition. The class quotient includes residue unit orders.

To ask about selected characters, first project the measure onto those characters. To ask for simultaneous unit values for several pairs, first take their product at each character, using convolution on the coefficient side. Applying inversion to the unprojected measure could find only the trivial character, even if admissibility excludes it. Convolution can cancel even if each input has unit coefficients. Thus the criterion points to a specific new estimate, the minimum depth of a projected product. The known integral-measure proof gives no independent sharpness witness for that estimate. [Measure and Fourier arguments](round102-paired-nonvanishing-compression.md#3-finite-measures-at-fixed-conductor)

The test forms at \(\iota\) and its conjugate use the same \(\eta\) because their two pairings are combined through the projection to its one lift line. The forms can differ. If a proof estimates the real normalized value \(A_\eta/c\) itself, its two valuations at these gauges agree automatically. For multiple critical pairs or a complex normalization, one still needs to justify simultaneous estimates for the required fixed selector.

## The remaining determinant

For the actual good lift, the exchange comparison gives
\[
  Z_j(1)/Z_j(\eta)=(\Delta_\eta/\Delta_1)\rho_\eta^{-d_T},
\]
where \(\rho_\eta\) is a product of CM ratios and explicit conductor factors, and \(\Delta_\eta\) is the compression determinant of the scaled gluing comparison operator. Control of \(\rho_\eta\) leaves a separate estimate for \(\Delta_\eta/\Delta_1\). At finite places it suffices to show the cleared compression preserves the original integral good image. The pinned carrying determinant then bounds it once. At infinity the original bound concerns all conjugates of the untwisted \(\Delta_1\). Proving these facts independently of the frame is the remaining higher-rank problem. The two tracks currently specify replacement tests. The original proof and its assembly continue to supply the required estimates. [Compression audit](independent-compression-bound-audit.md)
