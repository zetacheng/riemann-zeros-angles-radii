"""Exact arithmetic tests for Round 123. Polynomial examples are ambient proxies."""
from fractions import Fraction
from itertools import product
from math import comb, factorial, prod


def digits(n, radix):
    while n:
        n, digit = divmod(n, radix)
        yield digit


def digit_sum(n, radix):
    return sum(digits(n, radix))


def factorial_valuation(n, p):
    return (n - digit_sum(n, p)) // (p - 1)


def valuation(n, p):
    assert n
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def mixed_digits(n, radices):
    answer = []
    for radix in radices:
        n, digit = divmod(n, radix)
        answer.append(digit)
    return tuple(answer)


def gear_tests(p):
    for radices in ((2, 3, 5), (p,) * 3):
        period = prod(radices)
        seen = set()
        for n in range(period):
            state = mixed_digits(n, radices)
            assert state == mixed_digits(n + period, radices)
            assert sum(d * prod(radices[:i]) for i, d in enumerate(state)) == n
            seen.add(state)
        assert len(seen) == period
    assert mixed_digits(1, (2, 3))[1] == 0 and 1 % 3 != 0
    assert mixed_digits(3, (2, 3))[1] == 1 and 3 % 3 == 0
    for n in range(2 * p * p + 27):
        nested = n
        odd = even = 0
        for e in range(1, 7):
            nested //= p
            assert nested == n // p**e
            if e % 2:
                odd += nested
            else:
                even += nested
        assert nested == 0
        assert odd + even == factorial_valuation(n, p)
        q = p*p
        assert even == Fraction(n - digit_sum(n, q), q - 1)
        assert odd - (factorial_valuation(n, p) - Fraction(n, q - 1)) == Fraction(
            digit_sum(n, q), q - 1
        )


def carry_multiplicities(parts, p):
    parts = list(parts)
    outgoing = 0
    while any(parts) or outgoing:
        divided = [divmod(n, p) for n in parts]
        parts = [quotient for quotient, _ in divided]
        outgoing = (outgoing + sum(digit for _, digit in divided)) // p
        yield outgoing


def kummer_tests(p):
    for parts in product(range(2 * p + 3), repeat=2):
        assert valuation(comb(sum(parts), parts[0]), p) == sum(carry_multiplicities(parts, p))
    for parts in ((p - 1,) * 4, (p*p - 1, p + 1, 3, p - 2), (0, 1, p)):
        exact = factorial(sum(parts)) // prod(factorial(n) for n in parts)
        assert valuation(exact, p) == sum(carry_multiplicities(parts, p))
    assert max(carry_multiplicities((p - 1,) * 4, p)) > 1


def orbit_tests(p):
    length = 8
    capacities = (0, 2, 4, 5, 1, 2, 3, 0)
    for e in range(1, 10):
        q = p**e
        for start in range(length):
            end = (start + e) % length
            parity_conjugate = (-1)**(start + end)
            assert (1 - parity_conjugate) // 2 == e % 2
            capacity = capacities[end]
            for a in (0, q - 1, q, capacity*q, capacity*q + 1, (capacity + 3)*q - 1):
                integer = max(a // q - capacity, 0)
                assert integer == sum(j > capacity for j in range(1, a // q + 1))
                real = max(Fraction(a, q) - capacity, 0)
                assert real - integer == (Fraction(a % q, q) if a // q >= capacity else 0)
        n = 3*q + 1
        assert sum(max(n // q - capacities[(i + e) % length], 0) for i in range(length)) == sum(
            max(n // q - cap, 0) for cap in capacities
        )


def coefficient_tests(p):
    # Toy substituted coupling with coefficients p and p².
    v_c = Fraction(1, p - 1) - 1
    for j, m in product(range(2), range(1, 4)):
        power = p**j * m
        for first in range(power + 1):
            r = (first, power - first)
            rational_factor = Fraction(comb(power, first) * p**(r[0] + 2*r[1]), factorial(m))
            observed = m*v_c + valuation(rational_factor.numerator, p) - valuation(
                rational_factor.denominator, p
            )
            predicted = m * (v_c - Fraction(1, p - 1)) + r[0] + 2*r[1] + Fraction(
                sum(digit_sum(i, p) for i in r), p - 1
            )
            assert observed == predicted and observed >= Fraction(1, p - 1)
    assert v_c < 0  # For one uncharged unit coefficient at the first nonzero degree.

    # Two substitutions of the full degree-p:1 coupling on a four-cycle.
    def coupling(signs):
        return sum(signs[i]**p * signs[(i + 1) % 4] for i in range(4))

    assert coupling((1, 1, -1, 1)) == 0
    assert valuation(coupling((1, 1, 1, 1)), p) == 0
    assert p**1 + 1 != p**5 + 1  # Identical partner shift on a four-cycle.

    # Ambient homogeneous pairing with P=(x00*x11-x01*x10)^a.
    a = p + 2
    support = [
        (comb(a, j) * (-1)**j, (a - j, j, j, a - j))
        for j in range(a + 1)
    ]
    absolute_min = min(
        valuation(c, p) + sum(factorial_valuation(i, p) for i in alpha)
        for c, alpha in support
    )
    loss = max(
        Fraction(sum(digit_sum(i, p) for i in alpha), p - 1) - valuation(c, p)
        for c, alpha in support
    )
    assert Fraction(2 * a, p - 1) - loss == absolute_min
    n, f = 3, 1
    exact_variables = sum(1 for h in range(n) for _ in range(h) for _ in range(f * n))
    assert exact_variables == f * n * comb(n, 2) < f*n**3


if __name__ == "__main__":
    for prime in (3, 5, 13, 17, 19, 23):
        gear_tests(prime)
        kummer_tests(prime)
        orbit_tests(prime)
        coefficient_tests(prime)
        print(f"p={prime}: exact gear, carry, coupling and pairing checks passed")
