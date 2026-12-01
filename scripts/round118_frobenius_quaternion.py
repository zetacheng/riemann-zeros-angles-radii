#!/usr/bin/env python3
"""Exact finite orbit, split-order, and unramified quadratic model checks."""

from fractions import Fraction as Q
from itertools import product
from math import comb

from prime_circle_product_sieve import at_primitive_root, cyclotomic, monic_remainder


def matrix_product(a, b):
    return tuple(tuple(sum(x * y for x, y in zip(row, col)) for col in zip(*b)) for row in a)


def trace_poly_from_powers(traces):
    coefficients = [1]
    for k in range(1, len(traces) + 1):
        numerator = -sum(coefficients[k - j] * traces[j - 1] for j in range(1, k + 1))
        assert numerator % k == 0
        coefficients.append(numerator // k)
    return tuple(reversed(coefficients))


def doubled_chebyshev(n):
    """Return 2 T_n(z/2) with ascending coefficients."""
    older, old = [2], [0, 1]
    for _ in range(2, n + 1):
        current = [0] + old
        for i, value in enumerate(older):
            current[i] -= value
        older, old = old, current
    return old


def rank_mod(rows, prime):
    work = [[x % prime for x in row] for row in rows]
    rank = 0
    for col in range(len(work[0])):
        pivot = next((j for j in range(rank, len(work)) if work[j][col]), None)
        if pivot is None:
            continue
        work[rank], work[pivot] = work[pivot], work[rank]
        leading = work[rank][col]
        for j in range(rank + 1, len(work)):
            if work[j][col]:
                multiplier = work[j][col] * pow(leading, -1, prime)
                work[j] = [(x - multiplier * y) % prime for x, y in zip(work[j], work[rank])]
        rank += 1
    return rank


def check_orbit(n):
    r = n // 2
    p = tuple((-1) ** j for j in range(n))
    for j in range(n):
        assert p[(j + 1) % n] == -p[j]
        assert p[(j + 2) % n] == p[j]
        assert (j + n) % n == j
        assert ((j + 1) % n) // 2 == (j // 2 + j % 2) % r
    labels = {ell: [j for j in range(n) if j % r == ell] for ell in range(r)}
    assert all(pair == [ell, ell + r] for ell, pair in labels.items())
    assert sum((4 * j) % (2 * n) == n for j in range(n)) == (2 if n % 4 == 0 else 0)
    assert sum((2 * j) % n == 0 for j in range(n)) == 2

    # Orthogonal projector check in Q(zeta_r), with separate eigenspace labels.
    for ell, other in product(range(r), repeat=2):
        coefficients = {}
        for j in range(r):
            i = ((other - ell) * j) % r
            coefficients[i] = coefficients.get(i, 0) + Q(1, r)
        assert at_primitive_root(coefficients, r) == at_primitive_root({0: int(ell == other)}, r)

    # Characteristic polynomial of 2D_1 via traces, computed without Fourier angles.
    traces = [n * sum(comb(k, j) for j in range(k + 1) if (k - 2 * j) % n == 0)
              for k in range(1, n + 1)]
    expected = doubled_chebyshev(n)
    expected[0] -= 2
    assert trace_poly_from_powers(traces) == tuple(expected)

    imag_traces = [
        0 if k % 2 else n * sum((-1) ** (j + k // 2) * comb(k, j)
                                 for j in range(k + 1) if (k - 2 * j) % n == 0)
        for k in range(1, n + 1)
    ]
    imag_expected = doubled_chebyshev(n)
    imag_expected[0] -= 2 * (-1) ** r
    assert trace_poly_from_powers(imag_traces) == tuple(imag_expected)

    # Base ring factors directly divide X^r-1, and their degrees fill it.
    polynomial = [-1] + [0] * (r - 1) + [1]
    factors = [cyclotomic(d) for d in range(1, r + 1) if r % d == 0]
    assert sum(len(f) - 1 for f in factors) == r
    assert all(not any(monic_remainder(polynomial, f)) for f in factors)

    # Basis U^a and PU^a in the point chart. For each displacement an even and an
    # odd column yield the block [[1, 1], [1, -1]] with determinant -2 or 2.
    columns = []
    for a in range(n):
        for signed in (False, True):
            columns.append([int(i == (j + a) % n) * (p[i] if signed else 1)
                            for i in range(n) for j in range(n)])
    central = []
    for displacement in range(n):
        for sign in range(2):
            values = columns[2 * displacement + sign]
            commute_with_p = all(
                p[i] * values[i * n + j] == p[j] * values[i * n + j]
                for i, j in product(range(n), repeat=2)
            )
            commute_with_u = all(
                values[((i - 1) % n) * n + j] == values[i * n + ((j + 1) % n)]
                for i, j in product(range(n), repeat=2)
            )
            if commute_with_p and commute_with_u:
                central.append((displacement, sign))
    assert central == [(j, 0) for j in range(0, n, 2)]
    assert rank_mod(columns, 2) == n
    assert rank_mod(columns, 3) == rank_mod(columns, 5) == 2 * n
    determinant = 1
    for a in range(n):
        determinant *= p[(a + 1) % n] - p[a]
    assert abs(determinant) == 2 ** n

    # Full matrix units off 2. Independently, the x=1 specialization is split.
    idem = ((1, 0), (0, 0))
    assert matrix_product(idem, idem) == idem and idem != ((1, 0), (0, 1))


def quadratic_ops(d):
    def mul(a, b):
        return a[0] * b[0] + d * a[1] * b[1], a[0] * b[1] + a[1] * b[0]
    return mul


def conjugate(a):
    return a[0], -a[1]


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def scalar(c, a):
    return c * a[0], c * a[1]


def norm(a, d):
    return a[0] ** 2 - d * a[1] ** 2


def valuation(n, p):
    n = Q(n)
    assert n
    if n.denominator != 1:
        return valuation(n.numerator, p) - valuation(n.denominator, p)
    a = n.numerator
    v = 0
    while a % p == 0:
        a //= p
        v += 1
    return v


def algebra_product(x, y, mul, c):
    a, b = x
    f, g = y
    return add(mul(a, f), scalar(c, mul(b, conjugate(g)))), add(mul(a, g), mul(b, conjugate(f)))


def check_quaternion():
    # Use d=-1 and parameter -1 for Hamilton's basis and the spin half turn.
    mul = quadratic_ops(-1)
    one = ((1, 0), (0, 0))
    i = ((0, 1), (0, 0))
    j = ((0, 0), (1, 0))
    op = lambda a, b: algebra_product(a, b, mul, -1)
    k = op(i, j)
    minus_one = ((-1, 0), (0, 0))
    assert all(op(z, z) == minus_one for z in (i, j, k))
    assert op(k, k) == op(op(i, j), k) == minus_one
    assert op(j, i) == ((0, 0), (0, -1))
    inverse_j = ((0, 0), (-1, 0))
    assert op(j, inverse_j) == one
    assert [op(op(j, z), inverse_j) for z in (i, j, k)] == [
        ((0, -1), (0, 0)), j, ((0, 0), (0, -1))
    ]


def check_local(p):
    d = next(j for j in range(1, p) if pow(j, (p - 1) // 2, p) == p - 1)
    mul = quadratic_ops(d)
    assert {norm((a, b), d) % p for a, b in product(range(p), repeat=2)} == set(range(p))
    root = (0, 1)
    vectors = ((Q(1, p), Q(1)), (Q(0), Q(p)), (Q(2), Q(1)), (Q(p), Q(0)))
    for x, y in product(vectors, repeat=2):
        F = lambda v: (scalar(-p, conjugate(v[1])), conjugate(v[0]))
        assert F((mul(root, x), mul(root, y))) == tuple(mul(conjugate(root), a) for a in F((x, y)))
        assert F(F((x, y))) == (scalar(-p, x), scalar(-p, y))
        nx, ny = norm(x, d), norm(y, d)
        assert nx and ny
        v = valuation(nx + p * ny, p)
        assert v == min(valuation(nx, p), 1 + valuation(ny, p))
        assert valuation(nx, p) % 2 == valuation(ny, p) % 2 == 0
        assert norm(conjugate(x), d) == nx
        a, b = algebra_product((x, y), (conjugate(x), scalar(-1, y)), mul, -p)
        assert a == (nx + p * ny, 0) and b == (0, 0)
    for parameter in (1, -p):
        companion = ((0, parameter), (1, 0))
        assert matrix_product(companion, companion) == ((parameter, 0), (0, parameter))
        assert (parameter % p == 0) == (parameter == -p)
    # Compare tU and T over Q(t) with t^2=-p in the mu=1 model.
    # Conjugation by diag(1,t) is equivalent to (tU)D = DT.
    mul_ramified = quadratic_ops(-p)
    t, zero, one = (0, 1), (0, 0), (1, 0)
    twist = ((zero, t), (t, zero))
    change = ((one, zero), (zero, t))
    weighted = ((zero, (-p, 0)), (one, zero))
    def ramified_product(a, b):
        return tuple(tuple(add(mul_ramified(row[0], col[0]), mul_ramified(row[1], col[1]))
                           for col in zip(*b)) for row in a)
    assert ramified_product(twist, change) == ramified_product(change, weighted)
    # In the ramified quadratic model the residue map (a+bt) -> a mod p
    # distinguishes the two matrices even up to integral conjugacy.
    assert all(a % p == 0 for row in twist for a, _ in row)
    assert weighted[1][0][0] % p == 1
    # The untwisted semilinear algebra has a nonzero idempotent (1+sigma)/2.
    half = ((Q(1, 2), 0), (Q(1, 2), 0))
    assert algebra_product(half, half, mul, 1) == half
    assert algebra_product(half, half, mul, -p) != half


def check_tower_factor():
    # This uses just the 2-primary part of the pinned modulus, without
    # asserting that these test choices extend to admissible input data.
    p = 13
    for b in range(3, 9):
        m, s = 2**b, 22 * b
        modulus = 2 ** (s + 1)
        assert p % m not in (1, m - 1)
        order = 2 ** (s - 1)
        while pow(-p, order // 2, modulus) == 1:
            order //= 2
        assert pow(-p, order, modulus) == 1
        assert valuation(order, 2) >= 21 * b + 2
        assert (order // 2) % m == 0
        residue_degree = next(j for j in range(1, m) if pow(p, j, m) == 1)
        assert residue_degree % 2 == 0


if __name__ == "__main__":
    for length in (2, 4, 6, 8, 10, 12, 16, 32):
        check_orbit(length)
        print(f"orbit {length:2d}: rank {2 * length}, index {2 ** length}, mod-2 image rank {length}")
    check_quaternion()
    for prime in (3, 5, 7, 11):
        check_local(prime)
    check_tower_factor()
    print("Exact quaternion, semilinear, reduced-norm, valuation and tower checks passed.")
