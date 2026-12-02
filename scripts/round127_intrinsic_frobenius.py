#!/usr/bin/env python3
"""Exact formal and DVR proxy tests, plus the pinned inert first-degree formula."""

from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import factorial

from round125_gear_theta import vp


class TruncatedSeries:
    """Sparse univariate series over F_p with coefficients through bound."""

    def __init__(self, prime, bound):
        self.p = prime
        self.bound = bound

    def add(self, *series):
        accum = defaultdict(int)
        for coefficient, terms in series:
            for exponent, value in terms.items():
                if exponent <= self.bound:
                    accum[exponent] += coefficient * value
        return {exponent: value % self.p for exponent, value in accum.items()
                if value % self.p}

    def mul(self, left, right):
        accum = defaultdict(int)
        for i, a in left.items():
            for j, b in right.items():
                if i + j <= self.bound:
                    accum[i + j] += a * b
        return self.add((1, accum))

    def frobenius(self, series, exponent=None):
        exponent = self.p if exponent is None else exponent
        return {j * exponent: a for j, a in series.items() if j * exponent <= self.bound}


def check_formal(p):
    q = p**2
    for bound in (0, 1, q - 1, q, q + p, q**2, q**2 + q + p):
        ring = TruncatedSeries(p, bound)
        z = ring.add((1, {1: 1}))
        powers = []
        exponent = 1
        while exponent <= bound:
            powers.append(exponent)
            exponent *= q
        even = dict.fromkeys(powers, 1)
        odd = ring.frobenius(even)
        assert ring.add((1, even), (-1, ring.frobenius(odd))) == z
        inverse = ring.add((1, z), (-1, ring.frobenius(z, q)))
        assert ring.add(*((1, ring.frobenius(inverse, j)) for j in powers)) == z

        theta = ring.mul(even, odd)
        assert ring.add((1, ring.frobenius(theta)), (-1, theta)) == ring.add(
            (-1, ring.mul(z, odd)))
        zp = ring.frobenius(z)
        assert ring.add((1, ring.frobenius(theta, q)), (-1, theta)) == ring.add(
            (-1, ring.mul(z, odd)), (-1, ring.mul(zp, even)), (1, ring.mul(z, zp)))

    # Two independent variables, with a partner transposition.
    gamma1 = {(p, 1), (1, p)}
    gamma3 = {(p**3, 1), (1, p**3)}
    assert {(p * i, p * j) for i, j in gamma1}.isdisjoint(gamma3)
    # The ambient directional substitution z0↦w, z1↦0 is not twist-equivariant.
    pull_variable_then_power = 0  # substitute into z1^p
    power_then_pull_variable = 1  # coefficient of w^p
    assert pull_variable_then_power != power_then_pull_variable


def check_scaled_coefficients(p):
    q = p**2
    yq = Fraction(1, 1 - p**(q - 1))
    error_q = yq - 1
    assert p**(q - 1) * yq == yq - 1
    assert vp(abs(error_q.numerator), p) - vp(error_q.denominator, p) == q - 1
    n = 2 * q - 1
    # Model higher coefficients, not evaluations of b2 on the pinned curve.
    for a2 in (0, p, p**2):
        yn = (q * yq - a2) / (1 - p**(n - 1))
        error_n = yn - q * yq
        assert error_n == p**(n - 1) * yn - a2
        assert vp(abs(error_n.numerator), p) == (n + 1 if a2 == 0 else vp(a2, p))
    return q, q - 1


def digits(x, p, first, last):
    return tuple(x // p**i % p for i in range(first, last))


def check_ambiguity(p):
    t = (0, 1, 2)
    for q, h in product(range(4), repeat=2):
        known = tuple(max(0, q - power) for power in t)
        missing = sum(max(0, h - a) for a in known)
        for w in ((0, 0, 0), (1, 0, 0), (1, p, p**2), (0, 1, 1)):
            active = [vp(abs(c), p) + a for c, a in zip(w, known) if c]
            e = min(active, default=h)
            target_length = max(0, h - e)
            full = defaultdict(set)
            target = defaultdict(set)
            combined = {}
            for x in product(range(p**max(q, h)), repeat=len(t)):
                observation = tuple(p**power * coordinate % p**q
                                    for power, coordinate in zip(t, x))
                raw = tuple(coordinate % p**h for coordinate in x)
                paired = sum(c * coordinate for c, coordinate in zip(w, x)) % p**h
                supplement = tuple(digits(coordinate, p, a, h)
                                   for a, coordinate in zip(known, x))
                full[observation].add(raw)
                target[observation].add(paired)
                assert combined.setdefault((observation, supplement), raw) == raw
            assert set(map(len, full.values())) == {p**missing}
            assert set(map(len, target.values())) == {p**target_length}
            assert (missing == 0) == all(len(values) == 1 for values in full.values())
            assert (target_length == 0) == all(len(values) == 1 for values in target.values())


def check_factorial(p):
    weights = (1, factorial(p))
    mixed = (1, weights[0] + weights[1])
    observed_zero_fibre = [(0, y) for y in range(p)]
    assert {sum(a * b for a, b in zip(weights, x)) % p for x in observed_zero_fibre} == {0}
    assert {sum(a * b for a, b in zip(mixed, x)) % p for x in observed_zero_fibre} == set(range(p))


def main():
    for p in (3, 5, 13, 17, 19, 23):
        check_formal(p)
        degree, val = check_scaled_coefficients(p)
        check_factorial(p)
        print(f"p={p:2}: residual and channel tests pass, first error degree {degree}, valuation {val}")
    for p in (2, 3):
        check_ambiguity(p)
    assert 230999 % 8 == 7 and pow((-230999) % 13, 6, 13) == 12
    assert all(230999 % j != 0 for j in range(2, 481))
    print("Exact quotient fibres pass; p=13 source parameter checked, no M3 witness claimed.")


if __name__ == "__main__":
    main()
