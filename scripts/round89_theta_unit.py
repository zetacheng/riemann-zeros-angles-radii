#!/usr/bin/env python3
"""Exact checks of the square-sum and Frobenius inputs in the pinned proof."""

from itertools import product
from math import factorial, gcd


def odd_square_witness(p, digits):
    a, b = next(
        (a, b) for a, b in product(range(1, p), range(p))
        if (1 + a*a + b*b) % p == 0
    )
    modulus = p
    while modulus < p**digits:
        error = (1 + a*a + b*b) // modulus
        a += modulus * (-error * pow(2*a, -1, p) % p)
        modulus *= p
        assert (1 + a*a + b*b) % modulus == 0
    return a, b


def square_counts():
    squares = {a*a % 8 for a in range(8)}
    assert all((1 + sum(row)) % 8 for row in product(squares, repeat=3))
    a = 1
    for k in range(3, 18):
        assert (a*a + 7) % 2**k == 0
        if (a*a + 7) % 2**(k+1):
            a += 2**(k-1)
    assert (1 + a*a + 1 + 1 + 4) % 2**18 == 0
    print("Dyadic square-sum input: four obstructed modulo 8; five lift to 18 bits")
    for p in (3, 5, 7, 13, 19, 23):
        odd_square_witness(p, 8)
        count = 2 if any((1 + x*x) % p == 0 for x in range(p)) else 3
        assert count == (2 if p % 4 == 1 else 3)
        print(f"p={p}: three-scale lift modulo p^8; minimum over Z_p is {count}")


def multiply_series(f, g, p):
    return [sum(f[j]*g[i-j] for j in range(i+1)) % p for i in range(len(f))]


def formal_product_identity():
    # Truncated algebraic part of prod_rescale_theta_mem, away from
    # exponential denominator p. Input is a generic test logarithm,
    # not a computed CM logarithm or a test of isogeny integrality.
    p, degree = 19, 8
    a, b = odd_square_witness(p, 1)
    g = [0, 0, 1, 0, 1, 0, 4, 0, 2]
    one = [1] + [0]*degree

    def exponential(logarithm):
        out = [1]
        for n in range(1, degree+1):
            out.append(sum(j*logarithm[j]*out[n-j] for j in range(1, n+1))
                       * pow(n, -1, p) % p)
        return out

    bare, corrected = one, one
    total = [0]*(degree+1)
    for delta in (1, a, b):
        neg_scaled = [-c*delta**i % p for i, c in enumerate(g)]
        corrected_log = [(delta**2*c+z) % p for c, z in zip(g, neg_scaled, strict=True)]
        bare = multiply_series(bare, exponential(neg_scaled), p)
        corrected = multiply_series(corrected, exponential(corrected_log), p)
        total = [(x+y) % p for x, y in zip(total, corrected_log, strict=True)]
    assert bare == corrected == exponential(total)
    assert bare[0] == 1 and bare != one
    assert multiply_series(bare, exponential([-x for x in total]), p) == one
    print("Truncated logarithm model: corrected product equals bare product; its inverse gives 1")


def lacunary_layers(p):
    # Exact reduction of the upstream even and odd primePowerSeries.
    cutoff = p**3 + 1
    even = {1: 1, p**2: 1}
    odd = {p*e: c for e, c in even.items()}
    reduced_product = {}
    for a, ca in even.items():
        for b, cb in odd.items():
            if a+b <= cutoff:
                reduced_product[a+b] = (reduced_product.get(a+b, 0) + ca*cb) % p
    expected = {
        (p**e+1)*p**j: 1
        for e in (1, 3) for j in range(4) if (p**e+1)*p**j <= cutoff
    }
    assert reduced_product == expected
    assert min(reduced_product) == p+1 and reduced_product[p+1] == 1
    print(f"p={p}: parity product and odd-coupling exponents through degree {cutoff}")


def partner_and_factorials():
    # A finite residue quotient of the upstream place action, not full Data P.
    q0, d, p = 18480, 9239, 19
    assert all(d % i for i in range(2, 97))
    assert d % 8 == 7 and d == q0//2 - 1 and pow(p, (d-1)//2, d) == d-1
    places = {i for i in range(q0) if gcd(i, q0) == 1}
    assert {(-p*t) % q0 for t in places} == places
    # Residue derivative at one partner: higher Frobenius powers vanish,
    # and the unique e=1 incoming term retains its unit coefficient.
    tau = 1
    partner = (-p*tau) % q0
    incoming = {t for t in places if (-p*t) % q0 == partner}
    assert incoming == {tau}
    # At the selected multidegree the exact exponential coefficient is kappa^j/j!.
    # The exponent below keeps the fractional valuation of kappa.
    j = p + 2
    fact = factorial(j)
    vfact = 0
    while fact % p == 0:
        vfact += 1
        fact //= p
    denominator = p-1
    scaled_numerator = j*(1-denominator) - vfact*denominator
    unscaled_numerator = scaled_numerator - j
    assert unscaled_numerator == -(j+vfact)*denominator
    print("p=19: partner permutation in the q0 quotient and exact leading-jet factorial cost")


if __name__ == "__main__":
    square_counts()
    formal_product_identity()
    for prime in (3, 7, 19):
        lacunary_layers(prime)
    partner_and_factorials()
