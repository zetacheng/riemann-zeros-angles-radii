"""Exact support and valuation checks for Round 142.

The local label checks use the pinned settings. The exponential truncations
are exact uniformizer arithmetic controls, not translated theta evaluations.
"""

from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import factorial, gcd

from round140_collision_residue import Q0, log_floor, orbit, prime


def vp_factorial(n, p):
    total = 0
    while n:
        n //= p
        total += n
    return total


def vp_integer(n, p):
    assert n
    order = 0
    while n % p == 0:
        n //= p
        order += 1
    return order


def edge(degree_a, a, degree_b, b):
    if a == b:
        return ((a, degree_a + degree_b),)
    return tuple(sorted(((a, degree_a), (b, degree_b))))


def generating_identity(p, cycle):
    """Use s: tau -> tau+1 and r=s^2, allowing self-partners and repeats."""
    cutoff = p**3 + p**2
    direct = Counter()
    for e in range(1, 4, 2):
        j = 0
        while (p**e + 1) * p**j <= cutoff:
            for tau in range(cycle):
                direct[edge(p**(e + j), tau, p**j, (tau + e) % cycle)] += 1
            j += 1
    products = Counter()
    for i in range(2):
        for k in range(2):
            if p**(2*i+1) + p**(2*k) > cutoff:
                continue
            for tau in range(cycle):
                products[edge(p**(2*i+1), (tau - 2*i) % cycle,
                              p**(2*k), (tau + 1 - 2*k) % cycle)] += 1
    assert direct == products and all(m == 1 for m in direct.values())
    return len(direct)


def coefficient_order(coeffs, p):
    return min((Fraction(i, p-1) + vp_integer(abs(x.numerator), p)
                - vp_integer(x.denominator, p)
                for i, x in enumerate(coeffs) if x), default=float("inf"))


def uniformizer_product(a, b, p):
    result = [Fraction(0) for _ in a]
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            whole, residue = divmod(i+j, p-1)
            result[residue] += p**whole*x*y
    return result


def exact_exponential(p):
    """Use C_j=pi^(-(p-2)), pi^(p-1)=p, in a finite algebraic control."""
    degree = p - 1
    eps = Fraction(p - 2, degree)
    orders = []
    exponential = []
    partitions = 0
    for n in range(p*p + 1):
        coeffs = [Fraction(0) for _ in range(degree)]
        for k2 in range(n // (p*p) + 1):
            for k1 in range((n - k2*p*p) // p + 1):
                k0 = n - k2*p*p - k1*p
                exponent = -(p - 2)*(k0+k1+k2)
                whole, residue = divmod(exponent, degree)
                coeffs[residue] += Fraction(p)**whole / (
                    factorial(k0)*factorial(k1)*factorial(k2))
                partitions += 1
        order = coefficient_order(coeffs, p)
        assert order == -n*eps - vp_factorial(n, p)
        orders.append(order)
        exponential.append(coeffs)
    ratio_tests = 0
    for j in (0, 1, 2):
        n = p**j
        for r in range(1, n + 1):
            h = orders[n-r] - orders[n]
            assert h >= j + r*eps
            if r <= p:
                assert h == j + r*eps
            ratio_tests += 1
        raw = vp_factorial(p*n, p) + vp_factorial(n, p) - Fraction(n, p-1) + orders[n]
        assert raw == vp_factorial(n, p)
    assert orders[p*p-2] - orders[p*p] - (orders[p-2] - orders[p]) == 1
    cancellation_tests = 0
    for r in range(3, p+1):
        left = uniformizer_product(exponential[p*p-r], exponential[p-2], p)
        right = uniformizer_product(exponential[p-r], exponential[p*p-2], p)
        diff = [x-y for x, y in zip(left, right)]
        order = coefficient_order(diff, p) - orders[p*p] - orders[p-2]
        assert order >= 3 + r*eps
        if r == 3 and p >= 5:
            assert order == 3 + 3*eps
        cancellation_tests += 1
    return partitions, ratio_tests, cancellation_tests



def isolated_supports(p, order):
    """Discard edges that exceed the coefficient target, including reversals."""
    w = edge(p, 0, 1, 1 % order)
    v = edge(p**3, 0, 1, 3 % order)
    for target, expect, cap in ((w, 1, p*p), (v, 3, 1)):
        bounds = {label: exponent*cap for label, exponent in target}
        surviving = [(e, a) for e in (1, 3) for a in bounds
                     if all(k <= bounds.get(b, 0) for b, k in
                            edge(p**e, a, 1, (a + e) % order))]
        assert surviving == [(expect, 0)]
    if order == 3:
        assert len(v) == 1
        assert vp_factorial(p**3+1, p) == vp_factorial(p**3, p)

def settings():
    primes = [(230999, 1, 13, 20, 9720), (230999, 1, 479, 15, 1215),
              (46199, 0, 10559, 3, 243)]
    for d, s, p, expected_o0, expected_order in primes:
        q = Q0 * 3**(log_floor(s, 3)+5) * 2**s
        assert prime(d) and prime(p) and d % Q0 == Q0 // 2 - 1
        assert gcd(p, d*q) == 1 and pow(-d, (p-1)//2, p) == p-1
        o0, o = len(orbit(-p, Q0)), len(orbit(-p, q))
        assert (o0, o) == (expected_o0, expected_order) and o > 6
        gear = -p % q
        y, t = gear, pow(gear, 3, q)
        assert len({1, y, t}) == 3
        # Direct support test for every edge starting in a restricted support.
        for b, wanted in [(y, (1, 1, y)), (t, (3, 1, t))]:
            paths = [(e, a, a * pow(gear, e, q) % q)
                     for e in (1, 3) for a in (1, b)
                     if a * pow(gear, e, q) % q in (1, b)]
            assert paths == [wanted]
        indices = [{}, {1: p, y: 1}, {1: p*p, y: p}, {1: p**3, t: 1},
                   {1: p**3, y: p*p}]
        gaps = [(i, j, 1+min(vp_integer(a.get(k, 0)-b.get(k, 0), p)
                             for k in a.keys() | b.keys() if a.get(k, 0) != b.get(k, 0)))
                for (i, a), (j, b) in combinations(enumerate(indices), 2)]
        assert [sum(g for i, j, g in gaps if j == k) for k in range(5)] == [0, 1, 3, 3, 7]
        assert [sum(g for i, j, g in gaps if k in (i, j)) for k in range(5)] == [7, 4, 6, 4, 7]
        eps = Fraction(p-2, p-1)
        assert vp_factorial(p**3, p) - Fraction(p**3+1, p*p-1) - eps == p*p
        print(f"d={d} s={s} p={p} q1={q} o0={o0} o={o} gap=[{4+7*eps},14]")


if __name__ == "__main__":
    supports = sum(generating_identity(p, o) for p in (3, 5, 7) for o in (1, 2, 3, 8))
    controls = [exact_exponential(p) for p in (3, 5, 7)]
    print(f"12 generating-identity controls, {supports} distinct terms")
    print(f"3 exponential controls, {sum(a for a, _, _ in controls)} partitions, "
          f"{sum(b for _, b, _ in controls)} remainder ratios, "
          f"{sum(c for _, _, c in controls)} shared-remainder cancellations")
    for p in (3, 5, 7):
        for o in (3, 4, 5, 6):
            isolated_supports(p, o)
    print("12 coordinate-cap controls, including the third-partner self case")
    settings()
