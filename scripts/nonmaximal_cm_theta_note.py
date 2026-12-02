"""Exact numerical examples for the standalone theta transport note."""
from fractions import Fraction as Q


def cm_example():
    p = 13
    squares = {y * y % p for y in range(p)}
    assert -7 % p not in squares
    assert 6 not in squares  # A residue generator with square 6 lies outside F_p.
    count = 1 + sum(
        (y * y + x * y - (x**3 - x*x - 2*x - 1)) % p == 0
        for x in range(p)
        for y in range(p)
    )
    assert count == 14
    b2, b4, b6, b8 = -3, -4, -4, -1
    delta = -b2**2 * b8 - 8*b4**3 - 27*b6**2 + 9*b2*b4*b6
    c4 = b2*b2 - 24*b4
    assert delta == -343 and Q(c4**3, delta) == -3375
    e, a, b = Q(7, 4), Q(-35, 16), Q(-49, 32)
    assert e**3 + a*e + b == 0
    s = 3*e*e + a
    gamma_fourth = (12*e)**2 / s
    assert s == 7 and gamma_fourth - 64 == -1
    print(f"p={p}, #E(F_p)={count}, j={c4**3 // delta}, normalized discriminant={gamma_fourth - 64}")


def jet_example(p, cutoff, expected):
    rho = Q(1, p*p - 1)
    d_f = (p - 1) * rho
    d_g = 1 - d_f
    assert d_g == (p - 1) * p * rho
    weights = sum(range(cutoff + 1))
    valuations = d_f * weights, d_g * weights
    assert valuations == expected
    assert sum(valuations) == weights
    residue_rank = sum(p * j <= cutoff for j in range(cutoff + 1))
    assert residue_rank == cutoff // p + 1
    print(f"p={p}, M={cutoff}, forward={valuations[0]}, dual={valuations[1]}, residue rank={residue_rank}")


if __name__ == "__main__":
    cm_example()
    jet_example(13, 15, (Q(60, 7), Q(780, 7)))
    jet_example(17, 19, (Q(95, 9), Q(1615, 9)))
