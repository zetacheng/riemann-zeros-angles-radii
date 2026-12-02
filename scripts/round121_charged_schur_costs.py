"""Exact ordinary-jet and finite lattice tests for Round 121.

The polynomial substitutions and the two-dimensional lattice are proxies.
The monomial enumeration checks the combinatorics of the pinned ambient edge chart.
"""
from fractions import Fraction
from itertools import product
from math import comb, factorial, prod


def compositions(total, variables):
    if variables == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in compositions(total - first, variables - 1):
            yield (first, *rest)


def multiply(left, right):
    result = [0] * len(left)
    for i, coefficient in enumerate(left):
        for j in range(len(left) - i):
            result[i + j] += coefficient * right[j]
    return result


def substitution_columns(linear, prime, cutoff):
    # q(T) = linear*T + T^p, B(T) = 1+T in a DVR proxy.
    q = [int(i == 1) * linear + int(i == prime) for i in range(cutoff + 1)]
    multiplier = [1, 1] + [0] * (cutoff - 1)
    column = multiplier
    for _ in range(cutoff + 1):
        yield column
        column = multiply(column, q)


def run(prime):
    forward = Fraction(1, prime + 1)
    dual = prime * forward
    cutoff = prime + 2
    orders = range(cutoff + 1)
    triangular_sum = cutoff * (cutoff + 1) // 2
    assert sum(orders) == triangular_sum
    for degree in (1, prime):
        # Uniformizer length in a proxy with v(pi)=1/(p+1).
        columns = list(substitution_columns(prime**degree, prime, cutoff))
        assert all(columns[j][i] == 0 for j in orders for i in range(j))
        assert prod(columns[j][j] for j in orders) == prime ** (degree * triangular_sum)
        for j in orders:
            for i in range(j, cutoff + 1):
                assert factorial(i) % factorial(j) == 0
        # Replace the proxy uniformizer by zero: distinct initial degrees pj.
        surviving = [
            next(i for i, value in enumerate(col) if value % prime)
            for col in columns
            if any(value % prime for value in col)
        ]
        assert surviving == list(range(0, cutoff + 1, prime))
    assert forward * triangular_sum + dual * triangular_sum == triangular_sum

    a, variables, letters = 4, 3, 2
    local = list(compositions(a, variables))
    basis = list(product(local, repeat=letters))
    rank = comb(a + variables - 1, variables - 1) ** letters
    assert len(basis) == rank
    for letter in range(letters):
        for i in range(variables):
            assert sum(beta[letter][i] for beta in basis) == Fraction(rank * a, variables)
    assert sum(Fraction(a) * (forward + dual) for _ in basis) == rank * a
    secondary = [0, 2, 2, 5]
    assert sum(forward * i for i in secondary) == 9 * forward

    # M=(1,0), K=(1,p^s). Both primitive, but det(M,K)=p^s.
    s = 3
    quotient_coordinates = (-prime**s, 1)
    assert quotient_coordinates[0] + prime**s * quotient_coordinates[1] == 0
    assert abs(quotient_coordinates[0]) == prime**s

    # Equal absolute cost does not fix reserve-truncated cost.
    for spectrum, expected in [([0, 6], 2), ([3, 3], 4)]:
        reserve = 2
        assert sum(spectrum) == 6
        truncated = sum(min(s, reserve) for s in spectrum)
        assert truncated == expected
        assert min(sum(spectrum), reserve) <= truncated <= sum(spectrum)

    print(f"p={prime}: M={cutoff}, forward={forward * triangular_sum}, "
          f"dual={dual * triangular_sum}, residual rank={len(surviving)}; checks passed")


if __name__ == "__main__":
    for p in (13, 17, 19, 23):
        run(p)
