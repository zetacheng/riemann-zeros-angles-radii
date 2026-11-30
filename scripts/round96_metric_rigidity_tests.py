"""Exact rational models for the weighted chain, local obstruction and shape bounds."""

from fractions import Fraction as Q
from itertools import product as tuples
from math import prod

from round94_dirac_tests import eliminate, product


def transpose(matrix):
    return [list(col) for col in zip(*matrix)]


def diagonal(entries):
    return [[a if i == j else 0 for j in range(len(entries))] for i, a in enumerate(entries)]


def test_weighted_models():
    for k in range(1, 8):
        gain = 3**k
        operator = [[0, gain**2], [1, 0]]
        metric = diagonal([1, gain**2])
        assert product(transpose(operator), metric) == product(metric, operator)
        assert product(operator, transpose(operator)) != product(transpose(operator), operator)
        isometry = diagonal([1, gain])
        inverse = diagonal([1, Q(1, gain)])
        assert product(product(isometry, operator), inverse) == [[0, gain], [gain, 0]]
        assert inverse[1][1].denominator == 3**k

        # A single determinant height and operator allow very different metrics.
        fixed = diagonal([1, -1])
        spread = diagonal([gain, Q(1, gain)])
        assert product(transpose(fixed), spread) == product(spread, fixed)
        assert eliminate(spread)[0] == 1
        assert spread[0][0] / spread[1][1] == gain**2

    for k in range(1, 8):
        eigenvalue = 1 + Q(1, 3**k * 2**40)
        assert eigenvalue - 1 < Q(1, 10**10)
        assert eigenvalue.denominator % 3**k == 0
        assert eigenvalue.denominator % 3**(k + 1) != 0
        assert eigenvalue.numerator % 3 != 0
        assert eliminate(diagonal([eigenvalue, 1 / eigenvalue]))[0] == 1

    for p in (3, 7, 11, 19):
        assert all((a * a + b * b) % p or (a == 0 and b == 0) for a, b in tuples(range(p), repeat=2))
    for epsilon in (Q(1, 100), Q(1, 10**6), Q(0)):
        metric = diagonal([1, epsilon])
        operator = [[0, epsilon], [1, 0]]
        assert product(transpose(operator), metric) == product(metric, operator)
        assert product(operator, operator) == diagonal([epsilon] * 2)
    assert eliminate(metric)[0] == 0 and any(map(any, operator))

    krein_metric = diagonal([1, -1])
    for t, square in (([[0, 1], [-1, 0]], -1), ([[1, 1], [-1, -1]], 0)):
        assert product(transpose(t), krein_metric) == product(krein_metric, t)
        assert product(t, t) == diagonal([square] * 2)


def test_finite_section_errors():
    # Integer real/imaginary components of i^n. No floating-point arithmetic.
    orbit = [(1, 0), (0, 1), (-1, 0), (0, -1)]
    for a, length in tuples((Q(2), Q(1, 2)), (10, 100, 1000)):
        u = [(0, 0)] * 2 + [orbit[j % 4] for j in range(length)] + [(0, 0)] * 2
        error = Q(0)
        for j, (re, im) in enumerate(u):
            prev = u[j - 1] if j else (0, 0)
            nxt = u[j + 1] if j + 1 < len(u) else (0, 0)
            residual = (prev[0] + a * nxt[0] + (a - 1) * im,
                        prev[1] + a * nxt[1] - (a - 1) * re)
            error += sum(x**2 for x in residual)
        assert error == 2 * (1 + a**2)
        assert sum(re**2 + im**2 for re, im in u) == length


def test_split_rational_bounds():
    for r in range(1, 20):
        for q in (2, 3, 5, 9, 23):
            x = Q(1, q**(2 * r + 1))
            tuple_bound = 2**r * (((1 + x) / (1 - x))**r - 1)
            assert tuple_bound <= Q(16, 5) * 2**r * r * x <= Q(4, 5)
    # Rational extreme factors check the relative metric spread formula.
    lo, hi = (Q(9, 10), Q(7, 8)), (Q(11, 10), Q(9, 8))
    extremes = [prod(hi) / prod(lo), prod(lo) / prod(hi)]
    assert extremes[0] / extremes[1] == prod((b / a)**2 for a, b in zip(lo, hi))


if __name__ == "__main__":
    test_weighted_models()
    test_finite_section_errors()
    test_split_rational_bounds()
    print("Round 96 exact checks passed: metric similarity, denominators, null limits, finite-section errors, and split-factor bounds.")
