#!/usr/bin/env python3
"""Exact matrix and collision checks. All finite automorphic stand-ins are proxies."""

from fractions import Fraction
from itertools import combinations, product
from math import ceil


def vp(value, prime):
    value = Fraction(value)
    if not value:
        raise ValueError("zero has no finite valuation")
    numerator, denominator = abs(value.numerator), value.denominator
    exponent = 0
    while numerator % prime == 0:
        numerator //= prime
        exponent += 1
    while denominator % prime == 0:
        denominator //= prime
        exponent -= 1
    return exponent


def determinant(matrix):
    if not matrix:
        return 1
    return sum(
        (-1)**column * entry
        * determinant([row[:column] + row[column + 1:] for row in matrix[1:]])
        for column, entry in enumerate(matrix[0])
    )


def minor_valuations(matrix, prime):
    valuations = [0]
    for size in range(1, min(len(matrix), len(matrix[0])) + 1):
        minors = (
            determinant([[matrix[i][j] for j in cols] for i in rows])
            for rows in combinations(range(len(matrix)), size)
            for cols in combinations(range(len(matrix[0])), size)
        )
        nonzero = [vp(value, prime) for value in minors if value]
        if not nonzero:
            break
        valuations.append(min(nonzero))
    return valuations


def pullback_index(matrix, prime, threshold):
    """Count the image mod p^g after clearing fractional entries."""
    denominator_cost = max(
        [0] + [-vp(value, prime) for row in matrix for value in row if value]
    )
    level = max(0, threshold + denominator_cost)
    modulus = prime**level
    integral = [[Fraction(value) * prime**denominator_cost for value in row]
                for row in matrix]
    assert all(value.denominator == 1 for row in integral for value in row)
    return len({
        tuple(sum(int(value) * x for value, x in zip(row, vector)) % modulus
              for row in integral)
        for vector in product(range(modulus), repeat=len(matrix[0]))
    })


def check_pullbacks():
    examples = [
        [[0, 0, 0]],
        [[1, 2, 0], [0, 2, 0]],
        [[1, 2], [2, 4], [4, 8]],
        [[Fraction(1, 2), 0], [0, 4]],
        [[1, 0], [0, 4]],
        [[2, 0], [0, 2]],
        [[1, 0], [1, 0]],
        [[1, 0]],
        [[0, 1]],
        [[1, 0], [0, 1]],
    ]
    for matrix in examples:
        valuations = minor_valuations(matrix, 2)
        smith = [b - a for a, b in zip(valuations, valuations[1:])]
        for threshold in range(-2, 4):
            cost = sum(max(0, threshold - a) for a in smith)
            assert cost == max(i * threshold - d for i, d in enumerate(valuations))
            assert 2**cost == pullback_index(matrix, 2, threshold)
            later = sum(max(0, threshold + 1 - a) for a in smith)
            assert later - cost == sum(a <= threshold for a in smith)

    assert pullback_index([[1, 0]], 2, 2) == 4
    assert pullback_index([[1, 0], [0, 1]], 2, 2) == 16
    assert pullback_index([[1, 0], [1, 0]], 2, 2) == 4
    # Same factor spectra, different product spectra (second product uses the swap).
    assert minor_valuations([[1, 0], [0, 2]], 2) == minor_valuations([[0, 1], [2, 0]], 2)
    assert minor_valuations([[1, 0], [0, 4]], 2) == [0, 0, 2]
    assert minor_valuations([[0, 2], [2, 0]], 2) == [0, 1, 2]
    # A v_p gauge threshold of 2/3 at ramification index 3 gives pi-exponent 2.
    assert ceil(3 * Fraction(2, 3)) == 2
    assert Fraction(2 - 1, 3) == Fraction(1, 3)


def check_collision_and_partner():
    for prime, order in product((3, 7, 13), (1, 2, 3, 5)):
        ratio = Fraction(1, prime**order)
        geometric = ratio / (1 - ratio**2) if order % 2 else 0
        partial = sum(Fraction(1, prime**e) for e in range(1, 12 * order, 2) if e % order == 0)
        tail = ratio**13 / (1 - ratio**2) if order % 2 else 0
        assert geometric == partial + tail
    for collision, loss in [(9, 10), (25, 10), (29, 10), (32, 10)]:
        t = ceil(max(0, collision - loss))
        assert collision + loss - t <= 2 * loss
        assert (10 * t <= 20 * loss) == (collision <= 30)
    weights = (24, 24, 12, 12)
    results = []
    for pairing in ((1, 0, 3, 2), (2, 3, 0, 1)):
        assert all(Fraction(weights[i], 7) <= weights[partner]
                   for i, partner in enumerate(pairing))
        assert Fraction(120, 7**3) < min(weights)
        results.append(sum(max(0, Fraction(120, 7) - weights[pairing[i]]) for i in (0, 1)))
    assert results == [0, Fraction(72, 7)]


if __name__ == "__main__":
    check_pullbacks()
    check_collision_and_partner()
    print("Exact pullback, simultaneous colength, collision, and partner proxy checks passed.")
