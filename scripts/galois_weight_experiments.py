#!/usr/bin/env python3
"""Exact real-kernel certificates for finite character measurements."""
from fractions import Fraction
from itertools import product


def rref(rows, width):
    rows = [[Fraction(value) for value in row] for row in rows]
    pivots = []
    for col in range(width):
        pivot = next((i for i in range(len(pivots), len(rows)) if rows[i][col]), None)
        if pivot is None:
            continue
        top = len(pivots)
        rows[top], rows[pivot] = rows[pivot], rows[top]
        divisor = rows[top][col]
        rows[top] = [entry / divisor for entry in rows[top]]
        for i, row in enumerate(rows):
            if i != top and row[col]:
                rows[i] = [a - row[col] * b for a, b in zip(row, rows[top])]
        pivots.append(col)
    return rows, pivots


def coefficients(table, sizes, support):
    """A class indicator has coefficient |class| conjugate(chi(class))/|G|."""
    order = sum(sizes)
    return [
        [
            (Fraction(sizes[j] * re, order), Fraction(-sizes[j] * im, order))
            for re, im in table[j]
        ]
        for j in support
    ]


def compute(name, table, sizes, support, dimensions, expected_rank):
    rows = coefficients(table, sizes, support)
    width = len(dimensions)
    real_rows = [[pair[part] for pair in row] for row in rows for part in (0, 1)]
    reduced, pivots = rref(real_rows, width)
    basis = []
    for free in set(range(width)) - set(pivots):
        vector = [Fraction(0)] * width
        vector[free] = Fraction(1)
        for i, pivot in enumerate(pivots):
            vector[pivot] = -reduced[i][free]
        assert all(sum(a * b for a, b in zip(row, vector)) == 0 for row in real_rows)
        basis.append(vector)
    assert len(pivots) == expected_rank
    assert all(sum(a * b for a, b in zip(row, dimensions)) == 0 for row in real_rows)
    _, full_pivots = rref(
        [[pair[part] for pair in row]
         for row in coefficients(table, sizes, range(len(table))) for part in (0, 1)],
        width,
    )
    assert len(full_pivots) == width
    print(f"{name}: rank {len(pivots)}, kernel dimension {len(basis)}, "
          f"blind vector {dimensions}, all classes rank {len(full_pivots)}")


def elementary_two_group(rank):
    points = list(product((0, 1), repeat=rank))
    table = [
        [((-1) ** sum(a * b for a, b in zip(g, char)), 0) for char in points]
        for g in points
    ]
    size = len(points)
    compute(f"C2^{rank}, all nonidentity", table, [1] * size, range(1, size), [1] * size, size - 1)
    compute(f"C2^{rank}, fixed inert coset", table, [1] * size,
            [i for i, g in enumerate(points) if g[0]], [1] * size, size // 2)


def cyclotomic_two_power(exponent):
    # The units modulo 8 and 16 have coordinates (-1)^a 5^b.
    order = 2 ** (exponent - 2)
    points = list(product(range(2), range(order)))
    roots = ((1, 0), (0, 1), (-1, 0), (0, -1))
    table = [[roots[(2 * a * c + 4 * b * d // order) % 4]
              for c, d in points] for a, b in points]
    size = len(points)
    compute(f"units modulo {2 ** exponent}, fixed inert coset", table, [1] * size,
            [i for i, g in enumerate(points) if g[0]], [1] * size, size // 2)


def main():
    for rank in (1, 2, 3, 4):
        elementary_two_group(rank)
    for exponent in (3, 4):
        cyclotomic_two_power(exponent)
    table = [[(value, 0) for value in row] for row in ((1, 1, 2), (1, -1, 0), (1, 1, -1))]
    compute("S3, nonidentity classes", table, [1, 3, 2], [1, 2], [1, 1, 2], 2)
    compute("S3, sign-inert class", table, [1, 3, 2], [1], [1, 1, 2], 1)


if __name__ == "__main__":
    main()
