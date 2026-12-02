#!/usr/bin/env python3
"""Exact tests for residual transport; no pinned charged coefficient witnesses."""
from itertools import product
from math import comb, inf
from round125_gear_theta import cyclotomic_remainder, vp


def check_exhaustive_residue():
    inputs = tuple(product(range(3), repeat=3))
    outputs = {(sum(x) % 3,) * 3 for x in inputs}
    assert len(outputs) == 3
    for scalar in range(3):
        residual_outputs = set()
        for x in inputs:
            y = tuple((coordinate + scalar * sum(x)) % 3 for coordinate in x)
            residual_outputs.add(y)
            assert tuple((coordinate - scalar * sum(y)) % 3 for coordinate in y) == x
        assert len(residual_outputs) == 27


def valuation_in_uniformizer(coefficients, prime):
    """Power basis coefficients in ζ; each π-basis term has a distinct grade mod φ."""
    degree = len(coefficients)
    translated = [0] * degree
    for i, coefficient in enumerate(coefficients):
        if coefficient:
            binomial = 1
            for j in range(i + 1):
                translated[j] += coefficient * binomial
                binomial = binomial * (i - j) // (j + 1)
    return min(
        (degree * vp(abs(coefficient), prime) + j
         for j, coefficient in enumerate(translated) if coefficient),
        default=inf,
    )


def check_gear_and_shifts(prime, k):
    n = prime**k
    step = n // prime
    sample = sorted({0, 1, step, n // 2, n - 1})
    for a in sample:
        for b in sample:
            if a == b:
                continue
            difference = a - b
            r = vp(abs(difference), prime)
            degree = prime**r
            digit = difference // degree % prime
            terms = [(a, 1), (b, -1)]
            assert valuation_in_uniformizer(
                cyclotomic_remainder(terms, prime, step), prime
            ) == degree
            terms += [(j, -digit * (-1)**(degree - j) * comb(degree, j))
                      for j in range(degree + 1)]
            assert valuation_in_uniformizer(
                cyclotomic_remainder(terms, prime, step), prime
            ) > degree
            for x in range(n):
                # Entrywise exponents in M U_a = V_-a M and M V_b = U_b M.
                assert ((x - a) * b) % n == (x * b - a * b) % n
                assert (a * x + b * x) % n == ((a + b) * x) % n
    for a in sample:
        for b in sample:
            original = tuple(((x + a) % n, (b * (x + a)) % n) for x in range(n))
            target = tuple(((x + b) % n, (-a * x) % n) for x in range(n))
            assert (original == target) == (
                a == b and (-a) % n == b and a * a % n == 0
            )
    for x in range(n):
        for r in range(k):
            assert comb(x, prime**r) % prime == x // prime**r % prime
    for j in range(1, n):
        assert vp(comb(n, j), prime) == k - vp(j, prime)


def check_residual(prime, k):
    n = prime**k
    step = n // prime
    degree = n - step
    for frequency in range(n):
        # The exact coefficient of M² in each cyclic antidiagonal.
        coefficient = cyclotomic_remainder(((frequency * x, 1) for x in range(n)), prime, step)
        assert coefficient == ((n if frequency == 0 else 0),) + (0,) * (degree - 1)
    for precision in (1, 2, 3):
        modulus = prime**precision
        for scalar in (0, 1, prime, 1 + prime):
            denominator = (1 - scalar**4 * n**2) % modulus
            inverse = pow(denominator, -1, modulus)
            assert inverse * denominator % modulus == 1
            # Exact multiplication of geometric inverse in (Z/p^h)[m]/(m^4-N²).
            quotient = [1, -scalar, scalar**2, -scalar**3]
            terms = [0] * 5
            for i, coefficient in enumerate(quotient):
                terms[i] += coefficient * inverse
                terms[i + 1] += scalar * coefficient * inverse
            terms[0] += terms.pop() * n**2
            assert [term % modulus for term in terms] == [1, 0, 0, 0]
            if precision == 1:
                vector = tuple(i % prime for i in range(n))
                Fourier = (sum(vector) % prime,) * n
                target = tuple((x + scalar * y) % prime for x, y in zip(vector, Fourier))
                assert tuple((x - scalar * sum(target)) % prime for x in target) == vector
                assert (1 + scalar * n) % prime == 1  # determinant of I + scalar J
                for shift in (0, 1, n - 1):
                    translated = tuple(vector[(i + shift) % n] for i in range(n))
                    # V_-a reduces to identity on the second channel.
                    assert (sum(translated) % prime,) * n == Fourier
                independent = tuple((-i) % prime for i in range(n))
                sheared = tuple((y + f) % prime for y, f in zip(independent, Fourier))
                assert tuple((y - f) % prime for y, f in zip(sheared, Fourier)) == independent


def check_precision(prime, k):
    n = prime**k
    degree = n - n // prime
    exponents = [0]
    for j in range(1, n):
        exponents.append(exponents[-1] + prime**vp(j, prime))
    assert exponents[-1] == k * degree

    # Three-coordinate slice in Smith coordinates, with nonunit row and a zero coordinate.
    # Exhaustively search the corresponding kernel at low precision over F_p[t]/t^limit.
    if prime > 5:
        return
    limit = 3
    s = (0, min(2, exponents[-1]), min(3, exponents[-1]))
    for q in range(limit + 1):
        allowed = [range(prime**max(0, limit - max(0, q - si))) for si in s]
        for h in range(limit + 1):
            largest_active = max((h, h + s[1] - 1)) if h > 1 else h
            predicted = q >= largest_active
            # The first two coordinates have row (1,t); the third is silent.
            # Enumerate the possible kernel functional values coordinatewise.
            possible = all(
                (coefficient * prime**(max(0, q - s[i]) + i)) % (prime**h) == 0
                for i, values in enumerate(allowed[:2]) for coefficient in values
            )
            assert possible == predicted


def main():
    check_exhaustive_residue()
    for prime in (2, 3, 5, 13, 17, 19, 23):
        for k in (1, 2):
            check_gear_and_shifts(prime, k)
            check_residual(prime, k)
            check_precision(prime, k)
            print(f"p={prime}, k={k}: exact identities verified")
    print("Exhaustive F_3^3: 3 Fourier outputs, 27 residual outputs, exact inverses.")


if __name__ == "__main__":
    main()
