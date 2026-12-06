# compositeLift and theta jets: where a joint jet restriction could enter

*Exploratory structural analysis by Claude (Tier 1 proposal). It continues [the Hermitian–Frobenius bridge](claude-hermitian-frobenius-bridge.md) and the [local colength discussion](round141-first-partner-strictness.md). It contains written arguments and source reading only, with no new computation. It does not change Count, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

| Item | Status |
|---|---|
| §1 Where the pinned proof uses jets | Source reading at pin 5b395ff |
| §2 Matrix model of the composite lift | Reformulation of pinned statements |
| §3 Lemma R: a uniform row congruence survives the chain-datum sum and the restriction | Proved here (elementary) |
| §4 Two obstacles: all-pairs minimum, and the actual degree profile | Analysis; open |
| §5 Next theorem targets | Proposal |

## 1. Where the pinned proof uses theta jets

**Composite lift.** [`compositeLift`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Objects/Columns.lean#L1021-L1024) is a chain of m = 2ϱ + 2 theta lifts X₀ → ⋯ → X_m, followed by the restriction `restrictToY`. Each lift's datum is a Heisenberg translate of the integral vacuum of Hom(X_j, X_{j+1}) (`translateDatum`), so these are the same kind of admitted signed generators as in Round 141, but in higher rank.

**Reduction to a weak chain datum.** Away from N, [`IsChainDatum.exists_isWeakChainDatum_compositeLift_eq`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/ChainDatumExpansion.lean#L364-L367) rewrites it as `restrictedChain Ψ′` for a weak chain datum Ψ′. The values of Ψ′ are integral away from the twist level, with denominator 1.

**Value formula.** [`chainCombination_eq_sum`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Divisibility/ChainValuation.lean#L162-L172) writes each value as

  Σ_{classes} Σ_{x ∈ supp Ψ} Ψ(x) · kernelProduct(Φ x)(φ)(points).

**One lift: entrywise bound.** [`omega_mem_raises_of_schurJet_le`](https://github.com/leanprover-community/riemann-hypothesis/blob/5b395ffb49b628e2f373f664a8160f4fbfb7e88c/src/New/UpperBound/Kernels/ThetaLiftGauge.lean#L183-L211) bounds the gauge growth of one lift by max(B, 0). Here B is a **common bound on every weighted entry** of the Schur jet matrices `schurJet κ (jetSeries c f)`, over all standard data f. In matrix terms, this uses only the minimal entry valuation of each lift, i.e. its first determinantal ideal. The chain bound `gaugeLe_chain` adds these exponents over the m lifts.

**Colength at exceptional primes.** At an exceptional prime, `exists_colengthDvd_gaugeLe_compositeLift` takes S_p = Y^m·M + p^{j_p}·M. Its colength comes from the elementary divisors of the scaled **Hecke** operators (`isOntoUpToColength_prod_scaledHeckeOperator_pow`), not from any joint structure of the jets.

**Consequence.** As far as these statements show, no joint restriction among jet entries, such as Round 141's 𝔡 ⊊ J₁, is used anywhere in the pinned divisibility argument. A joint gain is therefore not already counted at the level of these lemmas. Whether the Hecke mechanism captures equivalent information implicitly is open.

## 2. Matrix model

Fix a prime p ≠ N coprime to the twist level, the finite sets of classes at the levels K_j, and bases of the Weyl modules. Then:
- A source form is a vector φ of its values on classes.
- Lift j, with datum Φ_{x,j}, is a matrix K_{j,x}. Its rows are indexed by (class at level j+1, output Weyl index i′), its columns by (class at level j, input Weyl index i).
- Its entries are weighted Schur jet entries of the translates ω(g, h)Φ_{x,j}.
- The restriction to Y_m is a fixed matrix R (point restriction, then the integral branching matrix, then a p-unit scalar for p ≠ N).

The composite observation map on source forms is

  **T = R · Σ_{x ∈ supp Ψ′} Ψ′(x) · K_{m,x} · K_{m−1,x} ⋯ K_{1,x}.**

The local colength question is then about the elementary divisors of T over the valuation ring R_emb = K_ι ∩ 𝒪_{ℂ_p}. A finite matrix over a valuation ring diagonalizes by least-valuation pivots, so no DVR descent is needed.

Two features matter:
- **T is a sum over x of products.** Determinantal ideals behave well under products (Cauchy–Binet gives I_k(AB) ⊆ I_k(A)·I_k(B)), but **not** under sums, because minors of a sum mix rows from different summands. So a bound on minors of each chain separately does not survive the Ψ′-sum.
- **The relevant minors must be minors of T itself.** ChatGPT's worry that a single coefficient L = c₁a + c₂b may cancel the main term concerns individual linear functionals. Colength depends on determinantal ideals, and these change only by det C under an invertible recombination C of observation rows. They lose the gain only if the observations collapse to rank one in the relevant directions.

## 3. Lemma R: a uniform row congruence survives

**Lemma R.** Let S = Σ_x c_x·K_x·M_x, where:
- the c_x are p-integral;
- the M_x are arbitrary matrices over 𝒪 with the same column space;
- every K_x has two distinguished rows α, β satisfying **K_x[β, ·] = κ·K_x[α, ·] + E_x**, with the **same** κ ∈ ℂ_p for all x, and with every entry of every E_x of valuation ≥ t.

Then S[β, ·] − κ·S[α, ·] = Σ_x c_x E_x M_x has all entries of valuation ≥ t. Hence:
1. Choose κ′ ∈ R_emb with v(κ − κ′) large; ι(ℚ̄) is dense in ℂ_p. The unimodular row operation β ↦ β − κ′α over R_emb turns rows (α, β) of S into rows (α, ρ) with all entries of ρ of valuation ≥ t.
2. Every 2×2 minor of S on rows {α, β} has valuation ≥ min v(S[α, ·]) + t.
3. For any matrix R over 𝒪 on the left, I_k(R·S) ⊆ I_k(S) by Cauchy–Binet, so lower bounds on the determinantal ideals of S pass to T = R·S.

*Proof.* Right multiplication by M_x and integral linear combination preserve the identity between rows α and β, because κ does not depend on x. The rest is linear algebra over a valuation ring. ∎

The uniformity of κ is exactly what Round 141 and Proposition P supply. There, b(f) = κ·a(f) + e(f) holds **for every admitted input f**, with κ = (p−1)!·l′_{1,0} (or κ_e) depending only on the common normal form (ϖ, l′), and with v(e(f)) ≥ u + ε uniformly. All translates ω(g, h)Φ that appear as kernel entries are admitted inputs, since the standard data are stable under integral-above-p translations (pinned `omega_mem_standardData`).

**Where the congruence must sit.** Lemma R needs the congruence on rows of the **last** lift K_{m,x}, i.e. between two output Weyl components of the final stage. Then T = R·Σ_x Ψ′(x)·K_{m,x}·(K_{m−1,x} ⋯ K_{1,x}) has exactly the shape of Lemma R, with M_x the earlier part of the chain.

A congruence placed in an earlier lift K_{j,x} with j < m is mixed by the x-dependent left factors K_{m,x} ⋯ K_{j+1,x}, and Lemma R does not apply.

If the earlier lifts lose divisibility (gauge growth p^{r} for M_x), the bound becomes valuation ≥ t − r. This is the same shift that the main term suffers, so it is not a cancellation, but it must be tracked in absolute terms against the target h.

## 4. Two obstacles

**(a) The colength cost sees the minimum over all row pairs.**
- The second elementary divisor of T is governed by the smallest relative 2×2 minor over **all** pairs of rows, not just the distinguished pair.
- Round 140 found actual pairs, for example the parity-separated pair at d = 230999, p = 479, with 𝔡 = J₁, i.e. unit relative minors.
- If such a pair occurs among the rows of the same T, it removes any gain in s₂ coming from the (α, β) pair. A gain then survives only in further elementary divisors, if the separated directions are few.

A plausible remedy: if the observation map is equivariant for the rational norm-one torus, then rows with characters distinct modulo 𝔪 can be split by **integral** idempotents. These exist exactly when the character differences are units, which is the Round 140 separation criterion. The elementary divisors would then be computed block by block, and gains would live only in the residually degenerate character blocks. Whether T is equivariant in this sense, and for which torus, is **not** established here.

**(b) Actual degree profile.**
- Round 141's pair is (0, p·e_τ + e_{τ′}) for a rank-one jet. Inside an actual Schur jet matrix it appears as the swapped pair (β, α) vs (α, β) of Round 139, which has the same place profile.
- The actual lifts, however, take jets of the degree profile fixed by the weight: `columnCount`, which is a at the a-places, and the determinant exponents `lastEntry j`.
- So the needed statement is a **first-partner extraction at the actual profile**: two output Weyl components of the last lift whose rank-one constituents differ by a single coupling monomial z_τ^p z_{(−p)τ} at a collision-relevant tooth.
- Round 141's argument (common exponential, A·O-integral remainder, unique degree-(p+1) term) should generalize. It must be redone with the higher-degree remainder U_f, and the cross terms between U_f and the exponential are no longer absent once the base profile is nonzero.

## 5. Next theorem targets

1. **T1 (profile extraction).** For the last lift at an exceptional prime, exhibit two output Weyl indices i′_α, i′_β at the actual profile with K[β, ·] = κ·K[α, ·] + E uniformly over all admitted data, with κ independent of the datum and v(E) ≥ (row minimum) + ε′. Determine ε′, including the cross terms of §4(b).
2. **T2 (block structure).** Decide whether T splits integrally into residual character blocks under a torus action, and identify the degenerate blocks.
3. **T3 (count of degenerate directions).** In each degenerate block of rank k_b, Lemma R plus T1 gives k_b − 1 relative elementary divisors ≥ ε′. The candidate saving is Σ_b (k_b − 1)·min(h − s_base, ε′)₊, against the target h of `exists_colengthDvd_gaugeLe_compositeLift`. It must be compared with the actual Hecke-based colength `D.loss p · dim`.
4. **T4 (Data conditions).** Check T1–T3 at an exceptional prime that satisfies the actual `IsExceptional` and full-mark conditions. Check also that the orbit condition of Proposition P holds for the teeth used: at the full modulus, labels with o₁ odd have short π-orbits.

Division of labour as agreed:
- Codex: cross-tooth and multi-row work (T2/T3 inputs).
- ChatGPT: the ColengthDvd side (T3 comparison).
- Claude: T1.
