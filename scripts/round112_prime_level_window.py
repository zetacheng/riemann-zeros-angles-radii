#!/usr/bin/env python3
"""Exact checks of Round 112's identities and explicitly non-admissible proxies."""

from fractions import Fraction
from itertools import product
from math import isqrt


def check_windows() -> None:
    for width, lifts, rounding in product((2, 5, 31, 100), (2, 16, 10000), (0, 1)):
        log_b = width**6 + rounding
        # Certify sqrt(log_b) from its square, without a floating logarithm.
        assert isqrt(log_b) == width**3
        for mean_ratio, scaled_ratio in product((0, Fraction(1, 3), 1), (19, 21, 23)):
            endpoint = (lifts * mean_ratio + (lifts - 1) * scaled_ratio - Fraction(15, 2)) * log_b
            assert lifts * log_b <= endpoint <= (24 * lifts - Fraction(61, 2)) * log_b
            right_start_floor = endpoint + isqrt(log_b) - width
            assert width <= endpoint < endpoint + width < right_start_floor
            assert right_start_floor < 24 * lifts * log_b
            # Its exact real counterpart is also in the prime theorem's start range.
            remaining = 24 * lifts * log_b - endpoint + width
            assert remaining > 0 and remaining**2 >= log_b


def check_budget() -> None:
    lifts, order, places, totient = 16, 720, 9, 8
    all_places = places * totient
    half_gap, small_weight = 1, 8
    mean, scaled, log_b = map(Fraction, (80, 1800, 90))
    factorial_error = Fraction(11, 7)
    center = lifts * mean + (lifts - 1) * scaled - Fraction(15, 2) * log_b
    branch = places * order - all_places * lifts * half_gap
    assert branch > 0
    for shift in (Fraction(-20), Fraction(-2, 5), Fraction(0), Fraction(1, 3)):
        log_n = center + shift
        raw = lifts * (order * (mean + scaled) + factorial_error) - order * log_n
        assert raw == order * (scaled + Fraction(15, 2) * log_b - shift) + lifts * factorial_error
        relative_raw_change = (-branch + 4 * lifts * all_places * small_weight) * shift
        slope = lambda u: -branch * u + 4 * lifts * all_places * small_weight * u
        assert slope(log_n) - slope(center) == relative_raw_change
        cost = places * order * max(0, -shift)
        assert Fraction(cost, all_places * order) == max(0, -shift) / totient
        for retained in (Fraction(1), Fraction(7, 9), Fraction(1, 100)):
            other_terms = Fraction(391, 3)
            assert (other_terms + retained * cost) / retained - other_terms / retained == cost


def check_proxies() -> None:
    for scale in (2, 3, 5):
        ball = {(a, b) for a, b in product(range(-scale, scale + 1), repeat=2)
                if a * a + b * b <= scale * scale}
        assert all(b == 0 for a, b in ball if b % (scale * scale) == 0)
        assert {(scale, 0), (0, scale)} <= ball
    mod_two = set(product(range(2), repeat=2))
    first = {(a, b) for a, b in mod_two if a == 0}
    second = {(a, b) for a, b in mod_two if b == 0}
    assert len(first) == len(second) == 2 and len(first & second) == 1
    assert (1, 0) in second - first
    assert [max(0, Fraction(12, 7) - partner) for partner in (12, 24)] == [0, 0]
    assert [max(0, Fraction(120, 7) - partner) for partner in (12, 24)] == [Fraction(36, 7), 0]


if __name__ == "__main__":
    check_windows()
    check_budget()
    check_proxies()
    print("Exact window, signed-budget and lattice/ramp proxy checks passed.")
