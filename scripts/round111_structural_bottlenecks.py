#!/usr/bin/env python3
"""Exact cancellation, tolerance, and information-loss proxies for Round 111."""
from fractions import Fraction as Q
from itertools import product


def combined_upper(defect, direction, size, index, level, completion):
    return (2 - defect) * size + level + 2 * index + defect * (completion - direction)


def check_cancellation():
    for d, n, direction, size, index, level, completion in (
        (100, 100, 10**20, 5, 2, 3, 10**25), (100, 99, 10**20, 5, 2, 3, 10**25),
        (10**8, 10**8 - 2, 10**20, 5, 2, 3, 10**25),
    ):
        defect = Q(d - n, d)
        # Saturate the algebraic bound to verify the original inequality exactly.
        remainder = combined_upper(defect, direction, size, index, level, completion) / (1 - defect)
        assert d * (direction - size - level) == n * (
            direction - remainder + size
        ) + 2 * d * index + (d - n) * completion
    assert combined_upper(Q(1, 10), 10**20, 5, 2, 3, 0) < 0
    assert combined_upper(Q(1, 10), 10**20, 5, 2, 3, 10**25) > 0


def check_precision():
    for x1, b in product((1, 2, 10, 1000), (1, 50, 10**8, 10**16)):
        completion = 2 * x1**2 * b**2 + b
        assert 0 < Q(1, 3 * x1**2 * b) < Q(1, 2)
        assert Q(completion, 3 * x1**2 * b) <= b
    for eta in (Q(1, 100), Q(1, 10000)):
        for log_power in (5, 6, 30):
            eps = min(Q(1, 200), eta / (2 * (log_power + 1)))
            assert -Q(1, 2) + (log_power + 1) * eps < -Q(1, 2) + eta


def check_information_loss():
    x, x1, b = 10, 100, 1000
    long_order = x * b
    short_orders = (b, long_order // x1)
    n = 13  # Beyond the short support x1/x, inside the long support x1.
    assert all(max(0, Q(k, n) - min(short_orders)) == 0 for k in short_orders)
    assert max(0, Q(long_order, n) - min(short_orders)) > 0
    assert max(0, Q(1, n) - Q(1, x)) - max(0, Q(1, n) - Q(1, x1)) == -Q(87, 1300)
    # Selecting unrelated twists does not produce the constant family.
    forward = {"a": Q(2), "b": Q(3)}
    reverse = {twist: 1 / value for twist, value in forward.items()}
    assert all(value * reverse[twist] == 1 for twist, value in forward.items())
    assert forward["a"] * reverse["b"] == Q(2, 3)


if __name__ == "__main__":
    check_cancellation()
    check_precision()
    check_information_loss()
    print("Exact normalized cancellation, rank-relaxation, exponent, and information-loss proxies passed")
