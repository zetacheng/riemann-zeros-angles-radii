# Where our work sits in the original proof

Date: 5 December 2026. Source: the pinned upstream `leanprover-community/riemann-hypothesis@5b395ffb49b628e2f373f664a8160f4fbfb7e88c`, read from its `README.md`, `GUIDE.md`, `INDEX.md`, the file heads, and the import and usage of the declarations named below. Upstream names omit the prefix `New.`. This note changes no result. Its purpose is to place the Prime Gearbox and Rounds 124–139 in the chain of the original proof (Alpöge, 20 November 2026), as the first step towards using the Gearbox to explain it.

## 1. The spine of the original proof

`Main.lean` derives `riemannHypothesis` from `grh` (no Dirichlet L-function vanishes in `re s > 1/2`). The last steps (`INDEX.md`, "The last step") are:

```
riemannHypothesis
  ← grh                                   Reduction/OneSidedBound
  ← one-sided bound on the prime remainder (eventually_primeRemainder_le_mul_rpow)
      + LFunction_ne_zero_of_primeRemainder_le   Reduction/Zeros/Criterion
  ← star_inequality                       Reduction/MainInequality
        mainAmount ≤ (V + 2δ)/dim ≤ mainAmount − (n/dim)·m·rem
  ← Theorem A  (short forms, small index δ)    Reduction/ShortAndEnough
    Theorem B  (enough forms)                  Reduction/ShortAndEnough
    Theorem C  (covolume + 2·index ≥ main)      Determinant/Twist/LongForms
```

The main amount cancels, and what is left bounds the remainder `rem` of the prime sum. A one-sided bound on that remainder, for every prime `d` in the prescribed class, gives the zero-free half-plane.

## 2. Where the prime sums enter: p-adic divisibility of theta jets

The prime sum is `∑ Λ(ν)(1 − χ_K(ν))(y/ν − κ)₊` (`D.primeSum`). Its part at `p`, divided by `2 log p`, is the local prime sum `S_p` (`localPrimeSum`, in `UpperBound/Size/ShortColumns`). The gain at `p` is built from these:

```
gain = m · ( ∑_{τ ∈ a-places} S_p(a, τ) + k · S_p^total ).
```

The gain is the exponent of `p` that the composite lift is asked to be divisible by. The upstream folder title for this part is "Derivatives that count primes". The argument needs both directions:

| Direction | Chain (upstream files) | Role |
|---|---|---|
| **Divisibility at least the gain** (upper-bound branch) | `Derivatives/Divisibility/Count` (`norm_jet_minorProd_le_of_isChargeExponent`) → `Derivatives/Vacuum/Divisibility` (`norm_jet_jetSeries_le_one`, standard data) → `UpperBound/Kernels/ThetaLiftGauge` and `UpperBound/Divisibility/JetExponent` (`le_divisibilityBound`: divisibility ≥ gain, apart from collisions) → `UpperBound/Divisibility/LocalDivisibility` (`exists_colengthDvd_gaugeLe_compositeLift`) → Theorem A(b) in `Reduction/ShortAndEnough` | Integral forms have small index `δ`. |
| **Divisibility attained** (lower-bound branch) | `Derivatives/Sharpness/BoundAttained` (`exists_rpow_neg_localPrimeSumTotal_le_norm_coeff`: some coefficient has valuation at most `S_p + v(t)`) → `OneLift/HeckeValues/TwistedValueHeights` | The forced divisibility is not exceeded. |
| **Galois conjugates of jets** | `UpperBound/Kernels/JetConjugatesAndBounds` (`exists_isJetConjugation`) → `OneLift/HeckeValues/CharacterLift` | Conjugate lifts are multiples of each other, used for the heights of Hecke values. |

So the mechanism that turns primes into geometry is that the `p`-adic valuation of derivatives of CM theta series is the local prime sum `S_p`: at least `S_p` by the Count argument, and at most `S_p` by sharpness.

## 3. Where Rounds 124–139 sit

| Our object | Upstream place | Branch |
|---|---|---|
| Count bound, `γ_p = 1/(p−1) − ρ`, `L_det`, chain rule | `Derivatives/Divisibility/Count` | divisibility ≥ gain |
| Standard data = integral span of signed vacuum translates; jet integrality | `Derivatives/Vacuum/Divisibility`, `IntegralVacuum` | divisibility ≥ gain |
| Level IV, Round 136D unit theorems (formalized, PRs #37–#41) | `UpperBound/Kernels/JetConjugatesAndBounds` | Galois conjugates |
| Round 138/139 joint image, tensor law (PR #44) | box product of standard data under `Count`'s charged chart | divisibility ≥ gain |
| M3 / "strict Count improvement" | would raise the lower bound in `Count` | not needed by the original proof |

Two consequences:

1. All of our formal results sit in the jet-divisibility layer, two or three steps below Theorem A. None sits on the analytic side: second moment, Bessel functions, exchange identity, congruences or Selmer groups.
2. `BoundAttained` shows that the divisibility the proof uses is sharp: some coefficient attains `S_p` up to a controlled `v(t)`. Up to the error terms of both statements, a strict improvement of `Count` on the coefficients that `BoundAttained` reaches would contradict sharpness. So any M3 gain could only concern other families or refined data, not the forced divisibility itself. This matches the direction of Round 139, where the literal Count box lies below the jet-integrality bound.

## 4. What the Prime Gearbox can explain

The dictionary is exact at the level of relations. Each line names the upstream declaration.

| Gearbox | Upstream | Status |
|---|---|---|
| translation gear `U_b` | `finHeisenbergOp x` on `𝒮 V` | standard data = span of `U_b`(vacuum), `x` integral above `p` |
| scaling gear `M_a` | `ω(1, scalarFin u)` | — |
| `M_a U_b = U_{ab} M_a` | `omega_finHeisenbergOp` | used in `VacuumUnit.lean` |
| Galois gear ratio `b` | `IsJetConjugation.map_apply_finVec`: `σ(f(x)) = (Lf)(b x)` | PRs #37, #39 |
| meshing two gears into a two-row gear | `box_signed`: `U_x ⊠ U_y = U_{join x y}` | PR #44 |
| CRT synchronization over primes | the gain and gauge are computed one prime `p` at a time, `LocalDivisibility` | Rounds 131, 134 |
| **multiplicative gear `τ ↦ −p^e τ` on `(ℤ/q₁)ˣ`** | the partner `−p^e τ` of a place (`Parameters.partner`), the coupling series `Γ_e = ∑ z_{τ,c}^{p^e} z_{−p^e τ, c}` in `Count`, and the collisions `(τ, e)` with `τ` and `−p^e τ` both a-places in `JetExponent` | not yet developed |

The last row is the most promising one for explanation. The infinite places of `E` are read in `(ℤ/q₁)ˣ`, and the prime `p` acts on them by multiplication by `−p^e`. Divisibility is lost exactly at collisions, that is, when the gear `−p^e` carries an a-place to an a-place. This is a finite, drawable gear action, and it is the combinatorial input that decides how much of the gain `S_p` the composite lift keeps. The b-places of `GUIDE.md` are chosen sparse (after Behrend): for primes `ℓ ≤ kt` and `0 < i < j < l₀`, no `σ`, `±ℓ^i σ` and `±ℓ^j σ` all lie among them. In gear language, no orbit of these gears meets the b-places three times.

What the Gearbox does not explain:
- the analytic layers: the second moment, Bessel functions, the exchange identity, congruences and Selmer groups;
- the valuation depth itself. A finite gear model shows which places collide, not how much `p`-adic valuation each box gains (`γ_p`). That gain is the content of the Count argument (Legendre's bound after a linear substitution).

## 5. Suggested next steps

1. **Collision gear.** Develop the gear `τ ↦ −p^e τ` on `(ℤ/q₁)ˣ` with a-places and b-places marked. Compute and draw collisions for small admissible `q₁`, and state the formal correspondence with `partner`, `coupling`, `partnerExponents` and `le_divisibilityBound`.
2. **Formal dictionary.** Add a `lean-upstream` file that proves each row of the table in §4 as an equality between the Gearbox operation and the upstream declaration.
3. **Explanatory visual.** Show primes as gears on the circle of places, then collisions, then the divisibility kept, then the prime sum. Do this only after steps 1–2, so that every picture is backed by a declaration.
