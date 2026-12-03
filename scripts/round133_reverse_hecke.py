#!/usr/bin/env python3
"""Exact controls for weighted determinants, residue symmetries and scalar descent."""

from fractions import Fraction as Q
from math import factorial, prod

from round132_covariant_gearbox import central_paths, mul, poly_mul, substitute


def pairing(row, series):
    return sum(coeff * prod(map(factorial, mon)) * series.get(mon, 0)
               for mon, coeff in row.items())


def block_tests():
    a, b, c, d, e = [tuple(int(i == j) for i in range(5)) for j in range(5)]
    minor = {(1, 0, 0, 1, 0): 1, (0, 1, 1, 0, 0): -1}
    row = poly_mul(poly_mul(minor, minor), {(0, 0, 0, 0, 3): 1})
    series = {(2, 0, 0, 2, 3): 7, (1, 1, 1, 1, 3): 3,
              (0, 2, 2, 0, 3): 11, (4, 0, 0, 0, 3): 13}
    reference = pairing(row, series)
    assert reference == 396
    for matrix, unit, expected in (
        (((1, 1), (0, 1)), 1, 1),
        (((0, 1), (1, 0)), 1, 1),
        (((2, 0), (0, 1)), 1, 4),
        (((8, 0), (0, 1)), Q(1, 4), 1),
        (((1, 2), (2, 4)), 1, 0),
    ):
        ((u, v), (w, z)) = matrix
        images = [{a: u, b: w}, {a: v, b: z}, {c: u, d: w},
                  {c: v, d: z}, {e: unit}]
        det = u * z - v * w
        assert det**2 * unit**3 == expected
        assert pairing(row, substitute(series, images)) == expected * reference
        # The determinant of the two transformed rows verifies the top wedge directly.
        wedge = poly_mul(images[0], images[3])
        for mon, coeff in poly_mul(images[1], images[2]).items():
            wedge[mon] = wedge.get(mon, 0) - coeff
        assert {m: k for m, k in wedge.items() if k} == {
            m: det * k for m, k in minor.items() if det * k
        }


def dual_number_frobenius(p):
    # Pairs encode a+bε over F_p, ε²=0. This is a control for nonreduced
    # characteristic-p quotients and is not a claimed presentation of O_Cp/(π_p).
    one, zero, eps = (1, 0), (0, 0), (0, 1)

    def add(x, y):
        return ((x[0] + y[0]) % p, (x[1] + y[1]) % p)

    def times(x, y):
        return (x[0] * y[0] % p, (x[0] * y[1] + x[1] * y[0]) % p)

    def power(x, k):
        out = one
        for _ in range(k):
            out = times(out, x)
        return out

    def matrix_product(a, b):
        return tuple(tuple(add(times(row[0], col[0]), times(row[1], col[1]))
                           for col in zip(*b)) for row in a)

    fpower = lambda a: tuple(tuple(power(x, p) for x in row) for row in a)
    u, u_inv = (1, 1), (1, p - 1)
    assert times(u, u_inv) == one and power(u, p) == one
    identity = ((one, zero), (zero, one))
    left = ((u, zero), (zero, u_inv))
    right = ((one, eps), (zero, one))
    beta = ((u, eps), (zero, one))
    beta_partner = identity
    pair = matrix_product(fpower(beta), tuple(zip(*beta_partner)))
    actual = matrix_product(fpower(matrix_product(left, beta)),
                            tuple(zip(*matrix_product(right, beta_partner))))
    expected = matrix_product(matrix_product(fpower(left), pair), tuple(zip(*right)))
    assert actual == expected and expected != pair
    zeros = ((zero, zero), (zero, zero))
    assert matrix_product(matrix_product(fpower(left), zeros), tuple(zip(*right))) == zeros


def scalar_and_selection(p):
    row = ((1, 0),)
    swap = ((0, 1), (1, 0))
    moved_row = mul(row, swap)
    anchor, x = ((1,), (0,)), ((0,), (1,))
    assert mul(row, anchor) == ((1,),) and mul(moved_row, anchor) == ((0,),)
    assert mul(row, x) == ((0,),) and mul(moved_row, x) == ((1,),)

    def vp(integer):
        assert integer
        val = 0
        while integer % p == 0:
            val += 1
            integer //= p
        return val

    # A nonunit character gap gives exactly the predicted loss of r digits.
    for r in (1, 2, 3):
        for k in (0, 1, 2):
            psi, chi, value = 1 + p**r, 1, p**k
            dual_error = (psi - chi) * value
            assert (chi - psi) * value == -dual_error
            assert vp(dual_error) - vp(psi - chi) == vp(value)


if __name__ == "__main__":
    block_tests()
    for p in (2, 3, 5, 7, 13):
        dual_number_frobenius(p)
        central_paths(p)
        scalar_and_selection(p)
        # A target-row shear changes a row that internal direction changes cannot touch.
        assert mul(((1, 1), (0, 1)), ((0,), (p,))) == ((p,), (p,))
    print("Weighted block characters, exterior and factorial pairing controls passed.")
    print("Nilpotent Frobenius, central paths, row obstruction and scalar precision controls passed.")
    print("These are exact control models. No admitted M3 input or d=230999 computation.")
