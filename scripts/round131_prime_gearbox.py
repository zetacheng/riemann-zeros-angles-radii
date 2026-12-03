#!/usr/bin/env python3
"""Exact finite gear and DVR lattice controls; no admitted charged datum is constructed."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, prod


def finite_gears():
    for prime in (2, 3, 5, 7, 13):
        depth = 2
        modulus = prime**depth
        for multiplier in (0, 1, 2, prime, prime**2, prime + 1):
            fibres = [[] for _ in range(modulus)]
            for x in range(modulus):
                fibres[multiplier * x % modulus].append(x)
            kernel = fibres[0]
            assert len(kernel) == gcd(multiplier, modulus)
            assert sum(bool(fibre) for fibre in fibres) * len(kernel) == modulus
            for x in range(modulus):
                assert sorted((x + h) % modulus for h in kernel) == fibres[multiplier * x % modulus]
                reverse_then_forward = Counter(multiplier * y % modulus for y in fibres[x])
                assert reverse_then_forward == (Counter({x: len(kernel)}) if fibres[x] else Counter())
                for b in (0, 1, prime - 1, prime + 1):
                    assert multiplier * ((x + b) % modulus) % modulus == (multiplier * x + multiplier * b) % modulus
        # Inputs 0 and p agree at depth one, but their lifted reverse sums
        # reduce to p*e_0 and p*e_1 at depth one.
        def reduced_reverse(target):
            return Counter(y % prime for y in range(modulus) if prime * y % modulus == target)

        assert reduced_reverse(0) == Counter({0: prime})
        assert reduced_reverse(prime) == Counter({1: prime})

    moduli = (4, 9, 5)
    synchronized = {tuple(x % m for m in moduli) for x in range(prod(moduli))}
    assert synchronized == set(product(*(range(m) for m in moduli)))


def multiply_hnf(left, right):
    """Column HNF of the product [[a,b],[0,d]] [[c,e],[0,f]]."""
    a, b, d = left
    c, e, f = right
    return (a * c, (a * e + b * f) % (a * c), d * f)


def rank_two_chains(prime):
    # These are the GL(2,Q_p) right K-cosets for diag(p,1),
    # with p representing a uniformizer and integers lifting residues.
    generators = [(prime, t, 1) for t in range(prime)] + [(1, 0, prime)]
    counts = Counter(multiply_hnf(first, second) for first in generators for second in generators)
    endpoints = {(a, b, prime**2 // a) for a in (1, prime, prime**2) for b in range(a)}
    assert counts.keys() == endpoints
    central = (prime, 0, prime)
    assert counts.pop(central) == prime + 1
    assert len(counts) == prime * (prime + 1)
    assert all(multiplicity == 1 and gcd(gcd(a, b), d) == 1
               for (a, b, d), multiplicity in counts.items())
    # Aggregate all index-p^2 endpoints with weight one, then compare
    # to the independently derived return multiplicity.
    assert (prime + 1)**2 - len(endpoints) == prime


def split_residue_geometry(prime):
    # Rank three: lines and hyperplanes are distinct one- and two-dimensional
    # subspaces, indexed by normalized vectors and normalized covectors.
    normalized_vectors = [(1, b, c) for b in range(prime) for c in range(prime)]
    normalized_vectors += [(0, 1, b) for b in range(prime)] + [(0, 0, 1)]
    lines = {frozenset(tuple(t * x % prime for x in v) for t in range(prime))
             for v in normalized_vectors}
    points = list(product(range(prime), repeat=3))
    hyperplanes = {frozenset(x for x in points if sum(a * b for a, b in zip(v, x)) % prime == 0)
                   for v in normalized_vectors}
    assert len(lines) == len(hyperplanes) == prime**2 + prime + 1
    assert all(len(line) == prime for line in lines)
    assert all(len(plane) == prime**2 for plane in hyperplanes)


def rank_one_support(prime):
    # Left lattice shift at w and inverse at the conjugate place. The
    # duality on the split pair is multiplication to 1 (rank one).
    pair = (Fraction(prime), Fraction(1, prime))
    assert prod(pair) == 1
    # In a rational split local model, the second component sends the
    # integral vector 1 to a nonintegral generator of the expanded lattice.
    assert pair[0].denominator == 1
    assert pair[1].denominator == prime


if __name__ == "__main__":
    finite_gears()
    for p in (2, 3, 5, 7, 13):
        rank_two_chains(p)
        split_residue_geometry(p)
        rank_one_support(p)
    print("CRT, affine and reverse-branch controls, non-descent across depth, rank-two HNF chains")
    print("and rank-three residue geometry passed at 2, 3, 5, 7 and 13.")
    print("Local split lattice models only. No d=230999 or admitted M3 datum constructed.")
