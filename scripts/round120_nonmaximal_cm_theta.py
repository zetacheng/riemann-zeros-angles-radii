#!/usr/bin/env python3
"""Exact finite-model checks for order, normalization, and theta jet arithmetic."""

from fractions import Fraction
from itertools import product
from math import factorial

from round118_frobenius_quaternion import valuation
from round119_frobenius_deformation import check as check_ordinary_composite


def check_lines(p):
    d = next(i for i in range(1, p) if pow(i, (p - 1)//2, p) == p - 1)
    elements = tuple(product(range(p), repeat=2))
    lines = [(1, j) for j in range(p)] + [(0, 1)]
    for x, y in lines:
        for a, b in elements:
            u, v = (a*x + d*b*y) % p, (a*y + b*x) % p
            assert ((x*v - y*u) % p == 0) == (b == 0)
    # The actual multiplier order is recovered locally from this stabilizer,
    # with no claim that these sample field choices are all one pinned CM datum.


def check_models(p):
    # A family of normalized translated cubics, including only good reductions.
    good = 0
    for e in range(p):
        a, b = 1 - 3*e**2, 2*e**3 - e
        discriminant = -16*(4*a**3 + 27*b**2)
        assert discriminant == (12*e)**2 - 64
        assert 3*e**2 + a == 1
        assert e**3 + a*e + b == 0
        if discriminant % p:
            good += 1
            # A unit root of the necessary scaling has valuation zero.
            assert valuation(discriminant, p) == 0
    assert good


def conv(left, right, n):
    return [sum(left[j]*right[i-j] for j in range(i+1)) for i in range(n+1)]


def theta_matrix(f, b, n):
    power = [1] + [0]*n
    columns = []
    for _ in range(n+1):
        columns.append(conv(b, power, n))
        power = conv(f, power, n)
    return columns


def check_jets(p):
    # Formal series proxies over Q, not coefficients of the actual theta group.
    n = 8
    f = [0, p, 1] + [0]*(n-2)
    for c in (0, 1, 2):
        b = [p**c, 1, 3] + [0]*(n-2)
        columns = theta_matrix(f, b, n)
        assert all(not column[i] for j, column in enumerate(columns) for i in range(j))
        diagonal_valuation = sum(valuation(column[j], p) for j, column in enumerate(columns))
        assert diagonal_valuation == (n+1)*c + n*(n+1)//2
        for j, column in enumerate(columns):
            for i, coeff in enumerate(column):
                assert (Fraction(factorial(i), factorial(j))*coeff).denominator == 1
        # If a rank-n+1 carrier really used this scalar, charge it n+1 times.
        assert diagonal_valuation - n*(n+1)//2 == (n+1)*c
    shifted = theta_matrix(f, [0, 0, 1] + [0]*(n-2), n)
    assert not any(shifted[-1]) and not any(shifted[-2])
    assert all(shifted[j][j+2] for j in range(n-1))
    # Model norm on k[X]/(X^p): multiplication by t+X is triangular with diagonal t.
    for t in range(p):
        norm = 1
        for _ in range(p):
            norm = norm*t % p
        assert norm == t  # also valid for the nonreduced fibre


if __name__ == "__main__":
    for p in (13, 17, 19, 23):
        check_lines(p)
        check_models(p)
        check_ordinary_composite(p)
        check_jets(p)
        print(f"p={p}: exact order, discriminant, kernel-radius proxy and theta jet checks passed.")
