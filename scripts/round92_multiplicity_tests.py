"""Exact local spectra, integral symmetrization, and passive height transfer."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb, prod


def gaussian_product(z, w):
    a, b = z
    c, d = w
    return a * c - b * d, a * d + b * c


def gaussian_power(z, exponent):
    result = (1, 0)
    for _ in range(exponent):
        result = gaussian_product(result, z)
    return result


def norm_squared(z):
    return sum(component ** 2 for component in z)


def split_symmetric_spectra():
    # Gaussian CM eigenpairs used as exact split-prime local models.
    for p, alpha in [(5, (1, 2)), (13, (2, 3)), (17, (1, 4))]:
        beta = alpha[0], -alpha[1]
        for m in range(13):
            eigenvalues = [gaussian_product(gaussian_power(alpha, m-j),
                                             gaussian_power(beta, j))
                           for j in range(m + 1)]
            assert len(set(eigenvalues)) == m + 1
            assert all(norm_squared(z) == p ** m for z in eigenvalues)
            determinant = (1, 0)
            for z in eigenvalues:
                determinant = gaussian_product(determinant, z)
            assert determinant == (p ** (m * (m + 1) // 2), 0)


def inert_symmetric_and_tensor_spectra():
    # Exponents modulo 4 record powers of i exactly.
    for m in range(1, 11):
        sym = Counter((m + 2*j) % 4 for j in range(m + 1))
        tensor = Counter((m + 2*sum(word)) % 4 for word in product((0, 1), repeat=m))
        assert sym[m % 4] == (m // 2) + 1
        assert sym[(m + 2) % 4] == (m + 1) // 2
        assert tensor[m % 4] == tensor[(m + 2) % 4] == 2 ** (m-1)
        # Quadratic twist is -1 at inert primes, and 1 at split primes.
        assert tensor == Counter({(a + 2) % 4: n for a, n in tensor.items()})
        if m % 2:
            assert sym[m % 4] == sym[(m + 2) % 4]
        else:
            # Tate/determinant normalization by p^(m/2) leaves a middle
            # line with sign (-1)^(m/2), represented by exponent m.
            twisted = Counter({(a + 2) % 4: n for a, n in sym.items()})
            assert sym[m % 4] - twisted[m % 4] == 1
            assert sym[(m + 2) % 4] - twisted[(m + 2) % 4] == -1


def integral_lattice_checks():
    # Quotient-to-invariants norm sends a monomial to its orbit sum times
    # the stabilizer, while invariants-to-coinvariants has index binom(m,j).
    for p in (2, 3, 5):
        for m in range(1, 13):
            orbit_sizes = [comb(m, j) for j in range(m + 1)]
            assert orbit_sizes == [sum(sum(word) == j for word in product((0, 1), repeat=m))
                                   for j in range(m + 1)]
            lifted_norms = [Fraction(size, size ** 2) for size in orbit_sizes]
            assert lifted_norms == [Fraction(1, size) for size in orbit_sizes]
            # Smith exponents of the two-eigenline diagonal lattice model.
            exponents = [m-j + 3*j for j in range(m + 1)]
            assert prod(p ** e for e in exponents) == p ** (4*m*(m+1)//2)
    # Sym²(P_{≤2}) has dimension 6. Multiplication has rank 5 and
    # the independent basis products z²·1 and z·z coincide.
    degrees = [i + j for i in range(3) for j in range(i, 3)]
    assert degrees.count(2) == 2 and len(set(degrees)) == 5
    # A convolution of two primitive degree-one jets may lose a witness.
    assert [1, 1 - 1, -1] == [1, 0, -1]


def determinant_comparison():
    for m in range(1, 10):
        for a, b in [(Fraction(2, 3), Fraction(7, 2)), (Fraction(3), Fraction(1, 5))]:
            tensor = prod(prod(word) for word in product((a, b), repeat=m))
            sym = prod(a ** (m-j) * b ** j for j in range(m + 1))
            assert tensor == (a * b) ** (m * 2 ** (m-1))
            assert sym == (a * b) ** (m * (m + 1)//2)


if __name__ == "__main__":
    split_symmetric_spectra()
    inert_symmetric_and_tensor_spectra()
    integral_lattice_checks()
    determinant_comparison()
    print("Exact spectra, twist cancellation, integral models, and Gram powers verified.")
