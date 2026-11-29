#!/usr/bin/env python3
"""Exact octonion, dual-norm and lattice checks (only integers and fractions)."""

from fractions import Fraction as Q
from itertools import combinations, product


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def conj(q):
    return (q[0], -q[1], -q[2], -q[3])


def quaternion(x, y):
    a, b, c, d = x
    r, s, t, u = y
    return (a*r - b*s - c*t - d*u, a*s + b*r + c*u - d*t,
            a*t - b*u + c*r + d*s, a*u + b*t - c*s + d*r)


def octonion(x, y):
    a, b = x[:4], x[4:]
    c, d = y[:4], y[4:]
    return sub(quaternion(a, c), quaternion(conj(d), b)) + add(quaternion(d, a), quaternion(b, conj(c)))


def octonion_complex(x, y):
    a, b = x
    c, d = y
    return sub(octonion(a, c), octonion(b, d)), add(octonion(a, d), octonion(b, c))


def composition(x):
    a, b = x
    return dot(a, a) - dot(b, b), 2 * dot(a, b)


def sq_modulus(z):
    a, b = z
    return a*a + b*b


def scalar_mul(z, w):
    a, b = z
    c, d = w
    return a*c - b*d, a*d + b*c


def basis(i):
    return tuple(int(j == i) for j in range(8))


def check_algebra():
    zero = (0,) * 8
    x, y = (basis(0), basis(1)), (basis(0), sub(zero, basis(1)))
    assert x != (zero, zero) and y != (zero, zero)
    assert octonion_complex(x, y) == (zero, zero)
    assert composition(x) == (0, 0) and composition(y) == (0, 0)
    assert dot(*x) == 0
    assert dot(x[0], x[0]) + dot(x[1], x[1]) == 2
    examples = [(basis(i), basis(j)) for i, j in product(range(8), repeat=2)]
    for a, b in product(examples, repeat=2):
        assert composition(octonion_complex(a, b)) == scalar_mul(composition(a), composition(b))
        h = dot(a[0], a[0]) + dot(a[1], a[1])
        defect = h*h - sq_modulus(composition(a))
        minors = sum((a[0][i]*a[1][j] - a[0][j]*a[1][i])**2 for i, j in combinations(range(8), 2))
        assert defect == 4 * minors
        aa = octonion_complex(a, a)
        assert octonion_complex(aa, b) == octonion_complex(a, octonion_complex(a, b))
        assert octonion_complex(b, aa) == octonion_complex(octonion_complex(b, a), a)
    re, im = (2, -3, 0, 1, 2, 1, -1, 3), (0, 0, 1, -1, 3, 0, 2, -2)
    a, b = Q(3, 5), Q(4, 5)
    rotated = (tuple(a*r - b*s for r, s in zip(re, im)),
               tuple(b*r + a*s for r, s in zip(re, im)))
    assert composition(rotated) == scalar_mul(scalar_mul((a, b), (a, b)), composition((re, im)))
    assert dot(rotated[0], rotated[0]) + dot(rotated[1], rotated[1]) == dot(re, re) + dot(im, im)
    print("Complex Cayley–Dickson identities and a nonzero null pair checked")


def determinant(matrix):
    entries = [list(map(Q, row)) for row in matrix]
    result = Q(1)
    for i, row in enumerate(entries):
        pivot = next((j for j in range(i, len(entries)) if entries[j][i]), None)
        if pivot is None:
            return Q(0)
        if pivot != i:
            entries[i], entries[pivot] = entries[pivot], row
            result = -result
        row = entries[i]
        diagonal = row[i]
        result *= diagonal
        for target in entries[i + 1:]:
            factor = target[i] / diagonal
            for j in range(i, len(entries)):
                target[j] -= factor * row[j]
    return result


def in_e8(x):
    residues = {v % 1 for v in x}
    return residues in ({0}, {Q(1, 2)}) and sum(x) % 2 == 0


def check_lattice():
    half = (Q(1, 2),) * 8
    assert in_e8(half)
    d8_generators = [sub(basis(j), basis(j + 1)) for j in range(7)]
    d8_generators.append(add(basis(6), basis(7)))
    e8_generators = [half] + d8_generators[1:]
    assert all(in_e8(x) and dot(x, x) % 2 == 0 for x in e8_generators)
    block = [[dot(x, y) for y in e8_generators] for x in e8_generators]
    gram = [row + [0] * 8 for row in block] + [[0] * 8 + row for row in block]
    assert determinant(block) == 1 and determinant(gram) == 1
    # In this identification the unscaled lattice has no multiplicative unit.
    assert not in_e8(basis(0))
    for x, y in product(e8_generators, repeat=2):
        assert in_e8(octonion(x, y))
    # x belongs to E8 and (x/sqrt(2))^2 = e1. The latter would require
    # sqrt(2)*e1 to have half-integral coordinates to belong to scaled E8.
    x = add(basis(0), basis(1))
    assert in_e8(x) and octonion(x, x) == add(basis(1), basis(1))
    assert all(m*m != 8 for m in range(4))
    print("Doubled Gram determinant 1, unscaled closure and scaled nonclosure checked")


def check_curvature_samples():
    # X=e_0, Y=i-channel b(t)e_1. H=1 after division by sqrt(1+b(t)^2).
    # Exact values use b instead of floating evaluations of the curve.
    for b in (Q(0), Q(1, 4), Q(1, 2), Q(1)):
        eta = 4*b*b / (1 + b*b)**2
        norm = (1 - b*b) / (1 + b*b)
        assert norm**2 + eta == 1
    # At b(0)=0, b'(0)=a*M, the log curvature is -4(a*M)^2.
    a = Q(1, 2)
    assert 4*a*a / (1 + a*a)**2 == Q(16, 25)
    assert [-4*(a*m)**2 for m in (1, 10, 100)] == [-1, -100, -10000]
    # Bound for (log(1+eps*cos(t)))'' in the positive Fourier counterexample.
    eps = Q(1, 4)
    assert eps / (1-eps) + eps**2 / (1-eps)**2 == Q(4, 9) < 2
    print("Exact normalized-defect and curvature bounds checked")


if __name__ == "__main__":
    check_algebra()
    check_lattice()
    check_curvature_samples()
