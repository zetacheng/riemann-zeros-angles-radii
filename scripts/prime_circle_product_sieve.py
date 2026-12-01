#!/usr/bin/env python3
"""Exact checks. Fourier coefficients are rational and exponents are residues."""

from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb, gcd, isqrt, prod


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def survives(n, primes):
    return all(n % p != 0 for p in primes)


def multiply(left, right, modulus):
    result = {}
    for a, ca in left.items():
        for b, cb in right.items():
            index = (a + b) % modulus
            result[index] = result.get(index, 0) + ca * cb
    return {index: value for index, value in result.items() if value}


def scale_exponents(polynomial, factor, modulus):
    result = {}
    for index, value in polynomial.items():
        key = factor * index % modulus
        result[key] = result.get(key, 0) + value
    return {index: value for index, value in result.items() if value}


def factors(primes, local):
    modulus = prod(primes)
    result = {0: Fraction(1)}
    for p in primes:
        result = multiply(result, scale_exponents(local(p), modulus // p, modulus), modulus)
    return result


def local_weight(p):
    return {0: Fraction(1), 1: Fraction(-1)} if p == 2 else {
        0: Fraction(1), 1: Fraction(-1, 2), p - 1: Fraction(-1, 2)
    }


def monic_remainder(coefficients, divisor):
    remainder = list(coefficients)
    for i in range(len(remainder) - 1, len(divisor) - 2, -1):
        shift = i - len(divisor) + 1
        lead = remainder[i]
        for j, term in enumerate(divisor):
            remainder[shift + j] -= lead * term
    return remainder[:len(divisor) - 1]


@lru_cache(maxsize=None)
def cyclotomic(n):
    coefficients = [-1] + [0] * (n - 1) + [1]
    for d in range(1, n):
        if n % d != 0:
            continue
        divisor = cyclotomic(d)
        quotient = [0] * (len(coefficients) - len(divisor) + 1)
        for i in range(len(quotient) - 1, -1, -1):
            quotient[i] = coefficients[i + len(divisor) - 1]
            for j, term in enumerate(divisor):
                coefficients[i + j] -= quotient[i] * term
        assert not any(coefficients)
        coefficients = quotient
    return tuple(coefficients)


def at_primitive_root(polynomial, modulus):
    dense = [polynomial.get(i, 0) for i in range(modulus)]
    remainder = monic_remainder(dense, cyclotomic(modulus))
    # Normalize storage so the same field element has a unique tuple.
    return tuple(remainder + [0] * (len(cyclotomic(modulus)) - 1 - len(remainder)))


def test_criteria():
    for n in range(2, 4000):
        cutoff = [p for p in range(2, isqrt(n) + 1) if prime(p)]
        assert survives(n, cutoff) == prime(n)
        if n >= 3:
            twin_cutoff = [p for p in range(2, isqrt(n + 2) + 1) if prime(p)]
            assert survives(n * (n + 2), twin_cutoff) == (prime(n) and prime(n + 2))
    known = [2]
    while known[-1] < 150:
        last = known[-1]
        candidate = next(n for n in range(last + 1, 400) if survives(n, known))
        assert candidate == next(n for n in range(last + 1, 400) if prime(n))
        known.append(candidate)
    assert prime(3) and prime(11) and not survives(3 * 11, [2, 3])


def test_full_period():
    for primes in ((), (2,), (3,), (2, 3), (2, 3, 5), (2, 3, 5, 7)):
        modulus = prod(primes)
        spectrum = factors(primes, local_weight)
        assert spectrum[0] == 1
        assert len(spectrum) == prod(2 if p == 2 else 3 for p in primes)
        assert sum(map(abs, spectrum.values())) == 2**len(primes)
        assert sum(c*c for c in spectrum.values()) == prod(
            2 if p == 2 else Fraction(3, 2) for p in primes
        )
        convolution = {0: Fraction(1)}
        for power in range(1, 5):
            convolution = multiply(convolution, spectrum, modulus)
            expected = prod(sum(
                Fraction((-1)**((j - power) % 2) * comb(2 * power, j), 2**power)
                for j in range(2 * power + 1) if (j - power) % p == 0
            ) for p in primes)
            assert convolution.get(0, 0) == expected

        eligible = {n for n in range(modulus) if gcd(n, modulus) == 1}
        assert len(eligible) == prod(p - 1 for p in primes)
        assert all({(n + t) % modulus for n in eligible} != eligible
                   for t in range(1, modulus))
        phase_grid = {sum((n % p) * (modulus // p) for p in primes) % (2 * modulus)
                      for n in eligible}
        assert len(phase_grid) == len(eligible)
        for h in range(9):
            expected_count = prod(p - (1 if h % p == 0 else 2) for p in primes)
            assert sum((n + h) % modulus in eligible for n in eligible) == expected_count
        correlation = {t: c * spectrum[(-t) % modulus] for t, c in spectrum.items()}
        assert correlation == factors(primes, lambda p: {
            t: c * local_weight(p)[(-t) % p] for t, c in local_weight(p).items()
        })
        if modulus <= 30:
            # Evaluate exact group-ring expressions in Q(zeta_Q).
            raw = factors(primes, lambda p: {0: -1, 1: 1})
            for n in range(modulus):
                assert any(at_primitive_root(scale_exponents(raw, n, modulus), modulus)) == (n in eligible)
                assert any(at_primitive_root(scale_exponents(spectrum, n, modulus), modulus)) == (n in eligible)


def test_interval_variance():
    primes = (2, 3, 5)
    modulus = prod(primes)
    spectrum = factors(primes, local_weight)
    translated = [at_primitive_root(scale_exponents(spectrum, shift, modulus), modulus)
                  for shift in range(modulus)]
    for length in (0, 1, 5, 19, modulus, modulus + 1):
        # Directly sum over starts using multiplication in the group ring before evaluation.
        interval = {}
        for start in range(modulus):
            expression = {0: -length}
            for j in range(1, length + 1):
                for index, value in scale_exponents(spectrum, start + j, modulus).items():
                    expression[index] = expression.get(index, 0) + value
            squared = multiply(expression, expression, modulus)
            for index, value in squared.items():
                interval[index] = interval.get(index, 0) + Fraction(value, modulus)
        frequency = {}
        for t, coefficient in spectrum.items():
            if t:
                for j, k in product(range(1, length + 1), repeat=2):
                    index = t * (j - k) % modulus
                    frequency[index] = frequency.get(index, 0) + coefficient**2
        assert at_primitive_root(interval, modulus) == at_primitive_root(frequency, modulus)
        if length == modulus:
            assert all(sum(values[i] for values in translated) == (modulus if i == 0 else 0)
                       for i in range(len(cyclotomic(modulus)) - 1))


if __name__ == "__main__":
    test_criteria()
    test_full_period()
    test_interval_variance()
    print("Exact cyclotomic, sieve, CRT, Fourier, and shifted-correlation checks passed.")
