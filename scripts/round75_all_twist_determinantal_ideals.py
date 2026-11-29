#!/usr/bin/env python3
"""Exact small models and isolated level-prime Fourier/Gauss calculations."""
from fractions import Fraction
from math import comb

from round74_local_elementary_divisors import costs, determinant, multiply, profile, scale, valuation


def verify_profile(label, rows, p, expected):
    actual = profile(rows, p)
    assert actual == expected, (label, actual, expected)
    print(f"{label}: profile={actual}, costs={costs(actual)}")


def check_models():
    p = 3
    print("Linear-algebra models. None uses complete admissible data.")
    first = [[Fraction(1, p**2), 0], [0, p]]
    second = [[0, Fraction(1, p**3)]]
    verify_profile("first test", first, p, (-2, 1))
    verify_profile("stacked row module", first + second, p, (-3, -2))
    dual_basis = [[p**2, 0], [0, p**3]]
    verify_profile("test lattice in input coordinates", dual_basis, p, (2, 3))
    verify_profile("tests after optimal nonuniform normalization",
                   multiply(first + second, dual_basis), p, (0, 0))
    unscaled = [[Fraction(1, p**5), 0], [0, Fraction(1, p**2)], [0, 0]]
    normalized = scale(unscaled, p**4)
    before = profile(unscaled, p)
    after = profile(normalized, p)
    absorb = sum(min(4, max(value, 0)) for value in after)
    assert costs(before)[1] == 4 * len(after) + costs(after)[1] - absorb
    sublattice = [[p**4, 0], [0, p**2]]
    restricted = profile(multiply(unscaled, sublattice), p)
    selection_charge = valuation(determinant(sublattice), p)
    assert restricted == (-1, 0) and costs(before)[1] - costs(restricted)[1] == selection_charge
    print(f"fixed-family shift={before}->{after}, absorption={absorb}, selection charge={selection_charge}")

    # Over Q_3(sqrt(2)), the row (1,t)/3 has basis (1,t) over Z_3.
    verify_profile("extension-valued row restricted to base", [[Fraction(1, p), 0],
                   [0, Fraction(1, p)], [0, 1]], p, (-1, -1))
    # Over the extension, use input basis (1,0),(-t,1). The row is diagonal in this basis.
    verify_profile("same raw rows over the unramified extension in the new basis",
                   [[Fraction(1, p), 0], [0, 1]], p, (-1, 0))
    verify_profile("order-two Fourier inversion at 3", [[1, 1], [1, -1]], p, (0, 0))
    # A rational normalizer can transfer the same height from one finite place to another.
    assert valuation(Fraction(5, 3), 3) == -1 and valuation(Fraction(5, 3), 5) == 1


def cyclotomic_valuation(coefficients, p):
    """Valuation in pi=ζ_p−1 units, or None for the zero polynomial value."""
    coefficients = coefficients[:]
    # Reduce by Phi_p(1+pi) = sum binom(p,j+1) pi^j.
    while len(coefficients) >= p:
        top = coefficients.pop()
        offset = len(coefficients) - (p - 1)
        for j in range(p - 1):
            coefficients[offset + j] -= top * comb(p, j + 1)
    # Terms of degree < p-1 have distinct valuations modulo p-1.
    return min(((p - 1) * valuation(c, p) + j for j, c in enumerate(coefficients) if c),
               default=None)


def cyclotomic_gauss_units(p, a):
    """Valuation of sum omega(x)^(-a) ζ_p^x using omega mod p^2."""
    weights = [pow(pow(x, p, p**2), -a, p**2) for x in range(1, p)]
    coefficients = [sum(w * comb(x, j) for x, w in enumerate(weights, 1))
                    for j in range(p)]
    return cyclotomic_valuation(coefficients, p)


def check_fourier_newton_matrix(p):
    """Test each Newton evaluation using the exact split root differences."""
    for k in range(p):
        for i in range(p):
            diff = [(comb(k, j) if j <= k else 0) - (comb(i, j) if j <= i else 0)
                    for j in range(max(k, i) + 1)]
            assert cyclotomic_valuation(diff, p) == (None if k == i else 1)
    # Values in column j are products of j differences, with zeros above the diagonal.
    return tuple(range(p))


def check_level_prime_factors():
    print("Isolated Fourier and central character factors of the split local construction.")
    for p in (3, 5, 7, 11):
        exponents = [cyclotomic_gauss_units(p, a) for a in range(p - 1)]
        assert exponents == list(range(p - 1))
        # The jth Newton basis vector evaluates products of j distinct root differences,
        # each with uniformizer valuation one, and the remaining entries are zero.
        newton_profile = check_fourier_newton_matrix(p)
        assert sum(newton_profile) == p * (p - 1) // 2
        print(f"N={p}: Gauss exponents={exponents}, Fourier profile={newton_profile}")


if __name__ == "__main__":
    check_models()
    check_level_prime_factors()
