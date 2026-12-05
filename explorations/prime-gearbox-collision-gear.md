# The collision gear in the original proof

Date: 5 December 2026. Source: the pinned upstream `5b395ffb…`. Upstream names omit `New.`. Script: [`scripts/prime_gearbox_collision_gear.py`](../scripts/prime_gearbox_collision_gear.py), which is deterministic and has no random input. This note continues [the dependency map](original-proof-dependency-map.md), step 1. It explains one mechanism of the original proof in Prime Gearbox terms and changes no result.

## 1. The gear

The infinite places of `E = K(ζ_{q₁})` form the group `Gal(E/K) = (ℤ/q₁)ˣ` (`Parameters.partner`, docstring). An inert prime `p` acts on this circle of places by the gear `τ ↦ −p^e τ`, the partner map `Parameters.partner P s p e`, for exponents `e` in `I_p = positivePartnerExponents`. For inert `p` these are the odd positive `e`.

The a-places are the places `≡ 1 mod q₀` (`Data.aPlaces`). They form the kernel of the reduction homomorphism `placeClass : (ℤ/q₁)ˣ → (ℤ/q₀)ˣ`, which is a `MonoidHom` in `FieldsAndPlaces`.

## 2. When the gear collides

A collision (`Data.IsCollision`) is a pair `(τ, e)` with `e ∈ I_p` such that `τ` and `−p^e τ` are both a-places. Since the a-places form the kernel of a homomorphism:

> `τ` and `−p^e τ` are both a-places ⇔ `τ` is an a-place and `−p^e ≡ 1 (mod q₀)`.

So whether the gear collides does not depend on `τ`. It is the single question whether the gear `−p` comes back to the identity tooth of the small circle `(ℤ/q₀)ˣ` after an odd number of steps. Writing `o₀ = ord(−p mod q₀)` (`Data.o₀`), and using that `e` is odd so that `−p^e = (−p)^e`:

> collisions at `p` exist ⇔ `o₀` is odd, and then they occur exactly at the odd multiples `e` of `o₀`, at every a-place.

Upstream states the forward direction as `IsCollision.ne_and_odd_and_dvd`: `e` is odd and divisible by `o₀ p`.

## 3. What a collision costs

`JetExponent.le_divisibilityBound` bounds the divisibility kept at stage `j` from below:

```
divisibilityBound ≥ gain/m − collisionSum + (marked-place term) − error,
collisionSum = ∑_τ ∑_e [collision] · a / p^e.
```

So each collision removes `a/p^e` from the divisibility that the prime sums ask for. By the gear picture, the loss is `(#a-places) · ∑_{e odd, o₀ | e} a/p^e`, of size about `#a-places · a / p^{o₀}`.

- When `o₀` is odd and large, the loss is negligible: `mul_collisionSum_le_loss` absorbs it for every non-exceptional prime.
- When `o₀` is odd and small (`o₀ ≤ ⌈log_p m⌉`, together with `p ≢ ±1 mod m` and `p` inert), the prime is **exceptional** (`Data.IsExceptional`). The loss is then too large to absorb, and the proof switches to the marked Hecke operators (`MarkOperator`, `HeckeEdges`, `LocalDivisibility`), as `GUIDE.md` describes.

## 4. Why `q₀` is a multiple of 18480 = 2⁴·3·5·7·11

An element of `(ℤ/q₀)ˣ` has odd order only if its image is trivial in every 2-group factor. Those factors are `(ℤ/16)ˣ`, `(ℤ/3)ˣ` and `(ℤ/5)ˣ`. So `o₀` can be odd only if `p ≡ −1 (mod 240)`. Modulo 7 and 11, `−p` must also lie in the subgroups of order 3 and 5. For `q₀ = 18480` the script finds the following. These counts ignore inertness (`χ_K(p) = −1`), which depends on `d`; inertness only removes further primes.

| primes `p < 20000` prime to `q₀` | with `o₀` odd | odd orders seen | all `≡ −1 mod 240` |
|---|---|---|---|
| 2257 | 8 (479, 5519, 10559, 10799, 12239, 14159, 17519, 18959) | 3 (once), 15 (seven times) | yes |

In gear language, the large even part of `q₀` makes almost every prime gear return to the identity tooth only after an even number of steps. Even steps cost nothing, because `I_p` uses odd `e`. The few primes that can collide do so only after 3 or 15 steps, where the cost `a/p^{o₀}` is tiny. The exception is `o₀ = 1`, which means `p ≡ −1 (mod q₀)` and costs `a/p` at every a-place. The divisibility of `q₀` by 18480 forces the colliding primes into these narrow classes. I have not checked whether the upstream authors chose 18480 for this reason; the arithmetic is what the script verifies.

## 5. Dictionary row

| Gearbox | Upstream | Status |
|---|---|---|
| gear `−p` on the circle `(ℤ/q₁)ˣ`, reduced to the tooth circle `(ℤ/q₀)ˣ` | `Parameters.partner`, `Data.placeOfInt`, `placeClass` | definitions |
| collision = an odd-step return to the identity tooth | `Data.IsCollision`, `IsCollision.ne_and_odd_and_dvd`, `Data.o₀` | upstream lemma (forward direction); converse by the kernel argument above |
| cost of a collision | `Data.collisionSum`, `le_divisibilityBound` | upstream |
| exceptional prime = small odd return time | `Data.IsExceptional`, then marked Hecke operators | upstream |

The next step is to formalize the converse in `lean-upstream`: every odd multiple `e` of an odd `o₀` gives a collision at every a-place. Together with the upstream forward lemma, that makes this row of the dictionary machine-checked.
