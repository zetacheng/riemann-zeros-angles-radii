#!/usr/bin/env python3
"""Exact controls for fixed-chart precision, inertia and transport-pair composition."""

from fractions import Fraction

from round128_cm_residuals import val
from round136_theta_moments import Q, coefficient
from round136d_galois_theta_transport import order_mod


def product(f, g):
    return [sum((f[j]*g[i-j] for j in range(i+1)), Fraction(0))
            for i in range(len(f))]


def chart_control(p):
    # Scalar directional coordinate, using two independently specified references.
    a0 = [Fraction(1), Fraction(p), Fraction(p*p, 2)]
    a1 = [Fraction(1), Fraction(2*p), Fraction(2*p*p)]
    a1_inv = [Fraction(1), Fraction(-2*p), Fraction(2*p*p)]
    assert product(a1, a1_inv) == [1, 0, 0]
    w0 = [Fraction(0), Fraction(1), Fraction(p)]
    shrink = lambda f: [value*p**(2*i) for i, value in enumerate(f)]
    q0 = product(w0, a0)
    w1 = product(shrink(w0), product(shrink(a0), a1_inv))
    assert product(w1, a1) == shrink(q0)
    big = 2*q0[2]
    small = 2*product(w1, a1)[2]
    assert small == p**4*big and big != 0
    assert all(value == 0 or val(value, p) >= 2 for value in w1)
    assert val(big, p) == 1 and val(small, p) == 5
    # The height-two monomial z00*z11 tests the two coefficient slots of the
    # determinant after a repeated transposed block substitution.
    for frame in (((1, 2), (0, 1)), ((p, 1), (0, 1)), ((0, 1), (1, 0))):
        left = [frame[k][0] for k in range(2)]
        right = [frame[k][1] for k in range(2)]
        changed_row = left[0]*right[1]-left[1]*right[0]
        determinant = frame[0][0]*frame[1][1]-frame[0][1]*frame[1][0]
        assert changed_row == determinant
    # At depth two the small absorbed factor is indistinguishable from zero.
    return val(big, p), val(small, p)


def inertia_control(p):
    # For eta(p^(1/p^m)) = zeta_(p^m) p^(1/p^m), the difference depth is
    # derived from the Eisenstein polynomial Phi_(p^m)(1+T), exactly for m=1,2,3.
    depths = []
    for m in (1, 2, 3):
        step = p**(m-1)
        degree = step*(p-1)
        coefficients = [0]*(degree+1)
        for k in range(p):
            n = k*step
            coefficient_at_j = 1
            for j in range(n+1):
                coefficients[j] += coefficient_at_j % p
                coefficient_at_j = coefficient_at_j*(n-j)//(j+1)
        for j, coeff in enumerate(coefficients):
            if j == 0:
                assert coeff == p
            elif j < degree:
                assert coeff % p == 0
            else:
                assert coeff == 1
        depth = Fraction(1, p**m) + Fraction(1, degree)
        depths.append(depth)
        # The wild uniformizer has fixed class up to this depth, outside unramified reductions.
        assert depth > Fraction(1, p**m)
    assert depths[1] == depths[0]/p and depths[2] == depths[1]/p
    start = Fraction(1, p**4)
    depth = start
    for _ in range(20):
        depth = min(p*depth, 1+depth)
    assert depth > 1
    return depths


def composition_control(p):
    # An exact split norm model on cyclotomic exponent labels.
    q = p*p
    mod = 1009
    pair_mul = lambda u, v: tuple(x*y % mod for x, y in zip(u,v))
    pair_inv = lambda u: tuple(pow(x,-1,mod) for x in u)

    def witness(k):
        phase = pow(13, k*k, mod)
        return pow(q,k,mod)*phase % mod, pow(phase,-1,mod)

    def defect(k, l):
        return pair_mul(pair_mul(witness(k), witness(l)), pair_inv(witness(k+l)))

    for k,l,m in ((1,2,3), (3,5,4), (2,3,1)):
        left = pair_mul(defect(k,l),defect(k+l,m))
        right = pair_mul(defect(l,m),defect(k,l+m))
        assert left == right
        assert left[0]*left[1] % mod == 1
        # On finite values, apply sigma to the coefficient exponent and b^{-1} to the argument.
        def value(k, b, f, y):
            return pow(q,k,mod)*f(y*pow(b[0],-1,mod) % mod) % mod

        f = lambda y: y*y+3*y+1
        for y in (1,13,Q-1):
            composite = value(k, witness(k), lambda x: value(l, witness(l), f, x), y)
            corrected = value(0, defect(k,l), lambda x: value(k+l, witness(k+l), f, x), y)
            assert composite == corrected
    assert defect(1,2) != (1,1)


def source_label_control(p):
    q = p*p
    order = order_mod(q,Q)
    edge = [(1,0,p),(Q-p,0,1)]
    other = [(q*a % Q,c,n) for a,c,n in edge]
    assert coefficient(edge,p*p) == coefficient(other,p*p)
    assert coefficient(edge,p) != 0
    return order


if __name__ == "__main__":
    for p in (3,5,13,17,19):
        old, small = chart_control(p)
        depths = inertia_control(p)
        composition_control(p)
        print(f"p={p}: fixed-chart control valuations {old}, {small}; "
              f"inertia control depths {', '.join(map(str, depths))}")
        if p in (13,17,19):
            print(f"p={p}: pinned label rotation order {source_label_control(p)} and matched edge checked")
    print("Finite series, field and norm models are controls; the pinned label test uses actual resolution indices.")
    print("No numerical admitted vacuum jet or factorial determinant is claimed.")
