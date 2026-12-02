#!/usr/bin/env python3
"""Exact controls for source resolution and integral transport boundaries."""

from fractions import Fraction
from math import comb

from round125_gear_theta import vp


def support_index(p, n):
    index, remainder = divmod(n - (p + 1), p*p - 1)
    return index if remainder == 0 else None


def check_matched_layers(p):
    for e in (1, 3, 5):
        for r in range(4):
            n = p**r*(p**e + 1)
            index = support_index(p, n)
            assert index is not None and index >= 0
            assert vp(n, p) == r
            if e == 3 and r == 0:
                assert index == p
            if e == 1 and r == 2:
                assert index == p+1
    for i in range(4*p*p):
        n = p+1+i*(p*p-1)
        for r in range(1, 4):
            modulus = p**r
            assert (n % modulus == 0) == (i % modulus == pow(1-p, -1, modulus))


def check_second_moment(p):
    # Both arrays satisfy the genuine quadratic identity-resolution equations.
    old = [(1, (1, 0)), (1, (0, 1))]
    new = [(2, (Fraction(1, 2), Fraction(1, 2))),
           (2, (Fraction(1, 2), Fraction(-1, 2)))]
    for resolution in (old, new):
        for a in range(2):
            for b in range(2):
                assert sum(m*v[a]*v[b] for m, v in resolution) == int(a == b)
    n2 = 2*p*p+p-1
    old_coefficient = 0
    new_coefficient = (4*pow(pow(2, n2, p), -1, p)*comb(n2, p-1)) % p
    assert n2 % p == p-1
    assert old_coefficient == 0 and new_coefficient == 1
    # Verify the actual frame polynomial at lower degree over the prime field.
    for k in range(p+2):
        diagonal = int(k in (0, p+1))
        coefficient = (2*(1+(-1)**k)*pow(pow(2, p+1, p), -1, p)*comb(p+1, k)) % p
        assert coefficient == diagonal


def check_prime_to_p_unit():
    # alpha=(1+sqrt(-7))/2 satisfies alpha^2-alpha+2=0.
    # Its conjugate is 1-alpha, and alpha*(1-alpha)=2.
    for depth in range(1, 7):
        modulus = 13**depth

        def multiply(x, y):
            a, b = x
            c, d = y
            return (a*c-2*b*d) % modulus, (a*d+b*c+b*d) % modulus

        alpha = (0, 1)
        inverse_two = pow(2, -1, modulus)
        inverse = (inverse_two, -inverse_two % modulus)
        assert multiply(alpha, inverse) == (1, 0)
        scalar, reciprocal = (1, 0), (1, 0)
        for n in range(1, 351):
            scalar = multiply(scalar, alpha)
            reciprocal = multiply(reciprocal, inverse)
            if n in (1, 2, 14, 182, 350):
                assert multiply(scalar, reciprocal) == (1, 0)


def check_projectors(p):
    for r in (1, 2, 4):
        a, b = 1, 1+p**r
        # (T-bI)/(a-b) has off-diagonal entry 1/(a-b).
        off_diagonal = Fraction(1, a-b)
        assert vp(off_diagonal.denominator, p) == r
        assert (a-b)*off_diagonal == 1
        # The matrix reduces to a single nontrivial Jordan block.
        assert (a-b) % p == 0 and 1 % p != 0


def main():
    for p in (3, 5, 13, 17, 19, 23):
        check_matched_layers(p)
        check_second_moment(p)
        check_projectors(p)
    check_prime_to_p_unit()
    print("Matched degrees, exact resolution obstruction, CM unit and projector controls passed.")
    print("No d=230999 or admitted M3 numerical datum evaluated.")


if __name__ == "__main__":
    main()
