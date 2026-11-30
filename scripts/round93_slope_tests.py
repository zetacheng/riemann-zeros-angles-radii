"""Exact checks for Bombieri's parameters and arithmetic slope comparisons."""

from fractions import Fraction
from itertools import combinations
from math import factorial, lcm, prod


def bombieri_parameters():
    for g in range(31):
        for t in [(g + 1) ** 2 + 1, (g + 1) ** 2 + 2, (g + 1) ** 3 + 1]:
            q = t**2
            ell = g * t // (g + 1) + g + 1
            a = t + 2 * g
            assert ell * t < q and min(ell, a) >= g
            assert ell * t + a > 2 * g - 2
            dimension_gap = (ell + 1 - g) * (a + 1 - g) - (ell * t + a + 1 - g)
            assert dimension_gap == (ell - g) * (g + 1) - g * t > 0
            assert ell + Fraction(a * q, t) + 1 < q + (2 * g + 1) * t + 1


def compositions(total, rank):
    if rank == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for tail in compositions(total - first, rank - 1):
            yield (first,) + tail


def valuation(integer, p):
    assert integer > 0
    power = 0
    while integer % p == 0:
        power += 1
        integer //= p
    return power


def multinomial_indices():
    for m in range(1, 14):
        for rank in range(1, 5):
            values = {}
            for powers in compositions(m, rank):
                values[powers] = factorial(m) // prod(map(factorial, powers))
            clearing = lcm(*values.values())
            for p in (2, 3, 5, 7, 11, 13):
                layer_cap = 0
                actual = {a: 0 for a in values}
                power = p
                while power <= m:
                    cap = min(rank - 1, m // power)
                    layer_cap += cap
                    for a in values:
                        carry = m // power - sum(term // power for term in a)
                        assert 0 <= carry <= cap
                        actual[a] += carry
                    power *= p
                assert all(valuation(b, p) == actual[a] for a, b in values.items())
                assert valuation(clearing, p) == max(actual.values()) <= layer_cap


def slope_examples():
    # Degrees are in units of log(p); coordinate norms are exact rationals.
    p = 3
    for a in (1, 10, 100):
        norms = Fraction(1, p**a), Fraction(p**a)
        assert prod(norms) == 1
        assert min(norms) ** 4 == Fraction(1, p ** (4*a))
        first = (a, a, -2*a)
        second = (a, 0, -a)
        assert sum(first) == sum(second) == 0 and max(first) == max(second)
        assert max(map(sum, combinations(first, 2))) == 2*a
        assert max(map(sum, combinations(second, 2))) == a


def chain_example():
    p, a = 5, 7
    first = (1, p**a)
    second = (p**a, 1)
    composite = tuple(x * y for x, y in zip(first, second))
    assert min(map(lambda x: valuation(x, p), first)) == 0
    assert min(map(lambda x: valuation(x, p), second)) == 0
    assert min(map(lambda x: valuation(x, p), composite)) == a
    assert valuation(prod(composite), p) == valuation(prod(first), p) + valuation(prod(second), p)


if __name__ == "__main__":
    bombieri_parameters()
    multinomial_indices()
    slope_examples()
    chain_example()
    print("Exact Bombieri parameters, multinomial indices, slope and chain examples verified.")
