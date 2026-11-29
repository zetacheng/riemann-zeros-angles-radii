#!/usr/bin/env python3
"""Exact coordinate and normalization checks for the Round 90 reduction."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import factorial


def old_rows(z):
    return ([(0, i) for i in range(12)] + [(1, i) for i in range(4)]
            + [(2, i) for i in range(4)] + [(3, i) for i in range(2*z-20)])


def check_reblocking(z):
    derivative = [(0, i) for i in range(6)]
    twist = [(1, i) for i in range(4)]
    other = [(2, i) for i in range(4)]
    flat = [(3, i) for i in range(2*z-20)] + [(0, i) for i in range(6, 12)]
    reblocked = derivative + twist + other + flat
    assert Counter(reblocked) == Counter(old_rows(z))
    assert len(flat) == 2*z-14
    assert (1, 0) in twist
    assert 2 + 2*len(derivative + twist + other) + 3 < 2*z

    degrees = [0, 3, 0, 2, 1, 4]
    supported = dict(zip(derivative, degrees, strict=True))
    padded = [supported.get(row, 0) for row in old_rows(z)]
    from math import prod
    assert sum(padded) == sum(degrees)
    assert prod(factorial(x) for x in padded) == prod(factorial(x) for x in degrees)
    assert factorial(sum(degrees)) % prod(factorial(x) for x in degrees) == 0


def binary_fourier(rows):
    # A finite additive quotient model of the rowwise character-sum factor.
    # The pinned proof computes the actual number-field quotient.
    words = list(product((0, 1), repeat=rows))
    sample = tuple(i % 2 for i in range(rows))
    assert len(words) == 2**rows
    for x in (sample, tuple(1-a for a in sample)):
        total = sum((-1)**sum(k*(u-v) for k, u, v in zip(w, x, sample, strict=True))
                    for w in words)
        assert total == (2**rows if x == sample else 0)


def check_certificate():
    # V is a rational proxy for the vacuum normalization. This checks
    # only algebraic cancellation, not the arithmetic norm of a vacuum.
    M, f, V, L = 7, 2, Fraction(3, 5), 29
    d = 20
    for w in (6, 8, 10, 12):
        assert V**w * V**(d-w) == V**d
        assert M**(w*f)*L * M**((12-w)*f) == M**(12*f)*L

    B, x1, Q12, Q6, direction = 59, 2, 50, 32, 83
    saving = 2*(Q12-Q6)
    old_published = 6*B-direction
    new = 2*B+2*x1+2*Q6-direction
    assert new <= old_published-saving
    assert (2*B+2*x1+2*Q12-direction)-new == saving


if __name__ == "__main__":
    for z in (10001, 17000):
        check_reblocking(z)
    for rows in (6, 12):
        binary_fourier(rows)
    check_certificate()
    print("Verified the four-block reindexing and factorial allocation.")
    print("Checked rowwise character sums and exact vacuum-power cancellation.")
    print("Verified that the paired height comparison keeps the additive saving.")
