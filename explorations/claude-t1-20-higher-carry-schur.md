# T1.20 — Higher-order carry cancellation and Schur apolar pairings (Claude, exploratory)

Stacked on T1.19 (#76), not merged. Pinned upstream: 5b395ff.
Scripts: `scripts/claude_t1_20_higher_carry.py` (part A) and `scripts/claude_t1_20_schur_height2.py` (part B). Both are exact and deterministic. Output: `explorations/claude-t1-20-higher-carry-schur-output.txt`, which also records which runs did not finish.
Labels: **[P]** proved here; **[K]** checked by exact computation; **[H]** hypothesis; **[Conj]** conjecture with evidence.

Only minimum valuations are studied; determinant spectra are not computed or inferred. No Count, M3 or RH conclusion is drawn.

## A. Higher-order cancellation

### A1. Exact reduction, with no Wilson truncation [P]

Put w_j := (pj)!/(p^j·j!). This is a p-adic unit: w_j = ±Γ_p(1 + pj), and w_j ≡ (−1)^j mod p. Then exactly

⟨Γ^m, Γ^m⟩_N = Σ_{|m_c|=m} m!²·Π_c (p m_c)!/m_c! = (m!)²·p^m·Σ_{|m_c|=m} Π_c w_{m_c}.

So the **full** gain of the pairing over its minimal terms is

g_N(m) = v_p([x^m] W(x)^N), with W(x) = Σ_j w_j x^j.

No higher-order Wilson error is dropped here: the w_j are exact. Item 4 asked for exactly this control. The first-order statement (Theorem R) is the reduction mod p, where W ≡ (1+x)^{−1}.

### A2. The family m = p^L − 1, N = 2 [K]

| p | L = 1 | L = 2 | L = 3 | L = 4 | L = 5 |
|---|---|---|---|---|---|
| 3 | 1 (m = 2) | 2 (m = 8) | 3 (m = 26) | 4 (m = 80) | 5 (m = 242) |
| 5 | 1 | 2 | 3 | — | — |
| 7 | 1 | 2 | 3 | — | — |

**In every computed case (L ≤ 5 for p = 3, L ≤ 3 for p = 5, 7) the pairing gain equals L, the number of Kummer carries.** *Correction (review): an earlier wording said the gain "grows without bound along this family". That is a finite check, not a proof; growth for all L would follow only from Conjecture C, which is unproved.*

### A3. Exact formula [Conj]

**Conjecture C.** g_N(m) = v_p(C(m+N−1, N−1)) for all m, N and odd p. Equivalently, [x^m]W(x)^N and [x^m](1−x)^{−N} have the same p-adic valuation.

[K] Zero exceptions in these ranges:
- N = 2: p = 3 and 5 (m < 300), p = 7 (m < 200);
- N = 3: p = 3 and 5 (m < 90);
- N = 4: p = 3 and 5 (m < 50).

**What is and is not proved.**
- The lower and upper bounds coincide at first order (Theorem R: gain ≥ 1 iff p ∣ C(…)).
- Higher orders are not proved. Per item 4, the valuation of the binomial coefficient is **not** used to infer that of the pairing: the computations evaluate W^N exactly.
- A proof would need the higher congruences of w_j = ±Γ_p(1+pj) (Morita / Dwork type). That is not done.

### A4. General pairings, rows and uniform minima [K]

**Pairings with β, ν ≠ 0** gain much more than the β = 0 formula suggests. The gain distribution over all pairings has maximum:
- 2 at (p, k) = (3, 2);
- 6 at (3, 5);
- 6 at (3, 8);
- 3 at (5, 4);
- 4 at (3, 4) with N = 3.

These are counterexamples to reading the β = 0 Kummer count as the general size. They are kept; no formula is claimed for them.

**Single pairing vs row vs uniform.** On the family k = p^L − 1 (p = 3, N = 2, forward-teeth model):

| L | k | single β = 0 pairing gain | uniform residual (actual − tropical) | uniform tropical gain |
|---|---|---|---|---|
| 1 | 2 | 1 | 1/2 | 1/2 |
| 2 | 8 | 2 | 3/2 | 1/2 |
| 3 | 26 | 3 | not finished | not finished |

The uniform residual rose from 1/2 to 3/2 between L = 1 and L = 2, i.e. by 1, as the pairing gain did. Whether it keeps growing as L − 1/2 is **not established**: the L = 3 run (k = 26) did not finish in 900 s.

In between: k = 7 and k = 9 have uniform residual 0, and the uniform tropical gain is 3/2 and 5/2.

So the three levels differ:
- the single pairing gains L;
- the row and uniform residuals pick up only part of it (only where the gaining pairing is the minimizing column);
- the uniform residual is nonzero only on k ≡ 2 mod 3 here.

## B. Multi-row (height 2) generalization

### B1. A general composite identity [P]

For any polynomial functor S (tensor products of Λ^h columns included), bilinearity of the jet pairing J and functoriality S(z)·S(w) = S(zw) give

composite[r, (in, ν_l, ν_p)] = J_{z,w}(S(zw)_{r,in}, G_l(z)·G_p(w)),

with G = ϖ^{−|ν|} z^ν E(z/ϖ). This needs no rank-one substitution. In the Sym case the right side collapses to a pairing in one intermediate invariant Γ (T1.19). The question is whether something similar holds for height ≥ 2.

### B2. The candidate invariant, and the obstruction [P] + [K]

Restrict the coupling to rank-2 data z = Σ_{i<2} x_i ⊗ u_i at τ and Σ_j y_j ⊗ v_j at g. Modulo p, since (a+b)^p ≡ a^p + b^p,

Γ(z) ≡ tr(𝔛·𝔊ᵀ), with 𝔛_{ij} = Σ_b x_{i,b}^p y_{j,b} and 𝔊_{ij} = Σ_c u_{i,c}^p v_{j,c}.

These are the Frobenius pairing matrices of the two-frames.
- **Positive part.** By Cauchy–Binet, det 𝔊 = Σ_{c<c′} det(u^{(p)})_{cc′}·det(v)_{cc′} exactly, and det(u^{(p)})_S ≡ det(u_S)^p. Hence **det 𝔊 ≡ Σ_{c<c′} Pl(u)_{cc′}^p·Pl(v)_{cc′} (mod p)**, a Frobenius–Plücker coupling Γ^{(2)} on Λ²-coordinates. [K] Checked on 600 random frames.
- **Obstruction.** The coupling itself is tr(𝔛𝔊ᵀ), not det. The trace is not a function of the Plücker coordinates: an SL₂ change of the u-frame fixes Pl(u) but moves the trace (0 → 1 in the recorded example). So the full exponential exp(c·Γ), whose c¹ coefficient is Γ, is **not a function of the Plücker coordinates** [P, by the counterexample].
- **Proposed, not established.** The scalar identity tr(M)² − tr(M²) = 2·det M (for 2×2 M) suggests that an antisymmetric (Λ²) projection of the exponential might see det 𝔊 at order c² (one "height-2 tooth" per pair of boxes). That identity is a statement about one 2×2 matrix. It does **not** by itself construct or control the actual projection of the height-2 exponential onto a Λ² sector, nor show that such a projection is well defined on the jet pairing. **The projection is open.**
- **Remainder.** The determinant identity holds only modulo p. Control of the p·(integral) remainder, of the kind handled in #67, is **open**.
- **Minimal counterexample:** 2-frames in C³, p = 3, u = (e₁, e₂), v = (e₂, e₁), g = [[1,1],[0,1]].

A generalized Schur apolar pairing built on Γ^{(2)} would therefore need (i) a constructed projection of the exponential onto a Λ² sector and (ii) control of the p·(integral) remainder. Both are **open**; the proved part of B2 is only the mod-p determinant identity and the obstruction. [H]

### B3. Height-2 composites on the chain 2 → 3 → 4 [K]

Model: (Λ²)^{⊗3} at τ (three height-2 columns, so a variable can reach exponent p = 3), and one column at g of height 1 (case a) or height 2 (case b). Forward teeth. Exact. Rows are reduced to orbits under permutations of identical columns; this reduction is exact (proof in the script docstring).

| case | rows | Σ actual | Σ tropical | Σ plain | rows with residual (max) | uniform actual / trop / plain |
|---|---|---|---|---|---|---|
| a: τ 3×h2, g h1 | 224 | −368 | −392 | −392 | 24 (1) | −7/4 / −7/4 / −7/4 |
| b: τ 3×h2, g h2 | 336 | −636 | −672 | −672 | 36 (1) | −2 / −2 / −2 |

- **No tropical alignment gain:** tropical = plain in both cases. This is unlike the Sym chain, where the tropical gain was the main effect.
- **Residual cancellation exists** (24 and 36 rows, at most 1 per row). Every column that must cancel for a row to reach its minimum is of **counting** type: all minimal terms have the same leading residue, so the count is ≡ 0 mod p (the Wilson–Kummer mechanism).
- **Determinant antisymmetry** produces many exactly-zero composite columns (35 136 and 107 136), but none of them lies below a row minimum. **In these models antisymmetry gives no row-minimum gain**, and no "signed" cancellation occurs among relevant columns.
- **No uniform gain at all** in either case.
- Case c (τ 3×h2, g 2×h1) did not finish in 590 s; it is recorded as not done.

## C. Assessment for pinned multi-row weights

- **Higher-order carries.** In the computed range, single-pairing gains equal the number of carries [K]. These finite observations are consistent with logarithmic growth; growth of any order in general would depend on Conjecture C, which is unproved and paused for the PGA project. Row and uniform minima pick up only part of that.
- **Height 2:** the cancellation that survives is the counting (carry) type. Antisymmetry contributes only exact zeros away from the minima. Tropical and uniform gains were 0 in both computed models.
- **The full coupling is not a function of the Plücker coordinates** [P]. The mod-p identity det 𝔊 ≡ Σ Pl(u)^p Pl(v) is proved; whether an antisymmetric projection of the exponential realizes it, and with what remainder, is open.
- **Pinned budget [H].** Nothing here gives a uniform per-stage gain that scales with boxes at pinned multi-row weights. The observed uniform gains are 0 (height 2) and between 1/2 and 5/2 for k ≤ 12 (Sym, finite range, consistent with logarithmic growth; no asymptotic order is claimed), against per-stage budget items of order γ_p·boxes and fN³·log B. No GaugeLe or Count change is indicated.

| item | status |
|---|---|
| 1. mod p^s, full valuation | **[P]** exact reduction g = v_p([x^m]W^N), no truncation |
| 2. family m = p^L − 1 | **[K]** gain = L for L ≤ 5 (p = 3), L ≤ 3 (p = 5, 7); unboundedness not proved (needs Conjecture C) |
| 3. formula / bounds / counterexamples | **[Conj]** g = v_p(C(m+N−1, N−1)), no exception found; general pairings gain more (up to 6), kept; single ≠ row ≠ uniform |
| 4. control of Wilson errors | exact w_j used; no inference from binomial valuations |
| 5–7. multi-row pairing | **[P]** composite identity; mod-p Frobenius–Plücker identity for det 𝔊; antisymmetric projection of the exponential and remainder control **open**; antisymmetry gives no row-minimum gain in the height-2 models |
| 8. obstruction | **[P]** trace coupling is not a Plücker function; minimal SL₂ counterexample |
| pinned assessment | no scalable uniform gain found **[H]** |


**Status note (after review).** At the author's request, further work on the Sym higher-order conjecture is paused. The results are kept for the independent PGA project.
