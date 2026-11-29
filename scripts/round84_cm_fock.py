#!/usr/bin/env python3
"""Exact CM–Fock checks for the Gaussian and finite graded models."""

from collections import Counter
from fractions import Fraction
from math import isqrt


def chi_minus_four(n: int) -> int:
    return (0, 1, 0, -1)[n % 4]


def gaussian_shells(limit: int) -> None:
    radius = isqrt(limit)
    coordinates = range(-radius, radius + 1)
    counts = Counter(a * a + b * b for a in coordinates for b in coordinates)
    for n in range(1, limit + 1):
        assert counts[n] == 4 * sum(chi_minus_four(d)
                                    for d in range(1, n + 1) if n % d == 0)
    assert not any(a * a + a * b + 6 * b * b == 2
                   for a in range(-3, 4) for b in range(-3, 4))
    print(f"Gaussian shell formula checked through n={limit}")


def base_digit_sum(n: int, base: int) -> int:
    result = 0
    while n:
        n, digit = divmod(n, base)
        result += digit
    return result


def floors(n: int, p: int) -> tuple[int, int]:
    values = [0, 0]
    level, power = 1, p
    while power <= n:
        values[level % 2] += n // power
        level += 1
        power *= p
    return values[0], values[1]


def check_occupations() -> None:
    for p in (3, 5, 7, 11):
        q = p * p
        gamma = Fraction(p, q - 1)
        for n in range(250):
            even, odd = floors(n, p)
            assert even + odd == (n - base_digit_sum(n, p)) // (p - 1)
            assert even == (n - base_digit_sum(n, q)) // (q - 1)
            for m in range(7):
                partial = sum(n // p ** (2 * j + 1) for j in range(m))
                tail = n * Fraction(1, p ** (2 * m + 1)) / (1 - Fraction(1, q))
                assert 0 <= n * gamma - partial <= m + tail
        for j in range(6):
            n = q ** j
            assert floors(n, p)[1] == gamma * (n - 1)
        even_degrees = [p ** i for i in range(0, 8, 2)]
        odd_degrees = [p ** i for i in range(1, 8, 2)]
        mixed = Counter(a + b for a in even_degrees for b in odd_degrees)
        assert len(mixed) == len(even_degrees) * len(odd_degrees)
        assert min(mixed) == 1 + p and mixed[1 + p] == 1
        assert not set(mixed) & {p ** k for k in range(9)}
    print("Finite floor tails, exact Frobenius degrees and mixed support checked")


def times_in_f9(x: tuple[int, int], y: tuple[int, int]) -> tuple[int, int]:
    a, b = x
    c, d = y
    return (a * c - b * d) % 3, (a * d + b * c) % 3


def skew_product(x, y):
    a, i = x
    b, j = y
    if i % 2:
        b = b[0], (-b[1]) % 3
    return times_in_f9(a, b), i + j


def times_mod_u8(x: tuple[int, ...], y: tuple[int, ...]) -> tuple[int, ...]:
    return tuple(sum(x[i] * y[k - i] for i in range(k + 1)) % 3 for k in range(8))


def check_skew_laws() -> None:
    basis = [((a, b), j) for a in range(3) for b in range(3) for j in range(3)]
    for x in basis:
        for y in basis:
            for z in basis:
                assert skew_product(skew_product(x, y), z) == skew_product(x, skew_product(y, z))
    t = ((1, 0), 1)
    gaussian_i = ((0, 1), 0)
    assert skew_product(t, gaussian_i) == ((0, 2), 1)
    assert skew_product(gaussian_i, t) == ((0, 1), 1)
    # In the toy coefficient quotient F_3[U]/(U^8), U remains a nonzero
    # nilpotent before evaluation at zero. Distinct units reduce alike.
    one = (1, 0, 0, 0, 0, 0, 0, 0)
    u = (0, 1, 0, 0, 0, 0, 0, 0)
    power = one
    for _ in range(7):
        power = times_mod_u8(power, u)
        assert any(power)
    assert times_mod_u8(power, u) == (0,) * 8
    one_plus_u = (1, 1, 0, 0, 0, 0, 0, 0)
    inverse = tuple((-1) ** j % 3 for j in range(8))
    assert times_mod_u8(one_plus_u, inverse) == one
    assert one_plus_u != one and one_plus_u[0] == one[0]
    assert (2 * Fraction(1, 8)).denominator != 1
    print("Noncommuting F_9 shifts and the nilpotent quotient model checked")


if __name__ == "__main__":
    gaussian_shells(250)
    check_occupations()
    check_skew_laws()
