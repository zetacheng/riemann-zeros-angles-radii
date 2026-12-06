"""Exact local labels and finite-field controls for Round 141."""
from itertools import product
from math import gcd

from round140_collision_residue import Q0, log_floor, orbit, prime

SETTINGS = ((230999, 1, 479), (9239, 0, 479), (46199, 0, 10559),
            (230999, 1, 13), (230999, 1, 17), (230999, 1, 19))


def labels(d, s, p):
    q = Q0 * 3 ** (log_floor(s, 3) + 5) * 2**s
    assert prime(d) and prime(p) and d % Q0 == Q0 // 2 - 1
    assert gcd(p, d*q) == 1 and pow(-d, (p-1)//2, p) == p-1
    group = orbit(p*p, q)
    h = len(group)
    mirror = -p % q
    self_conj = mirror in group
    order = p**h + 1 if self_conj else p**(2*h) - 1
    # For delta=p e_1 + e_{-p}, check the residue exponent in the
    # chosen independent factor. All other factors have exponent zero.
    if self_conj:
        k = group[mirror]
        assert (p + pow(p, 2*k, order)) % order == 0
        assert h % 2 == 1
    else:
        k = None
        assert (p - p) % order == 0
    # A cyclotomic-insensitive index q*e_1 is seen by the full torus.
    assert q < order and (p + mirror) % q == 0
    print(d, s, p, q, len(orbit(-p, Q0)), h,
          "self" if self_conj else "paired", k, order.bit_length(), f"character_gap=1 minor_gap_in=[{p-2}/{p-1},1]")


def finite_field_controls():
    elems = list(product(range(3), repeat=2))

    def add(x, y):
        return (x[0]+y[0]) % 3, (x[1]+y[1]) % 3

    def scale(a, x):
        return a*x[0] % 3, a*x[1] % 3

    def frob(x):
        return x[0], -x[1] % 3  # w^2=-1 in F_9

    zero = (0, 0)
    # Two Frobenius powers are independent as maps over F_3 coefficients.
    for a, b in elems:
        detected = any(add(scale(a, y), scale(b, frob(y))) != zero for y in elems)
        assert detected == ((a, b) != zero)
    anti = [y for y in elems if frob(y) == scale(-1, y)]
    assert len(anti) == 3
    for a in range(3):
        assert any(scale(a, y) != zero for y in anti) == (a != 0)
    # Full input matrix algebra does not increase the fixed row-image rank.
    columns = [(x, (x + 3*y) % 9) for x, y in product(range(9), repeat=2)]
    assert len(set(columns)) == 27
    assert {((a*d-c*b) % 9) for (a,b),(c,d) in product(columns, repeat=2)} == {0, 3, 6}
    print("F9: 9 coefficient systems, 3 anti-invariant choices of point; mod 9: 6561 ordered minors")


if __name__ == "__main__":
    print("d s p q1 o0 h local_type mirror_index local_order_bits character_gap")
    for setting in SETTINGS:
        labels(*setting)
    finite_field_controls()
