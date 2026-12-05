#!/usr/bin/env python3
"""Exact finite-ring controls and pinned numerical parameters for Round 139."""
from fractions import Fraction
from itertools import product
from math import comb, gcd, prod

from round136_theta_moments import DISCRIMINANT, Q


def legendre(n, p):
    result = 0
    while n:
        n //= p
        result += n
    return result


def ord_p(n, p):
    answer = 0
    while n and n % p == 0:
        n //= p
        answer += 1
    return answer if n else float("inf")


def finite_split_control(p):
    modulus = p**2
    exhaustive = tuple(product(range(modulus), repeat=2))
    samples = (
        ((1, 0), (0, 1)), ((1, 1), (1, 1+p)),
        ((p, 0), (0, 1)), ((1, 1), (0, 0)),
        ((1, 1), (1, -1)), ((p, p), (p, -p)),
    )
    for frame in samples:
        edges = [(b*c, a*d) for (a, b), (c, d) in product(frame, repeat=2)]
        joint = {(0, 0)}
        for x, y in edges:
            joint = {((a+r*x) % modulus, (b+r*y) % modulus)
                     for a, b in joint for r in range(modulus)}
        j = gcd(modulus, *(x for e in edges for x in e))
        d = gcd(modulus, *(x-y for x, y in edges))
        expected = {(x, y) for x, y in exhaustive
                    if x % j == y % j == (x-y) % d == 0}
        assert joint == expected
        assert len(joint) == (modulus//j)*(modulus//d)
    return len(samples)


def count_and_pivot_controls(p):
    tested = 0
    rho = Fraction(1, p*p-1)
    for a in (1, p, p**2):
        for b in (0, a, 2*a):
            for c, d in ((0, 1), (1, 1), (p, 2*p+1)):
                minor = a*d-b*c
                assert a*(d-(b//a)*c) == minor
                tested += 1
    for a, b in product(range(2*p+1), repeat=2):
        if a+b:
            degree = a+b
            radius_charge = degree*(1+rho)
            assert radius_charge > Fraction(degree, p-1)
            carry = legendre(degree, p)-legendre(a, p)-legendre(b, p)
            assert carry == ord_p(comb(degree, a), p)
            tested += 1
    return tested


if __name__ == "__main__":
    for prime in (3, 5, 7):
        print(f"p={prime}: {finite_split_control(prime)} exhaustive finite-ring image controls")
    # Q also includes the v2 tower factor and the primes in q0; check with trial division.
    divisors = [n for n in range(2, Q+1) if Q % n == 0]
    primes = [n for n in divisors if all(n % d for d in divisors if d < n)]
    place_count = Q * prod(Fraction(ell-1, ell) for ell in primes)
    assert place_count.denominator == 1
    print(f"Pinned d={DISCRIMINANT}, q1={Q}, phi(q1)={place_count}")
    for prime in (13, 17, 19):
        assert Q % prime and pow(-DISCRIMINANT % prime, (prime-1)//2, prime) == prime-1
        print(f"p={prime}: inert, rho=1/{prime**2-1}, "
              f"{count_and_pivot_controls(prime)} exact charge/pivot/carry controls")
    print("No numerical pinned standard vacuum or minor was evaluated.")
