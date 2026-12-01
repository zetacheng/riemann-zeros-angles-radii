# Fourier selection and the upstream certificate

## Exact local tests

Let (G) be finite abelian and the local field contain its character values. Write (F(eta)=sum_aeta(a)C(a)), (d_C=min_a v_p(C(a))), (d_F=min_eta v_p(F(eta))), with (v_p(0)=+infty). Roots of unity are units, so the forward transform gives (d_Fge d_C). Inversion gives ( |G| C(a)=sum_eta eta(a)^{-1} F(eta)), hence (d_C+v_p(|G|)ge d_F). The all-zero vector is handled separately. This proves equality when (p
mid|G|). Any common nonzero scalar shifts both depths by its own valuation.

If (C(a)=pi^d U(a)), apply the same transform to (U) and reduce. A unit among the outputs is exactly a nonzero reduced output. Equivalently at least one additive residue character is nontrivial on at least one Fourier output, since the additive dual separates points. Multiplicative characters act on the summands before addition. Additive characters test the resulting local sum.

For an allowed subset (mathcal T), this condition is exactly (M_{mathcal T}ar U
e0). For (p
mid|G|), the rows of any subset are independent and the kernel has dimension (|G|-|mathcal T|). Its complementary spectral projection is given by ordinary Fourier inversion restricted to (mathcal T). For (pmid |G|), all characters reduce to their prime-to-(p) parts, because a root of (p)-power order in characteristic (p) is 1. The rank after reduction counts the distinct prime-to-(p) characters represented in (mathcal T), by orthogonality on the prime-to-(p) quotient. Inversion can cost (v_p(|G|)) and mod-(p) rank gives no upper valuation bound beyond a unit test. Power maps may produce duplicate rows, put rows into the kernel test for an excluded frequency, or send a nontrivial character to the trivial one.

With several vectors and power indices, the correct test is the intersection of all their good sets after pullback by the power maps and transport of the local embeddings. A sufficient finite counting condition is that the sum of the bad-set cardinalities be smaller than (|mathcal T|). No independence assertion is needed. A proof that each set is nonempty gives no such intersection.

## Falsification

| Test | Exact result and scope |
|---|---|
| One circle at residue degree two | A single coordinate on (mathbb F_9^+simeq(mathbb Z/3)^2) misses the other axis. Every single character has nonzero kernel. |
| Full versus allowed | At odd (p), (C=(1,1)) on (C_2) has transform ((2,0)), so only the trivial character is a unit. The Gaussian weight-4 example gives a separate obstruction with actual CM data. |
| Separate versus simultaneous | (C_2) vectors ((1,1)) and ((1,-1)) have disjoint good sets at odd (p). |
| Rank after reduction | The same (C_2) Fourier matrix has determinant (-2), and rank one modulo 2. |
| Inversion loss | On (C_p), all coefficients 1 give only (F(1)=p) nonzero. The loss is (v_p(p)=1), so the general bound is sharp. |
| Conductor cap | The actual (-7, p=5, n=12) model has minimum (9/4) at (q=11) and 2 at (q=23). A bound (qle11) cannot buy the improvement in this tested family. The experiment does not compare 23 with the upstream budget. |
| Return depth gives no upper bound | The integer (p^a) returns through depth (a) for every (age0). The characterization alone puts no bound on (a). |
| Analytic floor obstruction | The partner-free Dirichlet series has an extra (zeta(s)), as computed below. |

## The actual selector and direction budget

At a single local map (iota), the upstream selector chooses a twist satisfying simultaneous conditions for all specified pairs and powers. The inverse height argument tests (iota) and (iotacircmathrm{conj}) with the same selected twist; the witness forms may differ. The twist chosen at a different (iota) need not be identical. Round 102's normalized real ratio has equal valuations at the conjugate gauges for fixed twist. This equality does not identify the separate complex test pairings. The fixed main pair and step use one multiplier across the selected twist family. Their aggregate uses the respective multipliers. [FitTwistsExist](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Congruences/FitTwistsExist.lean#L485-L550) · [Inverse-height reconstruction](round102-paired-nonvanishing-compression.md)

At main pairs, using the Round 102 notation, the normalized local target is
[
 v_iota(A_{eta_iota}/c)le
 eta_p/log p+2,mathrm{twistError}(p,D)+2S_p.
]
The early notation (D) here is the upstream data, not the model group order. The common archimedean bound is (log|sigma(c/A_1)|le3B-J) for every complex conjugate, where (B=fa(log b)^3/(mk)), (J=sum_sigmamathrm{jetSize}(kappa_sigma)), and (P_*) is the corresponding prime main amount. The finite terms and archimedean bound combine in the certificate (6B-mathrm{directionAmount}=6B-J+P_*), which is negative in the prescribed regime. The individual selected bounds have the (2S_p) term, and the passage to the displayed aggregate budget uses the upstream prime estimate, rather than dropping that factor. Model Fourier normalization gives a common formula per modulus and weight, but no such algebraic multiplier and all-conjugate bound. The local selector has no replacement for the upstream projection step. [TwistedValueHeights](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/OneLift/HeckeValues/TwistedValueHeights.lean#L1010-L1108) · [Round 102 magnitude and sign audit](round102-paired-nonvanishing-compression.md)

Conductor dilation contributes signed archimedean log modulus (-	frac n2log q) in each model, and possible Gauss factors have modulus (q^{1/2}). Inverse Fourier denominators cost (v_p(D)) at a comparison prime. The JSON and text reports calculate (sum_{pin P}max(0,E_p)log p) as rational coefficients of the logs, with missing search cells exposed and paired minima evaluated for the same character within each prime. These are local-model sums. They give neither the arithmetic of a single (c) across places nor the corresponding bound at every complex embedding of its field.

## Partner subtraction and the Mellin test

The pinned local contribution is
[
s_p(y,sigma)=sum_{ege1}rac{1-chi_K(p^e)}2
  left(y/p^e-kappa(mathrm{placeOfInt}(-p^e)sigma)ight)_+,
quad S_p=sum_{sigma}s_p(kappa_sigma,sigma).
]
At split primes the coefficient vanishes. At inert primes only odd (e) contributes. At ramified primes the coefficient is (1/2). The action is multiplication on the chosen-place torsor for a coprime index, with the default identity when the index is not invertible. The permutation acts linearly on the place-indexed data, and Fourier characters can diagonalize a translation on the torsor. The positive part depends on both weights and does not follow from the return or the translation identity. [ShortColumns](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/ShortColumns.lean#L79-L97) · [FieldsAndPlaces](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/Reduction/Data/FieldsAndPlaces.lean#L254-L272)

For the partner-free statistic at integer (n), use (lfloor n/jfloor-lfloor(n-1)/jfloor=mathbf 1_{jmid n}). The Dirichlet series of the first difference is the convolution of (1) with (Lambda(j)(1-chi_K(j))/2). For (Re s>1) it is
[
 rac{zeta(s)}2left(-rac{zeta'(s)}{zeta(s)}
              +rac{L'(s,chi_K)}{L(s,chi_K)}ight).
]
The displayed (zeta(s)) cancels potential log-derivative poles at its zeros, including common zeros with (L). Replacing the floor with a circle return count leaves this Dirichlet series unchanged. The pinned ramp's prime-power-to-remainder estimate is a separate step. This model remains at Chebyshev level. [Upstream Estimates](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Size/Estimates.lean) · [Round 103 analytic check](round103-hurwitz-sharpness-audit.md)
