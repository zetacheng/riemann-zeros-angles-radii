#!/usr/bin/env python3
"""Exact controls for tensor witnesses and coupled observation transport."""
from fractions import Fraction
from itertools import product
from math import factorial, prod

from round136_theta_moments import Q
from round136d_galois_theta_transport import order_mod


def tensor_control(p, m):
    # Two labelled places. These rational jets are controls, not vacuum data.
    alpha, beta = (1, 0), (0, 2)
    f = {alpha: Fraction(2, 3), beta: Fraction(1, 5)}
    g = {beta: Fraction(3, 7)}
    tests = [tuple(beta if j == i else alpha for j in range(m)) for i in range(m)]
    profiles = {tuple(map(sum, zip(*indices))) for indices in tests}
    assert profiles == {(m - 1, 2)}
    degree = m + 1
    weight = p**degree * prod(factorial(k) for nu in tests[0] for k in nu)
    diagonal = weight * g[beta] * f[alpha] ** (m - 1)
    rows = [
        [weight * prod((g if j == col else f).get(nu, 0)
                       for j, nu in enumerate(indices)) for col in range(m)]
        for indices in tests
    ]
    assert diagonal and rows == [
        [diagonal if i == j else 0 for j in range(m)] for i in range(m)
    ]
    for a in product(range(-1, 2), repeat=m):
        assert tuple(sum(x*y for x, y in zip(row, a)) for row in rows) == tuple(
            diagonal*x for x in a
        )
    return 3**m


def saturation_control(p):
    modulus = p*p
    image = {((a+b) % modulus, (a+b+p*b) % modulus)
             for a, b in product(range(modulus), repeat=2)}
    expected = {(x, (x+p*b) % modulus)
                for x, b in product(range(modulus), range(p))}
    assert image == expected and len(image) == p**3
    assert {x for x, _ in image} == {y for _, y in image} == set(range(modulus))
    assert (0, 1) not in image
    return len(image)


def label_control(p):
    q = p*p
    order = order_mod(q, Q)
    start = ((1, 1), (Q-1, 2))
    permute = lambda row, a: tuple(sorted((a*t % Q, k) for t, k in row))
    orbit = {permute(start, pow(q, j, Q)) for j in range(order)}
    assert len(orbit) == order and {permute(row, q) for row in orbit} == orbit
    for e in (1, 3, 5):
        partner = pow(-p, e, Q)
        for row in orbit:
            assert permute(permute(row, partner), q) == permute(permute(row, q), partner)
    # In Q[T]/(T²-p), compute semilinear weights on the coefficient pair.
    def mul(x, y):
        return x[0]*y[0]+p*x[1]*y[1], x[1]*y[0]+x[0]*y[1]

    def conjugate(x):
        return x[0], -x[1]

    def step(vector, weight):
        return {permute(row, q): mul(weight, conjugate(x)) for row, x in vector.items()}

    vector = {row: (i+1, i-2) for i, row in enumerate(sorted(orbit))}
    a, b = (1, 1), (1, -2)
    assert step(step(vector, b), a) == {
        permute(row, q*q): mul(mul(a, conjugate(b)), x) for row, x in vector.items()
    }
    # Inertia changes a projective ratio with first coordinate 1.
    assert conjugate((0, 1)) != (0, 1)
    return order


if __name__ == "__main__":
    for p in (13, 17, 19):
        tested = sum(tensor_control(p, m) for m in (2, 3, 4, 6))
        size = saturation_control(p)
        order = label_control(p)
        print(f"p={p}: {tested} integral tensor combinations, {size} exact joint "
              f"residues in the nonsurjective control, pinned label order {order}")
