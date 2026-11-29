#!/usr/bin/env python3
"""Exact checks of the split-place residual Up opposite-coset product.

These are local residue-field checks, not full admissible automorphic data.
"""
from collections import Counter, defaultdict
from itertools import product


def projective_column(column, prime):
    """Return the normalized first nonzero coordinate and its scalar."""
    scalar = next(coordinate for coordinate in column if coordinate)
    inverse = pow(scalar, -1, prime)
    return tuple(coordinate * inverse % prime for coordinate in column), scalar


def check_product(prime, dimension):
    """Group last columns of l(z)u(x) by their central-scalar orbits."""
    vectors = tuple(product(range(prime), repeat=dimension))
    coefficients = defaultdict(Counter)
    for x in vectors:
        for z in vectors:
            last = (1 + sum(a * b for a, b in zip(x, z))) % prime
            direction, scalar = projective_column((*x, last), prime)
            coefficients[direction][scalar] += 1

    last_line = (0,) * dimension + (1,)
    assert coefficients.pop(last_line) == {1: prime**dimension}
    expected = {u: prime ** (dimension - 1) for u in range(1, prime)}
    assert len(coefficients) == prime * (prime**dimension - 1) // (prime - 1)
    assert all(counter == expected for counter in coefficients.values())
    print(f"N={prime}, d={dimension}: {len(coefficients)} central orbits cancel, "
          f"scalar on every nontrivial character = {prime**dimension}")


def check_opposite_cosets(prime):
    """Check the left mirabolic action on opposite-coset labels in rank two."""
    for block, lower in product(range(1, prime), range(prime)):
        permutation = {(lower + z) * pow(block, -1, prime) % prime for z in range(prime)}
        assert permutation == set(range(prime))


if __name__ == "__main__":
    for prime, dimension in ((3, 1), (3, 2), (5, 1), (5, 2), (7, 2), (3, 3)):
        check_product(prime, dimension)
        check_opposite_cosets(prime)
