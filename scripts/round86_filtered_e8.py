#!/usr/bin/env python3
"""Exact residue gluing and the trace lattice of the quaternion order at p=3."""

from fractions import Fraction
from itertools import product


def determinant(matrix):
    rows = [[Fraction(x) for x in row] for row in matrix]
    result = Fraction(1)
    for j, row in enumerate(rows):
        pivot = next((i for i in range(j, len(rows)) if rows[i][j]), None)
        if pivot is None:
            return Fraction(0)
        if pivot != j:
            rows[pivot], rows[j] = rows[j], rows[pivot]
            result = -result
        row = rows[j]
        result *= row[j]
        for other in rows[j + 1:]:
            scale = other[j] / row[j]
            for k in range(j, len(rows)):
                other[k] -= scale * row[k]
    return result


def trace_pair(x, y):
    return sum(
        2*x[j]*y[j] + x[j]*y[j+1] + x[j+1]*y[j] + 2*x[j+1]*y[j+1]
        for j in (0, 2, 4, 6)
    )


def ternary_gluing():
    # O^2 = A_2^4 in the quaternion basis in the report.
    basis = [tuple(int(i == j) for j in range(8)) for i in range(8)]
    zero = (0, 0)
    d = (Fraction(2, 3), Fraction(-1, 3))
    minus_d = tuple(-x for x in d)
    v = d + zero + d + d
    w = zero + d + minus_d + d
    glued = basis.copy()
    glued[1], glued[3] = v, w

    old_gram = [[trace_pair(x, y) for x in basis] for y in basis]
    gram = [[trace_pair(x, y) for x in glued] for y in glued]
    for x in basis:
        assert all(trace_pair(x, g).denominator == 1 for g in glued)
    assert all(x.denominator == 1 for row in gram for x in row)
    assert all(gram[i][i] % 2 == 0 for i in range(8))
    assert determinant(old_gram) == 81
    assert abs(determinant(glued)) == Fraction(1, 9)
    assert determinant(gram) == 1

    def small_norms(offset):
        # The A_2 norm dominates x^2+y^2, so norm <=2 restricts both
        # translated coordinates to [-sqrt(2),sqrt(2)].
        a, b = (offset*x for x in d)
        return [
            2*(x*x+x*y+y*y)
            for i, j in product(range(-2, 3), repeat=2)
            if (x := a+i)**2 + (y := b+j)**2 <= 2
        ]

    roots = {}
    for a, b in product(range(3), repeat=2):
        offsets = (a, b, (a-b) % 3, (a+b) % 3)
        roots[a, b] = sum(
            sum(vals) == 2 for vals in product(*(small_norms(e) for e in offsets))
        )
    assert roots[0, 0] == 24
    assert sum(roots.values()) == 240
    print("p=3 quaternion order: determinants 81 -> 1, index 9, roots 24 -> 240")


def residue_gluing(p):
    field = list(product(range(p), repeat=2))
    if p == 2:
        mul = lambda a, b: ((a[0]*b[0]+a[1]*b[1]) % 2,
                            (a[0]*b[1]+a[1]*b[0]+a[1]*b[1]) % 2)
        norm = lambda a: (a[0]**2 + a[0]*a[1] + a[1]**2) % 2
    else:
        d = next(x for x in range(1, p) if x not in {a*a % p for a in range(p)})
        mul = lambda a, b: ((a[0]*b[0]+d*a[1]*b[1]) % p,
                            (a[0]*b[1]+a[1]*b[0]) % p)
        norm = lambda a: (a[0]**2-d*a[1]**2) % p
    assert [x for x in field if norm(x) == 0] == [(0, 0)]
    twists = [t for t in field if norm(t) == p-1]
    assert len(twists) == p+1
    for t in twists:
        graph = {(x, mul(t, x)) for x in field}
        assert len(graph) == p*p
        assert all((norm(x)+norm(y)) % p == 0 for x, y in graph)
        if p != 2:
            assert graph != {(x, tuple(-c % p for c in y)) for x, y in graph}
    print(f"p={p} local residue construction: {len(twists)} norm-minus-one graphs")


if __name__ == "__main__":
    ternary_gluing()
    for prime in (2, 3, 5, 7):
        residue_gluing(prime)
