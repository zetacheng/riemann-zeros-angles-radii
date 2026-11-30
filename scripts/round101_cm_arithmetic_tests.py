#!/usr/bin/env python3
"""Exact scope tests for Round 101, using illustrative CM fields and models."""

from fractions import Fraction
from math import prod


def valuation(value: Fraction, prime: int) -> int:
    assert value != 0

    def count(integer: int) -> int:
        exponent = 0
        while integer % prime == 0:
            integer //= prime
            exponent += 1
        return exponent

    return count(value.numerator) - count(value.denominator)


def splitting(discriminant: int, prime: int) -> str:
    if discriminant % prime == 0:
        return "ramified"
    if prime == 2:
        return "split" if discriminant % 8 == 1 else "inert"
    return ("split" if pow(discriminant % prime, (prime - 1) // 2, prime) == 1
            else "inert")


def critical_integers(weights: tuple[int, ...]) -> list[int]:
    maximum = max(weights)
    return [point for point in range(-maximum, maximum + 1)
            if all(point + c > 0 and 1 - point + c > 0 for c in weights)]


def main() -> None:
    # Illustrative quadratic fields. Even the field of discriminant -7
    # here is tested locally, without an upstream admissible datum.
    table = {
        -4: {2: "ramified", 3: "inert", 5: "split"},
        -3: {2: "inert", 3: "ramified", 7: "split"},
        -7: {2: "split", 3: "inert", 7: "ramified"},
    }
    for discriminant, places in table.items():
        for prime, expected in places.items():
            assert splitting(discriminant, prime) == expected

    for weights in [(1,), (2,), (3, 5), (4, 8, 9)]:
        assert critical_integers(weights) == list(range(1 - min(weights), 1 + min(weights)))
        assert 1 in critical_integers(weights)

    # Paired omitted unramified factors, with local Satake value 1.
    # q is a genuine prime power, but this choice is a local model only.
    # An analytically small correction can contribute deep finite valuation.
    for depth in range(1, 8):
        q = 2 ** (2 * 3 ** (depth - 1))
        correction = (1 - Fraction(1, q)) ** 2
        assert valuation(correction, 3) == 2 * depth
        assert 0 < 1 - correction < Fraction(2, q)
        assert valuation(1 / correction, 3) == -2 * depth

        # Formal period cancellation and the prescribed direction of the bound.
        common_period = Fraction(7, 11)
        normalized_value = Fraction(3**depth)
        assert (common_period * normalized_value) / common_period == normalized_value
        assert valuation(1 / normalized_value, 3) == -depth
        assert valuation(Fraction(1, 3**depth), 3) < 0

    # Roots n ± sqrt(n²-1) are positive algebraic units, conjugate,
    # and have product 1. Evaluate their defining polynomial at rational
    # endpoints to certify smallness and a large conjugate without floats.
    for n in (2, 10, 100, 1000):
        def polynomial(t: Fraction) -> Fraction:
            return t * t - 2 * n * t + 1

        assert polynomial(Fraction(0)) > 0 > polynomial(Fraction(1, n))
        assert polynomial(Fraction(n)) < 0 < polynomial(Fraction(2 * n))
        # A class-group-style mean cannot bound one of its entries.
        assert prod((Fraction(n), Fraction(1, n))) == 1

    # Fixed rank-one ratio, variable determinant from compression,
    # and a carrying defect invisible to the complex comparison if one
    # changes the finite lattice only.
    for depth in range(1, 8):
        ratio = Fraction(5, 7)
        dimensions = 2
        compression_det = Fraction(3**depth)
        volume = ratio**dimensions / compression_det
        assert 1 / volume == compression_det * (1 / ratio) ** dimensions
        assert valuation(1 / volume, 3) == depth
        assert valuation(Fraction(3**depth), 3) == depth  # index of 3^depth Z_3 in Z_3

        # Individually cheap denominators across a family do not furnish a
        # common denominator at the same budget. The displayed integer is
        # the minimal common clearing scalar for these reduced rationals.
        primes = (3, 5, 7)
        denominator = prod(prime**depth for prime in primes)
        assert all((Fraction(denominator, prime**depth)).denominator == 1 for prime in primes)
        assert all(valuation(Fraction(denominator), prime) == depth for prime in primes)
        assert denominator > max(primes)**depth

    print("Round 101 exact CM splitting, criticality, conjugacy, Euler-factor and height tests passed.")


if __name__ == "__main__":
    main()
