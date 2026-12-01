#!/usr/bin/env python3
"""Exact residue, orbit, parity, and polynomial checks for the v48 reformulation."""

from collections import Counter
from itertools import product
from math import gcd


def order(unit, modulus):
    value = unit % modulus
    length = 1
    while value != 1 % modulus:
        value = value * unit % modulus
        length += 1
    return length


def test_coverings():
    for low, middle, high in ((2, 4, 16), (3, 9, 27), (4, 12, 24), (5, 20, 40)):
        for residue in range(-high, 2 * high):
            assert (residue % high) % middle % low == residue % low
            # Equal phases checked on integer exponents with a common denominator.
            assert (residue * (high // low)) % high == (residue % low) * (high // low)
        for unit in range(high):
            if gcd(unit, high) == 1:
                lengths = [order(unit, modulus) for modulus in (low, middle, high)]
                assert lengths[1] % lengths[0] == lengths[2] % lengths[1] == 0
    # Quotient equality can coexist with position-dependent additive displacement.
    assert (5 - 1) * 1 % 16 != (5 - 1) * 3 % 16
    assert (5 - 1) % 4 == 0


def test_operators():
    for n in (2, 4, 6, 10, 16):
        vector = tuple(range(n))
        for e in range(2 * n):
            shifted = tuple(vector[(j - e) % n] for j in range(n))
            assert sorted(shifted) == list(vector)
            for j in range(n):
                assert (-1)**j == (-1)**(e + (j - e) % n)
                # Compare powers of the formal primitive n-th root by residues.
                for k in range(n):
                    assert -k * ((j - e) % n) % n == (k * e - k * j) % n
                    assert (-k * j + (n // 2) * j) % n == -(k + n // 2) * j % n
                if e % 2:
                    assert j % 2 != (j - e) % n % 2
                for base in range(n):
                    assert (-1)**((j - base) % n) == (-1)**(base + j)
        assert tuple(vector[(j - n) % n] for j in range(n)) == vector
        assert sum(v*v for v in vector) == sum(vector[(j - 1) % n]**2 for j in range(n))
    # An illustrative repeated pair. Orient both orbit bases to the same finite label.
    orbits = (("l", "bar", "l", "bar"), ("bar", "l", "bar", "l", "bar", "l"))
    assert len({orbit[0] for orbit in orbits}) == 2
    for orbit in orbits:
        base = orbit.index("l")
        assert all(orbit[(j + base) % len(orbit)] == ("l" if j % 2 == 0 else "bar")
                   for j in range(len(orbit)))


def coupling(orbits, prime, e, mask=None):
    terms = Counter()
    for orbit, n in enumerate(orbits):
        for j, coordinate in product(range(n), range(2)):
            partner = (j + e) % n
            if mask is not None and (j % 2, partner % 2) != mask:
                continue
            exponents = Counter({(orbit, j, coordinate): prime**e})
            exponents[orbit, partner, coordinate] += 1
            terms[tuple(sorted(exponents.items()))] += 1
    return terms


def shifted_coupling(orbits, prime, e):
    terms = Counter()
    for orbit, n in enumerate(orbits):
        for coordinate in range(2):
            labels = [(orbit, j, coordinate) for j in range(n)]
            shift = (-e) % n
            inverse_shifted = labels[-shift:] + labels[:-shift] if shift else labels
            for source, partner in zip(labels, inverse_shifted):
                degrees = Counter({source: prime**e})
                degrees[partner] += 1
                terms[tuple(sorted(degrees.items()))] += 1
    return terms


def test_couplings():
    for orbits, prime, e in product(((2,), (4, 6), (8, 10, 4)), (3, 7), range(1, 6)):
        full = coupling(orbits, prime, e)
        assert full == shifted_coupling(orbits, prime, e)
        if e % 2:
            assert full == coupling(orbits, prime, e, (0, 1)) + coupling(orbits, prime, e, (1, 0))
            assert all(len(term) == 2 for term in full)
        else:
            assert full == coupling(orbits, prime, e, (0, 0)) + coupling(orbits, prime, e, (1, 1))
    # (A+B)^p has genuine cross coefficients over characteristic zero.
    from math import comb
    for prime in (3, 7):
        for j in range(1, prime):
            assert comb(prime, j) > 0 and comb(prime, j) % prime == 0


if __name__ == "__main__":
    test_coverings()
    test_operators()
    test_couplings()
    print("Exact covering, cyclic operators, marking, and nonlinear polynomial checks passed.")
