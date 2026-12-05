# Round 140 · Exact pinned-family tests and coefficient status

## Parameter and orbit computations

The [reproducible exact script](../scripts/round140_collision_residue.py) uses trial division and Euler's criterion in both conventions \((-d/p)=(p/d)\). This checks the pinned `chiK` value, primality, \(p\nmid dq_0q_1\), and the `Parameters` requirements \(18480\mid q_0\), \(q_0\mid 2(d+1)\), \(q_0\nmid d+1\). The source local comparison is at `standardData V 1` and the pinned \(J=P.\mathrm{jetScale}(s)\). The script sets \(q_1=q_0\,3^{\lfloor\log_3 s\rfloor+5}2^s\) using the natural log convention at zero. These conditions verify the local parameters of the rank-one family. They do not exhibit global `Data` satisfying all size and cutoff conditions in the original prime-sum argument. The collision columns refer to \(S=\varnothing\) and apply if the indicated a-places occur in such a global datum and the exponent is in the working cutoff. They do not classify exceptional primes without the lift count \(m\) and its cutoff. [Pinned parameter and tower definitions](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/FieldsAndPlaces.lean#L68-L149) · [Pinned exceptional and collision predicates](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L123-L151)

For \(d=230999,\ s=1\), \(q_1=8981280\) and there are 1,866,240 places. Start at the identity label among the a-places for a possible collision. Columns \(o_0,o_1\) are the orders of \(-p\) modulo the respective moduli. The full step is the partner for \(e=o_0\), and \(j\) gives that step as \((p^2)^j\bmod q_1\) when it belongs to the relative decomposition group. Bracketed entries describe only modular arithmetic for split candidates.

| \(p\) | \(\chi_K(p)\) | \(o_0\) | \(o_1\) | Full step label | Order of full step | \(j\) |
|---:|---:|---:|---:|---:|---:|---:|
| 13 | −1 | 20 | 9720 | — | — | — |
| 17 | −1 | 60 | 1620 | — | — | — |
| 19 | −1 | 60 | 3240 | — | — | — |
| 479 | −1 | 15 | 1215 | 887041 | 81 | 615 |
| 5519 | −1 | 15 | 2430 | 3714481 | 162 | outside |
| 10559 | +1 | 3 | 243 | [8094241] | [81] | [123] |
| 10799 | −1 | 15 | 270 | 6486481 | 18 | outside |
| 12239 | −1 | 15 | 810 | 3160081 | 54 | outside |
| 14159 | −1 | 15 | 2430 | 4712401 | 162 | outside |
| 17519 | +1 | 15 | 2430 | [5599441] | [162] | [outside] |
| 18959 | −1 | 15 | 2430 | 3270961 | 162 | outside |

Thus 13, 17 and 19 are admissible inert noncollision controls, with radius valuations \(1/168,1/288,1/360\). Five of the six inert collision candidates at this discriminant have no fixed-place compatible lift of the odd gear. The valid same-place example \(p=479\) uses exponent \(j=615\) of relative arithmetic Frobenius. One round of the collision step returns the reduced tooth and moves the full label. Neither inversion nor the \(p\)-power relative gear is in the fixed-place group for any row of this table. For all inert rows the exact radius is \(1/(p^2-1)\), printed as a rational by the script.

A smaller choice \(d=46199,\ s=0\) has \(q_1=4490640\) and 933,120 places. It is the first prime in the required \(d\)-progression with \(10559\) inert. At \(10559\) the first reduced collision is at \(3\), the step is \(3603601\), it has full order 81, and it is \((10559^2)^{123}\bmod q_1\). The radius valuation is \(1/111492480\). At \(d=9239,\ s=0,\ p=479\) the smaller family gives an inert order-15 example with full step \(887041\), order 81 and \(j=615\). These smaller choices satisfy the actual local parameter definitions, unlike arbitrary convenient small CM discriminants.

## Actual coefficient extraction boundary

In each inert case a concrete low-order proposal is \(a_0\) and \(a_{e_1}\), using the identity place, with the latter transported to \(a_{e_{g^{o_0}}}\) where there is a compatible lift. These candidate tests have place profiles zero and one at the indicated label, before combining into a degree-one two-row chart. They are distinct from the existential \((\alpha,\beta)\) fixed in Round 139. No primality or orbit computation identifies those existential indices or proves rank for these proposed ones. One can start with the actual admitted generators \(I\) and \(H(x)I\) for \(x=\mathrm{finiteImage}(1/2)\) in the singleton column. The shifts are integral above each odd \(p\) by construction. If this pair gives zero, the family also permits all finite-adelic shifts integral above \(p\); the existence proof in Round 138 uses auxiliary supported shifts with a nontrivial commutator to select independent jets, without identifying low-order coefficients.

For either shift the pinned `IsVacuumExpansion` and `exists_jetSeries_map_eq_thetaProd_pow_mul` give a finite presentation whose weights \(w_t(x)\) include the Heisenberg phase, whose normalized line coefficients are \(\ell_{ti,\tau}(x)\), and whose translated one-curve series are \(T_{ti,x}\). Write
\[
 C_x=\sum_t w_t(x)\prod_i T_{ti,x}(0),\qquad
 D_{x,\tau}=\sum_t w_t(x)\sum_i\ell_{ti,\tau}(x)T_{ti,x}'(0)\prod_{j\ne i}T_{tj,x}(0).
\]
These are the actual constant and first derivative formulas. In the pinned scale the factorial weights here are \(0!=1!=1\). The physical coefficients \(C_x,D_{x,\tau}\) are integral at the selected inert prime, as proved by the pinned derivative theorem. For two shifts \(x,y\), computing the candidate minor requires \(C_xD_{y,\tau}-C_yD_{x,\tau}\). This symbolic recipe uses no inverse of a possibly vanishing theta constant. For any given fixed pair of indices one may remove the common nonzero vacuum scalar and each degree's fixed jet normalization in fractional units when comparing strictness: if the two coordinates are multiplied by \(s_\alpha,s_\beta\), both the minor and scalar product ideals are multiplied by \(s_\alpha s_\beta\). Absolute valuations still require these scalars. Removing them exposes the missing translated theta values and weighted sums, rather than producing a residue rank calculation.

Neither the available pin nor the archived computations provide the compatible explicit vacuum evaluation weights and first derivatives of the actual translates at these shifts, or sharp projection minima over the signed generators. The finite average used in the source existence proof involves \((q_1^2)^{|\Phi|}\) indices in rank one, including in the smaller trials. The arithmetic tests therefore certify the parameter and orbit columns only. No numeric \(C_x,D_{x,\tau}\), residue vector, attained minimum or minor valuation is reported for the pinned family. The next smallest exact input would be independently certified low-order weighted sums on enough actual signed translates, together with projection bounds to identify their depths relative to the entire module. Two columns with nonzero divided minor at actual minima would settle equality. A strict inequality requires a uniform relation or cut on all generators. [Exact pinned coefficient recipe and missing inputs](round139-coefficient-minors.md)

The rational Weil argument constructs a different, parity-separated actual pair with ideal equality at the admissible collision prime \(479\), without evaluating its coefficients. For the specific candidate first derivatives at distinct places the primitive cyclotomic rotation separates characters, but the nonvanishing of those low-degree coefficients is still open here. [Actual parity-separated family](round140-rational-weil-separation.md)

The script's finite-field checks are separate falsification controls. The pinned rank-12 `BoundAttained` result concerns one weighted coefficient of a particular indicator datum, with its own degree range, vacuum normalization and error. It does not estimate a rank-one two-column minor at either of the selected levels or align projection minima. [Pinned bound-attainment scope](original-proof-dependency-map.md#2-where-the-prime-sums-enter-p-adic-divisibility-of-theta-jets)
