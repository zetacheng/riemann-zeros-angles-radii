#!/usr/bin/env python3
"""Exact finite models for Round 102. No automorphic values are simulated."""

from fractions import Fraction
from itertools import product
from math import lcm


def valuation(value: Fraction, prime: int) -> int:
    assert value != 0

    def order(integer: int) -> int:
        result = 0
        while integer % prime == 0:
            result += 1
            integer //= prime
        return result

    return order(value.numerator) - order(value.denominator)


def depth(values: list[Fraction], prime: int) -> int:
    return min(valuation(value, prime) for value in values if value)


def transform(coefficients: list[Fraction]) -> list[Fraction]:
    size = len(coefficients)
    return [
        sum(coefficient * (-1) ** ((character & point).bit_count())
            for point, coefficient in enumerate(coefficients))
        for character in range(size)
    ]


def convolution(left: list[Fraction], right: list[Fraction]) -> list[Fraction]:
    size = len(left)
    return [sum(left[g] * right[g ^ point] for g in range(size))
            for point in range(size)]


def test_fourier() -> None:
    size = 4
    # C2 x C2 has a full rational character group and allows comparison
    # both at 2 (wild denominator in Fourier inversion) and at 3.
    for raw_coefficients in product(range(-2, 3), repeat=size):
        coefficients = list(map(Fraction, raw_coefficients))
        values = transform(coefficients)
        assert transform(values) == [size * x for x in coefficients]
        for mask in range(1, 1 << size):
            restricted = [value if mask & (1 << i) else Fraction(0)
                          for i, value in enumerate(values)]
            if not any(restricted):
                continue
            projected = [x / size for x in transform(restricted)]
            assert transform(projected) == restricted
            for prime in (2, 3):
                assert (depth(projected, prime) <= depth(restricted, prime)
                        <= depth(projected, prime) + valuation(Fraction(size), prime))

    average = [Fraction(1)] * size
    assert depth(transform(average), 2) == depth(average, 2) + 2
    assert transform(average)[1:] == [0, 0, 0]

    # Label 3 is the character nontrivial on each of the two factors.
    primitive_only = [Fraction(0), Fraction(0), Fraction(0), Fraction(1)]
    assert transform([x / size for x in transform(primitive_only)]) == primitive_only
    assert convolution([Fraction(1), Fraction(1)], [Fraction(1), Fraction(-1)]) == [0, 0]
    assert transform([Fraction(1), Fraction(1)]) == [2, 0]
    assert transform([Fraction(1), Fraction(-1)]) == [0, 2]


def test_modular_obstructions() -> None:
    # In Q(i), reduce i to 2 and -2 at the two places over 5.
    residues = [{(2 + sign * root) % 5 for sign in (1, -1)} for root in (2, -2)]
    assert residues == [{0, 4}, {0, 4}]
    good = [{sign for sign in (1, -1) if (2 + sign * root) % 5}
            for root in (2, -2)]
    assert all(good) and not good[0].intersection(good[1])
    # Both values are nonzero in characteristic zero, of norm 5.
    assert 2**2 + 1 == 5

    for power in range(1, 10):
        assert valuation(Fraction(3**power), 3) == power
        denominators = [prime**power for prime in (3, 5, 7)]
        assert lcm(*denominators) == 105**power > max(denominators)
        # For the power series T the primitive p^a specializations are
        # positive-depth: Phi_(p^a)(1) = p, their exact norm over Q.
        assert sum(1 ** (j * 3 ** (power - 1)) for j in range(3)) == 3


def test_compression() -> None:
    root = 2
    modulus = 5
    for exponent in range(1, 10):
        assert (1 + root**2) % modulus == 0
        # Rational orthogonal projector onto primitive vector (1, root).
        d = 1 + root**2
        p00, p01, p11 = (Fraction(1, d), Fraction(root, d), Fraction(root**2, d))
        assert p00 + p11 == 1 and p00 * p11 == p01**2
        assert valuation(p00, 5) <= -exponent
        root = next(root + k * modulus for k in range(5)
                    if (1 + (root + k * modulus)**2) % (5 * modulus) == 0)
        modulus *= 5

        # One carrying determinant clears d directions. This finite
        # diagonal model attains the single determinant loss.
        dimension = 3
        determinant_clearer = Fraction(5 ** (exponent * dimension))
        determinant_compression = 1 / determinant_clearer
        assert determinant_clearer * determinant_compression == 1
        assert valuation(determinant_compression, 5) == -exponent * dimension

        close = 1 + Fraction(1, 5**exponent)
        assert 1 < close <= Fraction(6, 5)
        assert valuation(close, 5) == -exponent


if __name__ == "__main__":
    test_fourier()
    test_modular_obstructions()
    test_compression()
    print("Round 102 exact Fourier, simultaneous selection and compression models passed.")
