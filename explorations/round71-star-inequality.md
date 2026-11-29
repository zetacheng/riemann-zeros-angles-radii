# Round 71 — The main inequality `star_inequality`, read from the source

*Written by Claude (Anthropic, Claude Opus 5.5) at the request of Zeta Hoi-Ho Cheng, 29 November 2026. Every statement below was read from the Lean source at the pinned commit, not from docstrings alone; where only a docstring was read, this is said.*

**Source.** `leanprover-community/riemann-hypothesis`, branch `main`, commit `5b395ffb49b628e2f373f664a8160f4fbfb7e88c` (the readable edition; see `RESEARCH_MAP.md`). Paths are relative to `src/`. **Baseline of our own work:** v25 at `9642a41`, whose Part VI contains the ledger. The manuscript is not modified in this round.

**Provenance labels.** **(L)** is established in the Lean proof; **(O)** we established independently earlier; **(I)** is our physical or geometric interpretation.

## 1. The statement

`New/Reduction/MainInequality.lean`:

```lean
theorem star_inequality {P : Parameters} (D : Data P) :
    D.m * D.totalRemainder ≤ D.f * D.a * D.logB ^ 5
```

(L) The only hypothesis is a value `D` of admissible data over parameters `P`. `P` consists of a modulus `q₀` divisible by `18480` and a prime `d ≡ q₀/2 − 1 (mod q₀)`. `D` carries scales `x, x₁, b` with `(log b)^100 ≤ x`, `x^{10⁶} ≤ x₁`, `x₁^{10⁶} ≤ b` and `log log b ≥ 10¹² · P.constantBound`, together with the other data listed in §6. The conclusion is a **one-sided upper bound**: the prime remainder, multiplied by the number `m` of theta lifts, is at most `f a log⁵ b`.

## 2. The quantities (definitions as written)

| Symbol | Lean name and file | Definition (L) |
|---|---|---|
| `m` | `D.m` | number of theta lifts in each chain; `m ∈ [√x, 2√x]` (`Data/Sizes`) |
| `f` | `D.f` | number of infinite places of the CM field `E = K(ζ_{q₁})`, `K = ℚ(√−d)`; `x¹¹ ≤ f ≤ x¹²` |
| `a` | `D.a` | `x·b`, the long order |
| `k`, `r` | `D.k`, `D.r` | ranks of source and target; `k = r + 1 − m`, `r ∈ [x⁵, 3x⁵]` |
| `s_∞(j)` | `jetSize j` (`Data/AdmissibleData`) | `log j! + j·log(M/Ω)`: the size of a derivative of order `j` |
| `s_fin(y,σ)` | `primeSum y σ` (same file) | `Σ_{1≤ν≤a} Λ_K(ν)·(y/ν − κ(−νσ))₊`, with `Λ_K(ν) = Λ(ν)(1 − χ_K(ν))` restricted to `ν ≡ 1 (mod q)` (`lambdaKResidueClass`): a ramp-smoothed, inert-weighted prime sum that "measures the guaranteed divisibility" of the derivative |
| `directionAmount` | same file | `Σ_{σ∈Φ} ( s_∞(κ(σ)) − s_fin(κ(σ), σ) )`, summed over all infinite places |
| `mainAmount` | `MainInequality`/`PrimeSums` | `m · k · directionAmount` |
| `mainPrimeSum` | `PrimeSums` | `a·(log a − (Σ_τ log κ(τ))/f + Re logDerivMean d 1 1)`: the expected value of `s_fin(a,τ)` |
| `totalRemainder` | `PrimeSums` | `Σ_{τ∈Φ_a} (s_fin(a,τ) − mainPrimeSum)` |
| `CovolumeLe y c` | `Lattices/TwistedLattice` | for **every** field automorphism `σ` of `ℂ`, `‖det Gram(σ Θ₁ y)‖ ≤ e^c`, the Gram matrix being rational |
| `IndexLe y δ` | same file | there are `e_l ≥ 0` with `Σ_l e_l log l ≤ δ` and, for every `ι : ℂ ≃ ℚ̄_l`, an `𝒪_ι`-matrix carrying `y` into the `ι`-integral vectors with loss `e_l` |
| `errorUnit` | `AdmissibleData` | `f a log³ b` |

(L) `totalRemainder_eq` (`PrimeSums`) rewrites the remainder through the smoothed weighted prime-sum remainders of Round 70:
`totalRemainder = a·( #Φ_b·(R_{q₀}(x) − R_{q₀}(x₁)) + #Φ_a·R₁(x₁) )`, where `R_q = primeRemainder d q`.

## 3. The proof, step by step (directions checked)

The proof of `star_inequality` is about 80 lines. Write `SE = f a log⁴ b` (`sizeError`), `IB = 10·log(1+2b²)·errorUnit` (`indexBudgetPerDim`) and `d = targetDim`.

1. **Theorem B** (`enough_forms`). There is a set `t` of translates with `#t · dim(src) ≤ 5 d log(1+2b²)` whose images `s𝔭(src)`, `s ∈ t`, span at least `(1 − 4/b²)·d` dimensions; also `d > 0`.
2. **Theorem A(a)** (`span_short_integralRamified_eq_top`). The source is spanned by forms `φ` that are integral at every `ι` and satisfy, for all `s ∈ chosenGL` and all `σ`,
   `‖Θ₁ s𝔭 φ‖²_σ ≤ exp( mainAmount − m·totalRemainder + SE )`.
   **The prime remainder enters here, with a minus sign, inside the size bound.**
3. Choose `n` independent images `y_1,…,y_n` of such short forms, with `n ≥ (1 − 4/b²)d`, and note `n ≤ d`.
4. **Hadamard** (`covolumeLe_of_normSqAt_le`): `CovolumeLe y (n · (mainAmount − m·rem + SE))`. This is an **upper** bound for the covolume.
5. **Theorem A(b)** (`indexLe_normalizedPoincare`) and the budget from step 1: `IndexLe y (d · IB)`. This is an **upper** bound for the index.
6. **Theorem C** (`integral_forms_long`), applied to the same family: `d·(mainAmount − 3·SE) ≤ c + 2δ`. This is a **lower** bound for covolume plus twice the index.
7. **Cancellation.** Combining 4–6, and using `n ≤ d` and `mainAmount ≥ 0` (`mainAmount_nonneg`, from `le_mainAmount : x⁴ f a ≤ mainAmount`):
   `n · m · rem ≤ d · (4·SE + 2·IB)`.
   The main amount appears as `d·main` on the lower side and as `n·main ≤ d·main` on the upper side, so it cancels exactly; only the deviation `m·rem` survives.
8. Since `d ≤ 2n` (from `4/b² ≤ 1/2`), `m·rem ≤ 2·(4SE + 2IB) ≤ f a log⁵ b` (`le_of_hasLogBound`).

We re-derived step 7 by hand. From `d·main − 3d·SE ≤ n·main − n·m·rem + n·SE + 2d·IB` we get `n·m·rem ≤ (n−d)·main + 3d·SE + n·SE + 2d·IB ≤ d(4SE + 2IB)`, which agrees with the code.

## 4. Inside Theorem C: where the main amount and the factor `m` come from

`New/Determinant/Twist/LongForms.lean` (L):

- `integral_forms_long_with_completion_cost`: for independent `y` with `IndexLe y δ` and `CovolumeLe y c`,
  `d·(mainAmount − SE − b) ≤ c + 2δ + (d − n)·(2x₁²b² + b)`.
  The family is completed to a basis by auxiliary forms; each of the `d − n` missing dimensions costs at most `2x₁²b² + b`, and this cost is absorbed by `n ≥ (1 − 4/b²)d`.
- The engine is `TwistedLattice.covolume_add_index_nonneg` (`Lattices`), "a twist for each prime". For a basis `y, z` and, for every prime `l` and `ι : ℂ ≃ ℚ̄_l`, an allowed twist `ξ_ι` with nonzero volume, scalars `γ_ι ≠ 0` making `γ_ι Θ_{ξ_ι} z_i` integral at `ι` and at `ῑ`, `z` short with bound `b_short`, `|γ_ι|^{−2}` of height `≤ b_denom` and `Z(1)/Z(ξ_ι)` of height `≤ b_volume`:
  `0 ≤ c + 2δ + n'·(b_short + b_denom) + b_volume`.
  This is a **product-formula inequality**: a nonzero algebraic quantity, the volume ratio, cannot be small at all places at once.
- The main amount enters through `b_volume`. The code (`LongForms`, lines 211–217) bounds the height of `∏_{j=1}^{m} Z_j(1)/Z_j(ξ_ι^j)`, a product over the **m single lifts**, using a per-lift height bound `d·(f a log⁴ b / m − k·directionAmount)` (docstring of the single-lift lemma; the product step was read in code). Multiplying over `j = 1,…,m` gives `d·(f a log⁴ b − mainAmount)`. **Each of the `m` lifts contributes the same arithmetic gain `k·directionAmount`; this is the origin of the factor `m` in `mainAmount = m·k·directionAmount`.**
- Supplied by: `Congruences/FitTwistsExist` (regular twists), `OneLift/LiftVolumeHeight` (single-lift ratios), `Determinant/Chain/NormOfChain` (factoring the long-chain ratio). We have not read these files' statements in this round.

## 5. From the main inequality to the zeros

`New/Reduction/OneSidedBound.lean` (L):

- `Data.primeRemainder_le`: `R_{q₀}(x) ≤ φ(q₀)·log⁶ b / m + |R_{q₀}(x₁)| + log b·|R₁(x₁)|`. The proof divides `star_inequality` by `m·a·#Φ_b` and uses `f = φ(q₀)·#Φ_a` and `#Φ_a ≤ #Φ_b·log b`.
- `eventually_exists_data_scales`: for every large integer `x` there are data with `log b ≤ 2x^δ`, `m ≥ √x` and `x^{δ/12} ≤ log x₁`. Then the prime number theorem gives `|R(x₁)| ≤ x^{−2}`, and `R_{q₀}(x) ≤ (64φ(q₀)+3)·x^{−1/2+6δ}`; for real `y` this becomes `(128φ(q₀)+32)·y^{−1/2+ε}` (`eventually_primeRemainder_le_mul_rpow`).
- Since `R_q(x)` is the smoothed sum divided by `x`, this is the one-sided bound `G ≤ C x^{1/2+ε}` for the weighted family. The criterion of Round 70 (`Zeros/Criterion`) then gives `grh`.

**The amplification is literally `1/m`.** The remainder per place is at most `log⁶ b/m`, and `m ≈ √x` puts the exponent at `−1/2`.

**Open, and important for the circle picture.** Nothing in `star_inequality` itself caps `m`. If data existed with `m ≥ x^{1/2+η}`, the same chain would give `G ≤ x^{1/2−η+o(1)}`, which contradicts Landau–Littlewood oscillation. So the constraints on admissible data (`Data/Existence`, `Data/Sizes`: `r ∈ [x⁵,3x⁵]`, `2^s = m²²`, `log N ∈ [m log b, 30 m log b]`, the gap `Δ = 2r⁸`, and others) must force `m ≲ x^{1/2+o(1)}`. Which constraint does this was not determined in this round. It is the place where "the best resolution lands exactly on the circle" (Part VI) should become a precise statement.

## 6. The error table, checked against the code

| Source | Where | Amount per dimension (code) |
|---|---|---|
| size | Theorem A(a) | `SE = f a log⁴ b` (once, from the norm bound) |
| index | Theorems A(b) and B | `2·IB = 20·log(1+2b²)·f a log³ b` (the index is counted twice, for the two Gram variables) |
| covolume | Theorem C | `3·SE` |
| total | `star_inequality` | `m·rem ≤ 2(4SE + 2IB) ≤ f a log⁵ b` |

This agrees with the table in the file header. The main amount itself is at least `x⁴ f a`, so it is enormous compared with every error, and it cancels exactly.

## 7. Comparison with the ledger of Part VI (v25)

| Ledger, Part VI | `star_inequality` | Kind |
|---|---|---|
| Auxiliary object: one integer `A` (Chebyshev's `C(2n,n)`) | a family `y` of `n ≥ (1−4/b²)d` independent target forms in a twisted lattice of rank `d`; its Gram determinant | (L) structure, (I) correspondence |
| Size at infinity, `log|A|_∞` | `CovolumeLe`: `log|det Gram|` at **every** automorphism `σ` of `ℂ` | (L) |
| Independent size bound (`C(2n,n) ≤ 4ⁿ`) | Theorem A(a) plus Hadamard. The norm bound is computed from `jetSize = log j! + j log(M/Ω)`, a Gaussian-type size of derivatives that does not know the primes, minus the guaranteed divisibility | (L) |
| Divisibility at the primes, `Σ v_p log p` | `primeSum` subtracted inside `directionAmount` (guaranteed divisibility of the derivatives), and the **actual** primes entering through `−m·rem` in the norm bound | (L) |
| Departure from integrality (denominators) | `IndexLe`: `Σ e_l log l`, a measured loss | (L) |
| Product formula: "a nonzero integer has `|N| ≥ 1`" | Theorem C via `covolume_add_index_nonneg`: integral forms cannot all be short, so `c + 2δ ≥ d·(main − errors)` | (L) |
| Precondition: the object is nonzero | Theorem B (`enough_forms`): rank at least `(1−4/b²)d`, plus linear independence | (L) |
| Precondition: surplus beats losses | the error table of §6 against the factor `m` | (L) |
| Multiplicity `M` (Stepanov), or crowding | `m` single lifts, each contributing `k·directionAmount` to the volume-ratio height; final error `1/m` | (L), with the correspondence (I) |
| Resolution lands on the circle; `ε → 0` | `m ∈ [√x, 2√x]` gives `−1/2 + 6δ`, with `δ → 0`; the cap on `m` is not yet located (§5) | (L) for the exponent; (I) and open for the cap |
| "Radial momentum difference", "closed system" | `m·rem`: the only term left after the exact cancellation of `d·main` between an upper and a lower bound for the same quantity | (I) |

**Two corrections to Part VI that the source suggests.** (i) The prime excess does not enter as excess divisibility weighed against capacity; it enters the **size** bound with a minus sign. Too many primes make the normalised forms too **short**, and Theorem C says integral forms cannot all be short. The logic is the same, but the sides are arranged differently from the Chebyshev picture. (ii) Part VI says the ledger is first order. In the source the measured quantity is a Gram determinant, a product of squared norms, yet it enters only through its **logarithm**, so the ledger is linear in log-sizes. This is consistent with Part VI, but "first order" should mean linear in logarithms of norms, not "not a square".

## 8. Is the index-corrected covolume the global capacity we were looking for?

**Answer: not by itself.** The index-corrected covolume `c + 2δ` is the ledger's **measured total**, the analogue of `log|A|` after the predicted divisibility has been divided out. It is squeezed between:

- **a floor from integrality** (Theorem C): `c + 2δ ≥ d·(mainAmount − 3SE)`, the lattice version of "a nonzero integer is at least 1";
- **a ceiling from size** (Theorem A(a) plus Hadamard, with A(b) for the index): `c + 2δ ≤ n·(mainAmount − m·rem + SE) + 2d·IB`.

The **capacity** in the sense of Part VI is the ceiling, and its independence from the primes is what Round 68's single integer lacked.

How it replaces Round 68's model `A` (O, I):

1. **Breaking the circularity.** In Round 68, after stripping the small primes, `log A = h(ϑ(2n) − ϑ(n)) + O(h² log n)`: the size **was** the prime sum, so a capacity bound for `A` was a prime-sum bound. In the source the ceiling comes from `jetSize`, sizes of derivatives with a Gaussian-type growth `log j!`, and the prime sums enter only as a subtracted term with a known expected value `mainPrimeSum`. The bulk, the main amount of size `≥ x⁴ f a`, cancels exactly between ceiling and floor, which are computed by different means. What remains is the deviation `rem` from the expected value, not the prime sum itself.
2. **Many directions instead of one number.** A rank-`d` family with `d ≈ x⁵`, measured at all `f ≥ x¹¹` archimedean places, replaces one integer at one place. Theorem B guarantees that the family nearly fills the space, which is the nonvanishing precondition in strong form.
3. **Denominators are paid, not removed.** Round 68 divided by a gcd to make `A` an integer. The source allows non-integral vectors and charges the index `δ` (twice) in the ledger.
4. **Multiplicity by repetition of a single lift.** The gain is per lift, `k·directionAmount`, and lifts compose `m` times, so the gain is linear in `m` while the errors are not multiplied by `m`. This is the "linear-cost multiplicity" of our step 4, now located exactly. Only the final `1/m` survives.

## 9. Three kinds of content

**(L) Established in the Lean proof (source-checked here):** `star_inequality` and its proof; the definitions in §2; Theorem A(a) and A(b), Theorem B, Theorem C and the completion-cost form; `covolume_add_index_nonneg`; Hadamard's bound; `le_mainAmount`, `mainAmount_nonneg`; `totalRemainder_eq`; `primeRemainder_le` and the passage to `grh`; the error amounts.

**(O) Ours, established independently earlier:** the one-sided smoothed criterion, global, in Lean (Round 69); its window form in writing; the weighted pole-preservation analysis (Round 70); the observation that a fixed power saving equals a zero-free half-plane (Rounds 60–61); the B4 reconstruction for a lemniscatic kernel (Round 66); the Round 68 analysis showing that stripping small primes makes a single-integer ledger circular.

**(I) Our interpretations:** the ledger and "closed system" (Part VI); "radial momentum difference"; the scale weighing radius without angles; multiplicity as crowding; "the best resolution lands on the circle". The source neither confirms nor uses these. They are consistent with it, with the corrections of §7.

## 10. Dependency graph

```
Statements.lean ── RiemannHypothesis (Mathlib)
        ▲
Main.lean ── grh ── New/Main (two lemmas)
        ▲
Reduction/OneSidedBound
  grh ◄─ eventually_primeRemainder_le_mul_rpow ◄─ eventually_primeRemainder_natCast_le
                                                    ◄─ Data.primeRemainder_le ◄─ star_inequality
                                                    ◄─ eventually_exists_data_scales ◄─ Data/Existence
                                                    ◄─ eventually_abs_primeRemainder_exp_le ◄─ PNT (Zeros/PrimeNumberTheorem)
  grh ◄─ Zeros/Criterion (good twist by zero density, order comparison; Round 70)

Reduction/MainInequality: star_inequality
  ├─ Theorem B  enough_forms                        (Reduction/ShortAndEnough ◄─ Spanning: second moment)
  ├─ Theorem A(a) span_short_integralRamified_eq_top (ShortAndEnough ◄─ UpperBound: kernels, seesaw,
  │                                                   divisibility and size of the composite lift;
  │                                                   Derivatives: theta derivatives, formal group)
  ├─ Hadamard  TwistedLattice.covolumeLe_of_normSqAt_le   (Lattices)
  ├─ Theorem A(b) indexLe_normalizedPoincare         (ShortAndEnough ◄─ integrality of the normalized Poincaré map)
  ├─ Theorem C  integral_forms_long                  (Determinant/Twist/LongForms)
  │     ├─ integral_forms_long_with_completion_cost
  │     ├─ TwistedLattice.covolume_add_index_nonneg  (product-formula inequality, a twist per prime)
  │     ├─ Congruences/FitTwistsExist                (regular twists)
  │     ├─ OneLift/LiftVolumeHeight                  (single-lift height: k·directionAmount per lift)
  │     └─ Determinant/Chain/NormOfChain             (factor the m-fold chain ratio)
  └─ mainAmount_nonneg ◄─ le_mainAmount              (Reduction/PrimeSums, Data/Sizes)
```

The edges from `star_inequality`, `integral_forms_long`, `primeRemainder_le` and `grh` were read in code. The edges into the folders `Spanning`, `UpperBound`, `Derivatives`, `Congruences`, `OneLift` and `Chain` follow `GUIDE.md` and the file headers, and their statements were not read in this round.

## 11. H0–H12 (Rubinstein v2 §III.11), retained, with the readable-edition counterparts

The first two columns and the Round 70 column are kept from Round 70. The new column names the readable-edition object that plays the role, **by name and role only**; this is not a line-by-line identification, and where none was identified it says so.

| Input | Role | Effect of Round 70 | Readable-edition counterpart (Round 71, tentative) |
|---|---|---|---|
| H0 | Sizes, densities, word supply | Finite Frobenius densities do not supply words or size bounds | `Data/Sizes`, `Data/Magnitudes`, `Data/Existence` (Behrend-type sets for the `b`-places) |
| H1 | Pairing size | Outside this round | Theorem A(a) (`span_short_integralRamified_eq_top`): the norm bound `exp(main − m·rem + SE)` |
| H2 | Level-prime correction | Finite Euler corrections preserve poles for fixed data | level primes `p₀, p₁`, level `N` (`Data/Existence`, `Data/LevelAndTwists`) |
| H3 | Word height comparison | Outside this round | not identified this round |
| H4 | Counts of forms and level prime | Outside this round | Theorem B inputs (`Spanning`); not checked |
| H5 | Initial lattice covolume | Outside this round | `TwistedLattice`, `CovolumeLe`; the completion cost in Theorem C |
| H6 | Integral pairing and glued lattice slopes | The support restriction is identified | `IndexLe`, `integralVectors`; Theorem A(b) |
| H7 | Prime gains and accumulated losses | The weighted ramp to be bounded is identified | "gains `Σ gain_l log l` against `log c_B`" in A(a), `primeSum`, `totalRemainder` |
| H8 | Mean-slope comparison | Outside this round | the comparison and cancellation step of `star_inequality` (§3, step 7) |
| H9 | Slope range | Outside this round | not identified this round |
| H10 | Projection loss | Outside this round | the projection `e₀` in `normalizedPoincare`; not checked |
| H11 | Positive surviving ranks | Outside this round | Theorem B (`enough_forms`): rank `≥ (1−4/b²)d` |
| H12 | Uniform arithmetic scale supply | Source quantifiers checked | `eventually_exists_data_scales`: data at every large `x` |

## 12. What was checked, and what comes next

**Checked in source:** every statement quoted in §§1–5, the definitions in §2, the inequality directions and the cancellation algebra.

**Read only in docstrings or headers:** the per-single-lift height bound (its product over `j` was read in code), the inner files of `Spanning`, `UpperBound`, `Derivatives`, `Congruences`, `OneLift` and `Chain`, and the identification of H rows.

**Not done:** we compiled nothing; the proof is certified by Lean, the comparator and nanoda according to the repository.

**Suggested next rounds.**
1. Locate which admissible-data constraint caps `m` at `x^{1/2+o(1)}` (§5). This would turn "resolution lands on the circle" into a statement about the source.
2. Read Theorem A(a) down to `jetSize`, to see why the ceiling is independent of the primes and where the actual divisibility `−m·rem` is proved (`Derivatives/Divisibility`).
3. Read the single-lift height (`OneLift/LiftVolumeHeight`), the "one block per lift" of step 4(a).
4. Only then ask whether the zero-circle picture and the closed arithmetic system give a more natural or more general frame.


## Round 72 follow-up

Round 71's dependency graph and H0–H12 identifications above record the state of that round. The follow-up reads the theorem bodies for the following cost paths.

- A(a): `gaugeLe_compositeLift_at_N` → `allowedLoss N` and `sum_allowedLoss_mul_log_le` → `log_invGainFactor_le` → `span_short_integralRamified_eq_top`.
- A(b): the same loss sum → `indexLe_of_mem_image_normalizedPoincare` → `indexLe_normalizedPoincare`. B's translate count converts the per-source index into a per-target budget.
- B: `abs_log_mainSecondMoment_div_identitySecondMoment_sub_le` → `mainSecondMoment_div_identitySecondMoment_mem_Icc` and the second-moment estimates → `isSpread_goodPoincare` → `enough_forms`. The surviving rank controls both the dimension ratio and completion cost.
- C: `sum_clearingBound_add_padicValNat_le` and the comparison determinant and Hecke-value bounds → `heightLe_liftDeterminant_ratio` → `exists_hasSmallRatios_heightLe_liftDeterminant_div` → `heightLe_chainDeterminant_one_div` → `integral_forms_long`.
- The three branches enter `star_inequality` on one family, then `Data.primeRemainder_le` provides the final normalization. Neither the capacity cutoff nor the weighted detection sign may be inferred from the scalar optimization alone.

| H input | Checked effect of $m$ on the readable-edition counterpart | Kind and exponent impact |
|---|---|---|
| H0 | `Data.m_mem` directly has both square-root bounds. `mul_rank_lt_two_pow` uses the lower bound to fund sparsity. `towerExp_le` and $k=r+1-m$ leave room above $1/2$. | Prescribed feasibility and a separate weaker lower scale in the scalar sparsity estimate. |
| H1 | `span_short_integralRamified_eq_top` consumes the level allowance. `sqrt_weylNormSq_jetMap_le` imports the upper bound for jet step size. | The allowed level loss affects the exponent. The Gaussian/jet input needs a new check for wider data. |
| H2 | `log_N_mem_Icc` gives $mL\le\log N\le30mL$. The lower bound on the chosen level cancels the archimedean long-jet term as specified in `mul_jetSize_sub_mainPrimeSum_sub_le`. | With level losses proportional to $m$, the cost in log units is quadratic. |
| H3 | The historical word-count condition links $k$ to $m^5(2N_R)x^\epsilon$. The readable comparison determinant has per-lift charge $3fmbL^2$. | Both affect exponent models. Their objects and parameters are distinct. |
| H4 | `abs_log_mainSecondMoment_div_identitySecondMoment_sub_le` displays $fm^2L$ against $fkL$. | Accumulated mass/degree error. At $k\asymp x^5$ this displayed comparison alone has wide slack. |
| H5 | `mul_completion_cost_le` charges the missing rank with $(2x_1^2b^2+b)$ per form. | Coupled to B, rather than to a hard bound on $m$. |
| H6 | `sum_clearingBound_add_padicValNat_le` compares $f(m/k)bL$ to $faL^3/(mk)$; A(b) also uses `allowedLoss`. | A budget requirement of order $m^2\ll xL^2$. |
| H7 | `gaugeLe_compositeLift_at_N`, `allowedLoss` and `sum_allowedLoss_mul_log_le` use the composite $2mfb\log N$ charge. | The harmonic allocation requires $m^2\le2xL\log x_1$. This affects the leading exponent in the retained budget. |
| H8 | `star_inequality` divides by $m$ after canceling a common main amount. The generalized algebra keeps A, C and index errors separate. | Amplification by $m$ after the rank ratio. No square-root condition is needed for this algebra. |
| H9 | The checked capacity comparison uses `covolume_add_index_nonneg` and explicit heights. | No new identification of a separate historical slope-range input was made. |
| H10 | The normalized Poincaré image and `heightLe_liftDeterminant_ratio` retain projection and comparison terms. | The comparison bound forces a square-root-scale budget. A sharp lower bound for the true projection/compression loss is open. |
| H11 | `enough_forms` and the completion step retain at least $(1-4/b^2)d_T$ dimensions. | Quantitative rank check at pinned data. No proof of its extension or of a new sharp cap on $m$. |
| H12 | `eventually_exists_data_scales` proves supply at original scales for every sufficiently large integer, and `eventually_primeRemainder_natCast_le` uses the lower square-root bound. | Re-prove supply after changing the admissible band. This is independent of the historical H12 windows and auxiliary prime choices. |

The minimal dependencies needed to see the exposed budget obstruction are H0's retained scale choices, the level dependence in H2 with the A/H7 local loss, or C's H6/H10 denominator and comparison budget, followed by the normalization in H8. The complete arithmetic result still needs the full A–C and scale supply. [Round 72 source audit](round72-square-root-barrier.md)

Round 73 adds the fixed boundary witness, the exact valuation of the chosen level scalar, and a separate net-image question. See the [extended H0–H12 audit](ALPOGE_READABLE_PROOF_MAP.md) and [Round 73 report](round73-arithmetic-resolution-optimality.md).
