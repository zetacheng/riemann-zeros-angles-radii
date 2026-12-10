# T1.7: source audit of (C1)–(C5) in the pinned kernelProduct and gaugeLe_chain

*Exploratory source reading by Claude (Tier 1 proposal), asked for by ChatGPT after PRs #61 and #62 merged. It audits the hypotheses (C1)–(C5) of the [composite reduction](claude-t1-composite-inputs.md) (#61) against the pinned source at [`5b395ff`](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c). Source reading. One small reproducibility script (`scripts/claude_t1_7_bracket_gaps.py`) recomputes the core–hull gaps of §7.2 from the merged #62 code; there is no other computation. No change to Count, v50, the accepted Lean results, Level IV or M3. No RH claim.*

**Status labels used below:**
- **[source]**: read directly off a pinned definition or statement;
- **[proved]**: follows from [source] facts by the elementary algebra written out here;
- **[open]**: not settled.

Nothing here is formalised in Lean.

**Short answer** (revised after ChatGPT's third review; the details depend on which of the three uses of `gaugeLe_chain` is meant, see §7.3):
- **For the chain itself** (any data, with junctions as in `kernelProduct`):
  - (C1), (C3) and (C5) hold.
  - (C2) holds with M = I, provided each datum Φ_{x,j} is a standard datum or a scalar multiple of one, up to integral moves. In that case nothing remains at the junctions.
  - (C3) holds because the junction factors telescope **exactly**, once the gauge coordinates are chosen once per stage.
  - The intermediate base points d₁, …, d_{m−1} do not appear in the composite at all.
- **(C4) is only partly settled.** Its parts are proved separately from the telescoping identity: the input-vector bound in §4.0, and standardness in §4.1 and §7.
  - Plain chain (t = 1): (P1) holds, and b_Z = 0.
  - ValuationAtLevel: (P1) holds up to a scalar c_j, which equals the source's own step loss, and b_Z = 0 (§7.1).
  - ValuationAtNonSplitPrimes: the source does not guarantee (P1). The Hecke data are sums of ω(1, u·d_J·v)-translates of standard data, and they leave coset-dependent diagonal junction matrices D_J. With these, (C2) is available only through a valuation-shifted absorption (§7.2).
  - (P2)/(P3) of PR #55 remain open in all three uses. (P2) for level-one data is addressed in T1.8.
- **Exact absorption shift (§8).** ChatGPT's formula m_exact(D) = v_min(B⁻¹DB) is correct and basis-independent, and m_bracket ≤ m_exact ≤ m_lossless.
  - On the #62 lattices with toy diagonals, m_exact = m_bracket for every non-scalar D tested.
  - The actual composites with a diagonal junction inserted lose, in the **determinant sum** relative to the lossless reference: 0 at k = 1; at k = 2, six positive cases, one equal and two with loss 15. The bound-level loss is 168. The 15 is not a per-divisor bound.
  - These are toy diagonals, not the actual `neighborDiagonal`. Nothing here shows that a composite gain outweighs the Hecke loss.

Permalink prefix for all links: `https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/`.

## 1. Source facts

- **(F1) [source] kernelProduct is a plain composite of jet maps.**

  `kernelProduct k Φ φ g m = compUpTo (j ↦ jetMap(ω(g_j, g_{j+1}) Φ_j)) m (φ(g_0))`

  See [`LiftChains.lean` L194–L198](src/New/UpperBound/Objects/LiftChains.lean#L194-L198). Nothing is inserted between consecutive jet maps.
- **(F2) [source] The chain value is a double sum.**

  `(chainCombination ϑ Ψ Φ m φ)(g_m) = Σ_c Σ_{x∈supp Ψ} Ψ_x · kernelProduct(Φ_x, φ, classPoints c g)`

  See [`ChainValuation.lean` L162–L171](src/New/UpperBound/Divisibility/ChainValuation.lean#L162-L171) (`chainCombination_eq_sum`). The term details:
  - c runs over tuples of double cosets for the levels below m;
  - `classPoints c g` replaces g_j by the representative of c_j for j < m, and **keeps g_m** ([L183–L186](src/New/UpperBound/Objects/LiftChains.lean#L183-L186));
  - the classes have trivial stabilisers, so there are no denominators.
- **(F3) [source] The output factor of each term is the scalar Ψ_x,** with ‖ιₚ Ψ_x‖ ≤ 1 (`h_int` in [`gaugeLe_chainCombination`](src/New/UpperBound/Divisibility/ChainValuation.lean#L221-L253)). After the chain, the source applies one map to the whole form:
  - `restrictToY` ([L161](src/New/UpperBound/Divisibility/LocalDivisibility.lean#L155-L162));
  - or `restrictToY_of_diag` ([`ChainValuation.lean` L303](src/New/UpperBound/Divisibility/ChainValuation.lean#L303-L325)), which is a scalar times the integer matrix `branching`.

  Neither depends on c or x.
- **(F4) [source] Junction typing.** `liftKernel j : Kernel (X j) (X (j+1)) columnCount (lastEntry j) (lastEntry (j+1))` ([`Columns.lean` L879](src/New/UpperBound/Objects/Columns.lean#L879-L893)). So the output of lift j and the input of lift j + 1 are the same space `WeylIndex (X (j+1)) columnCount → ℂ`, with the same weight (columnCount, lastEntry (j+1)). In particular the determinant exponents are equal by type.
- **(F5) [source] Gauge.** weylGauge(h)(v) = ‖N(h)·ιₚv‖, where N(h) is weylRep of h⁻¹ read through the p-adic embeddings ([`SmoothAlgebraicForms.lean` L136](src/Lib/Adelic/AutomorphicForms/SmoothAlgebraicForms.lean#L131-L138)). Two consequences:
  - N(γh) = N(h)·ρ(γ)⁻¹ for rational γ ([`weylGauge_embFin`](src/Lib/Adelic/AutomorphicForms/PAdicGauge.lean#L124-L141));
  - N(hk) = W(k)·N(h) with W(k) = weylRep(k⁻¹) integral in both directions, for k integral above p ([`weylGauge_mul_of_mem_integralAbove`](src/Lib/Adelic/AutomorphicForms/PAdicGauge.lean#L144-L157)).
- **(F6) [source] Rational equivariance.** jetMap(ω(γ, δ)Φ)·ρ_e(γ) = ρ_{ea}(δ)·jetMap(Φ) for rational γ, δ (`Kernel.equivariant`, [`ThetaKernelDefs.lean` L135–L146](src/Lib/Weil/CompactLift/ThetaKernelDefs.lean#L135-L146)).
- **(F7) [source] Weak approximation.** For any g and d there is a rational γ with γg and d(γg)d⁻¹ both integral above p ([`exists_mul_mem_integralAbove`](src/Lib/Adelic/AutomorphicForms/PAdicGauge.lean#L102-L120)).
- **(F8) [source] Stability of standard data.** ω(g, h) with g, h integral above p preserves standard data ([`pairWeil_mem_standardData`](src/New/UpperBound/Kernels/ThetaLiftGauge.lean#L155-L170)). For t = 1, the data `translateDatum x j` are standard ([`ChainValuation.lean`](src/New/UpperBound/Divisibility/ChainValuation.lean#L180-L198)), under the hypotheses of that lemma on p and δ.
- **(F9) [source] The three uses of gaugeLe_chain.**
  - `gaugeLe_restrictedChain_of_mem_raises`: d_j = 1 and t = 1 ([L155–L162](src/New/UpperBound/Divisibility/LocalDivisibility.lean#L155-L162)).
  - [`ValuationAtNonSplitPrimes.lean` L998](src/New/UpperBound/Divisibility/ValuationAtNonSplitPrimes.lean#L985-L1001): d_j = 1 and operators t_j.
  - [`ValuationAtLevel.lean` L604](src/New/UpperBound/Divisibility/ValuationAtLevel.lean#L595-L612): d_j = `diagPointN j` and t_j = `schrodingerOpAtN`.

## 2. Proposition (exact telescoping) [proved]

Fix a class tuple c and a datum x. Write q_j = classPoints(c, g)_j and h_j = q_j·d_j, where the d_j are the base points of the step bounds.

**Construction.** For each stage j, choose by (F7) a rational γ_j with:
- k_j := γ_j·q_j integral above p;
- k̃_j := d_j·k_j·d_j⁻¹ integral above p.

**One choice per stage, used on both sides of every junction.** Put Ψ′_j := ω(k_j, k_{j+1})·Φ_{x,j} and J′_j := jetMap(Ψ′_j).

**Claim.** In gauge coordinates at the chain points,

  N(h_m) · kernelProduct-map · N(h_0)⁻¹ = W(k̃_m) N(d_m) · J′_{m−1} ⋯ J′_0 · N(d_0)⁻¹ W(k̃_0)⁻¹.

Here the kernelProduct-map is J_{m−1} ⋯ J_0 with J_j = jetMap(ω(q_j, q_{j+1})Φ_{x,j}).

*Proof.*
1. By (F6) applied to ω(γ_j, γ_{j+1}), we get J′_j = ρ(γ_{j+1})·J_j·ρ(γ_j)⁻¹. So J_{m−1} ⋯ J_0 = ρ(γ_m)⁻¹·J′_{m−1} ⋯ J′_0·ρ(γ_0), because the inner ρ(γ_j) cancel in pairs.
2. By (F5), N(h_m)ρ(γ_m)⁻¹ = N(γ_m h_m) = N(k_m d_m) = N(d_m k̃_m) = W(k̃_m)N(d_m).
3. In the same way, ρ(γ_0)N(h_0)⁻¹ = N(d_0)⁻¹W(k̃_0)⁻¹. ∎

*The Proposition is a pure operator identity. It uses no integrality and no gauge bound, and it is all that (C3) needs. Integrality statements (C4) are proved separately in §4.*

**Per-step version.** The step matrix is Ĵ_j := N(h_{j+1}) J_j N(h_j)⁻¹ = W(k̃_{j+1}) N(d_{j+1}) J′_j N(d_j)⁻¹ W(k̃_j)⁻¹. Its operator norm is what `raises (d_j) (d_{j+1})` bounds. In the product Ĵ_{j+1}Ĵ_j, the junction factor N(d_{j+1})⁻¹W(k̃_{j+1})⁻¹·W(k̃_{j+1})N(d_{j+1}) equals I **exactly**.

**Remarks.**
- The source's own proof of each step bound chooses γ separately for each lift (T1.4, [`ThetaLiftGauge.lean` L220–L221](src/New/UpperBound/Kernels/ThetaLiftGauge.lean#L220-L221)). The composite object kernelProduct does not depend on those choices, so the analysis may choose once per stage.
- **The intermediate base points d₁, …, d_{m−1} do not occur in the composite.** They occur only in the per-step bounds. So the pinned bound p^{Σ r_j} is a sum of step bounds, each depending on the d_j, while the composite does not depend on them. This is the situation that #62 modelled, and that model is now justified.

## 3. Audit table

| Hypothesis of #61 | Source | Status | Precise statement |
|---|---|---|---|
| (C1) common basis; intermediate matrices act on the Weyl index only | F1, F4 | **holds** [source] | Same space and the same weight (columnCount, lastEntry (j+1)) at every junction, and nothing inserted between the jet maps. |
| (C2) intermediate matrices M_x | F1, §2, §7 | **holds with M_x = I**, i.e. (C2a) with m₀ = 0, when the data are standard up to scalars and integral moves: plain chain and ValuationAtLevel [proved]. **Not guaranteed** for the Hecke use, where diagonal D_J remain (§7.2) | In global coordinates nothing is inserted. In the transformed coordinates of §2 the junction factors cancel exactly. |
| (C3) gauge cancellation | F4–F7, §2 | **holds exactly** [proved] | The rational coordinate changes, Weyl bases and determinant characters agree at each junction. All three come from the single choice (γ_{j+1}, k̃_{j+1}, d_{j+1}) and the single representation of stage j + 1 (F4). The exponent matching that #61 listed as a sufficient condition is automatic by type. |
| (C4) Theorem K hypotheses, constituent bounds | F8, #55, §7 | **partly holds; partly open** | See §4 and §7. (P1) holds for the plain chain, holds up to scalars c_j in ValuationAtLevel, and is not guaranteed in the Hecke use. (P2)/(P3) are open. |
| (C5) output factor common to all terms | F2, F3, §2 | **holds** [proved] | The common left factor is R := (restrictToY or its diag version)·W(k̃_m)N(d_m). It is common to all (c, x): q_m = g_m is not replaced by classPoints, and γ_m is chosen from (g_m, d_m) only. The x-dependent factor Ψ_x is a scalar of valuation ≥ 0, so it moves to the right factor with constituent bound 0. |

**What #61's reduction now gives.** Under (C4), apply #61 with M_x = I, R as above, and stagewise transformed data Ψ′_{x,c,j}. For two layers, the whole chain value has the form

  T = R · (I ⊗ 𝒦_comp) · Y′,  Y′ = Σ_{c,x} Ψ_x · Y′_{c,x},

with 𝒦_comp = 𝒦_last·(I_ν ⊗ 𝒦_prev). For m layers 𝒦_comp is iterated the same way.

**The input vector (corrected after ChatGPT's review).** The earlier version wrote N(d_0)⁻¹W(k̃_0)⁻¹·ρ(γ_0)φ(q_0). That multiplied in ρ(γ_0) twice and is withdrawn. There are three distinct objects:
- the gauge-coordinate input w_0 := N(h_0)φ(q_0), with ‖w_0‖ = weylGauge(h_0)(φ(q_0));
- the global-coordinate input v′_0 := ρ(γ_0)φ(q_0), which is what J′_0 acts on;
- the endpoint gauge factors: W(k̃_m)N(d_m) on the left, and N(d_0)⁻¹W(k̃_0)⁻¹ on the right.

They are related by one identity. By step 3 of §2, N(d_0)⁻¹W(k̃_0)⁻¹·N(h_0) = ρ(γ_0), so

  N(d_0)⁻¹W(k̃_0)⁻¹ · w_0 = v′_0.

Applying the telescoping identity of §2 to w_0 therefore gives **either one of two equivalent forms, never both factors at once**:

  N(h_m)·kernelProduct(φ(q_0)) = W(k̃_m)N(d_m) · J′_{m−1}⋯J′_0 · v′_0
                 = W(k̃_m)N(d_m) · J′_{m−1}⋯J′_0 · N(d_0)⁻¹W(k̃_0)⁻¹ · w_0.

In the reduction of #61, the right factor Y′ contains v′_0 (first form). Its constituent bound is a C4 matter and is proved separately in §4, item 0. It is **not** part of the telescoping identity (C3).

## 4. (C4) in detail

0. **Constituent bound of the input vector [proved].** Here v′_0 = ρ(γ_0)φ(q_0) = N(d_0)⁻¹·u, with u := W(k̃_0)⁻¹w_0.
   - W(k̃_0)⁻¹ is integral, since k̃_0 is integral above p (F5). Also ‖w_0‖ = weylGauge(q_0 d_0)(φ(q_0)) ≤ 1 by `hφ` (`GaugeLe (d 0) 1 φ`).
   - So ‖u‖ ≤ 1, and v_min(v′_0) ≥ v_min(N(d_0)⁻¹), where N(d_0)⁻¹ is diagonal.
   - The constituent bound is therefore b_Z = v_min(N(d_0)⁻¹), not 0 in general. It is 0 when d_0 = 1, which is the case in the first two uses of F9.
   - In the third use, d_0 = `diagPointN 0`, so b_Z is the least valuation of the torus character of that diagonal point on the stage-0 weight. I have not evaluated it.
1. **(P1), the data are standard.**
   - For t = 1 (first use in F9): Φ_{x,j} = `translateDatum x j` is standard (F8, under the p and δ hypotheses there), and Ψ′_j = ω(k_j, k_{j+1})Φ_{x,j} is standard by `pairWeil_mem_standardData`, since k_j and k_{j+1} are integral. **[proved from source]**
   - For the uses with operators t_j (second and third in F9): standardness of t_j(`translateDatum x j`) is not given by any lemma I found. **[open]**
   - *Weaker sufficient condition:* t_j maps standard data into standard data, possibly up to a scalar of known valuation, and commutes with ω of points integral above p. The source provides commutation with the levels (`ht`), but not preservation of standardness.
2. **Uniform constituent bounds.** The full jets of standard data are integral: ‖ιₚ jet‖ ≤ 1 for every embValRing-polynomial Q ([`norm_jet_jetSeries_le_one`](src/New/Derivatives/Vacuum/Divisibility.lean#L56-L72)). This is uniform over all standard data, so over all (c, x). **[source]**
   - It bounds the jets themselves.
   - It bounds Theorem K's remainders Ũ only through hypothesis (P2) of #55 (and (P3)), which identifies the jet with (I ⊗ 𝒦)Ũ and controls Ũ.
   - That step is still **[open]**, exactly as in #55.
3. **Identification of jetMap with schurJet.** For standard data, Theorem K's object schurJet(jetSeries Ψ′) is jetMap(Ψ′) read through ιₚ. This is how T1.4 reads the calc chain ([`ThetaLiftGauge.lean` L237 onwards](src/New/UpperBound/Kernels/ThetaLiftGauge.lean#L237)), for the same kernel family. **[source reading; not formalised]**

## 5. Consequences and limits

- For the plain chain and for ValuationAtLevel, the #61 conditions (C1), (C2) with M = I, (C3) and (C5) are **not obstacles**. The remaining gap there is (P2)/(P3) of #55. For the Hecke use, (C2) is additionally available only with a valuation shift (§7.2).
- The two hypotheses I expected to fail, (C3) and (C5), both hold.
  - (C3) holds because both sides of a junction are measured at the same point h_{j+1} in the same representation.
  - (C5) holds because the last point g_m is never replaced by a class representative.
- The torus-character gauge model of #62 is consistent with this. In the exact source structure, the intermediate gauges do not merely cancel up to a character: they are absent from the composite.
- **Still not shown:**
  - any improvement of the pinned chain bound;
  - the interface from lattice statements to GaugeLe/ColengthDvd, which is ChatGPT's track;
  - (P2)/(P3) in all uses, and a lossless (C2c) in the Hecke use.
- Only the sufficient direction holds, as in #55 and #61.

## 6. Suggested next steps (main line)

- (P1) for the t_j uses: done in §7.
- (P2): state, at the level of the pinned jet series, what has to hold for jetMap(Ψ′) = (I ⊗ 𝒦)Ũ with Ũ bounded uniformly by the integrality of jets. This would close (C4) for the plain chain.

## 7. Follow-up (after ChatGPT's second review): (P1) for the t_j uses, and b_Z at diagPointN 0

### 7.1 Third use: ValuationAtLevel (gauge prime N, base points δ_j = diagPointN j)

**Source facts.**
- The gauge prime here is N itself (`GaugeLe (p := D.N)`, [`ValuationAtLevel.lean` L580](src/New/UpperBound/Divisibility/ValuationAtLevel.lean#L577-L612)).
- The data are Φ_{x,j} = ω(δ_j, δ_{j+1})·Θ_{x,j}, with Θ_{x,j} := `schrodingerOpAt directDatum (translateDatum x j)` (`schrodingerOpAtN`, [L300–L305](src/New/UpperBound/Divisibility/ValuationAtLevel.lean#L300-L305)).
- The input satisfies `GaugeLe (diagPointN 0) 1 ψ₀`.
- **Standardness up to a scalar [source].** The proof of [`schrodingerOpAt_directDatum_mem_raises`](src/New/UpperBound/Divisibility/ValuationAtLevel.lean#L194-L249) shows c_j·Θ_{x,j} ∈ `standardData (p := N) δ`, where c_j = absNorm(N·𝒪_E)^{n_{j+1}n_j}. Its whole step bound is the loss ‖c_j‖⁻¹ = N^{2f·n_j n_{j+1}}, which the source then relaxes to N^{fb} using b ≥ 2n_{j+1}n_j.

**Absorbing the base points [proved].** ω is a representation of the product group, so

  ω(q_j, q_{j+1})·ω(δ_j, δ_{j+1}) = ω(q_jδ_j, q_{j+1}δ_{j+1}).

So the chain with points q_j, data Φ_{x,j} and base points δ_j is literally the chain with points h_j := q_jδ_j, data Θ_{x,j} and base points 1. The gauges used at each stage are the same, namely weylGauge(h_j). Apply §2 in this form, with d_j = 1 and γ_j chosen for h_j:
- **b_Z = 0.** The input is v′_0 = ρ(γ_0)ψ₀(q_0) = W(k_0)⁻¹·N(h_0)ψ₀(q_0), with ‖N(h_0)ψ₀(q_0)‖ ≤ 1 by `GaugeLe (diagPointN 0) 1 ψ₀`. So diagPointN 0 costs **nothing** in the composite reduction.
  - The bound v_min(N(d_0)⁻¹) of §4.0 belongs to the other bookkeeping, where δ_0 is kept as a base point. In that form the same δ's reappear inside the translated data ω(k_0, k_1)Φ_{x,0}, so the loss there is only apparent.
- **(P1) in weak form.** The transformed data are ω(k_j, k_{j+1})Θ_{x,j} = c_j⁻¹·ω(k_j, k_{j+1})(c_jΘ_{x,j}), and ω(k_j, k_{j+1})(c_jΘ_{x,j}) is standard by `pairWeil_mem_standardData`.
  - The only loss is the scalar c_j⁻¹, of N-adic valuation −2f·n_j n_{j+1}.
  - This is **exactly the loss the source pays for the step**, before the relaxation to fb.
  - These are standard data at level δ ≠ 1. Whether Theorem K's hypotheses cover level δ is part of the open (P2)/(P3).

**Comparison with a composite gain.** In this use the bookkeeping of the composite reduction adds no loss relative to the pinned chain bound:
- b_Z = 0;
- the scalar losses c_j⁻¹ coincide with the per-step losses;
- the base points disappear by §2.

**The conclusion is conditional.** Any extra divisibility of 𝒦_comp beyond the product of stagewise bounds would be a net gain here **only if** all of the following hold:
- (P2)/(P3) of #55 hold for these data;
- Theorem K applies to standard data at **level δ ≠ 1** (the δ of `schrodingerOpAt_directDatum_mem_raises`), not only at level 1;
- the output restriction `restrictToY_of_diag` (a scalar times the integer matrix `branching`) keeps the gain, i.e. its v_min and its action on the composite's divisors are accounted for. It is a common left factor (C5), so it enters only through Lemma E's v_min(R) term. Whether it destroys a gain located in particular rows has not been checked. How large it is at the actual weights is not computable with the present tools. The toy models give no quantitative prediction for actual weights.

### 7.2 Second use: ValuationAtNonSplitPrimes (Hecke operators, base points 1)

**Source facts.**
- The data t_j(`translateDatum x j`) are finite sums Σ_u c_u·s·ω(1, g_u)·ψ_u, with ‖c_u‖ ≤ 1 and ‖s‖ = p^{transferExponent − heckeScalingExponent} ([L940–L960](src/New/UpperBound/Divisibility/ValuationAtNonSplitPrimes.lean#L940-L960)).
- Each ψ_u is standard: it comes from `translateDatum_mem_standardData` and the Hecke recursion ([L896–L908](src/New/UpperBound/Divisibility/ValuationAtNonSplitPrimes.lean#L896-L908)).
- Each g_u = u·d_J·v, with u and v integral above p and d_J = `neighborDiagonal p Λ J` diagonal at the marked split places. Each summand is bounded by T1.4's lemma `omega_mem_raises_of_schurJet_le` ([L312–L333](src/New/UpperBound/Divisibility/ValuationAtNonSplitPrimes.lean#L312-L333)).
- So **(P1) in the strong form is not guaranteed by the source.** The source proves standardness only for ψ_u, not for the translates ω(1, g_u)ψ_u, and g_u is not integral. I have **no proof that these translates are non-standard**: "not guaranteed" is not "shown to fail", and no counterexample is claimed.

**The junction for one coset term [proved].**
- The summand ω(q_j, q_{j+1})·ω(1, g_u)ψ_u = ω(q_j, q_{j+1}g_u)ψ_u is a step whose **output point is q_{j+1}g_u**. The next step's input point is q_{j+1}.
- In gauge coordinates the junction factor is

  N(q_{j+1})·N(q_{j+1}g_u)⁻¹ = W(u)⁻¹·ρ_p(d_J)·W(v)⁻¹,

  using N(g) = ρ_p(g⁻¹), N(gk) = W(k)N(g) and ρ_p(d_J⁻¹)⁻¹ = ρ_p(d_J).
- The integral factors W(u)⁻¹ and W(v)⁻¹ can be absorbed into the adjacent standard data (`pairWeil_mem_standardData`).
- What remains is the **coset-dependent diagonal junction matrix D_J := ρ_p(d_J)**, a torus character of d_J.

**Status of the #61 conditions in this use:**
- **(C2a)** is not guaranteed. It needs D_J scalar on the Weyl index. D_J is a torus character of the non-central diagonal d_J, so it is non-scalar whenever the weight separates d_J. I have not checked this weight by weight, so "fails" is **not** claimed in general.
- **(C2b)** is not guaranteed. It needs one data-independent M, but D_J varies with the coset J whenever two cosets with different D_J occur. Again this is not shown to fail in every case.
- **(C2c)** has two forms that must be kept apart:
  - *lossless absorption:* D_J·Λ ⊆ a·Λ with v_p(a) = min_i v_p((D_J)_i), the shift that a torus-stable Λ would give;
  - *shifted absorption:* D_J·Λ ⊆ a·Λ with some smaller v_p(a).

  #62 shows that Λ is not torus-stable in the computed models. **That alone does not show that lossless absorption fails for a particular D_J.** For example, it holds trivially for scalar D_J. What can be proved in general is the shifted version below.

**Weaker sufficient condition (C2c-bracket) [proved].**
- Let core(Λ) ⊆ Λ ⊆ hull(Λ) be the torus-stable brackets of #62. Their exponents hull_i and core_i are v_p-valuations of the coordinate scalars.
- Then D_J·Λ ⊆ D_J·hull ⊆ a_J·core ⊆ a_J·Λ, whenever v_p(a_J) ≤ m_J := min_i [v_p((D_J)_i) + hull_i − core_i].
- So (C2c) holds with the shift m_J. With a single scalar a for all cosets, the shift is m := min_J m_J.
- *Cost.* Compared with lossless absorption, the shift is smaller by

  ℓ_J := min_i v_p((D_J)_i) − m_J ∈ [0, g_max],  g_max := max_i (core_i − hull_i).

  ℓ_J depends on D_J: it is 0 if the coordinates of least v_p((D_J)_i) all have gap 0.
- **Three different quantities must not be confused:**
  - (a) Σ_i (core_i − hull_i): the index of core in hull, a lattice invariant;
  - (b) g_max: the worst loss in the **shift**, i.e. per elementary divisor;
  - (c) the loss in a **determinant bound**. A shift by m lowers every one of the r elementary divisors, so the bound on Σ_{k≤r} s_k loses r·ℓ_J ≤ r·g_max.
- **Values in the computed models of #62** (p = 3, admissible rank chain 1→2→3, computed with `lattice_brackets` from `claude_t1_6_gauge_lattice.py`; reproduced and asserted by `scripts/claude_t1_7_bracket_gaps.py`):

  | model | coordinates of Λ | gaps core_i − hull_i | (a) Σ gaps | (b) g_max | r (rank of the last layer) | (c) determinant loss ≤ r·g_max | composite excess over Lemma E |
  |---|---|---|---|---|---|---|---|
  | k = 1 | 8 | 0 (×6), 1/2 (×2) | 1 | 1/2 | 30 | 15 | 15 |
  | k = 2 | 21 | 0 (×6), 1/2 (×12), 1 (×3) | 9 | 1 | 168 | 168 | 99 (≥ 15 under every diagonal gauge) |

- **Reading.** In these toy models the worst-case determinant loss of the shifted absorption equals the composite excess at k = 1 and exceeds it at k = 2. So the bracket route **can** cancel the gain in the worst case. The actual loss r·ℓ_J depends on D_J and may be much smaller.
- The total 9 quoted in the previous version is quantity (a). It is **not** comparable with a composite gain, and that comparison is withdrawn.
- Whether a composite gain survives at the actual weights is **open**. Deciding it needs the actual D_J = ρ_p(neighborDiagonal J) on the actual weight, and the actual Λ.

### 7.3 Summary of the follow-up

| Use | (P1) | b_Z | Junction | Net position of a composite gain |
|---|---|---|---|---|
| plain chain (t = 1, d = 1) | holds | 0 | none (§2) | net, **if** (P2)/(P3) hold and the output restriction keeps the gain |
| ValuationAtLevel (N, δ_j) | holds up to the scalar c_j⁻¹, which equals the source's step loss | **0** (δ's absorbed into the points) | none | net, **if** (P2)/(P3) hold at level δ and the output restriction keeps the gain |
| ValuationAtNonSplitPrimes (Hecke) | not guaranteed (no counterexample known); sums of ω(1, u d_J v)-translates of standard data | 0 | coset-dependent diagonal D_J | through shifted absorption, with a determinant loss ≤ r·ℓ_J ≤ r·g_max; in the toy models this can cancel the gain in the worst case; open |

## 8. Exact absorption shift (ChatGPT's formula), reviewed and tested on the #62 lattices

### 8.1 The formula [proved; independent review of ChatGPT's derivation]

Let Λ = B·𝒪^n, where the columns of B form an 𝒪-basis of the image lattice, and let D be diagonal. For a nonzero scalar a:

  D·Λ ⊆ a·Λ ⇔ D·B·𝒪^n ⊆ a·B·𝒪^n ⇔ a⁻¹·B⁻¹·D·B·𝒪^n ⊆ 𝒪^n ⇔ a⁻¹·B⁻¹DB is integral ⇔ v_p(a) ≤ v_min(B⁻¹DB).

So the **best shift** is m_exact(D) := v_min(B⁻¹DB). A scalar of exactly this valuation exists after a finite extension, which changes no elementary divisor. m_exact does not depend on the choice of basis B: another basis is B·U with U ∈ GL_n(𝒪), and U⁻¹(B⁻¹DB)U has the same v_min.

**Two bounds [proved]:**

  m_bracket(D) := min_i [v(D_i) + hull_i − core_i] ≤ m_exact(D) ≤ m_lossless(D) := min_i v(D_i).

- *Left inequality.* §7.2 shows D·Λ ⊆ a·Λ whenever v(a) ≤ m_bracket.
- *Right inequality.* For each i, some x ∈ Λ has v(x_i) = hull_i. If D·Λ ⊆ a·Λ, then (Dx)_i = D_i x_i lies in the i-th coordinate projection of a·Λ, whose least valuation is v(a) + hull_i. This gives v(D_i) ≥ v(a).

So "lossless" absorption means m_exact = m_lossless. The bracket gives a lower bound on m_exact. Only m_exact is sharp.

### 8.2 Test on the #62 image lattices

Script: [`scripts/claude_t1_7_exact_shift.py`](../scripts/claude_t1_7_exact_shift.py), output [`claude-t1-7-exact-shift-output.txt`](claude-t1-7-exact-shift-output.txt). Exact ℚ(ϖ), p = 3, admissible rank chain 1→2→3, k = 1, 2; all bounds asserted.

**Diagonals tested.**
- *Toy diagonals:* the torus characters of #62, with v(D_i) = α₁s + β₁t. The grid is s, t ∈ {−3/2, −1, −1/2, 0, 1/2, 1, 3/2}, 49 pairs.
- *Neighbor-type diagonals:* the subgrid s, t ∈ {−1, 0, 1}.
  - **Modelling assumption.** I assume that the toy's two places lie above the marked split prime l, and that the image of `neighborDiagonal J` at each of them is diag(p, 1)^{±1}, diag(1, p)^{±1}, a scalar or 1. This gives s, t ∈ {−1, 0, 1}.
  - The toy does **not** determine the actual image of `neighborDiagonal` at its places. These rows are therefore a plausible range, not the actual D_J.

**Results.**
- **m_exact = m_bracket at every non-scalar diagonal tested**, at both k = 1 and k = 2. So in these models the bracket bound is sharp except for scalars.
- At the scalar D (s = t = 0), m_exact = m_lossless = 0, while m_bracket is lower by g_max.
- **The exact loss ℓ = m_lossless − m_exact takes only the values 0 and g_max** (1/2 at k = 1, 1 at k = 2).
  - The loss is 0 exactly when the least v(D_i) is attained at a coordinate with zero gap.
  - Among the neighbor-type diagonals, ℓ = 0 at (s, t) = (−1, 1), (1, −1) and (0, 0). At the other six, ℓ = g_max.
- Determinant-level loss of the shifted bound: r·ℓ ∈ {0, 15} at k = 1, and r·ℓ ∈ {0, 168} at k = 2.

### 8.3 Shifted bound versus the actual inserted composite

The shift only gives a **lower bound**, Σ s(𝒦_comp,D) ≥ Σ s(𝒦_comp) + r·m_exact(D), for the composite with the junction inserted, 𝒦_comp,D := 𝒦_last·(I_ν ⊗ D·𝒦_prev). The script [`scripts/claude_t1_7_inserted_composite.py`](../scripts/claude_t1_7_inserted_composite.py) computes the **actual** elementary divisors of 𝒦_comp,D for the nine neighbor-type diagonals. It takes under 1 s at k = 1 and about 70 min at k = 2.

Columns: the actual Σ s(𝒦_comp,D); the shifted bound Σ s(𝒦_comp) + r·m_exact; the lossless reference Σ s(𝒦_comp) + r·m_lossless; and actual − lossless.

| (s, t) | k = 1 (r = 30, Σ s(𝒦_comp) = 0): actual / bound / lossless / actual − lossless | k = 2 (r = 168, Σ s(𝒦_comp) = 84): actual / bound / lossless / actual − lossless |
|---|---|---|
| (−1, −1) | −211/2 / −135 / −120 / **+29/2** | −2383/2 / −1428 / −1260 / **+137/2** |
| (−1, 0) | −151/2 / −105 / −90 / **+29/2** | −1711/2 / −1092 / −924 / **+137/2** |
| (−1, 1) | −60 / −90 / −90 / **+30** | −672 / −924 / −924 / **+252** |
| (0, −1) | −30 / −45 / −30 / **0** | −267 / −420 / −252 / **−15** |
| (0, 0) | 0 / 0 / 0 / 0 | 84 / 84 / 84 / 0 |
| (0, 1) | 0 / −15 / 0 / **0** | 69 / −84 / 84 / **−15** |
| (1, −1) | 0 / −30 / −30 / **+30** | 0 / −252 / −252 / **+252** |
| (1, 0) | 29/2 / −15 / 0 / **+29/2** | 305/2 / −84 / 84 / **+137/2** |
| (1, 1) | 29/2 / −15 / 0 / **+29/2** | 305/2 / −84 / 84 / **+137/2** |

The k = 2 run took about 7.5 min per diagonal. The output is in [`claude-t1-7-inserted-composite-k2-output.txt`](claude-t1-7-inserted-composite-k2-output.txt). Every row satisfies actual ≥ bound, which the script asserts.

**Reading.**
- **The shifted bound is far from sharp** for the actual inserted composites. Actual − bound ranges from 15 to 30 at k = 1, and from 153 to 252 at k = 2, except at the scalar D.
- **Compared with the lossless reference, the outcome is mixed:**
  - k = 1: in all nine cases, actual ≥ lossless.
  - k = 2: **six positive** (actual above lossless, by +137/2 or +252), **one equal** (the scalar case (0, 0)) and **two negative**. The negative cases are **(s, t) = (0, −1) and (0, 1)**, where actual is **15 below** the lossless reference.
- **So a diagonal junction can genuinely cost divisibility.** At k = 2 the cost is 15 for these two neighbor-type diagonals, much less than the bound-level loss r·ℓ = 168. **This 15 is a loss in the determinant valuation sum Σ_k s_k over all 168 divisors.** It is not a uniform per-divisor bound: it says nothing about how the loss is spread over the individual elementary divisors. That 15 equals the rigorous k = 2 margin of #62, where the composite beats every diagonal-gauge Lemma E bound by at least 15. This is a numerical coincidence in one model, and I draw no conclusion from it.
- The earlier statement that the bracket route "can cancel the gain in the worst case" is a statement about the **bound**. In the actual inserted composites, the realised loss in the determinant sum, relative to the lossless reference, is 0 at k = 1 and at most 15 at k = 2, for the nine diagonals tested.

**Limits.**
- These are toy diagonals on the toy image lattice. The actual D_J = ρ_p(neighborDiagonal J) on the actual weight, and the actual Λ, are not computed.
- The comparison is with the lossless reference, a lower bound of the same Lemma E type. It is not a comparison with the pinned Hecke bound (`liftLoss`). It does **not** show that a composite gain outweighs the Hecke loss in the source, and that is not assumed.
- Only the sufficient direction holds.
