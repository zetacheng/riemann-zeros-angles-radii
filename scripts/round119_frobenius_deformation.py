#!/usr/bin/env python3
"""Exact checks of valuation arithmetic and a labelled polynomial proxy."""

from collections import defaultdict
from fractions import Fraction
from math import factorial
from itertools import product

from round118_frobenius_quaternion import norm, valuation

# A sparse polynomial is keyed by (degree in X, exponent of t), with t^N=p.
def multiply(left, right, p, scale, cutoff):
    total = defaultdict(int)
    for (i, a), x in left.items():
        for (j, b), y in right.items():
            if i + j <= cutoff:
                carry, exponent = divmod(a + b, scale)
                total[i + j, exponent] += x * y * p**carry
    return {key: value for key, value in total.items() if value}


def power(poly, n, p, scale, cutoff):
    value = {(0, 0): 1}
    for _ in range(n):
        value = multiply(value, poly, p, scale, cutoff)
    return value


def coeff_valuation(poly, degree, p, scale):
    # Distinct powers of t modulo scale have distinct fractional valuations.
    return min(Fraction(valuation(value, p)) + Fraction(a, scale)
               for (i, a), value in poly.items() if i == degree)


def gauss(poly, radius, p, scale):
    return min(valuation(value, p) + Fraction(a, scale) + i * radius
               for (i, a), value in poly.items())


def check(p):
    scale = p**2 - 1
    rho = Fraction(1, scale)
    assert Fraction(scale // 2) * rho == Fraction(1, 2)
    assert (p + 1) * rho - 1 == Fraction(1, p - 1) - 1
    assert all(Fraction(valuation((-p)**e, p), 2) == Fraction(e, 2) for e in range(1, 10))
    d = next(a for a in range(2, p) if pow(a, (p - 1)//2, p) == p - 1)
    for a, b in product(((1, 0), (p, 1), (0, p)), repeat=2):
        na, nb = norm(a, d), norm(b, d)
        assert valuation(na + p * nb, p) == min(valuation(na, p), 1 + valuation(nb, p))
    # Residue conjugation sends the nonsquare root to its negative.
    assert pow(d, (p - 1)//2, p) == p - 1

    # Polynomial proxy, not an assertion about the exact coefficients of the CM isogeny.
    f = {(1, p-1): 1, (p, 0): 1}
    g = {(1, p*(p-1)): -1, (p, 0): 1}
    first, second = Fraction(1, p+1), Fraction(p, p+1)
    assert coeff_valuation(f, 1, p, scale) == first
    assert coeff_valuation(g, 1, p, scale) == second
    assert gauss(f, rho, p, scale) == p*rho
    assert gauss(g, p*rho, p, scale) == p*p*rho
    lead = multiply({(0, p*(p-1)): -1}, f, p, scale, p*p)
    composed = defaultdict(int, power(f, p, p, scale, p*p))
    for key, coeff in lead.items():
        composed[key] += coeff
    composed = {key: value for key, value in composed.items() if value}
    assert composed[1, 0] == -p and composed[p*p, 0] == 1
    assert all(valuation(c, p) + Fraction(a, scale) >= 1 - (i-1)*rho
               for (i, a), c in composed.items())

    cutoff = p+2
    for poly, derivative in ((f, first), (g, second)):
        columns = [power(poly, j, p, scale, cutoff) for j in range(cutoff+1)]
        assert all(i >= j for j, column in enumerate(columns) for i, _ in column)
        assert sum(coeff_valuation(column, j, p, scale)
                   for j, column in enumerate(columns)) == derivative * cutoff * (cutoff+1) / 2
        for j, column in enumerate(columns):
            residual_degrees = {i for (i, a), c in column.items() if a == 0 and c % p}
            assert residual_degrees == ({p*j} if p*j <= cutoff else set())
    assert valuation(factorial(p), p) - valuation(factorial(1), p) == 1


if __name__ == "__main__":
    for prime in (13, 17, 19, 23):
        check(prime)
        print(f"p={prime}: exact norm, commensurability, Newton-segment and ordinary jet checks passed.")
