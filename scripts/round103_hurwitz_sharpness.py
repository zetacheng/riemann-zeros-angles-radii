#!/usr/bin/env python3
"""Exact Laurent recurrence and inert valuations for the Round 103 CM models."""

import argparse
from collections import Counter
from fractions import Fraction
from itertools import product
from math import factorial, isqrt
from pathlib import Path

try:
    from flint import fmpq as Rational
except ImportError:
    Rational = Fraction


CLAUDE_COUNTS = {
    3: {-1: 46, 0: 78, 1: 20, 2: 5, 3: 1},
    7: {-1: 14, 0: 85, 1: 48, 2: 3},
    11: {-1: 6, 0: 120, 1: 22, 2: 2},
    19: {-1: 2, 0: 139, 1: 8, 2: 1},
    23: {-1: 2, 0: 144, 1: 4},
    31: {-1: 1, 0: 143, 1: 5, 2: 1},
    43: {-1: 1, 0: 147, 1: 2},
}


def integer_valuation(value: int, prime: int) -> int:
    """Exact valuation, using logarithmically many divisibility tests."""
    assert value
    low, high = 0, 1
    while value % prime**high == 0:
        low, high = high, 2 * high
    while high - low > 1:
        middle = (high + low) // 2
        if value % prime**middle == 0:
            low = middle
        else:
            high = middle
    return low


def valuation(value: Fraction, prime: int) -> int:
    return (integer_valuation(value.numerator, prime)
            - integer_valuation(value.denominator, prime))


def odd_layers(prime: int, n: int) -> int:
    total = 0
    power = prime
    while power <= n:
        total += n // power
        power *= prime * prime
    return total


def digit_sum(n: int, base: int) -> int:
    total = 0
    while n:
        n, digit = divmod(n, base)
        total += digit
    return total


def laurent_coefficients(g2, g3, limit: int) -> dict[int, Rational]:
    """Coefficients of z^(n-2) in the Laurent solution with pole z^-2."""
    coefficients = {4: g2 / 20, 6: g3 / 28}
    step = 4 if g3 == 0 else 2
    for weight in range(8, limit + 1, step):
        numerator = Rational(0)
        for left in range(4, weight // 2 + 1, step):
            term = coefficients[left] * coefficients[weight - left]
            numerator += term if 2 * left == weight else 2 * term
        coefficients[weight] = 6 * numerator / ((weight - 6) * (weight + 1))
    return coefficients


def edge_values(discriminant: int, limit: int) -> dict[int, Fraction]:
    if discriminant == -4:
        g2, g3, scale = Rational(4), Rational(0), 2
    elif discriminant == -7:
        g2, g3, scale = Rational(35, 4), Rational(49, 8), 1
    else:
        raise ValueError("unknown CM model")
    values = {}
    for n, coefficient in laurent_coefficients(g2, g3, limit).items():
        if n <= limit and coefficient:
            values[n] = (Fraction(int(coefficient.numerator), int(coefficient.denominator))
                         * (n * factorial(n - 2)) / scale**n)
    return values


def odd_primes(bound: int) -> list[int]:
    return [p for p in range(3, bound + 1, 2)
            if all(p % d for d in range(3, isqrt(p) + 1, 2))]


def scan(values: dict[int, Fraction], discriminant: int, prime_limit: int, stream) -> None:
    least = greatest = None
    outside_count = 0
    for p in odd_primes(prime_limit):
        if pow(discriminant % p, (p - 1) // 2, p) != p - 1:
            continue
        distribution = Counter()
        for n, value in values.items():
            vp = valuation(value, p)
            baseline = odd_layers(p, n)
            residual = vp - baseline
            if discriminant == -4:
                lower = -(digit_sum(n, p*p) // (p*p-1)) - integer_valuation(n - 1, p)
                assert residual >= lower
            q = p*p
            # Compare the exact recurrence with the Katz–Chellali
            # predictions proved in the report.
            assert residual >= -1
            if n % (q - 1) == 0 and (discriminant == -4 or p == 3):
                assert vp == (n - 2) * p // (q - 1) - 1
            if discriminant == -4 and p == 3 and n % 8 == 4:
                assert vp == integer_valuation(n, 3) + (n - 2) * 3 // 8
            distribution[residual] += 1
            observation = (residual, p, n, vp, baseline)
            if least is None or observation < least:
                least = observation
            if greatest is None or residual > greatest[0]:
                greatest = observation
            if not -1 <= residual <= 3:
                outside_count += 1
                if stream is not None:
                    print(discriminant, p, n, vp, baseline, residual, sep=",", file=stream)
        print(f"D={discriminant:2} p={p:3} {dict(sorted(distribution.items()))}")
    print(f"min={least}, max={greatest}, outside [-1,3]={outside_count}")


def check_tame_edge() -> None:
    # P(x) gives an even derivative of wp at the two 3-torsion orbits.
    # Pair (a,b) represents a+b*w, where x²=1+w and w²=4/3.
    polynomial = {1: 1}
    examples = {}
    for j in range(1, 30):
        result = Counter()
        for degree, coefficient in polynomial.items():
            result[degree + 1] += (4 * degree * (degree - 1) + 6 * degree) * coefficient
            if degree:
                result[degree - 1] -= (4 * degree * (degree - 1) + 2 * degree) * coefficient
        polynomial = dict(result)
        if j % 2 == 0:
            continue
        n = 2*j + 2
        a, b = Fraction(1), Fraction(0)
        w_coefficient = Fraction(0)
        for exponent in range(0, max(polynomial) + 1, 2):
            w_coefficient += polynomial.get(exponent, 0) * b
            a, b = a + 4*b/3, a + b
        # The exact twisted H_n is examples[n] * sqrt(3).
        examples[n] = Fraction(16*n, 3 * 6**n) * w_coefficient
    assert examples[4] == Fraction(8, 81)
    # Quadratic Gauss sum over F_9. The trace of a+bi is 2a.
    gauss = Counter()
    for a, b in product(range(3), repeat=2):
        norm = (a*a + b*b) % 3
        if norm:
            gauss[2*a % 3] += 1 if norm == 1 else -1
    assert [gauss[k] for k in range(3)] == [2, -1, -1]  # 2-ζ_3-ζ_3²=3
    print("Tame modulus (3), residual ranges (outside the comparison prime 3):")
    for p in (7, 11, 19):
        residuals = [valuation(value, p) - odd_layers(p, n)
                     for n, value in examples.items() if value]
        print(f"p={p} range=[{min(residuals)},{max(residuals)}], nonzero={len(residuals)}")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--weight", type=int, default=600)
    parser.add_argument("--prime", type=int, default=100)
    parser.add_argument("--model", choices=["gaussian", "seven", "both"], default="both")
    parser.add_argument("--outliers", type=Path)
    args = parser.parse_args()
    if args.weight < 12:
        parser.error("weight must be at least 12")
    gaussian = edge_values(-4, max(600, args.weight) if args.model != "seven" else 600)
    assert [gaussian[n] for n in (4, 8, 12)] == [Fraction(1, 10), Fraction(3, 10), Fraction(567, 130)]
    for p, distribution in CLAUDE_COUNTS.items():
        assert Counter(valuation(gaussian[n], p) - odd_layers(p, n)
                       for n in range(4, 601, 4)) == distribution
    print("Independent reproduction passed for all seven b6 distributions.")
    check_tame_edge()
    stream = args.outliers.open("w", encoding="utf-8") if args.outliers else None
    try:
        if stream is not None:
            print("discriminant,prime,weight,valuation,odd_layers,residual", file=stream)
        if args.model != "seven":
            scan({n: h for n, h in gaussian.items() if n <= args.weight}, -4, args.prime, stream)
        if args.model != "gaussian":
            seven = edge_values(-7, args.weight)
            assert [seven[n] for n in (4, 6)] == [Fraction(7, 2), Fraction(63, 2)]
            assert seven[8] == Fraction(735, 2)
            if args.weight >= 18:
                assert seven[18] == Fraction(179189931375, 2)
            for h in range(1, args.weight.bit_length()):
                n = 2 * 3**h
                if n in seven:
                    assert valuation(seven[n], 3) == h + (n - 2) * 3 // 8
            scan(seven, -7, args.prime, stream)
    finally:
        if stream is not None:
            stream.close()


if __name__ == "__main__":
    main()
