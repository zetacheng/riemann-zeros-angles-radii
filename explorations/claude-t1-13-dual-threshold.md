# T1.13 — PGIT dual lattice and threshold cost (Claude, exploratory)

Builds on T1.11 (#68) and T1.12 (#69), neither merged. Notation: 𝒦 = pref·K′ with K′ = (CB)·D_c. Λ = K′𝒪^N. Λ^∨ = {y : yᵀK′ ∈ 𝒪^N}. s′_i = s_i(𝒦) − v(pref).
Scripts: `scripts/claude_t1_13_dual_threshold.py` and `scripts/claude_t1_13_band_merges.py`. Both are exact in ℚ(ϖ) and deterministic. They carry copies of the T1.9–T1.12 scripts they import.
Output: `explorations/claude-t1-13-dual-threshold-output.txt`.
**Units (corrected after ChatGPT review).** Valuations are normalized by v(p) = 1. The DVR here is 𝒪 = 𝒪_{ℚ_p(ϖ)} with uniformizer ϖ, v(ϖ) = 1/e₀, e₀ = p² − 1 (inert). For h in the value group (1/e₀)ℤ, a_h denotes any element with v(a_h) = h (e.g. ϖ^{e₀h}); ideals are a_h𝒪 = {x : v(x) ≥ h}. For a finite-length 𝒪-module M, **ℓ_𝒪(M)** is the DVR module length (in ϖ-units) and **ℓ_v(M) := ℓ_𝒪(M)/e₀** is the normalized colength (in v-units). Every C(h) below is an ℓ_v. All s′_i lie in (1/e₀)ℤ, so restricting h to (1/e₀)ℤ loses nothing in the Legendre step.

Labels: **[P]** proved here; **[K]** checked by exact computation on the six toy models; **[H]** hypothesis or reading.

No Count, M3 or RH conclusion is drawn. Count, v50 and the Lean results are unchanged. ChatGPT owns the strict threshold-cost ↔ GaugeLe/ColengthDvd interface; this note only supplies computations and elementary lemmas.

## 1. The dual lattice and the threshold cost [P]

In all six models K′ has full row rank (asserted), so Λ and Λ^∨ are full lattices in K^M.

**Lemma 1 (dual form of the threshold cost).** Define C(h) = Σ_i max(h − s′_i, 0). Then

for h ∈ (1/e₀)ℤ, C(h) = ℓ_v((Λ^∨ + a_h^{−1}𝒪^M)/Λ^∨) = ℓ_v(𝒪^M/Y_h), with Y_h := {z ∈ 𝒪^M : v(z·(CB)_j) ≥ h − v(d_j) for every column j}.

*Proof.* In adapted bases Λ = ⊕a_{s′_i}𝒪 and Λ^∨ = ⊕a_{s′_i}^{−1}𝒪. Then (a_s^{−1}𝒪 + a_h^{−1}𝒪)/a_s^{−1}𝒪 has ℓ_𝒪 = e₀·max(h − s, 0), i.e. ℓ_v = max(h − s, 0). Multiplying by a_h gives 𝒪^M/(𝒪^M ∩ a_hΛ^∨). Here a_hΛ^∨ = {z : zᵀK′ ∈ a_h𝒪^N}, and zᵀK′_j = (z·(CB)_j)·d_j. ∎

**Corollary 2.** A column with v(d_j) ≥ h imposes nothing on Y_h, because CB is integral. So C(h) depends only on the columns with v(d_j) < h. In other words, the prime-digit filtration of T1.12 cuts the dual problem exactly. [K] C(h) of K′ equals C(h) of the restriction (K′)_{v(d)<h}, at every breakpoint h of every model.

**Lemma 3 (Legendre duality).** S′_k = max_h (k·h − C(h)). Consequently any upper bound Ĉ ≥ C gives S′_k ≥ max_h (k·h − Ĉ(h)).
*Proof.* C is convex and piecewise linear with slopes #{s′_i < h}. The maximum of k·h − C(h) is attained at h = s′_k, where it equals S′_k. ∎ [K] Checked for every k.

So **controlling C(h) from above is the same as bounding the spectrum from below**, and it never needs the full Smith form.

**Structural description of Λ^∨** [P] for the top-degree columns; [H] beyond.
- Write w = yᵀC (indexed by degree-|D| monomials μ). On a column of top degree, B̂ is unitriangular with no off-diagonal terms at equal degree, so B_{μ,ν} = δ_{μν}. The condition becomes w_μ ∈ d_μ^{−1}𝒪 = c^{|D|}·(μ!)^{−1}𝒪. Up to the scalar c^{|D|}, this is the divided-power lattice Γ^{|D|} (basis z^μ/μ!), which is the 𝒪-dual of the monomial lattice of Sym^{|D|}. This is where the factor μ! in 𝒦 comes from: it is the Sym–Γ comparison, and Legendre's v_p(μ!) brings in the base-p digits.
- The lower-degree columns add the conditions Σ_μ w_μ B_{μν} ∈ d_ν^{−1}𝒪. These are the Koopman (B̂) corrections to the Γ-lattice.
- For the toy models, C is the monomial matrix of Sym^a (one-row tableaux), so no straightening law enters. For multi-row Schur functors, a description by tableaux and straightening is **open** [H]. It is not attempted here.

## 2. Threshold cost without the spectrum: stackable bounds [P]

**Lemma 4 (subadditivity).** For any partition of the columns into groups G, C(h) ≤ Σ_G C_G(h), and C(h) ≥ max_G C_G(h). Here C_G is the threshold cost of the column block K′_G.
*Proof.* Y_h = ∩_G Y_h^G, and 𝒪^M/∩_G Y^G injects into ⊕_G 𝒪^M/Y^G; length (ℓ_𝒪, hence ℓ_v) is additive and monotone. Also Y_h ⊆ Y_h^G for each G. ∎

Groupings tested:
- (a) by prime-digit level v(d);
- (b) by level × digit-sum type;
- (c) single columns;
- (d) by band q = |ν_G|, with mixed levels and the exact spectrum of each band block.

The single-column case (c) gives the **content bound**: C(h) ≤ Σ_j max(h − c_j, 0), where c_j is the content (minimum valuation) of column j of K′. With Lemma 3,

**S_k(𝒦) ≥ sum of the k smallest column contents of 𝒦** (B6).

It is elementary: factor each column's content out. It is **stackable**: Ĉ(h) = Σ_{types} m(type)·max(h − c(type), 0), with the multiplicity m of each content type.

## 3. Validation on the six toy models [K]

Full rank (the S_k for other k are in the output; all bounds are asserted ≤ the truth):

| model | actual Σs | B3 (T1.12) | B4 (T1.12) | **B6 content** | (a) level | (b) digit type | (d) band |
|---|---|---|---|---|---|---|---|
| 3,1,2×1 | 7/2 | 1 | −1/2 | **7/2** | 7/2 | 7/2 | 7/2 |
| 3,2,2×1 | 33/2 | −6 | −9 | **16** | 16 | 16 | 16 |
| 3,1,3×2 | −15 | −17 | −15 | **−15** | −15 | −15 | −15 |
| 3,3,2×1 | 124 | 29 | −11 | **119** | 119 | 119 | 119 |
| 3,4,2×1 | 217 | −28 | −10 | **397/2** | 397/2 | 397/2 | 397/2 |
| 5,1,2×1 | 33/4 | 7/2 | 1/4 | **33/4** | 33/4 | 33/4 | 33/4 |

- The content bound is **exact on three models** at every printed k, and within 1/2, 5 and 37/2 on the other three. It is far stronger than B3/B4 (124 vs 29; 217 vs −10).
- In these six models, at the printed k, the bounds from groupings (a), (b) and (d) coincide numerically with B6. This is an observation on these cases only; no statement about the grouped spectra themselves is made.
- **The residual gap is cross-band.** Merging two bands q, q′ (still a valid partition bound) recovers part of it. At (3,4,2×1): merging (2,3) gives +8, (1,2) +11/2, (0,1) +2, (1,3) +3/2, (0,2) +1/2, others 0. At (3,3,2×1): (1,2) gives +4, (0,1) +1, (0,2) +1/2. The pair gains are close to the total gap but **not additive** (17.5 vs 18.5 at k = 4; 5.5 vs 5 at k = 3). Only each single merge is a proved bound.

**Digit cancellation at the column level** [K], with a counterexample kept:
- In all five 2×1 models, v(d_j) + content((CB)_j) depends only on the band q, not on the digits. Within a band, the content of CB falls exactly as the digit level of D_c rises. Examples: (3,4,2×1), column contents of 𝒦 by band 0…4: 1, 3/2, 3, 7/2, 4. (3,3,2×1): 1, 5/2, 3, 7/2.
- **Counterexample:** in (3,1,3×2), band 1 has two contents (−1/2 and 1/2). The cancellation is not a general law.
- [H] Reading: the digit filtration of D_c is largely compensated by the alignment of CB, which is what made B3/B4 (which separate the two) so weak. The information that matters is the joint (level, content) type of each column, plus cross-band interaction.

## 4. Pinned predictedDivisibility: dictionary and normalization

**Dictionary** [P], from the Lean definitions (Count.lean L397–L436; PrimeNotation.lean):
- κ τ h is the number of columns of height h of the diagram at τ. Reading a Schur functor S_λ as such a diagram gives κ τ h = λ_h − λ_{h+1}. Sym^a is a one-row diagram: κ τ 1 = a, every other κ τ h = 0. Treating the toy's Sym functors as pinned diagrams is a modelling choice of the toy.
- Toy models: Sym^{kp} at τ, Sym^k at the partner. So a_τ = kp, a_{τ′} = k, and a′ = l = 0 at both places. The toy has two places, so it must assume pr e τ = τ′ and pr e τ′ = τ for every odd e. That is an assumption, not pinned data.
- **Normalization.** For p inert, piPrimeValuation d p = 1 and I_p is the set of odd e ≥ 1. For p = d, piPrimeValuation = 1/2, every e ≥ 1 is allowed, and there is a correction term. The scripts normalize v(p) = 1, which matches v(π_p) = 1 for inert p. The bridge to ε is the pinned lemma `norm_pow_succ_div_mul_piPrimeInt`: v(c_ϖ π_p) = 1/(p−1).

**Proposition** [P]. predictedDivisibility = 0 for every balanced toy model (a_τ = kp, a_{τ′} = k), for every k and every inert p.
*Proof.* With a′ = l = 0, the sum is Σ_{e odd}[(kp/p^e − k)₊ + (k/p^e − kp)₊], and kp/p^e ≤ k for e ≥ 1. ∎ [K] Evaluated for the five (p, k) pairs.

So, under the toy's pairing assumption, the T1.12 toy analogue is identically zero, and the six balanced toy models give no nontrivial comparison with predictedDivisibility. (This says nothing about predictedDivisibility for pinned IsLiftWeight data.)

**Smallest nondegenerate family:** unbalanced Sym^A ⊗ Sym^B with A > pB. Then predicted = Σ_{e odd}(A/p^e − B)₊, e.g. (A − pB)/p when A < p³B. Columns of height ≥ 2 (Λ² factors) would also make a′ and l nonzero. They are not built here.

[K] Raw data for the unbalanced family (2×1; the coupled kernel against E = 1):

| p, A, B | predicted | coupled Σs | uncoupled Σs | difference |
|---|---|---|---|---|
| 3,3,1 | 0 | 7/2 | 4 | −1/2 |
| 3,4,1 | 1/3 | 11/4 | 15/4 | −1 |
| 3,5,1 | 2/3 | 3/2 | 3 | −3/2 |
| 3,6,1 | 1 | 55/4 | 63/4 | −2 |
| 3,7,1 | 4/3 | 27/2 | 16 | −5/2 |
| 3,6,2 | 0 | 33/2 | 21 | −9/2 |
| 3,9,2 | 1 | 279/4 | 315/4 | −9 |
| 5,5,1 | 0 | 33/4 | 9 | −3/4 |
| 5,7,1 | 2/5 | 101/12 | 32/3 | −9/4 |

[H] **No comparison is claimed.** predictedDivisibility is a lower bound in the pinned Count argument for a specific jet determinant. Which toy quantity corresponds to it — Σs, v_min, or a difference against a baseline — is not established. The numbers above are only data for whoever builds that bridge. The (3,6,2) row reproduces the (3,2,2×1) model, which is a consistency check.

## 5. Answers to the five items

| item | status |
|---|---|
| 1. structural description of Λ^∨ | **[P]** dual form of C(h); column restriction by digit level; top-degree part = c^{|D|}·divided-power lattice (Sym–Γ pairing). Straightening/tableaux for multi-row shapes: open **[H]** |
| 2. C(h) without the spectrum | **[P]** Legendre duality + subadditive upper bounds; content bound B6 needs only column contents |
| 3. stackable cost formula | **[P]** Ĉ(h) = Σ_types m·max(h − c, 0); **[K]** exact on 3/6 models, gaps 1/2, 5, 37/2; the residue is cross-band |
| 4. validation, counterexamples | six models; counterexamples: digit cancellation fails on 3×2; pair-merge gains are not additive; coarser groupings never help here |
| 5. predictedDivisibility dictionary and normalization | **[P]** dictionary from the Lean definitions; ≡ 0 on the balanced toy models under the two-place pairing assumption (proved); unbalanced family built, raw data only; bridge open **[H]** (taken up in T1.14) |

## 6. Partner support: forward-only and two-place-swap models (added after T1.14, author-approved)

The toy exponential inherited from T1.10 has only the **forward** teeth. For a two-place swap the **reverse** teeth z_{gτ}^p z_τ also occur; they fit in degree when k ≥ p. All data above are forward-only and are kept unchanged; the forward-only model is a normal-form instance for a partner map τ → gτ → τ″.

Two caveats:
- The unbalanced family of §4 uses its own forward-only kernel, but every model there has B < p, so the reverse teeth do not fit and those rows are the same in both models.
- The §4 statement "predictedDivisibility ≡ 0 on the balanced toys" assumes the two-place swap. Under τ → gτ → τ″ it would be Σ_{e odd} B/p^e instead.

The two-place-swap re-run is in `claude-t1-13-dual-threshold-output-both.txt`, produced by `T1_PARTNER=both` for both scripts; the defaults are unchanged.

[K] Re-verified in the two-place-swap model:
- full row rank;
- the column-restriction identity of Corollary 2 at every breakpoint;
- exact Legendre for every k;
- all grouped bounds ≤ the truth;
- the sandwich max_G C_G ≤ C ≤ Σ_G C_G.

Results compared (forward-only in parentheses):

| model | actual Σs | content bound B6 | gap | pair-merge gains (bands) |
|---|---|---|---|---|
| 3,3,2×1 | 239/2 (124) | 229/2 (119) | 5 (5) | (0,1) 1, (0,2) 1/2, (1,2) 4 (unchanged) |
| 3,4,2×1 | 205 (217) | 194 (397/2) | 11 (37/2) | (0,1) 2, (0,2) 1/2, (1,2) 4; the (2,3) gain of 8 and the (1,3) gain of 3/2 disappear |

- The **content bound and the grouping observation survive**. Groupings by level, digit type and band again give the same numbers as B6 at the printed k. The k ≤ 2, 3×2 and p = 5 models are unchanged.
- **Counterexample (new):** the 2×1 "digit cancellation" (the column content of 𝒦 depends only on the band q) **fails** in the two-place-swap model for k = 3, 4. Band 0 carries contents {1, 3}, and at k = 4 band 1 carries {3/2, 7/2}. The extra contents come from reverse-tooth columns. The observation in §3 is therefore specific to the forward-only model.
- The cross-band pair gains are not additive in either model (two-place swap at k = 4: 6.5 vs 11).
