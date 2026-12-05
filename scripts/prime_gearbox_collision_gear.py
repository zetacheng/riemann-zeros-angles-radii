"""Collision gear: order of -p in (Z/q0)^x, for q0 = 18480 = 2^4*3*5*7*11."""
from math import gcd
from sympy import primerange, factorint
q0 = 18480
def order(g, n):
    g %= n; k, x = 1, g
    while x != 1:
        x = x * g % n; k += 1
    return k
rows = []
for p in primerange(2, 20000):
    if q0 % p == 0: continue
    o = order(-p, q0)
    rows.append((p, o))
odd = [(p, o) for p, o in rows if o % 2 == 1]
print("q0 =", q0, factorint(q0))
print("primes p < 20000 prime to q0:", len(rows))
print("with ord(-p mod q0) odd (collisions possible):", len(odd))
from collections import Counter
print("odd orders distribution:", sorted(Counter(o for _, o in odd).items()))
print("first examples:", odd[:12])
# necessary congruence p ≡ -1 mod 240
print("all odd-order p satisfy p ≡ -1 mod 240:", all(p % 240 == 239 for p, _ in odd))
# density check
print("share among primes ≡ -1 mod 240:", len(odd), "/", sum(1 for p,_ in rows if p % 240 == 239))
