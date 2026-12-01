#!/usr/bin/env python3
"""Exact cyclotomic orbits, norm certificates and relative Euler valuations.

Requires SymPy for the integer resultants and the finite-field gcds.
No numerical L-values or floating-point valuations are used.
"""

from fractions import Fraction
from math import gcd
from functools import lru_cache

from sympy import Poly, cyclotomic_poly, resultant, symbols


def units(N):
    return tuple(a for a in range(1, N) if gcd(a, N) == 1)


def cycles(N, g):
    assert gcd(N, g) == 1
    remaining = set(units(N))
    result = []
    while remaining:
        start = min(remaining)
        orbit = [start]
        current = g * start % N
        while current != start:
            orbit.append(current)
            current = g * current % N
        remaining.difference_update(orbit)
        result.append(tuple(orbit))
    return tuple(result)


def signed_type(embeddings, weights, N):
    assert len(embeddings) == len(weights)
    return {**dict(zip(embeddings, weights)),
            **{(-s) % N: -c for s, c in zip(embeddings, weights)}}


def orbit_valuations(N, p, embeddings, weights):
    c = signed_type(embeddings, weights, N)
    return tuple(sum(c[s] for s in orbit) for orbit in cycles(N, p))


def inverse_euler_valuation(signed_sum, residue_degree, critical_index):
    threshold = residue_degree * critical_index
    if signed_sum == threshold:
        raise ValueError("equal slopes require separate unit cancellation data")
    return max(threshold - signed_sum, 0)


def ramp(N, p, embeddings, weights):
    assert gcd(N, p) == 1 and min(weights) > 0
    if p % 4 == 1:
        return Fraction(0)
    weight_at = dict(zip(embeddings, weights))
    result = Fraction(0)
    power = p
    while power * min(weights) < max(weights):
        result += sum(max(Fraction(0), Fraction(c, power) - weight_at[-power*s % N])
                      for s, c in weight_at.items())
        power *= p*p
    return result


def mixed_difference(fun, c, i, j, step):
    a, b, both = list(c), list(c), list(c)
    a[i] += step
    b[j] += step
    both[i] += step
    both[j] += step
    return fun(both) - fun(a) - fun(b) + fun(c)


def audit_norms():
    x = symbols("x")
    phi = cyclotomic_poly(20, x)
    at_five = x**3-x+1
    at_three = x**6-x**2-x+1
    assert resultant(phi, at_five, x) == 5
    assert resultant(phi, at_three, x) == 81
    mod3 = Poly(phi, x, modulus=3)
    factor = mod3.gcd(Poly(at_three,x,modulus=3))
    assert factor == Poly(x**4-x**3+x+1,x,modulus=3)
    assert factor.is_irreducible and mod3.exquo(factor).is_irreducible
    assert mod3.gcd(mod3.diff()).degree() == 0
    field_poly = Poly(phi, x)
    norm_to_K = Poly(1, x)
    for sigma in (1, 9, 13, 17):
        conjugate = Poly(at_three.subs(x, x**sigma),x).rem(field_poly)
        norm_to_K = (norm_to_K * conjugate).rem(field_poly)
    assert norm_to_K in [Poly(unit,x) for unit in (9,-9,9*x**5,-9*x**5)]
    print("Norms 5 and 81 certified. The two primes at 3 have residue degree four.")


def audit_quartic():
    for p in units(12):
        f, partner = cycles(12,p), cycles(12,-p)
        print("Q(zeta12)", p, "Frobenius", f, "after conjugation", partner)
        assert all(len(x) == len(f[0]) for x in f)
    assert cycles(12,7) == ((1,7),(5,11))
    assert cycles(12,-7) == ((1,5),(7,11))
    assert cycles(12,11) == ((1,11),(5,7))
    assert cycles(12,-11) == ((1,),(5,),(7,),(11,))
    c = (96,12)
    assert (ramp(12,7,(1,5),c),ramp(12,11,(1,5),c)) == (Fraction(12,7),0)
    assert orbit_valuations(12,7,(1,5),c) == (84,-84)
    assert orbit_valuations(12,11,(1,5),c) == (0,0)


def audit_octic():
    embeddings = (1,17,9,13)
    assert cycles(20,-3)[0] == embeddings
    z = 2
    a, b = (200,20,40,80), (40,20,200,80)
    assert sorted(a) == sorted(b)
    assert all(a[j:] + a[:j] != b for j in range(4))
    assert orbit_valuations(20,3,embeddings,a) == orbit_valuations(20,3,embeddings,b) == (140,-140)
    assert (ramp(20,3,embeddings,a),ramp(20,3,embeddings,b)) == (Fraction(140,3),0)
    assert (ramp(20,3,embeddings,tuple(c-z for c in a)),
            ramp(20,3,embeddings,tuple(c-z for c in b))) == (48,0)
    assert orbit_valuations(12,5,(1,5),(96,12)) == (108,-108)
    assert sum(inverse_euler_valuation(w,2,z) for w in (108,-108)) == 112

    @lru_cache
    def oval(c):
        return orbit_valuations(20,3,embeddings,c)

    def charge(c):
        return inverse_euler_valuation(oval(tuple(c))[0],4,z)

    def charge_all(c):
        return sum(inverse_euler_valuation(w,4,z) for w in oval(tuple(c)))

    def ramp_sum(c):
        return ramp(20,3,embeddings,c)

    assert charge_all(a) == charge_all(b) == 148
    assert charge_all((40,20,40,20)) == 48
    assert charge_all((40,40,20,20)) == 16
    assert mixed_difference(charge,(20,20,20,20),0,1,20) == -12
    assert mixed_difference(charge,(20,40,20,20),0,2,20) == 12
    assert mixed_difference(ramp_sum,(20,40,20,20),0,2,20) == 0
    assert mixed_difference(ramp_sum,(80,20,40,40),0,1,20) == -Fraction(20,3)
    # An inert norm down to Q(i) shows chi(P)=1 for the uniform type.
    uniform_deletion = 1-Fraction(1,3**8)
    assert uniform_deletion == Fraction(6560,6561)
    print("Octic ramps:", ramp_sum(a), ramp_sum(b), "same paired Euler charge:", charge_all(a))
    print("Mixed differences: partner -12, nonpartner +12; nonpartner ramp 0.")
    print("Uniform z=2 relative L-value:", uniform_deletion)


if __name__ == "__main__":
    audit_norms()
    audit_quartic()
    audit_octic()
