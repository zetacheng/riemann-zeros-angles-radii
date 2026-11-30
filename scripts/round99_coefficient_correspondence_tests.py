#!/usr/bin/env python3
"""Exact finite analogues of the Round 99 interfaces, without automorphic claims."""

from fractions import Fraction
from math import gcd, prod


def valuation(x, p):
    def order(n):
        count = 0
        while n % p == 0:
            count += 1
            n //= p
        return count

    x = Fraction(x)
    assert x != 0
    return order(x.numerator) - order(x.denominator)


def finite_fourier(values):
    """Normalized Fourier averages for the character group of C2 × C2."""
    return [
        sum(Fraction((-1) ** ((character & group).bit_count()) * value, 4)
            for group, value in enumerate(values))
        for character in range(4)
    ]


def depth(values, p):
    return min(valuation(value, p) for value in values if value != 0)


def main():
    for values in ([2, 6, 10, 14], [1, 0, 0, 0], [1, -3, 2, 0]):
        averages = finite_fourier(values)
        recovered = [sum((-1) ** ((character & group).bit_count()) * value
                         for character, value in enumerate(averages))
                     for group in range(4)]
        assert recovered == list(values)
        for p in (2, 3, 5):
            assert depth(values, p) - valuation(4, p) <= depth(averages, p)
            assert depth(averages, p) <= depth(values, p)
            if p != 2:
                assert depth(averages, p) == depth(values, p)

    # Flat-block character factorizations and the geometric-mean bound.
    # For C2, with a = (2, 1), b = (1, 2), the geometric mean L is 2.
    a, b, L = (2, 1), (1, 2), 2
    for p in (2, 3):
        for character, average in enumerate((Fraction(1, 4), Fraction(3, 4))):
            weighted = [a[character ^ factor] * b[factor] * average
                        for factor in range(2)]
            assert valuation(average, p) <= depth(weighted, p)
            assert depth(weighted, p) <= valuation(L * average, p)

    # The class factor and auxiliary ratio must be included in both slots.
    N, rho = 4, Fraction(5, 7)
    coefficients = (Fraction(2, 3), Fraction(3, 11))
    pairings = tuple(rho * value / N**2 for value in coefficients)
    assert Fraction(N**4, rho**2) * prod(pairings) == prod(coefficients)

    # A scaled unit changes marked Taylor coordinates while fixing the leading term.
    coeff, multiplier = [1, 0, 5], [1, 2, 0]
    product = [sum(coeff[j] * multiplier[k - j] for j in range(k + 1))
               for k in range(3)]
    assert product == [1, 2, 5]

    # Same total positive defect with different prime-power labels.
    assert sum((Fraction(1), Fraction(0))) == sum((Fraction(0), Fraction(1)))
    assert sum(x / 3**e for e, x in enumerate((1, 0), 1)) != sum(
        x / 3**e for e, x in enumerate((0, 1), 1))
    for source in range(20):
        for partner in range(7):
            a = Fraction(source, 3)
            integer_defect = max(source // 3 - partner, 0)
            exact_defect = max(a - partner, 0)
            assert 0 <= exact_defect - integer_defect < 1

    # Two different labels give the same generated ideal and different marked data.
    A, B = (1, 3**4), (3**4, 1)
    assert gcd(*A) == gcd(*B) == 1 and A[0] != B[0]
    # At least one unit exists at every prime, but no pool member is a unit at every prime.
    assert all(depth((2, 3), p) == 0 for p in (2, 3, 5, 7))
    assert all(any(valuation(x, p) > 0 for p in (2, 3)) for x in (2, 3))
    # One row is nonzero in every residue characteristic; the rank stays one.
    row = (1, 0, 0)
    assert all(any(x % p for x in row) for p in (2, 3, 5))
    assert sum(x != 0 for x in row) == 1
    # Equal norms, different coordinates. Equal determinants, different Smith depths.
    assert sum(x**2 for x in (1, 0)) == sum(x**2 for x in (0, 1))
    assert prod((1, 3**4)) == prod((3**2, 3**2))
    assert depth((1, 3**4), 3) != depth((3**2, 3**2), 3)
    print("Round 99 exact coefficient, Fourier, and arithmetic model checks passed.")


if __name__ == "__main__":
    main()
