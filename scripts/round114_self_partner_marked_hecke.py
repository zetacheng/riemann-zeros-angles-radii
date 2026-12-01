#!/usr/bin/env python3
"""Exact orbit, polynomial and finite-field tests, without simulating the Hecke operator."""

from fractions import Fraction
from itertools import product
from math import comb, isqrt


def is_prime(n):
    return n > 1 and all(n % d for d in range(2, isqrt(n) + 1))


def check_tower_residues():
    # Exact base and tower arithmetic. No spaces, levels or theta data are enumerated.
    q0, d, p, m = 18480, 9239, 535919, 2**14
    assert is_prime(d) and d == q0 // 2 - 1
    assert is_prime(p) and pow(p, (d - 1) // 2, d) == d - 1
    assert p % q0 == q0 - 1 and p % m not in (1, m - 1)
    s = 22 * (m.bit_length() - 1)
    log3 = 0
    while 3**(log3 + 1) <= s:
        log3 += 1
    tower_degree = 3**(log3 + 5) * 2**s
    q1 = q0 * tower_degree
    step = -p % q1
    order = tower_degree
    assert pow(step, order, q1) == 1
    for prime in (2, 3):
        while order % prime == 0 and pow(step, order // prime, q1) == 1:
            order //= prime
    assert order % m == 0
    assert all(pow(step, e, q1) % q0 == 1 and pow(step, e, q1) != 1
               for e in range(1, 40, 2))
    assert all(pow(p, e, q0) == q0 - 1 for e in range(1, 40, 2))
    print(f"q0={q0}, d={d}, p={p}, m={m}: full order has {order.bit_length()} bits")


def check_monomials_and_marks():
    for p, exponent in product((3, 7, 13), range(1, 10, 2)):
        h = sum((-1)**j * p**(exponent - 1 - j) for j in range(exponent))
        assert h * (p + 1) == p**exponent + 1
        for j in range(4):
            assert h * p**j * (p + 1) == (p**exponent + 1) * p**j

    # Four-letter formal cycle proxy, repeated for two independent coordinate indices.
    p, letters, coordinates = 3, 4, 2
    for e in range(1, 16, 2):
        for letter in range(letters):
            partner = (letter + e) % letters
            assert partner != letter and partner % 2 != letter % 2

    monomials = set()
    for letter, index in product(range(letters), range(coordinates)):
        exponents = [0] * (letters * coordinates)
        exponents[letter * coordinates + index] = p
        exponents[((letter + 1) % letters) * coordinates + index] = 1
        monomials.add(tuple(exponents))
    assert len(monomials) == letters * coordinates
    assert all(sum(exponents) == p + 1 for exponents in monomials)
    assert all(any(power % (p + 1) for power in exponents) for exponents in monomials)
    assert {tuple(sum(row[index::coordinates]) for index in range(coordinates))
            for row in monomials} == {(p + 1, 0), (0, p + 1)}

    for p in (3, 7):
        costs = [comb((p + 1) * t, t) % p == 0 for t in range(1, 2 * p + 2)]
        assert costs[0] is False and any(costs)
        assert (p + 1) * (20 // (p + 1)) <= 20 < (p + 1) * (20 // (p + 1) + 1)
        r = Fraction(1, p)
        assert sum(r**e for e in range(1, 14, 2)) + r**15 / (1 - r*r) == r / (1 - r*r)


def multiply(left, right, prime):
    a, b = left
    c, d = right
    return (a*c - b*d) % prime, (a*d + b*c) % prime


def power(value, exponent, prime):
    result = (1, 0)
    while exponent:
        if exponent % 2:
            result = multiply(result, value, prime)
        value = multiply(value, value, prime)
        exponent //= 2
    return result


def check_norm_proxy():
    # F_p[i], i^2=-1, for p=3 mod 4.
    for p in (3, 7, 11):
        values = list(product(range(p), repeat=2))
        assert all(a*a % p != p - 1 for a in range(p))
        units = [z for z in values if power(z, p + 1, p) == (1, 0)]
        assert len(units) == p + 1
        for a, b in values:
            z = a, b
            assert power(z, p, p) == (a, -b % p)
            assert power(z, p + 1, p) == ((a*a + b*b) % p, 0)
            assert all(power(multiply(z, u, p), p + 1, p) == power(z, p + 1, p) for u in units)


if __name__ == "__main__":
    check_tower_residues()
    check_monomials_and_marks()
    check_norm_proxy()
    print("Exact full-order, formal monomial, collision and finite-field proxy checks passed.")
