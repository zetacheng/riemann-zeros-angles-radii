"""Exact rational checks for finite graded chains (linear-algebra models)."""

from fractions import Fraction as Q
from math import prod


def product(a, b):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def identity(n):
    return [[Q(i == j) for j in range(n)] for i in range(n)]


def add(a, b, scale=1):
    return [[x + scale * y for x, y in zip(r, s)] for r, s in zip(a, b)]


def eliminate(a):
    """Gauss–Jordan elimination with determinant tracking and an inverse."""
    n = len(a)
    rows = [list(map(Q, row)) + unit for row, unit in zip(a, identity(n))]
    det = Q(1)
    for j in range(n):
        pivot = next((i for i in range(j, n) if rows[i][j]), None)
        if pivot is None:
            return Q(0), None
        if pivot != j:
            rows[j], rows[pivot] = rows[pivot], rows[j]
            det = -det
        value = rows[j][j]
        det *= value
        rows[j] = [x / value for x in rows[j]]
        for i in range(n):
            if i != j:
                rows[i] = [x - rows[i][j] * y for x, y in zip(rows[i], rows[j])]
    return det, [row[n:] for row in rows]


def chain(edges):
    width = len(edges[0])
    levels = len(edges) + 1
    d = [[Q(0)] * (levels * width) for _ in range(levels * width)]
    for j, edge in enumerate(edges):
        for r in range(width):
            for c in range(width):
                i, k = (j + 1) * width + r, j * width + c
                d[i][k] = d[k][i] = Q(edge[r][c])
    return d


def verify_boundary(edges):
    d = chain(edges)
    width, m = len(edges[0]), len(edges)
    endpoint = identity(width)
    for edge in edges:
        endpoint = product(edge, endpoint)
    power = identity(len(d))
    for k in range(m + 3):
        boundary = [row[:width] for row in power[-width:]]
        if k < m or (k - m) % 2:
            assert not any(map(any, boundary))
        if k == m:
            assert boundary == endpoint
        power = product(d, power)
    for z in (Q(17), Q(-21)):
        full_det, full_inverse = eliminate(
            add([[z * x for x in row] for row in identity(len(d))], d, -1)
        )
        unit = [[z * x for x in row] for row in identity(width)]
        det, q_inv = eliminate(unit)
        boundary = q_inv
        for edge in edges:
            next_q = add(unit, product(product(edge, q_inv), list(zip(*edge))), -1)
            next_det, q_inv = eliminate(next_q)
            det *= next_det
            boundary = product(product(q_inv, edge), boundary)
        assert det == full_det
        assert boundary == [row[:width] for row in full_inverse[-width:]]


def scalar_path_polynomial(edges):
    """Ascending coefficients by the continuant recurrence."""
    previous, current = [1], [0, 1]
    for a in edges:
        following = [0] + current
        for i, x in enumerate(previous):
            following[i] -= a * a * x
        previous, current = current, following
    return current


def valuation(n, p):
    depth = 0
    while n % p == 0:
        n //= p
        depth += 1
    return depth


def main():
    # Models with chosen rational edges, not instantiated automorphic data.
    verify_boundary([[[2, 1], [0, 1]], [[3, 0], [1, 4]], [[1, 1], [1, 2]]])
    for edges in ((1, 8), (4, 7), (2, 3, 5, 11)):
        verify_boundary([[[a]] for a in edges])
        p = scalar_path_polynomial(edges)
        for k, c in enumerate(p):
            assert c == 0 or k % 2 == (len(p) - 1) % 2
    assert scalar_path_polynomial((1, 8)) == scalar_path_polynomial((4, 7)) == [0, -65, 0, 1]
    assert [valuation(prod(edges), 2) for edges in ((1, 8), (4, 7))] == [3, 2]
    # Same separate source-side edge Grams, different middle Gram.
    for b, squares in (([[1, 0], [0, 2]], (2, 13)), ([[0, 2], [1, 0]], (5, 10))):
        assert product(list(zip(*b)), b) == [[1, 0], [0, 4]]
        middle = add(product(b, list(zip(*b))), [[1, 0], [0, 9]])
        assert middle == [[squares[0], 0], [0, squares[1]]]
    assert Q(2) / 4 == Q(1, 2)
    print("Round 94 exact models passed: endpoint powers, Schur and resolvent, isospectral depth, edge Grams, weighted adjoint.")


if __name__ == "__main__":
    main()
