"""Exact finite-ring controls for the T2.3 determinant and projector arguments."""

from itertools import product
from math import prod


def valuation_mod(value, prime, precision):
    value %= prime**precision
    depth = 0
    while depth < precision and value % prime == 0:
        value //= prime
        depth += 1
    return depth


def determinant_depth(matrices, valid, prime=3, precision=2):
    return min(
        valuation_mod(a * d - b * c, prime, precision)
        for a, b, c, d in matrices
        if valid((a, b)) and valid((c, d))
    )


def witness_controls():
    modulus = 9
    matrices = list(product(range(modulus), repeat=4))
    row = lambda x, y: (lambda a, b: ((a * x[0] + b * y[0]) % modulus,
                                     (a * x[1] + b * y[1]) % modulus))
    pairs = (
        ((1, 0), (0, 1)),
        ((1, 1), (1, 2)),
        ((1, 0), (1, 0)),
        ((1, 1), (1, 1)),
        ((3, 3), (1, 0)),
        ((3, 1), (2, 3)),
        ((3, 0), (0, 3)),
    )
    depths = []
    for x, y in pairs:
        combine = row(x, y)
        exact = determinant_depth(matrices, lambda r: all(i % 3 == 0 for i in combine(*r)))
        # Independently count constraints mod 3 by counting points of the row kernel.
        kernel_size = sum(all(i % 3 == 0 for i in combine(*r))
                          for r in product(range(3), repeat=2))
        assert exact == {9: 0, 3: 1, 1: 2}[kernel_size]
        depths.append(exact)

    diag = determinant_depth(matrices, lambda r: (r[0] - r[1]) % 3 == 0)
    anti = determinant_depth(matrices, lambda r: (r[0] + r[1]) % 3 == 0)
    core = determinant_depth(matrices, lambda r: all(i % 3 == 0 for i in r))
    assert (diag, anti, core) == (1, 1, 2)
    assert (1, 0) == tuple((a + 2 * b) % 3 for a, b in zip((2, 2), (1, -1)))
    print(f"7 mixed/separated tuple determinant checks mod 9: depths {depths}")
    print(f"Unstable candidate, conjugate, core: {diag}, {anti}, {core}; orbit sum full")


class RootRing:
    """(Z/4)[zeta] / (zeta² + zeta + 1), retaining residue characteristic 2."""

    def __init__(self, a, b=0):
        self.coefficients = (a % 4, b % 4)

    def __eq__(self, other):
        return self.coefficients == other.coefficients

    def __add__(self, other):
        return RootRing(*(a + b for a, b in zip(self.coefficients, other.coefficients)))

    def __mul__(self, other):
        a, b = self.coefficients
        c, d = other.coefficients
        return RootRing(a * c - b * d, a * d + b * c - b * d)

    def __pow__(self, exponent):
        return prod((self for _ in range(exponent)), start=RootRing(1))


def projector_controls():
    zeta = RootRing(0, 1)
    zero, one = RootRing(0), RootRing(1)
    assert zeta**3 == one and zeta + zeta**2 + one == zero
    scale = RootRing(3)  # 3 inverse mod 4
    e = [[scale * zeta**((-k * j) % 3) for j in range(3)] for k in range(3)]

    def cyclic_convolution(x, y):
        return [sum((a * y[(i - j) % 3] for j, a in enumerate(x)), zero)
                for i in range(3)]

    for i, j in product(range(3), repeat=2):
        assert cyclic_convolution(e[i], e[j]) == (e[i] if i == j else [zero] * 3)
    assert [sum(column, zero) for column in zip(*e)] == [one, zero, zero]
    for p in (2, 3, 5, 7):
        # An integral averaging projector onto the fixed line would have p*c = 1.
        assert all((p * c) % p != 1 for c in range(p))
    print("9 projector products and reconstruction verified over (Z/4)[zeta_3]")
    print("Prime-power averaging obstruction verified for 2, 3, 5, 7")


if __name__ == "__main__":
    witness_controls()
    projector_controls()
