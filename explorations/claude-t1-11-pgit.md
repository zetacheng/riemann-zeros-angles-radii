# T1.11: Prime Gearbox Inverse Transform (PGIT), first part

*Exploratory study by Claude (Tier 1 proposal), following the author's PGIT idea and ChatGPT's research plan. It starts from the pure-tooth kernel 𝒦_teeth of [T1.10](claude-t1-10-coupling-absorption.md) (#67, open). Exact arithmetic in ℚ(ϖ), inert p. No change to Count, M3, Level IV, v50 or the RH status. No unproved Count, M3 or RH conclusion is made.*

Script: [`scripts/claude_t1_11_pgit.py`](../scripts/claude_t1_11_pgit.py). It needs `claude_t1_10_coupling_absorption.py` from #67, which is included on this branch, and `claude_t1_9_functorial_spectra.py` from #66. It is exact, takes about 5 s, and asserts every check. Output: [`claude-t1-11-pgit-output.txt`](claude-t1-11-pgit-output.txt).

**Labels:** [K] known; [P] proved here; [H] hypothesis. A formal linearization is **not** taken to be an integral-lattice equivalence, and lifted dimensions are **not** assumed to drop.

**Short answer.**
- **[P] PGIT factorization.** With E = exp(c_ϖΞ_teeth) and |D| the observation degree,

  **𝒦 = ϖ^{−|D|}·c_ϖ^{|D|} · C · B · D_c**,

  where:
  - C_{i′,(i,μ)} = [z^μ] S_κ(z)_{i′i} are the raw Schur coefficients, which are **integral**;
  - B_{μ,ν} = [z^{μ−ν}]E · μ!/ν! · c_ϖ^{−|μ−ν|} is a **rectangular slice** (rows |μ| = |D|, columns those of 𝒦) of the square conjugated multiplication ("Koopman") operator B̂ on V_{≤D}. **B̂** is integral, unitriangular and in GL(𝒪). The slice **B** is integral, with B_{μ,μ} = 1 on the degree-|D| columns, but it is **not** itself invertible;
  - D_c = diag(ν!·c_ϖ^{−|ν|}) is a diagonal lift scaling.

  The non-integral exponential is thereby turned into the integral unimodular matrix B̂, conjugated by a diagonal scaling. 𝒦 sees only the rectangular slice B. This is the lattice-level statement of "Carleman/Koopman linearization".
- **[P] Bounds** that follow without expanding the coupling:
  - **upper bound**: s_k(𝒦) ≤ s_k(ϖ^{−|D|}·C·diag(μ!)), the spectrum of the **uncoupled** Fischer matrix;
  - **lower bound**: s_k(𝒦) ≥ v(pref) + s_k(C) + min v(D_c).
  - In all seven tested models, the upper bound is close to the truth, while the lower bound is far from it.
- **[P] Exact torus/weight blocks.** 𝒦 is block diagonal for weights modulo M = (p+1)·⟨ε_b − ε′_a⟩ and total degree. The blocks are small in the toys. At an actual shape (r = 2), some block still has ≥ 10^{194} rows. So the blocks **do not** solve the dimension explosion.
- **Not reached:** a lower bound comparable with `predictedDivisibility`. The obstruction is precisely D_c: the lower bound loses all of v(D_c) except its minimum.

## 1. The lift and the linearization (items 1–2)

1. **Frobenius monomial coordinates.** Ξ_teeth = Σ_{e,x,j} l′_{ej}·γ_{e,x}^{p^j} is **linear** in the monomial coordinates u_{e,x,j} := γ_{e,x}^{p^j}. This is the Veronese lift z ↦ (z, γ, γ^p, …).
2. **Koopman/Carleman.** On the truncated monomial space V_{≤D} (the down-set of #67), multiplication by Ξ_teeth is a linear nilpotent operator N. Multiplication by E is exp(c_ϖN). N = Σ l′_{ej}·N_{e,x,j} is a sum of commuting pieces, so exp(c_ϖN) = Π exp(c_ϖ l′_{ej} N_{e,x,j}): the product over teeth of #67, now as operators.
3. **Commutation with the Schur pairing.** The Fischer/jet pairing has adjoint relations ⟨P, z^ν G⟩ = ⟨∂^νP, G⟩ [K]. In matrix form, #55's 𝒦 = ϖ^{−|D|}·𝒫·M_E, with 𝒫_{i′,(i,μ)} = (P_{i′i})_μ·μ! = C·diag(μ!). The factorials sit **between** the Schur coefficients and the coupling. The theorem below exploits this.

## 2. Theorem (PGIT factorization) [P]

Let D_V := diag(d_ν), with d_ν = ν!·c_ϖ^{−|ν|}, on V_{≤D}. Then M_E = D_V⁻¹·B̂·D_V, where B̂_{μ,ν} = [z^{μ−ν}]E·(μ!/ν!)·c_ϖ^{−|μ−ν|}. Moreover:

**(a) B̂ is integral and unitriangular.** Hence it lies in GL(𝒪) on V_{≤D}.

*Proof.* Expand E = Π_{e,x} exp(c_ϖ Σ_j l′_{ej} γ_{e,x}^{p^j}). The coefficient of z^g is a sum over decompositions g = Σ n_{e,x,j}·p^j·γ_{e,x} of Π (c_ϖ l′_{ej})^{n}/n!. Put N := Σ n.
- *Power of c_ϖ.* The term contributes c_ϖ^{N−|g|}, and |g| = Σ n·(p^e+1)p^j ≥ (p+1)N. Since v(c_ϖ) = −ε, the valuation is ε(|g| − N) ≥ 0.
- *Factorials.* The ratio (ν+g)!/ν! is a multiple of g! = Π_σ g_σ!. Each tooth (e, τ, x) puts weight p^j ≥ 1 per factor on its partner variable σ. So g_σ ≥ Σ n over all factors with partner σ, and g_σ! is divisible by the product of those n! (a multinomial coefficient). Hence (ν+g)!/(ν!·Π n!) is an integer.
- *Coefficients.* l′_{ej} is integral (#65).
- *Diagonal.* It is 1, from g = 0. ∎

**(b) Restriction to 𝒦.** Restrict to rows of degree |D| (the Schur support μ) and to the columns ν of 𝒦. Then 𝒫·diag(d_μ⁻¹) = c_ϖ^{|D|}·C, and

  𝒦 = ϖ^{−|D|}·c_ϖ^{|D|}·C·B·D_c,  B := B̂|_{rows |μ|=|D|, columns of 𝒦},  D_c := diag(d_ν).

**(c) s(C·B) = s(C).** The columns ν = μ of degree |D| give B_{μ,μ′} = δ_{μμ′}. So the column lattice of C·B contains that of C, and is contained in it because B is integral. Hence they are equal.

**Verification.** The script checks, exactly, B integral, unit diagonal, 𝒦 = pref·C·B·D_c entry by entry, and s(C·B) = s(C), in these models:
- the toy layers of #56–#62: 2×1 with k = 1, 2; 3×2 with k = 1; p = 5, k = 1;
- the #67 models with genuine j ≥ 1 terms: 2×1 with k = 3, 4;
- once with the full exponent instead of the pure-tooth one.

All hold.

## 3. What the factorization gives for elementary divisors (item 4)

From §2, with pref = ϖ^{−|D|}c_ϖ^{|D|}:
- **Lower bound [P]**, by Lemma E: s_k(𝒦) ≥ v(pref) + s_k(C) + min_ν v(d_ν).
- **Upper bound [P].** The columns ν = μ (|μ| = |D|) of 𝒦 are ϖ^{−|D|}·(P_{i′i})_μ·μ!, since [z^0]E = 1. They span a sub-lattice of 𝒦's column lattice, so s_k(𝒦) ≤ s_k(ϖ^{−|D|}·C·diag(μ!)). This is the spectrum of the **uncoupled** matrix (c_ϖ = 0), which depends only on the Schur coefficients and factorials.

| model (p, k, shape) | Σ s(𝒦) | uncoupled upper bound | Lemma E lower bound | s(C) |
|---|---|---|---|---|
| 3, 1, 2×1 | 7/2 | 4 | −16 | 0 (×4), 1 (×4) |
| 3, 2, 2×1 | 33/2 | 21 | −93 | 0 (×9), 1 (×12) |
| 3, 1, 3×2 | −15 | −15 | −75 | 0 (×30) |
| 3, 3, 2×1 | 124 | 140 | −224 | 0, 1, 2, 3 (×4, 8, 16, 12) |
| 3, 4, 2×1 | 217 | 260 | −572 | 0, 1, 2, 3 (×16, 24, 21, 4) |
| 5, 1, 2×1 | 33/4 | 9 | −49 | 0 (×4), 1 (×8) |

**Reading.**
- The **upper** bound, from the uncoupled matrix, is close to the truth: equal in the 3×2 case and within about 20% elsewhere. In these models **the coupling lowers divisibility relative to the uncoupled matrix**, and the loss is moderate.
- The **lower** bound is useless as it stands. The whole spread of v(d_ν), up to 14, is lost to its minimum.
- So PGIT reduces the problem to controlling C·B·D_c from **below**. Two corrections to the earlier wording (ChatGPT's review):
  - **B is not harmless.** It does not change s(C), since s(C·B) = s(C). But it decides **how** the column lattice of C·B lines up with the scaling D_c. Two matrices with the same spectrum can line up with D_c very differently (#66 §4).
  - **D_c is not a function of |ν| alone.** v_p(d_ν) = |ν| − Σ_x s_p(ν_x)/(p−1) depends on the base-p digits of every coordinate (T1.12).
- This is a sharper statement of the obstruction than before, but it is **not** yet a lower bound comparable with `predictedDivisibility`.

**[H] A graded lower bound** (now pursued in T1.12 with the exact prime-digit valuation of D_c, not by total degree). Write D_c = Σ_ℓ π_ℓ·d_ℓ over the levels ℓ of v_p(d_ν).
- Lemma E is applied with one global minimum. A refined argument would apply it level by level. Since B̂ is unitriangular for the γ-grading, a filtration argument (layered ranks through the grading, as in Lemma S of #54) could give a lower bound that keeps the level-dependent v(d_ℓ).
- Not attempted yet. This is the natural next step towards item 4's weaker version.

## 4. Torus blocks (item 6) [P]

The weight torus z_σ ↦ S·z_σ·T⁻¹ acts with the same S, T at every place. Under it:
- γ_{e,(b,a)} has weight (p^e+1)(ε_b − ε′_a);
- the support of E lies in M = (p+1)·⟨ε_b − ε′_a⟩, because p+1 divides p^e+1 for odd e;
- 𝒦_{i′,(i,ν)} ≠ 0 only if (wt i′, −wt i) − wt ν ∈ M.

So 𝒦 is exactly block diagonal for the classes of weights modulo p+1, together with the total degree. This is a grading over ℤ, so Maschke's theorem is not needed. It agrees with invariance under the prime-to-p torus μ_{p+1}.

**Block sizes.**
- *Toys:* the script finds no entries outside the blocks. The block counts and largest blocks are: 4 classes and (2 × 3) for 2×1, k = 1; 13 classes and (3 × 40) for 3×2, k = 1; 4 classes and (17 × 35) for 2×1, k = 4.
- *Actual shape* (r = 2, stage j = 2, one place):
  - dim S_λ(ℂ^{23}) is about 10^{225} (a = 1).
  - The number of weight classes is at most (p+1)^{n+n′−1}, which is 10^{20} for p = 3 and 10^{30} for p = 7.
  - So some block has at least 10^{204} (p = 3) or 10^{194} (p = 7) rows.
  - **The torus decomposition is an auxiliary reduction only. It does not make actual weights computable**, as ChatGPT anticipated.

## 5. Status of the six items

| Item | Status |
|---|---|
| 1. lift to Frobenius monomial coordinates | done: Ξ_teeth is linear in u = γ^{p^j}; multiplication by E is exp of a nilpotent operator |
| 2. coefficient operations versus the Schur pairing | done in matrix form: 𝒦 = ϖ^{−|D|}·C·diag(μ!)·M_E |
| 3. lattice-preserving representation | **done [P]**: M_E = D⁻¹B̂D with B̂ ∈ GL(𝒪) integral and unitriangular; 𝒦 uses only the rectangular slice B |
| 4. a compressed representation, or a weaker version for ED lower bounds | factorization 𝒦 = pref·C·B·D_c [P]; upper bound good, lower bound weak; graded lower bound [H] |
| 5. verification on #56–#62 and #67 | done for seven models; no counterexample to the factorization |
| 6. torus blocks | exact block structure [P]; actual-shape blocks remain ≥ 10^{194} rows |

**Counterexamples recorded:** none to the factorization. The negative findings are that the Lemma E lower bound is very loose, and that the torus blocks are too large at actual shapes.

## 6. Next steps

1. **Graded lower bound** ([H] in §3), using the γ-grading and the unitriangularity of B. Test it against the exact spectra of §3.
2. **C at actual shapes.** C is the raw Schur coefficient matrix. Determine whether its spectrum (and that of C·diag(μ!)) has a closed form via the functorial theory of #66, which would give the upper bound without expansion.
3. Only with a lower bound that keeps the levels of D_c can a comparison with `predictedDivisibility` be attempted.

## 7. Partner support: forward-only and two-place-swap models (added after T1.14, author-approved)

The toy exponential inherited from T1.10 has only the **forward** teeth z_τ^p z_{gτ}. For a two-place swap, the **reverse** teeth z_{gτ}^p z_τ also occur; they fit in degree when k ≥ p. The forward-only model is a normal-form instance for a partner map τ → gτ → τ″ with observation degree 0 at τ″. The tables above (§3) are the forward-only data and are kept unchanged. The two-place-swap re-run is in `claude-t1-11-pgit-output-both.txt`, produced by `T1_PARTNER=both python3 scripts/claude_t1_11_pgit.py`; the default is unchanged.

[K] Re-verified in the two-place-swap model, for all seven runs (including k = 3, 4):
- K = pref·C·B·D_c entrywise;
- B integral with unit diagonal;
- s(CB) = s(C);
- the uncoupled upper bound holds;
- no entries fall outside the torus blocks.

So **the PGIT factorization and its corollaries hold in both models.** Only the k = 3, 4 values change:

| model | Σs(K) forward-only | Σs(K) two-place swap | uncoupled upper bound | Lemma E lower bound |
|---|---|---|---|---|
| 3, 3, 2×1 | 124 | 239/2 | 140 | −224 |
| 3, 4, 2×1 | 217 | 205 | 260 | −572 |

s(C) is the same in both models, since C does not depend on E. The k ≤ 2 and p = 5 rows coincide in both models.
