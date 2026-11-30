#!/usr/bin/env python3
"""Exact finite and local models for Round 100, none automorphic."""

from fractions import Fraction
from itertools import combinations, permutations
from math import prod


def determinant(matrix):
    size = len(matrix)
    return sum(
        (-1) ** sum(order[i] > order[j] for i in range(size) for j in range(i + 1, size))
        * prod(matrix[i][order[i]] for i in range(size))
        for order in permutations(range(size))
    )


def minor_values(matrix, order):
    return [
        determinant([[matrix[i][j] for j in columns] for i in rows])
        for rows in combinations(range(len(matrix)), order)
        for columns in combinations(range(len(matrix[0])), order)
    ]


def valuation(value, prime):
    def order(integer):
        count = 0
        while integer % prime == 0:
            integer //= prime
            count += 1
        return count

    value = Fraction(value)
    assert value
    return order(value.numerator) - order(value.denominator)


def depth(matrix, order, prime):
    return min(
        (valuation(value, prime) for value in minor_values(matrix, order) if value),
        default=float("inf"),
    )


def multiply(a, b):
    return [
        [sum(x * y for x, y in zip(row, column)) for column in zip(*b)]
        for row in a
    ]


def main():
    # Nonzero on each listed basis vector, yet no second minor.
    dependent = [[1, 1], [1, 1]]
    identity = [[1, 0], [0, 1]]
    assert depth(dependent, 1, 3) == depth(identity, 1, 3) == 0
    assert determinant(dependent) == 0
    for exponent in (1, 6, 20):
        power = 3**exponent
        assert determinant([[1, 1], [1, 1 + power]]) == power
        assert determinant([[1, 0], [0, power**2]]) == determinant([[power, 0], [0, power]])
        assert depth([[1, 0], [0, power**2]], 1, 3) == 0
        assert depth([[power, 0], [0, power]], 1, 3) == exponent

    # Normalized Fourier can preserve I1 while changing I2 at a bad place.
    f = [[Fraction(1, 2), Fraction(1, 2)], [Fraction(1, 2), Fraction(-1, 2)]]
    samples = [[1, 0], [1, 2]]
    averages = multiply(f, samples)
    assert depth(samples, 1, 2) == depth(averages, 1, 2) == 0
    assert depth(samples, 2, 2) == 1 and depth(averages, 2, 2) == 0
    assert all(depth(samples, k, 3) == depth(averages, k, 3) for k in (1, 2))

    # A weighted row stack, with integral whole-row recovery of L times the average.
    weighted = [[w * x for x in row] for row, weights in zip(averages, ((1, 4), (2, 2)))
                for w in weights]
    for k in (1, 2):
        assert depth(averages, k, 2) <= depth(weighted, k, 2) <= depth(averages, k, 2) + k
    assert multiply([[2, 0, 0, 0], [0, 0, 1, 0]], weighted) == [
        [2 * value for value in row] for row in averages
    ]

    # Single determinant carrying cost at all orders can be sharp.
    p = 3
    x = [[Fraction(1, p**5), 0, 0], [0, 1, 0], [0, 0, 1]]
    u = [[p**5, 0, 0], [0, 1, 0], [0, 0, 1]]
    carried = multiply(x, u)
    for k in (1, 2, 3):
        assert depth(x, k, p) == -5
        assert depth(carried, k, p) == 0
        assert depth(carried, k, p) - depth(x, k, p) == valuation(determinant(u), p)

    # A nonzero norm count is compatible with a rank-one evaluation.
    count = sum(i*i + j*j == 1 for i in range(-2, 3) for j in range(-2, 3))
    assert count == 4 and determinant(dependent) == 0
    swap = [[0, 1], [1, 0]]
    assert multiply(swap, swap) == identity and swap[0] != identity[0]

    # The best labels differ at the two residue maps i -> ±2 in F5.
    assert [(2 + root) % 5 == 0 for root in (2, -2)] == [False, True]
    assert [(2 - root) % 5 == 0 for root in (2, -2)] == [True, False]
    scalar = Fraction(1, 2**9 * 3**13 * 7**17)
    assert tuple(-valuation(scalar, p) for p in (2, 3, 7)) == (9, 13, 17)
    assert determinant([[scalar, 0], [0, 1]]) != 0

    for supply in range(31):
        for partner in range(7):
            exact = max(Fraction(supply, 3) - partner, 0)
            integer = max(supply // 3 - partner, 0)
            assert 0 <= exact - integer < 1
    print("Round 100 exact rank, minor, Fourier, and carrying checks passed.")


if __name__ == "__main__":
    main()
