#!/usr/bin/env python3
"""Exact support, packing, and valuation tests for Round 107.

The two-scale examples are proxies, not instances of the full admissible data.
The cancellation polynomial examples use exact rational coefficients.
"""

from dataclasses import dataclass
from fractions import Fraction
from itertools import product
from math import factorial


@dataclass(frozen=True)
class Edge:
    source: int
    partner: int
    exponent: int

    def column(self, places):
        return tuple(self.exponent * (i == self.source) + (i == self.partner)
                     for i in range(places))


def degree(edges, allocation, places):
    result = [0] * places
    for edge, size in zip(edges, allocation, strict=True):
        for i, power in enumerate(edge.column(places)):
            result[i] += power * size
    return tuple(result)


def capacity(edge, bound):
    if edge.source == edge.partner:
        return bound[edge.source] // (edge.exponent + 1)
    return min(bound[edge.source] // edge.exponent, bound[edge.partner])


def feasible(edges, bound):
    boxes = (range(capacity(edge, bound) + 1) for edge in edges)
    return (j for j in product(*boxes)
            if all(a <= b for a, b in zip(degree(edges, j, len(bound)), bound)))


def valuation(x, p):
    if x == 0:
        return None
    x = Fraction(x)

    def integral_valuation(a):
        n = 0
        while a % p == 0:
            a //= p
            n += 1
        return n

    return integral_valuation(x.numerator) - integral_valuation(x.denominator)


def digit_sum(n, p):
    total = 0
    while n:
        n, digit = divmod(n, p)
        total += digit
    return total


def leading_loss(allocation, p):
    return sum(Fraction(j) - Fraction(digit_sum(j, p), p-1) for j in allocation)


def partner_edges(p, q, places, layer):
    power = p**layer
    return tuple(Edge(i, places.index((-power * s) % q), power)
                 for i, s in enumerate(places))


def compare_packing():
    p = 13
    places = (1, 3, 5, 7)
    edges = partner_edges(p, 8, places, 1)
    assert edges == (Edge(0, 1, 13), Edge(1, 0, 13), Edge(2, 3, 13), Edge(3, 2, 13))
    b, x, x1 = 13, 2, 26
    kappa = (b, b, x*b//x1, x*b//x1)
    assert kappa == (13, 13, 1, 1)
    ip = max(sum(j) for j in feasible(edges, kappa))
    lp = sum(Fraction(b, p+1) for b in kappa)
    cover = sum(min(Fraction(kappa[e.source], e.exponent), kappa[e.partner]) for e in edges)
    # The vector u=(1/(p+1),...) certifies the shared LP upper bound.
    # Equal allocations inside each two-cycle attain it.
    assert (ip, lp, cover) == (1, 2, Fraction(28, 13))
    assert degree(edges, (1,1,0,0), 4) == (14,14,0,0)
    for r in (1,2,5):
        big = p*(p+1)*r
        pair = edges[:2]
        assert max(sum(j) for j in feasible(pair,(big,big))) == 2*p*r
        isolated = 2*Fraction(big,p)
        common = 2*Fraction(big,p+1)
        assert isolated-common == 2*r
    print("Two-scale proxy: integer packing, shared LP, independent cover:", ip, lp, cover)

    # Nonuniform profile, assigned as b on a specified set and floor(a/x1) elsewhere.
    b, x, x1 = 26, 2, 52
    a = x*b
    kappa = (b, a//x1, b, a//x1)
    edge = edges[0]
    def ramp(y):
        return max(Fraction(0), Fraction(y,edge.exponent)-kappa[edge.partner])
    assert (ramp(kappa[0]), ramp(a)) == (1,3)
    assert capacity(edge,kappa) == 1
    assert capacity(edge,(27,2,26,1)) == 2
    # Actual inert prime 31 for Q(sqrt(-7)), self-partner in the mod-8 proxy.
    fixed = partner_edges(31,8,places,1)[0]
    assert fixed == Edge(0,0,31)
    assert capacity(fixed,(31,1,1,1)) == 0
    assert list(feasible((fixed,),(32,1,1,1))) == [(0,), (1,)]
    print("Two-scale edge: inverse ramp 1, forward ramp 3. A fixed partner consumes p+1.")


def compare_coefficients():
    # The h=0 inert exponent supplies loss j - s_p(j)/(p-1) after scaling.
    p = 13
    for j in range(0, 2*p**2):
        coefficient_v = Fraction(-(p-2)*j,p-1) - valuation(factorial(j),p)
        assert -coefficient_v == leading_loss((j,),p)
    assert leading_loss((p,),p) - p*leading_loss((1,),p) == 1
    assert valuation(p,p) == 1  # a mixed binomial coefficient in Gamma_e^p

    # Abstract fixed-point example p=3. The first and third layers satisfy T3 = T1^7.
    m1, m3 = Edge(0,0,3), Edge(0,0,27)
    assert degree((m1,m3),(7,0),1) == degree((m1,m3),(0,1),1) == (28,)
    assert [j for j in feasible((m1,m3),(28,)) if degree((m1,m3),j,1)==(28,)] == [(0,1),(7,0)]
    c = Fraction(1,factorial(7))
    for scale,expected in ((-1,None),(2,valuation(c,3)+1),(1,valuation(c,3))):
        # Degree 28 in exp(z^4 + scale*z^28/7!).
        assert valuation(c+scale*c,3) == expected
    # Two equally low summands may give a unit, zero, or higher valuation.
    assert [valuation(1+x,3) for x in (1,-1,2)] == [0,None,1]
    # Distinct copy tags preserve the two terms. The diagonal merges opposite signs.
    distinct = {(4,0): Fraction(1,3), (0,4): Fraction(-1,3)}
    diagonal = sum(distinct.values())
    assert all(valuation(c,3)==-1 for c in distinct.values()) and diagonal==0
    # Residues of possible sixfold choices, independently of any p-adic lift.
    for p, residues in ((3, (1,1,1,0,0,0)), (13, (1,5,0,0,0,0))):
        assert sum(a*a for a in residues) % p == 0
        assert sum(pow(a,p+1,p) for a in residues) % p == 0
    print("Toric fibre, Legendre digit correction, and cancellation checks passed.")


if __name__ == "__main__":
    compare_packing()
    compare_coefficients()
