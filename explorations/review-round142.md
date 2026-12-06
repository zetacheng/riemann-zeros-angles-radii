# Round 142 · Independent review (Claude)

Reviewed head: `36759cc8b0f256e85b50e9b65900f0157dbbbde4` (PR #53). Reviewer: Claude. This is one of two AI reviews. Neither replaces a formal proof check or external peer review.

## Verdict

**PASS (Tier 2).** I found no mathematical error in Decision A on its stated local domain:
- odd p inert in ℚ(√−d), with p ∤ d·q₁;
- full order o = ord_{q₁}(−p) > 2;
- the actual rank-one level-one module L₁;
- the Round 141 ideal-valued normal form.

The scope notes in §5 are presentation and interface points, not conditions on the result.

## 1. Scope and protected content

- The diff against `origin/main` touches only:
  - `explorations/round142-*.md`, the dependency map, the research map, the register and the log;
  - `scripts/round142_higher_partner.py`;
  - the new Lean 4.19.0 file `lean/RiemannHigherPartner.lean` and an additive lakefile entry.
- `paper/`, `notes/`, `validation/`, `data/`, `lean-upstream/` and `.github/` are unchanged. The accepted cold-build verification of the pinned upstream inputs therefore still applies.
- No existing file of the Lean 4.19.0 tree is modified.
- The Count bound, M3, Level IV and v50 are untouched, and no RH claim is made.
- Final-head check `build`: success.
- In a separate worktree, all 72 regression scripts pass, including the new script. The working tree stayed clean.

## 2. Lean statements

- **`det_row_bound`.** A rowwise valuation bound multiplies across a determinant, via the Leibniz expansion and the ultrametric inequality. This holds over any valued field, with no discreteness.
- **`shared_remainders_cancel`.** The two-step elimination identity for three rows, with the multipliers fixed in advance.
- **`frobenius_edge_sum`.** In characteristic p, (Σ edge)^{p^j} = Σ edge^{p^j}.

All three are generic. As stated in the PR, the theta-specific extraction, the support isolation and the image bounds are written proofs.

## 3. Written mathematics checked by hand

**Support isolation (o > 2).** On S = {τ, gτ} with caps (p³, p²), the only surviving exponent monomials are the powers of w = z_τ^p z_{gτ} with coefficients C_j = c·l′_{1j}:
- the reverse e = 1 edge needs g²τ ∈ S, hence o | 2;
- an e = 3 forward edge needs g³τ ∈ S, hence o | 2;
- e = 3 reverse edges and loops exceed the caps;
- e ≥ 5 exceeds the total degree.

On the v-support, the same holds with C_v·v. In the case o = 3 only the e = 3 loop z_τ^{p³+1} survives, and its coefficient is 1. Characteristic-zero powers of Γ₁ restricted to S are exactly w^{p^j}.

**Dominance in E_m.** A partition with s₀ = Σk_j < m has excess valuation (m − s₀)ε + v(m!) − Σv(k_j!) > 0. This uses v(m!) ≥ v((Σk_j)!) ≥ Σv(k_j!).

**Leading scales.**
- For the w-rows, v(L_n) = v((pn)!) + v(n!) − n/(p−1) − nε − v(n!) = v(n!).
- For the v-row, v(L_v) = (p² + p + 1) − (p + 1/(p−1)) − ε = p². This agrees with v(κ₃) = p² in Proposition P of PR #52.

**Elimination.**
- v(H_{n,r}) = rε + v(n!) − v((n−r)!).
- The multiplier H_{p²,2}/H_{p,2} has valuation exactly 1.
- For r ≤ p, the coefficients of B′_{p²} gain the extra unit for two reasons: the integer products Π_{a=2}^{r−1}(n − a) agree mod p for n = p and n = p², and the corrections δ_m have v(δ_m) ≥ (p−1)ε = p − 2 ≥ 1.
- For r > p, the factorial interval contains both p² and p² − p.
- The row thresholds are (0, ε, 1+2ε, ε, 3+3ε), with sum 4 + 7ε. The scaling restored is Σv(L_i) = p² + p + 2, which equals v(J₅) − 5u, so no imposed scaling is counted as gain.

**Upper witness.** I computed the ten pair gaps g = 1 + min v(δ) independently.
- Gap 1: (0, w), (0, v), (w, pw), (w, v), (w, p²w), (pw, v), (v, p²w).
- Gap 2: (0, pw), (pw, p²w).
- Gap 3: (0, p²w).

The column costs Σ_{k<i} are 0, 1, 3, 3, 7, with total 14. The all-k sums are 7, 4, 6, 4, 7, giving p⁷R⁵ ⊆ M_*. In the self case o = 3 the v-index is (p³+1)e_τ, and all its gaps are still 1. All five characters are residually trivial, since the residue at g^eτ is the inverse p^e-power for odd e. So the attained gaps come from the accepted Round 141 character-gap theorem. The factors T_η − λ_k(η) are integral endomorphisms of L₁ (pinned `omega_mem_standardData`), and the witness is triangular.

## 4. Independent recomputation

[`scripts/claude_review_round142_check.py`](../scripts/claude_review_round142_check.py) is my own code and shares nothing with the PR script. It treats c as a symbol of valuation −ε and draws random rational p-units for l′_{1j} (fixed seed). It computes E_m exactly as Laurent polynomials in c, and it computes 1/E_n as a truncated series in c⁻¹. It then evaluates lower bounds on valuations. For p = 3, 5, 7, with two unit draws each:
- v(E_m) = −mε − v(m!) for all m ≤ p²;
- v(H_{n,r}) ≥ rε + j for n = p^j;
- the multiplier H_{p²,2}/H_{p,2} has valuation 1;
- min_r [v(coefficient of W_r in B′_{p²}) − (3 + rε)] = 0. So the bound 3 + rε holds and is **attained** for some r.

The PR script reproduces the table: gaps [125/12, 14], [5251/478, 14] and [116131/10558, 14] at (d, p) = (230999, 13), (230999, 479), (46199, 10559).

## 5. Scope notes

1. **Different baselines.** The five projection ideals sit at u + (0, 0, 1, p², p+1). The relative gain is measured against the product of these separate ideals. For any colength application, rows whose baseline already exceeds the target threshold cost nothing and gain nothing. This applies especially to b_v (offset p²) and b_{p²} (offset p+1). Translating 4 + 7ε into a saving requires the absolute target, as the colength interface note says.
2. **Rank one versus actual Schur rows.** The result is about rank-one jets on L₁, realized through the rank-two slice f ⊠ f₀. Transfer to the weighted Schur rows of the actual lifts in compositeLift is not claimed. It is target T1 of PR #54.
3. **Consistency with PR #52 and PR #54.**
   - Rows b₁ and b_v have threshold ε, as Proposition P predicts for e = 1, 3.
   - The Frobenius-power rows b_p and b_{p²} share the remainder W₁, and the PR correctly uses it once as a pivot.
   - The unitriangular elimination is an instance of the uniform row congruence of Lemma R, and the box thresholds are the inputs that Lemma S needs.
4. **Upper bound.** The upper bound uses the attained character gaps of Round 141, which are accepted. The optimal cut in [4+7ε, 14], its attainment, and the intermediate residue ranks remain open, as stated.

Merge remains subject to the author's explicit authorization.
