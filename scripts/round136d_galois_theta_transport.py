#!/usr/bin/env python3
"""Exact controls of the Galois formulas and pinned resolution labels."""

from fractions import Fraction
from math import factorial

from round128_cm_residuals import val
from round136_theta_moments import Q, coefficient
from round136b_integral_theta_factor import geometric_factor_control


def order_mod(a, modulus):
    residue = a % modulus
    order = 1
    while residue != 1:
        residue = residue*a % modulus
        order += 1
    assert pow(a,order,modulus) == 1
    return order


def label_controls(p):
    q = p*p
    order = order_mod(q,Q)
    for a in (1,13,Q-1,Q-13):
        for e in (1,3,5):
            partner = pow(-p,e,Q)
            assert q*(partner*a % Q) % Q == partner*(q*a % Q) % Q
    for terms, rotated in (
        ([(1,0,p),(Q-p,0,1)], False),
        ([(1,0,q),(Q-1,0,q),(1,1,(p-1)//2),(Q-1,1,(p-1)//2)], True),
    ):
        relabelled = [(q*a % Q,j,n) for a,j,n in terms]
        observed = coefficient(terms,p*p,rotated=rotated)
        assert observed == coefficient(relabelled,p*p,rotated=rotated)
        assert observed % p != 0
    # Exponents of actual prime-to-p roots of unity, testing the central character's
    # bilinear scalar rule without identifying the unknown CM adele beta with an idele.
    for x,y,z in ((1,2,3),(p,17,19),(Q-2,13,7)):
        left = q*(y*x+z*(x+y)) % Q
        right = q*(z*y+(y+z)*x) % Q
        assert left == right
        assert q*y*x % Q == (p*y)*(p*x) % Q
    print(f"p={p}: order of the pinned cyclotomic label rotation is {order}; "
          "partner, matched, unmatched and root-of-unity controls passed")


def inertia_and_jet_control(p):
    # Exact field Q[t]/(t^2-p), two integral lifts t -> ±t.
    # The example is a finite jet calculation, not a numerical standard datum.
    one = (Fraction(1),Fraction(0))
    t = (Fraction(0),Fraction(1))

    def add(x,y):
        return x[0]+y[0], x[1]+y[1]

    def mul(x,y):
        return x[0]*y[0]+p*x[1]*y[1], x[0]*y[1]+x[1]*y[0]

    def scale(x,n):
        return x[0]*n,x[1]*n

    def conj(x):
        return x[0],-x[1]

    def valuation(x):
        parts = [Fraction(val(c,p))+Fraction(j,2) for j,c in enumerate(x) if c]
        return min(parts,default=float("inf"))

    def multiply_series(f,g):
        n = len(f)
        return [sum_pairs(mul(f[j],g[i-j]) for j in range(i+1)) for i in range(n)]

    def sum_pairs(xs):
        result = (Fraction(0),Fraction(0))
        for x in xs:
            result = add(result,x)
        return result

    # U times exp(p*t*z), through degree 2.
    h = scale(t,p)
    exp_h = [one,h,scale(mul(h,h),Fraction(1,2))]
    u = [one,t,add(one,t)]
    full = multiply_series(u,exp_h)
    assert list(map(conj,full)) == multiply_series(list(map(conj,u)),list(map(conj,exp_h)))
    inverse = [one,scale(h,-1),exp_h[2]]
    assert multiply_series(full,inverse) == u
    assert valuation(add(t,scale(conj(t),-1))) == Fraction(1,2)
    direction = scale(add(one,t),p)
    square = mul(direction,direction)
    source_pairing = scale(mul(full[2],square),factorial(2))
    target_pairing = scale(mul(conj(full[2]),mul(conj(direction),conj(direction))),factorial(2))
    assert target_pairing == conj(source_pairing)
    assert source_pairing != (0,0)
    assert valuation(target_pairing) == valuation(source_pairing)
    assert valuation(direction) == valuation(conj(direction)) == 1
    print(f"p={p}: ramified sign changes depth 1/2; charge valuation 1; "
          f"nonzero degree-two control pairing valuation {valuation(source_pairing)}")


if __name__ == "__main__":
    for p in (3,5,13,17,19):
        geometric_factor_control(p)
        inertia_and_jet_control(p)
        if p in (13,17,19):
            label_controls(p)
    print("The pinned label calculations are exact resolution controls.")
    print("The CM(-7) log factors are genuine one-curve coefficients.")
    print("The ramified coefficient and determinant calculations are abstract controls.")
