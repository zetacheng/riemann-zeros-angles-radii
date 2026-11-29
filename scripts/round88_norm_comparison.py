#!/usr/bin/env python3
"""Exact rational finite-dimensional models for the Round 88 comparisons."""

from fractions import Fraction as Q


def transpose(a):
    return tuple(zip(*a, strict=True))


def multiply(a, b):
    return tuple(
        tuple(sum(x*y for x, y in zip(row, col, strict=True)) for col in transpose(b))
        for row in a
    )


def pullback(t, u):
    return multiply(multiply(transpose(t), u), t)


def determinant(a):
    (x, y), (z, w) = a
    return x*w - y*z


def diagonal(a, b):
    return ((a, 0), (0, b))


def padic_norm(x, p):
    assert x
    n, d = x.numerator, x.denominator
    norm = Q(1)
    while n % p == 0:
        n //= p
        norm /= p
    while d % p == 0:
        d //= p
        norm *= p
    return norm


def comparison():
    frame = ((1, 0), (0, 1), (0, 0))
    ident = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
    lift = multiply(frame, ((2, 1), (0, 3)))
    operator = ((2, 1, 4), (1, 3, 0), (4, 0, 7))
    gram = determinant(pullback(lift, ident))
    compression = determinant(pullback(frame, operator))
    assert (gram, compression, determinant(pullback(lift, operator))) == (36, 5, 180)
    print("Orthogonal compression: 36 × 5 = 180 (matrix model)")


def counterexamples():
    for k in (1, 4, 12):
        p = 3
        eps = Q(1, p**k)
        t = diagonal(1, eps)
        g = pullback(t, diagonal(1, 1))
        assert g == diagonal(1, eps**2)
        assert determinant(g) == eps**2 > 0
        assert eps**2 * padic_norm(eps**2, p) == 1
        # Arbitrarily deep p-divisibility can coexist with arbitrarily
        # small real length if denominators elsewhere are unrestricted.
        v = Q(3**k, 5**(2*k))
        assert v < Q(1, 2**k)
        assert padic_norm(v, 3) == Q(1, 3**k)
        assert v * padic_norm(v, 3) * padic_norm(v, 5) == 1
    assert determinant(diagonal(1, Q(1, 9))) != determinant(diagonal(1, 1))
    print("Full rank, positive Gram and fixed scalar with arbitrarily small determinant")
    print("Local divisibility and real shrinkage balanced at another prime")


if __name__ == "__main__":
    comparison()
    counterexamples()
