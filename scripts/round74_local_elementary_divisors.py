#!/usr/bin/env python3
"""Exact local costs for small model matrices inspired by Round 74.

Every example is a linear algebra model. No matrix is taken from admissible
Alpöge data. A profile uses the valuations of nonzero determinantal ideals.
"""
from fractions import Fraction
from itertools import combinations


def valuation(number, prime):
    """The prime-adic valuation of a nonzero rational number."""
    number = Fraction(number)
    if not number:
        raise ValueError("valuation of zero is excluded from the minor minimum")
    numerator, denominator = abs(number.numerator), number.denominator
    result = 0
    while numerator % prime == 0:
        numerator //= prime
        result += 1
    while denominator % prime == 0:
        denominator //= prime
        result -= 1
    return result


def determinant(matrix):
    """Use exact rational row elimination."""
    work = [[Fraction(value) for value in row] for row in matrix]
    result = Fraction(1)
    for j in range(len(work)):
        pivot = next((i for i in range(j, len(work)) if work[i][j]), None)
        if pivot is None:
            return Fraction(0)
        if pivot != j:
            work[j], work[pivot] = work[pivot], work[j]
            result = -result
        result *= work[j][j]
        for i in range(j + 1, len(work)):
            factor = work[i][j] / work[j][j]
            for k in range(j + 1, len(work)):
                work[i][k] -= factor * work[j][k]
            work[i][j] = 0
    return result


def profile(matrix, prime):
    """Return elementary-divisor exponents, omitting zero directions."""
    previous = 0
    exponents = []
    for size in range(1, min(len(matrix), len(matrix[0])) + 1):
        best = None
        for rows in combinations(range(len(matrix)), size):
            for cols in combinations(range(len(matrix[0])), size):
                minor = determinant([[matrix[i][j] for j in cols] for i in rows])
                if minor:
                    value = valuation(minor, prime)
                    best = value if best is None else min(best, value)
        if best is None:
            break
        exponents.append(best - previous)
        previous = best
    return tuple(exponents)


def multiply(left, right):
    columns = list(zip(*right))
    return [[sum(a * b for a, b in zip(row, column)) for column in columns] for row in left]


def scale(matrix, scalar):
    return [[scalar * value for value in row] for row in matrix]


def costs(exponents):
    deficits = [max(-exponent, 0) for exponent in exponents]
    return max(deficits, default=0), sum(deficits), -sum(exponents)


def show(name, matrix, prime, expected):
    exponents = profile(matrix, prime)
    if exponents != expected:
        raise AssertionError(f"{name}: got {exponents}, expected {expected}")
    print(f"{name:38} exponents={str(exponents):15} losses={costs(exponents)}")
    return exponents


def main():
    prime = 3
    loss = 4
    print("Prime 3, scalar valuation -4. All matrices are models.")
    print("Losses are (worst direction, total denominator, signed determinant).")
    swap_weighted = [[0, prime], [1, 0]]
    show("Up once", swap_weighted, prime, (0, 1))
    twice = multiply(swap_weighted, swap_weighted)
    show("Up twice", twice, prime, (1, 1))
    direct = [[1, 0], [0, prime**5]]
    show("Direct lift chain", direct, prime, (0, 5))
    image = multiply(direct, twice)
    show("Direct chain after Up twice", image, prime, (1, 6))
    projected = multiply([[0, 1]], image)
    show("Projection retaining the high gain", projected, prime, (6,))
    scalar = Fraction(1, prime**loss)
    show("Full image after scalar", scale(image, scalar), prime, (-3, 2))
    show("Projected image after scalar", scale(projected, scalar), prime, (2,))
    show("Full image with rational normalizer", scale(scale(image, scalar), prime**loss),
         prime, (1, 6))
    restricted = multiply(image, [[prime**4, 0], [0, prime**4]])
    show("Same rank, nonsaturated restriction", scale(restricted, scalar), prime, (1, 6))
    show("Projection retaining the low gain", scale(multiply([[1, 0]], image), scalar),
         prime, (-3,))
    first = [[Fraction(1, prime**2), 0], [0, 1]]
    second = [[1, 0], [0, Fraction(1, prime**3)]]
    show("First twist alone", first, prime, (-2, 0))
    show("All two model twists stacked", first + second, prime, (-3, -2))
    if costs((-3, 2)) != (3, 3, 1):
        raise AssertionError("denominator and signed costs should differ")


if __name__ == "__main__":
    main()
