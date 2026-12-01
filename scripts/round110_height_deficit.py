#!/usr/bin/env python3
"""Exact checks for the Round 110 local deficit and common-witness audit.

All small profiles and lattices below are proxies, not admissible data.
"""

from fractions import Fraction
from itertools import product
from math import factorial, lcm


def valuation(prime, integer):
    assert integer != 0
    integer = abs(integer)
    result = 0
    while integer % prime == 0:
        integer //= prime
        result += 1
    return result


def factorial_layers(prime, order):
    result = 0
    while order:
        order //= prime
        result += order
    return result


def local_deficit(prime, weights, character, partner):
    """Return exact coefficient and active ramp summaries by exponent."""
    factorial_part = sum(factorial_layers(prime, order) for order in weights)
    ramps = {}
    power, exponent = prime, 1
    while power <= max(weights):
        coefficient = 1 - character**exponent
        active = [
            weight for i, weight in enumerate(weights)
            if weight > power * weights[partner(i, exponent)]
        ] if coefficient else []
        if active:
            value = sum(
                max(0, Fraction(weight, power) - weights[partner(i, exponent)])
                for i, weight in enumerate(weights)
            )
            ramps[exponent] = (coefficient * value, coefficient * sum(active))
        power *= prime
        exponent += 1
    return factorial_part - sum(value for value, _ in ramps.values()), ramps


def test_local_coefficients():
    swapped = lambda i, e: (i + e) % 2
    assert local_deficit(3, (101, 1), -1, swapped)[0] == Fraction(-616, 27)
    check_count = 0
    for prime, weight, chi in product((2, 3, 5, 7, 11), range(1, 240), (-1, 0, 1)):
        assert factorial_layers(prime, weight) == valuation(prime, factorial(weight))
        deficit, ramps = local_deficit(prime, (weight, 1), chi, swapped)
        if chi in (0, 1):
            assert deficit >= 0
        if not ramps:
            assert deficit.denominator == 1
        else:
            top = max(ramps)
            scaled = deficit * prime**top
            assert scaled.denominator == 1
            residue = (-ramps[top][1]) % prime
            assert scaled.numerator % prime == residue
            if residue:
                assert deficit.denominator == prime**top
        check_count += 1
    # Effective denominator support is prime-specific, and global clearing uses an lcm.
    d3 = local_deficit(3, (101, 1), -1, swapped)[0]
    d5 = local_deficit(5, (101, 1), -1, swapped)[0]
    assert lcm(d3.denominator, d5.denominator) == 135
    return check_count


def test_common_witness_and_degree():
    assert 2**4 * 3**3 == 432
    assert next(n for n in range(1, 433) if n % 16 == n % 27 == 0) == 432
    # (2,1+sqrt(-5)) imposes a+b even and its minimum nonzero norm is 4.
    norm_values = {
        a*a + 5*b*b for a, b in product(range(-2, 3), repeat=2)
        if (a or b) and (a + b) % 2 == 0
    }
    assert min(norm_values) == 4
    # Positive covolume degree with no integral vector of norm at most one.
    assert Fraction(26, 25)**2 - Fraction(13, 25)**2 == Fraction(507, 625) < 1
    for a, b in product(range(-4, 5), repeat=2):
        if a or b:
            assert Fraction(26, 25) * (a*a + a*b + b*b) >= Fraction(26, 25)


if __name__ == "__main__":
    print(f"{test_local_coefficients()} exact local coefficient and factorial checks passed")
    test_common_witness_and_degree()
    print("Common multiplier, nonprincipal ideal and positive-degree proxy tests passed")
