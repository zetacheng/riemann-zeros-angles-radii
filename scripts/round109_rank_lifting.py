#!/usr/bin/env python3
"""Exact algebraic proxies for Round 109. No automorphic lattice is computed."""

from fractions import Fraction
from itertools import combinations, permutations, product
from math import factorial, inf, prod


def valuation(p, number):
    if number == 0:
        return inf
    number = Fraction(number)
    numerator, denominator = abs(number.numerator), number.denominator
    depth = 0
    while numerator % p == 0:
        numerator //= p
        depth += 1
    while denominator % p == 0:
        denominator //= p
        depth -= 1
    return depth


def determinant(matrix):
    return sum(
        (-1) ** sum(i > j for position, i in enumerate(order) for j in order[position + 1 :])
        * prod(row[j] for row, j in zip(matrix, order, strict=True))
        for order in permutations(range(len(matrix)))
    )


def minors_profile(matrix, p, sizes):
    profile = [0]
    for size in sizes:
        rows = combinations(range(len(matrix)), size)
        columns = list(combinations(range(len(matrix[0])), size))
        profile.append(min(
            (valuation(p, determinant([[matrix[i][j] for j in col] for i in row]))
             for row, col in product(rows, columns)),
            default=inf,
        ))
    return profile


def replicate(matrix, count):
    rows, columns = len(matrix), len(matrix[0])
    return [
        [matrix[i % rows][j % columns] if i // rows == j // columns else 0
         for j in range(columns * count)]
        for i in range(rows * count)
    ]


def test_smith():
    matrix = [[9, 18], [0, 81], [0, 0]]
    assert minors_profile(matrix, 3, range(1, 4)) == [0, 2, 6, inf]
    lifted = replicate(matrix, 2)
    lifted_profile = minors_profile(lifted, 3, range(1, 6))
    assert lifted_profile == [0, 2, 4, 8, 12, inf]
    assert Fraction(lifted_profile[4], 4) == Fraction(6, 2)
    assert replicate(replicate(matrix, 2), 3) == replicate(matrix, 6)
    original = [[1, 0], [0, 9]]
    completed = [[1, 0, 0], [0, 9, 0], [0, 0, 1]]
    other = [[3, 0], [0, 3]]
    assert determinant(original) == determinant(completed) == determinant(other)
    assert minors_profile(original, 3, range(1, 3)) == [0, 0, 2]
    assert minors_profile(completed, 3, range(1, 4)) == [0, 0, 0, 2]
    assert minors_profile(other, 3, range(1, 3)) == [0, 1, 2]
    assert minors_profile([[5], [1]], 5, (1,)) == [0, 0]
    assert minors_profile([[5]], 5, (1,)) == [0, 1]
    assert determinant([[2, 0], [3, 0]]) == 0


def packed_exponent(exponents, slots, capacity):
    result = []
    for degree in exponents:
        for _ in range(slots):
            allocated = min(degree, capacity)
            result.append(allocated)
            degree -= allocated
        assert degree == 0
    return tuple(result)


def test_marked_section():
    # Two groups of two slots, shape (4, 3, 3, 3) from one height-1
    # column and three height-4 columns. This is a finite Schur proxy.
    gamma = (4, 3, 3, 3)
    inverse = {(5, 1): Fraction(7, 3), (3, 3): Fraction(1, 2), (0, 6): Fraction(-1, 5)}
    mark = (5, 1)
    packed_mark = packed_exponent(mark, 2, 3)
    offset = tuple(i - j for i, j in zip(gamma, packed_mark, strict=True))
    output = {
        tuple(i + j for i, j in zip(offset, packed_exponent(exponent, 2, 3), strict=True)): value
        for exponent, value in inverse.items()
    }
    assert len(output) == len(inverse)
    assert all(sum(exponent) == sum(gamma) for exponent in output)
    assert output[gamma] == inverse[mark]
    gamma_factorial = prod(map(factorial, gamma))
    jet = gamma_factorial * output[gamma]
    assert valuation(3, jet) - valuation(3, gamma_factorial) == valuation(3, inverse[mark])

    # On the rectangular diagonal "leading determinant^3 times entry 11"
    # is exactly the indicated monomial. Use a reversed pair of filling rows for its sign.
    x = (2, 3, -5, 7)
    y = [[2, 1, 0, 0], [0, 1, 1, 0], [0, 0, 3, 1], [0, 0, 0, 5]]
    zy = [[x[i] * entry for entry in row] for i, row in enumerate(y)] + [[0] * 4]
    observed = zy[0][0] * determinant([zy[i] for i in (1, 0, 2, 3)]) ** 3
    expected = -prod(base**power for base, power in zip(x, gamma, strict=True))
    assert observed == expected * y[0][0] * determinant(y) ** 3

    # Full-rank matrix with pure determinant nonzero but selected height-one entry zero.
    permutation = [[0, 1], [1, 0]]
    assert determinant(permutation) == -1 and permutation[0][0] * determinant(permutation) == 0


def test_limits():
    p = 3
    scalar = Fraction(p**3, 2)
    assert valuation(p, (-scalar)**4) == 4 * valuation(p, scalar)
    assert (-scalar)**4 == scalar**4 and -scalar != scalar
    # Symmetric projection of one coordinate under a transposition.
    assert valuation(2, Fraction(1, 2)) == -1
    # Principal-lattice colength model: the first coordinate costs a factor of p.
    assert minors_profile([[p, 0], [0, 1]], p, (1, 2)) == [0, 0, 1]
    # No generator of norm 2 for the norm-2 ideal in Z[sqrt(-5)].
    assert all(a * a + 5 * b * b != 2 for a, b in product(range(-2, 3), repeat=2))
    # Admissible-rank inequalities in a symbolic-size proxy; no other data are constructed.
    m, k = 10000, 10**6
    r = k + m - 1
    n1 = k + 5 * r + 1
    assert 6 * k < n1 < 7 * k < 12 * k
    assert k + 11 <= n1


if __name__ == "__main__":
    test_smith()
    test_marked_section()
    test_limits()
    print("Exact Smith profiles, divisibility, marked Schur proxy, and failure tests passed")
