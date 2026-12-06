# Prime Chain: a falsification test of a graph model for 𝒦

*Exploratory study by Claude (Tier 1 proposal). It uses the [T1 step 1](claude-t1-universal-kernel-matrix.md) framework (merged, PR #55) and the [small models](claude-t1-step2-small-models.md) of PR #56, still open. It does not change Count, v50, the accepted Lean results, Level IV or M3, and it claims no RH progress.*

## Question

Can a "Prime Chain" graph determine the elementary divisors of the universal matrix 𝒦, so that layered ranks can be read off without recomputing 𝒦? As agreed, the test:
- starts from I − φ²;
- uses vertices that carry place, matrix coordinate and the full multidegree;
- distinguishes the characteristic-p structure from the characteristic-zero exponential;
- looks for a minimal counterexample if valuations alone do not suffice.

## 1. Exact correspondence: 𝒦 is a restricted exponential of a graded transmission network

Let 𝒱 be the set of multi-indices over (place, matrix coordinate). This is the vertex set: it records place, coordinate and the full multidegree, so although positions repeat along a Frobenius orbit, degrees keep growing. Define the weighted shift A on 𝒱 by A[ν + m, ν] = a_m, the characteristic-zero integer coefficient of the monomial m in C = Σ_{e odd, j} Γ_e^{p^j}. A raises degree, so it is nilpotent on each bounded region. Then

  **[z^{μ−ν}] exp(c′C) = Σ_k (c′^k / k!)·(A^k)[μ, ν],**  hence  **𝒦 = D_row · exp(c′A)|_{rows × cols},**

with D_row = diag(μ!·ϖ^{−|μ|}). Each entry of 𝒦 is a sum over **ordered walks** in the network, weighted by Π a_m·c′^k/k!. Different walks with the same endpoints add, and they can cancel.

The modulo-p skeleton of this network is the operator of Proposition G (PR #52): modulo p, C = ⟨φ𝐘, 𝐘⟩ with 𝐘 = (I − φ²)⁻¹z, so I − φ² is the characteristic-p "chain operator". The characteristic-zero lift A is **not** determined by it. For example, the characteristic-zero H^p contains mixed terms that vanish modulo p.

**Check (1).** The identity was verified **entrywise** in all five models of PR #56. The walks are counted explicitly, independently of the exp-series code.

## 2. Results

Script: [`scripts/claude_prime_chain_test.py`](../scripts/claude_prime_chain_test.py), with exact arithmetic in ℚ(ϖ), ϖ^{p²−1} = −p, λ = ξ = 1, fixed seeds and asserts. Output: [`claude-prime-chain-test-output.txt`](claude-prime-chain-test-output.txt).

**(2) Round 142 reproduced at the level of 𝒦.** Take the rank-one five-row model: places τ, gτ, g³τ with o large; rows 0, w, pw, v, p²w; C restricted to w, w^p, w^{p²}, v. The relative gain of 𝒦 is **exactly 4 + 7ε** for p = 3 (15/2) and p = 5 (37/4). So the Round 142 lower bound is precisely the elementary-divisor gain of the network matrix. This is consistent with my earlier finding that the bound 3 + rε in its elimination is attained.

**(3) A valuation-weighted graph is insufficient.** Replace every nonzero entry of 𝒦 by an element of the **same valuation**, either with coefficient 1 or with a random p-adic unit coefficient (the "valuation shadow"):

| model | true gain | shadow, coef 1 | shadow, random units (3 seeds) |
|---|---|---|---|
| Hom p=3 k=1 | ε | ε | ε, ε, ε |
| Hom p=3 k=2 | 9ε | 8ε | 9ε, 8ε, 8ε |
| Hom p=3 k=3 | 32ε | 24ε | 26ε, 26ε, 26ε |
| Hom p=5 k=1 | ε | ε | ε, ε, ε |
| Hom p=5 k=2 | 13ε | 12ε | 13ε, 12ε, 12ε |
| R142 p=3 (5×11) | 15ε | **16ε** | — |
| R142 p=5 (5×27) | 37/3 ε | **46/3 ε** | — |

**Minimal counterexample found:** the Round 142 five-row model at p = 3, a 5×11 matrix. The coefficient-1 shadow claims 16ε, more than the true 15ε. So valuations alone can **overestimate** the divisibility, which is the unsafe direction. In the Hom models the shadow underestimates, and with random units the result depends on the seed. Either way, elementary divisors depend on coefficient residues, not on valuations alone.

**(4) Characteristic p versus characteristic 0.** In the only case where they differ (Hom p = 3, k = 3, where H^p enters), replacing the characteristic-zero H^p by the Frobenius-additive Σ x_b^{p²}y_b^p leaves the gain at 32ε. One case; no general claim.

**(5) What extra arithmetic data is needed.** Multiply every entry by (1 + p^r·δ), with independent random units δ and six seeds per r, and record the gains:

| model | r = 0 | r = 1 | r ≥ 2 |
|---|---|---|---|
| Hom p=3 k=2 | 2ε–14ε | 9ε | 9ε |
| Hom p=3 k=3 | 10ε–22ε | 32ε | 32ε |
| Hom p=5 k=2 | 8ε–37/3 ε | 13ε | 13ε |
| R142 p=3 | 8ε–21ε | 15ε or 16ε | 15ε |
| R142 p=5 | 9ε–52/3 ε | 37/3 or 40/3 ε | 37/3 ε |

So the Hom models are determined by each coefficient **modulo p** (relative to its valuation). The Round 142 model needs coefficients **modulo p²**. This matches the cancellation in Round 142's elimination: two integer products agree mod p and their difference has valuation exactly 1. Insufficient precision can raise the apparent gain as well as lower it.

## 3. Conclusion and the refined model

- **Supported:** the network formulation 𝒦 = D_row·exp(c′A)| is exact. It carries the full multidegree, place and coordinate, and it reproduces the Round 142 bound and the PR #56 gains.
- **Falsified:** "edges weighted by valuation determine the elementary divisors". Minimal counterexample: R142, p = 3, 5×11.
- **Refined hypothesis (to test):** label each edge by its coefficient in 𝒪/p^{r₀} relative to its valuation, i.e. a truncated initial form. Then the elementary divisors are determined by the network with these labels, where r₀ is a stability precision: 1 for the single-row Hom models, 2 for the Round 142 model. A useful theorem would bound r₀ from the graph, e.g. by the maximal number of walks that must cancel, and derive layered ranks by layer-by-layer elimination along the coupling count, as in Round 142's triangular elimination, without forming 𝒦.

## Limits

- Exact for λ = ξ = 1 and the stated isolation conditions only.
- The perturbation test is statistical evidence (fixed seeds), not a proof of the stability precision.
- Toy weights; no transfer of relative gains to compositeLift; no Count or M3 change.
