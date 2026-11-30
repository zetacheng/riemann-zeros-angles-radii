#!/usr/bin/env python3
"""Exact rational models for Round 98. None represents an automorphic chain."""

from fractions import Fraction
from math import isqrt, prod


def dispersion(a, b):
    return Fraction((a - b) ** 2, (a + b) ** 2)


def rational_height_base(value):
    """Multiplicative Weil height over Q."""
    value = Fraction(value)
    return max(abs(value.numerator), value.denominator)


def probes(a, b, real_offdiag, imag_offdiag):
    """Evaluate a Hermitian 2 by 2 matrix on e1, e2, e1+e2, e1+i e2."""
    return a, b, a + b + 2 * real_offdiag, a + b - 2 * imag_offdiag


def main():
    p = 3
    base = probes(1, 1, 0, 0)
    for scale in (1, 7, 3**20):
        assert tuple(Fraction(a, b) for a, b in zip(
            probes(scale, scale, 0, 0), base
        )) == (scale,) * 4
        z_values = tuple(Fraction(a, b) - 1 for a, b in zip(
            probes(scale * 4, scale, 0, scale), base
        ))
        assert len(set(z_values)) > 1
        assert scale**2 == prod((scale, scale))

    # The imaginary probe is necessary in a complex Hermitian test.
    imaginary_test = probes(3, 3, 0, 1)
    assert imaginary_test[:3] == tuple(3 * x for x in base[:3])
    assert imaginary_test[3] != 3 * base[3]

    for k in (1, 4, 16):
        n = p**k
        # Determinant scale versus marked divisibility and reduction rank.
        assert prod((1, n**4)) == prod((n**2, n**2))
        assert sum(x % p != 0 for x in (1, n**2)) == 1
        assert sum(x % p != 0 for x in (n, n)) == 0
        assert dispersion(2, 1) == dispersion(2 * n, n)
        assert rational_height_base(Fraction(1, n**2) / n**2 - 1) == n**4

        # Determinant-one shear Gram, arbitrarily close to I with growing cost.
        t = Fraction(1, n)
        assert 1 + t**2 - t**2 == 1
        marked = probes(1, 1 + t**2, t, 0)
        z = Fraction(marked[1], base[1]) - 1
        assert 0 < z == Fraction(1, n**2)
        assert rational_height_base(z) == n**2

        # A primitive Rayleigh evaluation may have deep valuation with unit determinant.
        assert probes(1, n - 1, 0, 0)[2] == n
        assert (n - 1) % p != 0

    # When comparing eigenvalue heights, sums over independent denominators accumulate.
    primes = (3, 5, 7, 11, 13, 17, 19)
    trace = sum(Fraction(1, q) for q in primes)
    assert trace.denominator == prod(primes)
    assert trace.denominator > max(primes)

    # Rational factors are fixed by conjugation while their real product limit sqrt(2)
    # is sent to -sqrt(2). Integer-square checks certify the approximation.
    partials = [Fraction(1)]
    for j in range(1, 10):
        power = 10**j
        approximant = Fraction(isqrt(2 * power**2), power)
        assert approximant**2 < 2 < (approximant + Fraction(1, power)) ** 2
        partials.append(approximant)
    factors = [b / a for a, b in zip(partials, partials[1:])]
    assert prod(factors) == partials[-1]
    print("Round 98 exact rational model checks passed.")


if __name__ == "__main__":
    main()
