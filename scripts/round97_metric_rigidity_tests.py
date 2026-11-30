"""Exact checks of scalar bounds and lattice models from Round 97."""

from fractions import Fraction as Q

from round94_dirac_tests import eliminate, product, valuation


def diagonal(entries):
    return [[a if i == j else 0 for j in range(len(entries))] for i, a in enumerate(entries)]


def trace(matrix):
    return sum(row[i] for i, row in enumerate(matrix))


def matrix_depth(matrix, p):
    determinant, _ = eliminate(matrix)
    return valuation(abs(determinant.numerator), p) - valuation(determinant.denominator, p)


def dispersion(matrix):
    mean_sum = trace(matrix)
    return (len(matrix) * trace(product(matrix, matrix)) - mean_sum**2) / mean_sum**2


def test_scales():
    for x in (4, 5, 8, 20, 100, 10**4):
        assert 2 * (46 + 19 * x) <= x**5
    # This is the square of the lower bound for d times 2^(-2r).
    for r in (9, 27, 81):
        q = 2 * r
        green_bound_squared = Q(q**(r * (r - 1)), 2**(r + 1))
        assert green_bound_squared * Q(1, 2**(4 * r)) > 2**r


def test_rational_obstructions():
    for depth in (1, 3, 20):
        denom = 3**depth * 2**30
        a = 1 + Q(1, denom)
        metric = diagonal([a, 1 / a])
        det, _ = eliminate(metric)
        assert det == 1 and a - 1 < Q(1, 10**8)
        assert valuation(a.denominator, 3) == depth
        assert valuation(a.numerator, 3) == 0
        u = dispersion(metric)
        assert u == Q((2 * denom + 1)**2, (2 * denom**2 + 2 * denom + 1)**2)
        assert u.denominator == (2 * denom**2 + 2 * denom + 1)**2
        assert Q(1, u.denominator) <= u < 1
        assert dispersion([[17 * x for x in row] for row in metric]) == u
        assert trace(metric) - 2 == (a - 1)**2 / a

    # Isolate the positive and negative roots using the monotone branch at u >= 0.
    for m in (3, 100, 10**8):
        polynomial = lambda x: x * x + m * x - 1
        assert polynomial(0) < 0 < polynomial(Q(1, m))
        assert 1 - m < 0
        # The conjugate alpha' has the same integral polynomial as alpha = 1 + u.
        assert polynomial(Q(1 - m) - 1) == -1
        assert polynomial(Q(1 - m) - 1 - Q(1, m)) > 0

    absolute = [7**j for j in range(11)]
    twisted = [(j + 1) * scale for j, scale in enumerate(absolute)]
    assert all(Q(twisted[j], absolute[j]) == j + 1 for j in range(11))
    assert max(absolute) / min(absolute) == 7**10


def test_paired_defect():
    # DVR model in marked coordinate bases, with different carrying lengths in the two slots.
    for p in (2, 5, 11):
        gram = diagonal([p**7, p**4, p**2])
        left = diagonal([Q(1, p**4), 1, Q(1, p)])
        right = diagonal([Q(1, p**2), Q(1, p**3), 1])
        by_pairing = product(list(zip(*left)), product(gram, right))
        delta = matrix_depth(by_pairing, p)
        assert all(x.denominator == 1 for row in by_pairing for x in row)
        assert delta == matrix_depth(gram, p) + matrix_depth(left, p) + matrix_depth(right, p)
        assert delta == 3


if __name__ == "__main__":
    test_scales()
    test_rational_obstructions()
    test_paired_defect()
    print("Round 97 exact checks passed: scale envelopes, dispersion and norms, Galois signs, and paired defects.")
