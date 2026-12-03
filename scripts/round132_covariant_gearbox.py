#!/usr/bin/env python3
"""Exact observation and split-lattice controls, not admitted M3 computations."""

from fractions import Fraction
from math import factorial, prod


def mul(a, b):
    return tuple(tuple(sum(x * y for x, y in zip(row, col))
                       for col in zip(*b)) for row in a)


def inverse_two(a):
    ((x, y), (z, w)) = a
    det = x * w - z * y
    return ((Fraction(w, det), Fraction(-y, det)),
            (Fraction(-z, det), Fraction(x, det)))


def moving_vs_fixed():
    swap = ((0, 1), (1, 0))
    obs, moved = ((1, 0),), ((0, 1),)
    assert mul(moved, swap) == obs
    a, b = ((0,), (0,)), ((0,), (1,))
    assert mul(obs, a) == mul(obs, b)
    assert mul(obs, mul(swap, a)) != mul(obs, mul(swap, b))
    # Pulling a dual row back through a nonsymmetric jet matrix.
    jet = ((2, 3), (1, 2))
    dual = ((5, -3),)
    assert mul(mul(dual, inverse_two(jet)), jet) == dual


def central_paths(q):
    z = ((q, 0), (0, q))
    inf = ((1, 0), (0, q))
    baseline = mul(inf, ((q, 0), (0, 1)))
    assert baseline == z
    framed_endpoints = {baseline}
    for t in range(q):
        first = ((q, t), (0, 1))
        endpoint = mul(first, inf)
        transition = mul(inverse_two(z), endpoint)
        assert transition == ((1, t), (0, 1))
        assert mul(endpoint, inverse_two(transition)) == z
        # An observation on the labelled second basis vector sees the frame.
        assert endpoint[0][1] == q * t
        # Check the inverse-transpose component of the split embedding.
        dual_component = tuple(zip(*inverse_two(endpoint)))
        assert mul(tuple(zip(*dual_component)), endpoint) == ((1, 0), (0, 1))
        framed_endpoints.add(endpoint)
    # q+1 paths but q frames in these particular representatives.
    assert len(framed_endpoints) == q


def poly_mul(a, b):
    out = {}
    for i, x in a.items():
        for j, y in b.items():
            m = tuple(u + v for u, v in zip(i, j))
            out[m] = out.get(m, 0) + x * y
    return out


def substitute(poly, images):
    out = {}
    for i, coeff in poly.items():
        term = {(0,) * len(i): coeff}
        for count, image in zip(i, images):
            for _ in range(count):
                term = poly_mul(term, image)
        for m, scalar in term.items():
            out[m] = out.get(m, 0) + scalar
    return out


def determinant_pair(poly):
    # (∂_a ∂_d - ∂_b ∂_c) at the origin, rows (a,b) and (c,d).
    ad, bc = (1, 0, 0, 1), (0, 1, 1, 0)
    return sum(sign * prod(map(factorial, mon)) * poly.get(mon, 0)
               for mon, sign in [(ad, 1), (bc, -1)])


def directional_factors():
    a, b, c, d = [tuple(int(i == j) for i in range(4)) for j in range(4)]
    poly = {(1, 0, 0, 1): 7, (0, 1, 1, 0): 2, (2, 0, 0, 0): 11}
    for matrix in (((1, 1), (0, 1)), ((2, 1), (0, 1)), ((1, 2), (2, 4))):
        ((u, v), (w, z)) = matrix
        images = [{a: u, b: w}, {a: v, b: z}, {c: u, d: w}, {c: v, d: z}]
        result = substitute(poly, images)
        assert determinant_pair(result) == (u * z - v * w) * determinant_pair(poly)
    # The same unimodular shear mixes individual multidegrees.
    result = substitute({(2, 0): 1}, [{(1, 0): 1, (0, 1): 1}, {(0, 1): 1}])
    assert result[(1, 1)] == 2


def partner_control(prime):
    dot = lambda a, b: sum(pow(x, prime, prime) * y for x, y in zip(a, b)) % prime
    e1, e2 = (1, 0), (0, 1)
    assert dot(e1, e2) == 0 and dot(e2, e2) == 1


if __name__ == "__main__":
    moving_vs_fixed()
    directional_factors()
    for q in (2, 3, 5, 7, 13):
        central_paths(q)
        partner_control(q)
    print("Moving/fixed fibres, dual rows, directional determinant factors and exact central paths passed.")
    print("Split local rank-two representatives checked at 2, 3, 5, 7 and 13.")
    print("No admitted M3 chart, d=230999 datum, or higher moment experiment was constructed.")
