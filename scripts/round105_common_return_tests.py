#!/usr/bin/env python3
"""Exact checks for Round 105. Requires SymPy and python-flint as in Round 104."""

from fractions import Fraction
from math import gcd

from round104_prime_circle_selector import (
    MODELS, compare, derivative_polynomial, valuation,
)

FAILURES = {
    (-7, 5, 11): (12, (Fraction(9, 4), Fraction(9, 4))),
    (-4, 7, 29): (16, (Fraction(13, 6), Fraction(13, 6))),
    (-4, 37, 13): (16, None),
}


def lower_bound(p, weight):
    numerator = p * (weight - 2)
    denominator = p*p - 1
    return (numerator + denominator - 1)//denominator - 1


def good_set(row, power, gauge):
    baseline = row["content"] + row["mandatory_index"]
    return {t for t in row["allowed"]
            if row["depths"][power*t % row["group_order"]][gauge] == baseline}


def audit_actual():
    for disc, p, q in (*FAILURES, (-4, 37, 17), (-7, 5, 23), (-4, 7, 13), (-4, 5, 29), (-4, 3, 17)):
        model = next(model for model in MODELS if (model.discriminant, model.conductor) == (disc, q))
        weights = (4, 8, 12, 16) if disc == -4 else (4, 6, 8, 12)
        rows = compare(model, p, weights, precision=16)
        allowed = set(rows[weights[0]]["allowed"])
        assert all(v is not None for row in rows.values() for pair in row["depths"] for v in pair)
        common = allowed.copy()
        bad_count_total = 0
        for weight, row in rows.items():
            sets = {(power, gauge): good_set(row, power, gauge)
                    for power in (1, 2) for gauge in (0, 1)}
            common.intersection_update(*sets.values())
            bad_count_total += sum(len(allowed-good) for good in sets.values())
            if any(good != allowed for good in sets.values()):
                print((disc, p, q), weight, "allowed", sorted(allowed),
                      "bad preimages", {key: sorted(allowed-good) for key, good in sets.items()})
            order = row["group_order"]
            if gcd(p, order) == 1:
                # Frobenius fixes or interchanges the gauges according to
                # its action on K. The two gauges use inverse character roots.
                inert = pow(disc % p, (p-1)//2, p) == p-1
                for t in allowed:
                    for v in (0, 1):
                        other = 1-v if inert else v
                        exponent = (-p if inert else p)*t % order
                        baseline = row["content"]+row["mandatory_index"]
                        assert ((row["depths"][t][v] == baseline)
                                == (row["depths"][exponent][other] == baseline))
        print((disc, p, q), "common", sorted(common))
        if (disc, p, q) in FAILURES:
            weight, depth = FAILURES[(disc,p,q)]
            row = rows[weight]
            assert not common
            if depth is not None:
                assert all(row["depths"][t] == depth for t in allowed)
            else:
                pairs = [row["depths"][t] for t in allowed]
                assert sorted(sorted(pair) for pair in pairs) == [[0, 0], [0, 1]]
                assert all(good_set(row, 1, v) & good_set(row, 2, v) == set()
                           for v in (0, 1) if len(good_set(row, 1, v)) == 1)
        else:
            assert common
            if (disc,p,q) == (-4,3,17):
                assert len(common) == 1 and bad_count_total == len(allowed)
            if (disc,p,q) == (-4,5,29):
                assert common == allowed
                assert len({pow(p,k,7) for k in range(6)}) == 6


def audit_content():
    for disc, primes in ((-4, (3, 7, 11, 19)), (-7, (3, 5, 13, 17))):
        model = next(model for model in MODELS if model.discriminant == disc)
        for p in primes:
            assert pow(disc % p, (p-1)//2, p) == p-1
        ranges = {p: [] for p in primes}
        for n in range(4, 241, model.units):
            coeffs = derivative_polynomial(model, n)
            for p in primes:
                t = min(valuation(c,p) for c in coeffs[1:] if c)
                # Compare the theorem and the separate observed floor residual.
                assert t >= lower_bound(p,n)
                shift = p*(n-2)//(p*p-1)
                ranges[p].append(t-shift)
                if n%(p*p-1) == 0 and (disc == -4 or p == 3):
                    assert t == p*n//(p*p-1)-1
                    assert valuation(Fraction(n),p)+t-p*n//(p*p-1) == valuation(Fraction(n),p)-1
        print(disc, "observed content minus derivative floor", {
            p: (min(values),max(values)) for p,values in ranges.items()
        })


def check_inverse_fourier(order, prime, root, bad):
    assert pow(root, order, prime) == 1
    assert all(pow(root, j, prime) != 1 for j in range(1, order))
    spectrum = [int(t not in bad) for t in range(order)]
    inverse_size = pow(order, -1, prime)
    coefficients = [inverse_size * sum(
        spectrum[t] * pow(root, -t*j, prime) for t in range(order)
    ) % prime for j in range(order)]
    recovered = [sum(
        coefficients[j] * pow(root, t*j, prime) for j in range(order)
    ) % prime for t in range(order)]
    assert recovered == spectrum


def audit_coverings():
    # Compatible and incompatible translated returns, and exact union counts.
    assert [x for x in range(12) if x%4 == 1 and x%6 == 3] == [9]
    assert not any(x%4 == 1 and x%6 == 2 for x in range(12))
    assert {x for x in range(12) if x%2 == 0} | {x for x in range(12) if x%2 == 1} == set(range(12))
    # A nonempty proper subset of C_7 with no nonzero translation period.
    bad = {0, 1, 3}
    assert all({(t+s)%7 for t in bad} != bad for s in range(1,7))
    check_inverse_fourier(7, 29, 16, bad)
    # Two abstract spectra with a fixed positive bad fraction and no common row.
    for D in (8, 16, 32, 64, 128):
        allowed = {t for t in range(D) if D//gcd(t,D)>2}
        bad = ({t for t in allowed if t%2 == 0}, {t for t in allowed if t%2})
        assert all(0 < len(part) < len(allowed) for part in bad)
        assert bad[0] | bad[1] == allowed
        for part in bad:
            check_inverse_fourier(D, 257, pow(3, 256//D, 257), part)


if __name__ == "__main__":
    audit_coverings()
    audit_actual()
    audit_content()
