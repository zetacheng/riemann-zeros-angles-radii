#!/usr/bin/env python3
"""Exact compensation and reverse-row checks, with explicit source/control boundaries."""

from fractions import Fraction
from math import factorial

from round128_cm_residuals import A2, curve_coefficients
from round129_theta_channels import one_curve_channels, val
from round136_theta_moments import Q, coefficient, trace_controls


def run(p, leading, xi1):
    # Sparse series in z over Q(u), u^(p-1) = p. Monomials are (z-degree, u-degree).
    # Distinct u-powers have distinct fractional valuations, so min gives exact v_p.
    period = p - 1
    depth = Fraction(1, period)
    d = p + 1
    cutoff = 2*d
    one = {(0, 0): Fraction(1)}

    def add(a, b, sign=1):
        result = a.copy()
        for key, value in b.items():
            result[key] = result.get(key, 0) + sign*value
        return {key: value for key, value in result.items() if value}

    def scale(a, scalar):
        return {key: value*scalar for key, value in a.items() if value*scalar}

    def multiply(a, b):
        result = {}
        for (n, i), x in a.items():
            for (m, j), y in b.items():
                if n + m <= cutoff:
                    shift, residue = divmod(i+j, period)
                    key = n+m, residue
                    result[key] = result.get(key, 0) + x*y*p**shift
        return {key: value for key, value in result.items() if value}

    def exp(x):
        assert all(n > 0 for n, _ in x)
        result = power = one
        for j in range(1, cutoff+1):
            power = multiply(power, x)
            if not power:
                break
            result = add(result, scale(power, Fraction(1, factorial(j))))
        return result

    def value(a, n):
        return min((val(x,p)+i*depth for (degree,i),x in a.items() if degree == n),
                   default=float("inf"))

    def coeff(a, n):
        return {(0,i): x for (degree,i),x in a.items() if degree == n}

    def theta_exp(x):
        return exp(multiply({(0, 1): Fraction(1, p)}, x))

    # xi1 is the exact first coefficient of the reviewed CM(-7) exponent.
    # The scalar rescaling experiment is formal and does not supply a datum.
    assert val(xi1,p) == 0
    rescaling = Fraction(p+1)**(2-d)
    e = {(d, 0): xi1}
    e_prime = scale(e, rescaling)
    assert value(add(e, e_prime, -1),d) == 1
    delta = theta_exp(add(e,e_prime,-1))
    assert value(add(delta, one, -1),d) == depth
    assert value(add(theta_exp(scale(add(e,e_prime,-1),p)),one,-1),d) == 1+depth

    for w in ({}, {(1, 0): Fraction(p)}, one, {(0, 0): Fraction(p), (2, 0): Fraction(1)}):
        product = multiply(w,theta_exp(e))
        w_prime = multiply(w,delta)
        assert multiply(w_prime,theta_exp(e_prime)) == product
        k = {(d, 0): Fraction(leading)}
        assert val(xi1-leading,p) >= 1
        assert multiply(w,theta_exp(add(e,k,-1))) == multiply(w_prime,theta_exp(add(e_prime,k,-1)))

    # In degree d<q, transporting 1 with reference E and returning to E
    # multiplies by exp(-c E). The first coefficient is nonintegral.
    assert d < p*p
    assert value(theta_exp(scale(e,-1)),d) == depth-1

    # A charged-style integral control with ordinary coefficient followed by B!.
    # Verify both the convolution row and its exact precision deficit.
    a = theta_exp(scale(e,p))
    w = {(0, 0): Fraction(p), (d, 0): Fraction(1), (cutoff,0): Fraction(2)}
    row = {n: scale(coeff(a,cutoff-n),factorial(cutoff)) for n in range(cutoff+1)}
    output = {}
    for n, ell in row.items():
        output = add(output,multiply(coeff(w,n),ell))
    assert output == scale(coeff(multiply(w,a),cutoff),factorial(cutoff))
    baseline = val(factorial(cutoff),p)
    assert value(row[cutoff],0) == baseline
    assert value(row[d],0) == baseline+depth
    assert all(not row[n] for n in range(cutoff-d+1,cutoff))
    assert value(scale(row[cutoff],p),0) < baseline+1+depth

    # In F_p[eps]/eps^2, (eps*z)^q = 0, variable powering retains eps.
    eps = (0, 1)
    frobenius_eps = (eps[0]**p % p, 0)
    assert frobenius_eps == (0, 0) != eps
    print(f"p={p}: exact compensation depth {depth}, same-reference obstruction {depth-1}, "
          f"factorial row depths {baseline} and {baseline+depth}; twist control passed")


def geometric_factor_control(p):
    # log(W_1) is the negative of the non-flat part of L(varpi*z).
    # L'' is translatedX plus a constant, so its normalization constant
    # does not affect these coefficients. For p=3 use degree 6, otherwise 4.
    n = 6 if p == 3 else 4
    j = (n-2)//2
    assert (n-(p+1)) % (p*p-1) != 0
    rational_part = -curve_coefficients(j)[j]/(n*(n-1))
    # The coefficient is rational_part * a^(j-1) * varpi^n, a² = 63/16.
    depth = val(rational_part,p) + Fraction(j-1,2)*val(A2,p) + Fraction(n,p*p-1)
    expected = Fraction(-1,4) if p == 3 else Fraction(4,p*p-1)
    assert depth == expected
    print(f"p={p}: one-curve CM(-7) non-flat log factor degree {n}, exact depth {depth}")


def trace_compensation_anchor(p):
    trace_controls(p)
    n = p+1
    edge = [(1,0,p), (Q-p,0,1)]
    a = coefficient(edge,p*p)
    b = coefficient(edge,p*p,scale=p+1)
    assert a % p == b % p == 1
    assert (a-b) % (p*p) == p*(n-2) % (p*p) != 0
    print(f"p={p}: labelled exponent-rescaling edge mod p² changes by {(a-b)%(p*p)}")


if __name__ == "__main__":
    for prime in (3,5,13,17,19):
        _, _, _, xi, _, _, _ = one_curve_channels(prime)
        leading = (1-prime**(prime-1))*xi[0]
        assert val(leading,prime) == 0
        run(prime,leading,xi[0])
        geometric_factor_control(prime)
        if prime in (13,17,19):
            trace_compensation_anchor(prime)
    print("CM(-7) exponent coefficients and pinned-place resolution controls used.")
    print("No full level-one integral factor or admitted charged chart was evaluated.")
