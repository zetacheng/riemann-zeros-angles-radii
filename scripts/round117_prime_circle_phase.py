#!/usr/bin/env python3
"""Exact phase checks; floating-point numbers appear only in benchmark display."""

import argparse
from cmath import exp
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import gcd, isqrt, pi, prod

from prime_circle_product_sieve import at_primitive_root, local_weight, multiply, prime


def phase_label(n, primes, q):
    if gcd(n, q) != 1:
        return None
    return sum((n % p) * (q // p) for p in primes) % (2 * q)


def phase_exponent(n, primes, q):
    """Return the exponent of a primitive (4q)-th root, or None on zeros."""
    label = phase_label(n, primes, q)
    return None if label is None else (len(primes) * q + 2 * label) % (4 * q)


def relative_exponent(n, h, primes, q):
    left = phase_exponent(n, primes, q)
    right = phase_exponent(n + h, primes, q)
    return None if left is None or right is None else (right - left) % (4 * q)


def add_phase(result, exponent, mod, coefficient=1):
    if exponent is not None:
        key = exponent % mod
        result[key] = result.get(key, 0) + coefficient


def local_correlation(p, h):
    d = h % p
    return (0, Fraction(p - 1, p)) if not d else (2 * d, Fraction(p - 2 * d, p))


def conjugate(polynomial, mod):
    return {(-k) % mod: v for k, v in polynomial.items()}


def field_equal(left, right, mod):
    assert at_primitive_root(left, mod) == at_primitive_root(right, mod)


def test_labels(primes):
    q = prod(primes)
    b = sum(q // p for p in primes)
    labels = {}
    for n in range(q):
        label = phase_label(n, primes, q)
        if label is None:
            continue
        assert label not in labels
        labels[label] = n
        assert label % q == b * n % q
        assert label * pow(b, -1, q) % q == n
        for p in primes:
            assert label * pow(q // p, -1, p) % p == n % p
        assert (label - b * n + q * sum(n // p for p in primes)) % (2 * q) == 0
        assert phase_exponent(-n, primes, q) == -phase_exponent(n, primes, q) % (4 * q)
    gaps = sorted(labels)
    diffs = [y - x for x, y in zip(gaps, gaps[1:] + [gaps[0] + 2 * q])]
    histogram = Counter(
        next(j for j in range(1, 2 * q + 1) if (x + j) % (2 * q) in labels) for x in labels
    )
    assert histogram == Counter(diffs)
    if 2 in primes:
        assert min(diffs) >= 2
        if q > 2:
            squared = sorted((b * n) % q for n in labels.values())
            assert min(y - x for x, y in zip(squared, squared[1:] + [squared[0] + q])) == 2
    if q == 6:
        assert min(diffs) == 2


def test_correlations(primes):
    q = prod(primes)
    mod = 4 * q
    b = sum(q // p for p in primes)
    for h in (-q - 2, -6, -2, -1, 0, 1, 2, 4, 6, q + 5):
        direct = {}
        positive = negative = 0
        for n in range(-q, 0):
            exponent = relative_exponent(n, h, primes, q)
            w = sum((n + h) // p - n // p for p in primes)
            lower, upper = sorted((n, n + h))
            assert w == (1 if h >= 0 else -1) * sum(
                m % p == 0 for m in range(lower + 1, upper + 1) for p in primes
            )
            assert (exponent is not None) == (gcd(n * (n + h), q) == 1)
            if exponent is None:
                continue
            assert exponent == (2 * h * b + 2 * q * w) % mod
            assert relative_exponent(n + h, -h, primes, q) == -exponent % mod
            if h == 2:
                assert w == sum((n + 1) % p == 0 for p in primes)
            next_step = relative_exponent(n + h, 3, primes, q)
            if next_step is not None:
                assert relative_exponent(n, h + 3, primes, q) == (exponent + next_step) % mod
            add_phase(direct, exponent, mod, Fraction(1, q))
            positive += w % 2 == 0
            negative += w % 2 == 1
        predicted_exponent = sum(local_correlation(p, h)[0] * (q // p) for p in primes)
        predicted_weight = prod(local_correlation(p, h)[1] for p in primes)
        density = prod(Fraction(p - (1 if h % p == 0 else 2), p) for p in primes)
        assert Fraction(positive + negative, q) == density
        field_equal(direct, {predicted_exponent % mod: predicted_weight}, mod)
        if density:
            field_equal(
                {k: v / density for k, v in direct.items()},
                {2 * h * b % mod: Fraction(positive - negative, positive + negative)},
                mod,
            )


def test_fourier(primes):
    q = prod(primes)
    b = sum(q // p for p in primes)
    mod = 4 * q
    energy = {}
    for t in range(q):
        direct = {}
        square = {}
        factored = {0: 1}
        for n in range(q):
            value = phase_exponent(n, primes, q)
            if value is not None:
                add_phase(direct, value - 4 * t * n, mod, Fraction(1, q))
                add_phase(square, 2 * value - 4 * t * n, mod, Fraction(1, q))
        ramanujan = prod(p - 1 if (b - t) % p == 0 else -1 for p in primes)
        field_equal(square, {0: Fraction((-1) ** len(primes) * ramanujan, q)}, mod)
        for p in primes:
            tp = t * pow(q // p, -1, p) % p
            local = {}
            for r in range(1, p):
                add_phase(local, q + 2 * (1 - 2 * tp) * r * (q // p), mod, Fraction(1, p))
            z = 2 * (1 - 2 * tp) * (q // p)
            closed = {}
            add_phase(closed, q, mod, Fraction(1, p))
            add_phase(closed, q + z, mod, Fraction(1, p))
            field_equal(multiply(local, {0: 1, z % mod: -1}, mod), closed, mod)
            factored = multiply(factored, local, mod)
        field_equal(direct, factored, mod)
        for k, v in multiply(direct, conjugate(direct, mod), mod).items():
            add_phase(energy, k, mod, v)
    field_equal(energy, {0: prod(Fraction(p - 1, p) for p in primes)}, mod)


def test_sparse_expansion():
    primes = (2, 3, 5, 7)
    for h in (0, 2, 4, 9):
        for a, length in ((-13, 12), (0, 17), (11, 18), (13, 57)):
            local = []
            for p in primes:
                d = h % p
                local.append([
                    0 if not r or (r + d) % p == 0 else (-1 if r + d >= p else 1)
                    for r in range(p)
                ])
            beta = [sum(abs(x - 1) for x in f) for f in local]
            mean = prod(Fraction(sum(f), len(f)) for f in local)
            error = abs(sum(prod(f[n % len(f)] for f in local) for n in range(a + 1, a + length + 1))
                        - length * mean)
            assert error <= prod(1 + x for x in beta) - 1
            for depth in range(len(primes)):
                bound = sum(
                    prod(beta[i] for i in order)
                    for size in range(1, depth + 2)
                    for order in combinations(range(len(primes)), size)
                )
                bound += 2 * length * sum(
                    prod(Fraction(beta[i], primes[i]) for i in order)
                    for order in combinations(range(len(primes)), depth + 1)
                )
                assert error <= bound
            if a == 11 and h == 2:
                assert [
                    (n, (-1) ** sum((n + 1) % p == 0 for p in (2, 3, 5)))
                    for n in range(12, 30) if gcd(n * (n + 2), 30) == 1
                ] == [(17, 1), (29, -1)]
    mid = 138
    cut = isqrt(139)
    assert prime(137) and prime(139)
    assert [p for p in range(2, mid + 1) if prime(p) and mid % p == 0] == [2, 3, 23]
    assert 3 <= cut < 23
    for n in range(1, 200):
        powers = sum(n % p**j == 0 for p in range(2, n + 1) if prime(p)
                     for j in range(1, n.bit_length()) if p**j <= n)
        m = n
        factors = 0
        for d in range(2, n + 1):
            while m % d == 0:
                m //= d
                factors += 1
        assert powers == factors
    for a, expected in ((16, [(17, 1), (29, -1)]), (41, [])):
        actual = [
            (n, (-1) ** sum((n + 1) % p == 0 for p in primes))
            for n in range(a + 1, a + 14) if gcd(n * (n + 2), prod(primes)) == 1
        ]
        assert actual == expected


def test_interval_variance():
    primes = (2, 3, 5)
    q = prod(primes)
    mod = 4 * q
    h, length = 2, 11
    for shift in (None, h):
        sequence = [
            phase_exponent(n, primes, q) if shift is None else relative_exponent(n, shift, primes, q)
            for n in range(q)
        ]
        mean = {}
        for k in sequence:
            add_phase(mean, k, mod, Fraction(1, q))
        translated = {}
        frequency = {}
        for a in range(q):
            discrepancy = {k: -length * v for k, v in mean.items()}
            coefficient = {}
            for j in range(1, length + 1):
                add_phase(discrepancy, sequence[(a + j) % q], mod)
            for n, k in enumerate(sequence):
                if k is not None:
                    add_phase(coefficient, k - 4 * a * n, mod, Fraction(1, q))
            kernel = {}
            for j in range(1, length + 1):
                add_phase(kernel, 4 * a * j, mod)
            for k, v in multiply(discrepancy, conjugate(discrepancy, mod), mod).items():
                add_phase(translated, k, mod, v / q)
            if a:
                term = multiply(coefficient, kernel, mod)
                for k, v in multiply(term, conjugate(term, mod), mod).items():
                    add_phase(frequency, k, mod, v)
        field_equal(translated, frequency, mod)
    for p in primes:
        table = local_weight(p)
        # Weighted correlation at shift 2 is the local cosine moment.
        corr = {}
        for t, coeff in table.items():
            add_phase(corr, 2 * t, p, coeff * table[(-t) % p])
        expected = {}
        add_phase(expected, 0, p)
        add_phase(expected, 2, p, Fraction(1, 4))
        add_phase(expected, -2, p, Fraction(1, 4))
        if p == 2:
            expected = {0: 2}
        field_equal(corr, expected, p)


def benchmark():
    print("N H Q support pairs signed prime twins  |errors| (phase,pair,support)  relative errors  variance")
    for cutoff, length in ((5, 18), (5, 70), (7, 200), (13, 200)):
        primes = tuple(p for p in range(2, cutoff + 1) if prime(p))
        q = prod(primes)
        values = []
        for n in range(q):
            k = phase_exponent(n, primes, q)
            values.append(0j if k is None else exp(2j * pi * k / (4 * q)))
        # This display uses ordinary complex approximations; zeros are integer labels.
        mean = sum(values) / q
        total = sum(values[j % q] for j in range(1, length + 1))
        pair_mean = prod(local_correlation(p, 2)[1] for p in primes)
        pair_mean *= (-1) ** sum(2 // p for p in primes)
        supported = sum(gcd(n, q) == 1 for n in range(1, length + 1))
        pairs = [n for n in range(1, length + 1) if gcd(n * (n + 2), q) == 1]
        signed = sum((-1) ** sum((n + 1) % p == 0 for p in primes) for n in pairs)
        expectation = [length * mean, length * pair_mean, length * prod(Fraction(p-1, p) for p in primes)]
        errors = [abs(x - y) for x, y in zip((total, signed, supported), expectation)]
        relative = [float(err / abs(avg)) if avg else float("inf") for err, avg in zip(errors, expectation)]
        r = length % q
        running_sum = sum(values[1:r+1])
        variance = 0.0
        for a in range(q):
            variance += abs(running_sum - r * mean)**2 / q
            running_sum += values[(a + r + 1) % q] - values[(a + 1) % q]
        print(cutoff, length, q, supported, len(pairs), signed,
              sum(prime(n) for n in range(1, length + 1)),
              sum(prime(n) and prime(n + 2) for n in range(1, length + 1)),
              tuple(round(float(x), 3) for x in errors), tuple(round(x, 3) for x in relative),
              round(variance, 3), f"phase={total.real:.6f}{total.imag:+.6f}i")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--benchmark", action="store_true")
    args = parser.parse_args()
    for wheel in ((), (2,), (2, 3), (2, 3, 5), (3, 5)):
        test_labels(wheel)
        test_correlations(wheel)
        test_fourier(wheel)
    test_sparse_expansion()
    test_interval_variance()
    print("Exact phase, jumps, CRT, Fourier, correlation, and variance checks passed.")
    if args.benchmark:
        benchmark()
