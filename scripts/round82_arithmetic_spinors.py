#!/usr/bin/env python3
"""Round 82 exact finite checks, using only Python's standard library."""

from fractions import Fraction
from math import gcd, lcm, prod


def determinant(matrix):
    rows = [list(row) for row in matrix]
    result = Fraction(1)
    for j, row in enumerate(rows):
        pivot = next((i for i in range(j, len(rows)) if rows[i][j]), None)
        if pivot is None:
            return Fraction(0)
        if pivot != j:
            rows[j], rows[pivot] = rows[pivot], row
            result = -result
        diagonal = rows[j][j]
        result *= diagonal
        for lower_row in rows[j + 1:]:
            factor = lower_row[j] / diagonal
            for col in range(j, len(rows)):
                lower_row[col] -= factor * rows[j][col]
    return result


def finite_divisibility():
    for modulus in (12, 36, 60):
        divisors = [n for n in range(1, modulus + 1) if modulus % n == 0]
        supports = {n: set(range(0, modulus, n)) for n in divisors}
        gram = []
        for m in divisors:
            assert Fraction(len(supports[m]), modulus) == Fraction(1, m)
            row = []
            for n in divisors:
                entry = Fraction(len(supports[m] & supports[n]), modulus)
                assert entry == Fraction(1, lcm(m, n))
                # Squared normalized entry avoids adjoining square roots.
                assert m * n * entry**2 == Fraction(gcd(m, n)**2, m * n)
                row.append(entry)
            gram.append(row)
        expected = prod(Fraction(sum(gcd(k, n) == 1 for k in range(1, n + 1)), n**2)
                        for n in divisors)
        assert determinant(gram) == expected
        print(f"A finite cyclic quotient M={modulus}, Gram determinant {expected}")


    for p in (2, 3, 5, 7):
        for d in range(1, 25):
            lifted = [b for b in range(p * d) if gcd(b, d) == 1]
            reduced = [b // gcd(b, p * d) for b in lifted]
            denominators = [p * d // gcd(b, p * d) for b in lifted]
            actual = sorted(zip(denominators, reduced))
            expected_denominators = (p * d,) if d % p == 0 else (d, p * d)
            expected = sorted((denominator, a)
                              for denominator in expected_denominators
                              for a in range(denominator) if gcd(a, denominator) == 1)
            assert actual == expected
    print("A finite character lift, Ramanujan denominators at p-divisible and p-coprime depths")


def occupation_step(state, prime_index, create):
    coefficient, mask = state
    bit = 1 << prime_index
    if bool(mask & bit) == create:
        return 0, mask
    sign = (-1) ** ((mask & (bit - 1)).bit_count())
    return coefficient * sign, mask ^ bit


def car():
    def anti_sum(mask, left, right):
        coefficients = [0] * 16
        for first, second in ((left, right), (right, left)):
            coefficient, output = occupation_step(occupation_step((1, mask), *first), *second)
            coefficients[output] += coefficient
        return coefficients

    for mask in range(16):
        for p in range(4):
            for q in range(4):
                for create_p in (False, True):
                    for create_q in (False, True):
                        expected = [0] * 16
                        expected[mask] = int(p == q and create_p != create_q)
                        assert anti_sum(mask, (p, create_p), (q, create_q)) == expected
    print("B exterior model on four prime labels, all CAR relations")


def gaussian_add(x, y):
    return x[0] + y[0], x[1] + y[1]


def gaussian_mul(x, y):
    a, b = x
    c, d = y
    return a * c - b * d, a * d + b * c


def gaussian_sum(terms):
    result = (0, 0)
    for term in terms:
        result = gaussian_add(result, term)
    return result


def matrix_product(left, right):
    return [[gaussian_sum(gaussian_mul(x, y) for x, y in zip(row, col))
             for col in zip(*right)] for row in left]


def fourier():
    powers_of_i = [(1, 0), (0, 1), (-1, 0), (0, -1)]
    dft = [[tuple(Fraction(x, 2) for x in powers_of_i[(-a * b) % 4])
            for b in range(4)] for a in range(4)]
    square = matrix_product(dft, dft)
    assert square == [[(int((a + b) % 4 == 0), 0) for b in range(4)] for a in range(4)]
    fourth = matrix_product(square, square)
    assert fourth == [[(int(a == b), 0) for b in range(4)] for a in range(4)]
    # For phase (1-i)/sqrt(2), only its exact square -i is needed.
    phase_square = (0, -1)
    phase_fourth = gaussian_mul(phase_square, phase_square)
    assert phase_fourth == (-1, 0)
    assert gaussian_mul(phase_fourth, phase_fourth) == (1, 0)
    print("C finite Fourier model, F^2=reflection, F^4=I and phased fourth power -I")


def radial():
    excess = Fraction(0)
    for p in (2, 3, 5, 7):
        for depth in (-2, 0, 2):
            # Exact slice of the mirror pair with p^delta = p^depth.
            a = Fraction(p) ** depth
            norm_square = (a**2 + a**-2) / p
            assert norm_square - Fraction(2, p) == (a - a**-1)**2 / p
            assert (norm_square == Fraction(2, p)) == (depth == 0)
            if depth == 2:
                excess += norm_square - Fraction(2, p)
    print(f"D exact mirror-pair slice delta=2, four-prime excess {excess}")


def quartet():
    def polynomial(z):
        square = gaussian_mul(z, z)
        return gaussian_add(gaussian_mul(square, square), (4, 0))

    for real in (-1, 1):
        for imag in (-1, 1):
            assert polynomial((real, imag)) == (0, 0)
    for z in ((2, 1), (0, 3), (1, -1)):
        rotated = gaussian_mul((0, 1), z)
        assert polynomial(rotated) == polynomial(z)
        assert polynomial((z[0], -z[1])) == (polynomial(z)[0], -polynomial(z)[1])
    print("E counterexample z^4+4, four off-axis roots and order-four symmetry")


if __name__ == "__main__":
    finite_divisibility()
    car()
    fourier()
    radial()
    quartet()
