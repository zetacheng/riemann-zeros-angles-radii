# The collision gear in the original proof

Date: 5 December 2026. Source: the pinned upstream `5b395ffb…`. Upstream names omit `New.`. Script: [`scripts/prime_gearbox_collision_gear.py`](../scripts/prime_gearbox_collision_gear.py), which is deterministic and has no random input. This note continues [the dependency map](original-proof-dependency-map.md), step 1. It explains one mechanism of the original proof in Prime Gearbox terms and changes no result.

## 1. The gear

The infinite places of `E = K(ζ_{q₁})` form the group `Gal(E/K) = (ℤ/q₁)ˣ` (`Parameters.partner`, docstring). A prime `p` acts on this circle of places by the gear `τ ↦ placeOfInt(−p^e) · τ`, the partner map `Parameters.partner P s p e`, for exponents `e` in `I_p = positivePartnerExponents`. For inert `p` these are the odd positive `e`.

**Coprimality.** `placeOfInt j` is the class of `j` when `j` is a unit mod `q₁`, and the identity place otherwise. Since `q₁ = q₀ · 3^{…} · 2^s` (`towerDeg`) and `2, 3 | q₀`, a prime `p` is prime to `q₁` exactly when it is prime to `q₀`. Below, `p ∤ q₀` is assumed. For `p | q₀` the gear is the identity, `o₀ = 1`, and every `e ∈ I_p` meets the condition below.

The a-places are the places `≡ 1 mod q₀` (`Data.aPlaces`). They form the kernel of the reduction homomorphism `placeClass : (ℤ/q₁)ˣ → (ℤ/q₀)ˣ`, which is a `MonoidHom` in `FieldsAndPlaces`.

## 2. When the gear collides

A collision outside a removed set `S` (`Data.IsCollision p S τ e`) is a pair `(τ, e)` with `e ∈ I_p` such that `τ` and `−p^e τ` both lie in `aPlaces \ S`. Since the a-places form the kernel of a homomorphism:

> `τ` and `−p^e τ` are both a-places ⇔ `τ` is an a-place and `−p^e ≡ 1 (mod q₀)`.

Hence `IsCollision p S τ e` holds exactly when `e ∈ I_p`, `−p^e ≡ 1 (mod q₀)`, `τ ∈ aPlaces \ S`, and `−p^e τ ∉ S`. For `S = ∅` (as in `mul_collisionSum_le_loss`) the last condition is empty, and whether the gear collides does not depend on `τ`. It is the single question whether the gear `−p` comes back to the identity tooth of the small circle `(ℤ/q₀)ˣ` after an odd number of steps. Writing `o₀ = ord(−p mod q₀)` (`Data.o₀`), and using that `e` is odd so that `−p^e = (−p)^e`:

> Let `p` be **inert** (`χ_K(p) = −1`, so `I_p` is the set of odd positive `e`), with `p ∤ q₀`, and let `S = ∅`. Then collisions at `p` exist ⇔ `o₀` is odd, and they occur exactly at the odd multiples `e` of `o₀`, at every a-place.

The inertness hypothesis is needed. For `p = d` (ramified), `I_p` is the set of all positive `e`, but this does not produce collisions. The upstream lemma `IsCollision.ne_and_odd_and_dvd` proves that every collision has `p ≠ d`, `e` odd and `o₀ ∣ e`, so there is no collision at `p = d` for any `e` or `S`. For even `e` the gear criterion would not apply anyway, since `(−p)^e = p^e ≠ −p^e`. For split `p`, `I_p` is empty and there are no collisions.

For a nonempty `S`, the odd multiples of an odd `o₀` are only **candidate** exponents. A collision at such `e` needs an a-place `τ ∉ S` with `−p^e τ ∉ S`. If `S` contains every a-place, for example, there is no collision at all.

Upstream states the forward direction as `IsCollision.ne_and_odd_and_dvd`: `e` is odd and divisible by `o₀ p`.

## 2a. The mirror picture

Throughout this section `p` is inert in `K = ℚ(√−d)`, `p ∤ q₀ d`, so `p` is unramified in `E`, and `S = ∅`. For general `S`, see §2.

**Relative Galois elements.** `Gal(E/K) ≅ (ℤ/q₁)ˣ` by `σ_a : ζ ↦ ζ^a`, and each `σ_a` fixes `√−d`.
- `σ_{−1}` is the **relative cyclotomic inversion**. It is not complex conjugation. Complex conjugation `c ∈ Gal(E/ℚ)` agrees with `σ_{−1}` on `ζ`, but sends `√−d` to `−√−d`.
- `σ_p` is the **cyclotomic `p`-power gear**. It is not the Frobenius of `(p)` in `E/K`. Since `p` is inert, `O_K/(p) ≅ 𝔽_{p²}`, and the relative Frobenius is `σ_{p²} : ζ ↦ ζ^{p²}`.

**Why `e` must be odd.** Let `Frob_p ∈ Gal(E/ℚ)` be the absolute Frobenius. `E/ℚ` is abelian and `p` is unramified, so it is well defined. It sends `ζ ↦ ζ^p` and, because `p` is inert, `√−d ↦ −√−d`. Then

```
c ∘ Frob_p^e :   ζ ↦ ζ^{−p^e},    √−d ↦ (−1)^{e+1} √−d .
```

So `c ∘ Frob_p^e` lies in `Gal(E/K)` exactly when `e` is odd, and then it equals the gear `σ_{−p^e}`. This explains the upstream choice `I_p = {odd e > 0}` for inert `p`: the odd exponents are exactly those for which "complex conjugation after `e` absolute Frobenius steps" is a relative automorphism, that is, a gear on the places.

**The mirror.** Call `−τ = σ_{−1}τ` the mirror tooth of `τ`. In cyclotomic coordinates it is the reflection `ζ^a ↦ ζ^{−a}`, which is where complex conjugation acts as a mirror. The Gearbox diagram is a cyclic diagram of group elements, not of the angles of the roots. In it, `−1` is one more gear position: the half turn when the group is cyclic, and it commutes with every gear. It is not a reversal of direction; reversing the `p`-power gear would be `σ_{p⁻¹}`.

The collision condition `−p^e ≡ 1 (mod q₀)` is the same as `p^e ≡ −1 (mod q₀)`, so

> **a collision is an orbit of the cyclotomic `p`-power gear that reaches the mirror tooth of its starting point after an odd number of steps**, on the tooth circle `(ℤ/q₀)ˣ`.

Write `e₁` for the first step at which the orbit of `1` under the `p`-power gear reaches `−1` mod `q₀`, if it ever does. When `e₁` exists, `ord(p mod q₀) = 2e₁`. With `p` inert, `p ∤ q₀` and `S = ∅`:
- if the orbit never reaches the mirror tooth, there is no collision;
- if it first reaches it at an even step `e₁`, there is still no collision, because `p^e ≡ −1` holds exactly for the odd multiples of `e₁`, and those are all even;
- if `e₁` is odd, the collisions are exactly the odd multiples of `e₁`, and `e₁ = o₀ = ord(−p mod q₀)`.

For `q₀ = 18480`, the eight primes of §4 all reach the mirror tooth at an odd step. For `p = 10559`, `e₁ = 3` and `ord(p) = 6`. For the other seven, `e₁ = 15` and `ord(p) = 30`. In each case `e₁ = o₀`. These counts come before the inertness filter.

## 3. What a collision costs in the lower bound

`JetExponent.le_divisibilityBound` bounds the divisibility kept at stage `j` from below:

```
divisibilityBound ≥ gain/m − collisionSum + (marked-place term) − error,
collisionSum = ∑_τ ∑_e [collision] · a / p^e.
```

So the lower bound deducts `a/p^e` for each collision outside `S`. This is a term of an estimate, not a proved exact loss of divisibility. By the gear picture with `S = ∅`, the deduction is `(#a-places) · ∑_{e odd, o₀ | e} a/p^e`, of size about `#a-places · a / p^{o₀}`.

- When the prime is not exceptional, `mul_collisionSum_le_loss` absorbs the deduction into the allowed loss.
- When `o₀` is odd and small (`o₀ ≤ ⌈log_p m⌉`, together with `p ≢ ±1 mod m` and `p` inert), the prime is **exceptional** (`Data.IsExceptional`). The deduction is then not absorbed by that lemma, and the proof uses the marked Hecke operators (`MarkOperator`, `HeckeEdges`, `LocalDivisibility`), as `GUIDE.md` describes.

## 4. Why `q₀` is a multiple of 18480 = 2⁴·3·5·7·11

An element of `(ℤ/q₀)ˣ` has odd order only if its image is trivial in every 2-group factor. Those factors are `(ℤ/16)ˣ`, `(ℤ/3)ˣ` and `(ℤ/5)ˣ`. So `o₀` can be odd only if `p ≡ −1 (mod 240)`. Modulo 7 and 11, `−p` must also lie in the subgroups of order 3 and 5. For `q₀ = 18480` the script finds the following. These counts ignore inertness (`χ_K(p) = −1`), which depends on `d`; inertness only removes further primes.

| primes `p < 20000` prime to `q₀` | with `o₀` odd | odd orders seen | all `≡ −1 mod 240` |
|---|---|---|---|
| 2257 | 8 (479, 5519, 10559, 10799, 12239, 14159, 17519, 18959) | 3 (once), 15 (seven times) | yes |

In gear language, the large even part of `q₀` makes almost every prime gear return to the identity tooth only after an even number of steps. Even steps add no collision term, because `I_p` uses odd `e`. In this range the few primes that can collide do so only after 3 or 15 steps, where the deduction `a/p^{o₀}` is tiny. The exception is `o₀ = 1`, which means `p ≡ −1 (mod q₀)` and gives the deduction `a/p` at every a-place outside `S`. The divisibility of `q₀` by 18480 forces the colliding primes into these narrow classes. I have not checked whether the upstream authors chose 18480 for this reason; the arithmetic is what the script verifies.

## 5. Dictionary row

| Gearbox | Upstream | Status |
|---|---|---|
| gear `−p` on the circle `(ℤ/q₁)ˣ`, reduced to the tooth circle `(ℤ/q₀)ˣ` | `Parameters.partner`, `Data.placeOfInt`, `placeClass` | definitions |
| collision outside `S` = an odd-step return to the identity tooth, equivalently the orbit of the cyclotomic `p`-power gear reaching the mirror tooth `−τ` at an odd step, at an a-place `τ ∉ S` with `−p^e τ ∉ S` (`p` inert; no collisions at `p = d` or at split `p`) | `Data.IsCollision`, `IsCollision.ne_and_odd_and_dvd`, `Data.o₀` | upstream lemma (forward direction); converse by the kernel argument above |
| deduction for a collision in the lower bound | `Data.collisionSum`, `le_divisibilityBound` | upstream; a term of an estimate, not an exact loss |
| exceptional prime = inert `p` with `p ≢ ±1 (mod m)` and a small odd return time `o₀ ≤ ⌈log_p m⌉` | `Data.IsExceptional`, then marked Hecke operators | upstream |

The next step is to formalize the converse in `lean-upstream`. For an inert `p ∤ q₀`, every odd multiple `e` of an odd `o₀` gives `IsCollision p S τ e` at every a-place `τ ∉ S` with `−p^e τ ∉ S`, and in particular at every a-place when `S = ∅`. Together with the upstream forward lemma, that makes this row of the dictionary machine-checked.

### Reduced collision and full local compatibility

For inert \(p\nmid q_1d\), put \(o_1=\operatorname{ord}_{q_1}(-p)\). The reduced tooth test uses \(o_0\mid e\) for odd \(e\). A fixed-place lift of the full label instead requires \((-p)^e\in\langle p^2\rangle=\langle(-p)^2\rangle\) modulo \(q_1\), equivalent to \(o_1\) odd. Full label return requires \(o_1\mid e\). [Rank-one comparison](round140-gear-residue-covariance.md)
