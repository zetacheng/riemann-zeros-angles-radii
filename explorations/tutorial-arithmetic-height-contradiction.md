# How the arithmetic height contradiction works

## Start with the quantity that is compared

Fix a main critical pair and a step of the lift. The ratio \(R_\eta=A_\eta/A_1\) is a ratio of algebraically normalized CM \(L\)-values. The value \(A_\eta\) includes the squared norm of a specific theta lift, divided by a power of the tame conductor norm, then multiplied by an integer clearing factor. At each rational prime and local embedding the proof chooses an admissible twist. The choices may differ from place to place.

A signed family-height bound concerns one shared multiplier \(H\) and the local values \(H/R_\eta\). It bounds \(|\sigma H|\) at every complex conjugate, and separately bounds the local denominators of \(H/R_\eta\) at the selected twists. This is why the negative sign of the budget is possible. Absolute Weil height is a different quantity and remains nonnegative. [Exact object and height predicate](upstream-height-certificate-reconstruction.md)

## Follow the four factors

Use a fixed untwisted squared norm \(w_0\), two tests \(X,X'\) at the comparison gauge and its conjugate, and an auxiliary flat ratio \(\rho\). The two tests use the same twist. Their mixed pairing divided by the squared norm of the twisted lift is the paired line projection. In the reciprocal ratio \(\rho^{-2}\) cancels with the numerator \(\rho^2\) in the inverse pairing. A conductor factor has norm \(1\) at the comparison prime. The four height bounds therefore add as
\[
 (B-J)+B+2x_1+(2B+P_*).
\]
Using \(x_1\le B\) yields \(6B-J+P_*\). Retaining the intermediate estimates gives a smaller positive allowance while retaining the original arguments. A bound on the archimedean size of \(H=c/A_1\) cannot be used as a bound on \(c\) itself. [Ledger and refinement](height-budget-cost-ledger.md)

The test multiplier \(c_0\) combines a Sharpness term (level, integral vacuum and a factorial reserve), the untwisted auxiliary value used to normalize the twisted block, and a geometric mean from the allowed Fourier character factorizations. Each factor comes from a specific step. The geometric mean gives existence of a product with good valuation, with no equality required for the candidate chosen at a particular gauge. [Multiplier decomposition](common-multiplier-decomposition.md)

## Separate the two prime calculations

The direction deficit \(J-P_*\) compares a factorial-and-period jet size with the local partner-weighted prime ramps. Legendre's formula gives integer factorial depths, whereas the ramps give rational terms whose denominator can carry powers of the comparison prime. The exact finite coefficients of the difference can be negative in inert models. The sum, including its period and modulus, is large and positive for all admissible data. This follows from scale inequalities and does not test a zeta zero. [Local coefficients and magnitude](arithmetic-direction-deficit.md)

The eventual zero test uses a different quantity, the long-order residue-class prime remainder. Forward and inverse volume estimates have opposite main amounts built from \(J-P_*\); these cancel when assembled. The remainder survives and is bounded from one side. The Mellin and pole argument then excludes off-line zeros using that bound.

## Apply the product formula to one global element

Take the reciprocal volume estimates at the very same twist at each gauge. Their product family is identically \(1\). The shared witness of this **combined** family is a single nonzero algebraic number. Apply the product formula to its rational field norm and divide by the field degree. This makes the combined signed upper allowance nonnegative and is how the bound on the surviving remainder is obtained. Applying the product formula directly to the varying inverse ratios would omit this essential step. [Combined comparison](upstream-height-certificate-reconstruction.md)

The same product formula shows that a multiplier whose conjugates are all much smaller than one must carry finite denominator cost. This is a necessary lower bound on the relative witness. It does not establish optimality of the constituent Sharpness multiplier or replace the analytic and automorphic comparisons. [Necessary costs](common-multiplier-lower-bound.md)
