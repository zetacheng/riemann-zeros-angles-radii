"""Exact rational checks of Round 95's scalar formulas and lattice obstructions."""

from fractions import Fraction as Q
from math import isqrt, prod

from round94_dirac_tests import add, chain, eliminate, identity, product, scalar_path_polynomial, valuation


def continuants(z, weights):
    """Leading characteristic determinants evaluated at z."""
    values = [1, z]
    for b in weights:
        values.append(z * values[-1] - b**2 * values[-2])
    return values


def test_channel():
    weights = (Q(2), Q(3, 2), Q(7, 3), Q(1, 5))
    matrix = chain([[[b]] for b in weights])
    metrics = [Q(1)]
    for b in weights:
        metrics.append(metrics[-1] * b**2)
    assert prod(weights) ** 2 == metrics[-1]

    for z in (Q(23, 2), Q(-20)):
        spectral = add([[z * x for x in row] for row in identity(len(matrix))], matrix, -1)
        determinant, resolvent = eliminate(spectral)
        leading = continuants(z, weights)
        complementary = [0, *continuants(z, weights[1:])]
        assert determinant == leading[-1]
        assert determinant * resolvent[-1][0] == prod(weights)

        for j in range(len(weights) + 1):
            wronskian = leading[j] * complementary[j + 1] - leading[j + 1] * complementary[j]
            assert wronskian == prod(b**2 for b in weights[:j])

        fraction = z
        for b in reversed(weights):
            fraction = z - b**2 / fraction
        assert resolvent[0][0] == 1 / fraction

    # Isolated Gram spectra are insufficient for actual simultaneous Gram data.
    diagonal = [[1, 0], [0, 2]]
    rotation = [[Q(3, 5), Q(-4, 5)], [Q(4, 5), Q(3, 5)]]
    b1 = product(rotation, diagonal)
    b2 = [[1, 0], [0, 3]]
    gram1 = product(list(zip(*b1)), b1)
    assert gram1 == product(diagonal, diagonal) == [[1, 0], [0, 4]]
    endpoint = product(b2, b1)
    gram2 = product(list(zip(*endpoint)), endpoint)
    assert gram2[0][1] == Q(192, 25)
    assert product(gram1, gram2) != product(gram2, gram1)


def test_integral_projectors():
    # Follow a simple root of t^2 + 1 over Z_5, and use another lift at each depth.
    root = 2
    for k in range(1, 11):
        lifts = [root + i * 5**k for i in range(5)]
        root, = (t for t in lifts if (1 + t * t) % 5**(k + 1) == 0)
        t = next(t for t in lifts if t != root)
        norm = 1 + t * t
        outer = [[1, t], [t, t * t]]
        gram = add(identity(2), outer)
        projector = [[Q(x, norm) for x in row] for row in outer]
        assert valuation(norm, 5) == k
        assert valuation(projector[0][0].denominator, 5) == k
        assert product(projector, projector) == projector
        assert product(gram, projector) == [[(1 + norm) * x for x in row] for row in projector]
        eigenbasis_det, _ = eliminate([[1, -t], [t, 1]])
        assert eigenbasis_det == norm


def test_obstructions():
    # Exact weighted-coordinate model of the orthonormal weight sqrt(2).
    assert 2 == 1 * Q(2)
    assert isqrt(2)**2 != 2
    assert eliminate([[Q(7)**50, 0], [0, Q(7)**-50]])[0] == 1
    assert valuation((Q(7)**-50).denominator, 7) == 50
    left, right = (1, 8), (4, 7)
    assert scalar_path_polynomial(left) == scalar_path_polynomial(right)
    assert valuation(prod(left), 2) != valuation(prod(right), 2)


if __name__ == "__main__":
    test_channel()
    test_integral_projectors()
    test_obstructions()
    print("Round 95 exact models passed: continuants, Weyl and boundary resolvents, Gram noncommutation, projector indices, and determinant obstructions.")
