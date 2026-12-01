#!/usr/bin/env python3
"""Exact local polynomial and minor tests for Round 108.

These are algebraic tests. They do not enumerate admissible automorphic data.
"""

from fractions import Fraction
from itertools import permutations, product
from math import comb, factorial, prod


def valuation(p, value):
    value = Fraction(value)
    if not value:
        return float("inf")
    result = 0
    numerator, denominator = abs(value.numerator), value.denominator
    while numerator % p == 0:
        result += 1
        numerator //= p
    while denominator % p == 0:
        result -= 1
        denominator //= p
    return result


def coupling_difference(q, self_partner=False):
    """Exponents in (x_source, x_partner, y_source, y_partner)."""
    result = {}
    for has_normal_partner in (0, 1):
        for j in range(1 - has_normal_partner, q + 1):
            exponent = (q - j, 1 - has_normal_partner, j, has_normal_partner)
            if self_partner:
                a, b, c, d = exponent
                exponent = (a + b, 0, c + d, 0)
            result[exponent] = result.get(exponent, 0) + comb(q, j)
    return result


def evaluate(terms, values):
    return sum(
        coefficient * product_of_powers(exponent, values)
        for exponent, coefficient in terms.items()
    )


def product_of_powers(exponent, values):
    result = 1
    for value, degree in zip(values, exponent, strict=True):
        result *= value**degree
    return result


def test_couplings():
    cases = 0
    for p, e in product((3, 5, 7, 13), range(1, 4)):
        q = p**e
        distinct = coupling_difference(q)
        self_partner = coupling_difference(q, self_partner=True)
        for j in range(1, q):
            assert valuation(p, comb(q, j)) == e - valuation(p, j)
            cases += 1
        assert {a: c % p for a, c in distinct.items() if c % p} == {
            (q, 0, 0, 1): 1, (0, 1, q, 0): 1, (0, 0, q, 1): 1,
        }
        assert valuation(p, distinct[q - 1, 1, 1, 0]) == e
        assert valuation(p, distinct[q, 0, 0, 1]) == 0
        assert valuation(p, self_partner[q, 0, 1, 0]) == 0
        assert evaluate(distinct, (2, 3, 1, -1)) == 3**q * 2 - 2**q * 3
        assert evaluate(self_partner, (2, 0, 1, 0)) == 3**(q + 1) - 2**(q + 1)
    return cases


def determinant(matrix):
    height = len(matrix)
    return sum(
        (-1) ** sum(i > j for position, i in enumerate(perm) for j in perm[position + 1 :])
        * prod(matrix[i][j] for i, j in enumerate(perm))
        for perm in permutations(range(height))
    )


def diagonal_and_two_block(x, y, delta):
    """Image of the ambient unit 1 + (z_c - delta*z_0)."""
    return 1, 1 + delta * x - delta * (x + y)


def test_obstructions():
    p = 5
    diagonal, two_block = diagonal_and_two_block(3, 2, Fraction(2, 3))
    assert diagonal == 1 and two_block != 1
    def degrees_of_monomial(terms):
        ((degree, coefficient),) = terms.items()
        return degree, valuation(p, coefficient)

    assert degrees_of_monomial({1: 1}) == (1, 0)
    assert degrees_of_monomial({2: 1}) == (2, 0)
    assert degrees_of_monomial({1: p}) == (1, 1)
    degrees_and_coefficients = [(0, p), (1, 1)]  # p + y
    normal_first = min(degrees_and_coefficients)
    valuation_first = min(degrees_and_coefficients, key=lambda item: valuation(p, item[1]))
    assert normal_first == (0, p) and valuation_first == (1, 1)

    # An abstract restriction identifying two source directions permits cancellation.
    partner_term = coupling_difference(p)[p, 0, 0, 1]
    paired_terms = {(p, 0, 1): partner_term, (0, p, 1): -partner_term}
    assert evaluate(paired_terms, (2, 2, 3)) == 0
    assert evaluate(paired_terms, (2, 1, 3)) != 0
    paired_terms[0, p, 1] = partner_term
    assert valuation(p, evaluate(paired_terms, (1, 1, 1))) == 0

    # Multiplying by the integral unit 1-x changes [x](1+x).
    series = (1, 1)
    unit = (1, -1)
    marked_coefficient = sum(unit[i] * series[1 - i] for i in range(2))
    assert series[1] == 1 and marked_coefficient == 0

    # Small-scale minor proxy. A missing second source direction annihilates
    # the whole determinant, while a coefficient supported in the first survives.
    for height in range(2, 6):
        rows = [Fraction(i + 1, i + 2) for i in range(height)]
        directions = [Fraction(2 - j, j + 1) for j in range(height)]
        assert determinant([[a * b for b in directions] for a in rows]) == 0
    inverse = {(2, 1): Fraction(3, 5), (0, 3): Fraction(7, 2)}
    degree = 6
    padded = {(*exponents, degree - sum(exponents)): c for exponents, c in inverse.items()}
    assert padded[2, 1, 3] == inverse[2, 1]
    assert valuation(p, padded[2, 1, 3] * factorial(3)) == -1
    # Coefficient pairing with Z00 Z11 - Z01 Z10 at degree two.
    dual = {(1, 0, 0, 1): 1, (0, 1, 1, 0): -1}
    single_column_jet = {(1, 0, 1, 0): Fraction(1, p)}
    assert sum(
        c * prod(factorial(i) for i in a) * single_column_jet.get(a, 0)
        for a, c in dual.items()
    ) == 0
    assert valuation(p, single_column_jet[1, 0, 1, 0]) == -1


if __name__ == "__main__":
    # The checked binomial coefficients are exact integers.
    print(f"{test_couplings()} binomial valuations and 12 Frobenius cases passed")
    test_obstructions()
    print("Normal-filtration, integral-unit and rank-one minor obstructions passed")
