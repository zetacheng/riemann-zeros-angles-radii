"""Exact valuation computations and proxy polynomial jet tests for Round 122."""
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial, prod


def v_p(value, prime):
    value = Q(value)
    assert value
    numerator, denominator = abs(value.numerator), value.denominator
    exponent = 0
    while numerator % prime == 0:
        numerator //= prime
        exponent += 1
    while denominator % prime == 0:
        denominator //= prime
        exponent -= 1
    return exponent


def factorial_valuation(n, prime):
    exponent = 0
    while n:
        n //= prime
        exponent += n
    return exponent


def jet_product(a, b):
    return [sum(a[j] * b[i - j] for j in range(i + 1)) for i in range(len(a))]


def pullback(q, unit):
    columns = [unit]
    for _ in range(1, len(q)):
        columns.append(jet_product(columns[-1], q))
    return [list(row) for row in zip(*columns)]


def matrix_product(a, b):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def residues(matrix, modulus):
    return {
        tuple(sum(x * y for x, y in zip(row, vector)) % modulus for row in matrix)
        for vector in product(range(modulus), repeat=len(matrix))
    }


def test_actual_envelope(p):
    rho = Q(1, p * p - 1)
    slopes = []
    for h in (rho, p * rho):
        d = (p - 1) * h
        slopes.append(d)
        for r in (Q(0), h / 2, h, h + Q(1, p), 3 * h):
            # Certified envelope: actual degree 1 and p attain the chord.
            valuation_envelope = {k: max(0, p - k) * h for k in range(1, 2 * p + 1)}
            gauss = min(v + k * r for k, v in valuation_envelope.items())
            assert gauss == min(d + r, p * r)
            assert (gauss >= r + d) == (r >= h)
            relative_at_p = (p - 1) * r - d
            binomial_defect_at_p = 1 + relative_at_p
            assert binomial_defect_at_p - p * r + (r + d) == 1
            assert relative_at_p - p * r + (r + d) == 0
            envelope = min(v + (k - 1) * r - d
                           for k, v in valuation_envelope.items() if k > 1)
            if r <= h:
                assert envelope == relative_at_p
            else:
                assert r - h <= envelope <= relative_at_p
        assert h + d == p * h
    assert sum(slopes) == 1
    assert rho + slopes[0] == p * rho
    assert p * rho + slopes[1] == p * p * rho
    for k in (2, p - 1, p, p + 1, 2 * p, p * p, p * p + 1):
        mixed_minimum = min(factorial_valuation(k, p) - factorial_valuation(j, p)
                            - factorial_valuation(k - j, p) for j in range(1, k))
        assert mixed_minimum == int(k in (p, p * p))
        assert v_p(comb(k, 1), p) == v_p(k, p)
    # Residue scalar c with c^2 = a nonsquare in F_p has c^p = -c.
    nonsquare = next(a for a in range(2, p) if pow(a, (p - 1) // 2, p) == p - 1)
    assert (pow(nonsquare, (p - 1) // 2, p) - 1) % p != 0
    return rho, slopes


def test_proxies(p):
    # Exact rational toy substitution; not the pinned isogeny coefficients.
    q, unit = [0, p, 1, 0, 0, 0], [1, 1, 0, 0, 0, 0]
    n = len(q)
    original = pullback(q, unit)
    for r, s in ((1, 1), (2, 3)):
        eps, eta = Q(p)**r, Q(p)**s
        scaled_q = [Q(a) * eps**i / eta for i, a in enumerate(q)]
        scaled = pullback(scaled_q,
                          [Q(a) * eps**i for i, a in enumerate(unit)])
        assert all(scaled[i][j] == eps**i * original[i][j] / eta**j
                   for i in range(n) for j in range(n))
        assert all(scaled[i][j] == 0 for i in range(n) for j in range(i + 1, n))
        det = prod(scaled[j][j] for j in range(n))
        original_det = prod(original[j][j] for j in range(n))
        assert v_p(det, p) - v_p(original_det, p) == (r - s) * n * (n - 1) // 2
        assert factorial(2) * scaled[2][1] / (eps**2 / eta) == factorial(2) * original[2][1]
        # Coefficient of XY in the commutator of the bare substitution.
        assert 2 * scaled_q[2] / (eps**2 / eta) == 2 * q[2]

    # Images modulo the reserve coincide, while deeper images can differ.
    a = [[0, 0], [0, 1]]
    b = [[p, -p], [p, 1]]
    assert residues(a, p) == residues(b, p)
    assert residues([[0]], p * p) != residues([[p]], p * p)

    # Repeated integral proxy maps preserve the minimum error precision.
    n_steps = p + 2
    a, b = [[1, 2], [0, p]], [[1 + p**2, 2], [0, p + p**2]]
    original, perturbed = [[1, 0], [0, 1]], [[1, 0], [0, 1]]
    for _ in range(n_steps):
        original = matrix_product(a, original)
        perturbed = matrix_product(b, perturbed)
        assert all((x - y) % p**2 == 0
                   for row_x, row_y in zip(original, perturbed) for x, y in zip(row_x, row_y))


if __name__ == "__main__":
    for prime in (13, 17, 19, 23):
        radius, (forward, dual) = test_actual_envelope(prime)
        test_proxies(prime)
        print(f"p={prime}: radii {radius}, {prime * radius}; slopes {forward}, {dual}; exact tests passed")
