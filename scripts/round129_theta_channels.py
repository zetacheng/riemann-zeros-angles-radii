#!/usr/bin/env python3
"""Exact CM(-7) logarithmic channels and small algebraic coupling checks."""
from math import factorial

from round128_cm_residuals import (
    A2, F, cm_T, coeff, curve_coefficients, multiplication, residual, scaled, val,
)


def unit_residue(x, p, depth):
    x /= F(p)**depth
    assert x.denominator % p
    return x.numerator * pow(x.denominator, -1, p) % p


def one_curve_channels(p):
    m = p*p-1
    k = p+1
    b = multiplication(p, cm_T(p, 2))
    y, _ = residual(p, scaled(p, b))
    curve = curve_coefficients((k+2*m-2)//2)
    xi = []
    reduced_geometry = []
    for i in range(3):
        n = k+i*m
        geometric = A2**(i*m//4)*curve[(n-2)//2]
        reduced_geometry.append(geometric)
        xi.append(-p*geometric*(-p/b[1])**i/(n*(n-1)))
    lam = (1-p**(k-2))*xi[0]
    power = [lam*coeff(y,k,i) for i in range(3)]
    delta = [1-p**(k+i*m-2) for i in range(3)]
    fg = [a/d for a,d in zip(power,delta)]
    log = [x-f for x,f in zip(xi,fg)]
    published = [x-a for x,a in zip(xi,power)]
    # In the inert proof the unit multiplying varpi^m is -1.
    # Extract the first two V(Y) coefficients from -varpi^m Y^(p+q) V(Y).
    root_power = -F(p)/b[1]
    leading = delta[1]*log[1]/(-root_power)
    next_term = delta[2]*log[2]/(-root_power)-(k+m)*y[1]*leading
    assert all(val(x,p) >= 0 for x in (leading,next_term))
    assert log[0] == 0
    assert all(x == f+l for x,f,l in zip(xi,fg,log))
    assert val(log[1],p) == val(published[1],p)
    assert val(reduced_geometry[1],p) == val(xi[1],p)-1
    return published, fg, log, xi, leading, next_term, y[1]


def check_reconstruction(p, log, fg):
    """Check the actual first two one-curve degrees of the omitted log exponential."""
    k = p+1
    n1 = p*(p+1)
    limit = k+n1
    # A formal scalar c tests this identity without adjoining the scaling root.
    c = F(3, 7)
    a, b = c*fg[0], c*log[1]
    # The next available log degree and 2*n1 are above the cutoff.
    assert limit < k+2*(p*p-1) and limit < 2*n1
    # The first log term at n1 multiplies only the constant and degree k of exp(A)
    # within this cutoff. Check against a direct exponential of A+B.
    combined = {0: F(1)}
    term = {0: F(1)}
    exponent = {k: a, n1: c*(fg[1]+log[1])}
    for power in range(1, limit//k+1):
        next_term = {}
        for i, x in term.items():
            for j, y in exponent.items():
                if i+j <= limit:
                    next_term[i+j] = next_term.get(i+j, F(0))+x*y/power
        term = next_term
        for i, value in term.items():
            combined[i] = combined.get(i, F(0))+value
    assert combined[n1] == c*(fg[1]+log[1])+a**p/F(factorial(p))
    assert combined[limit]-a**(p+1)/F(factorial(p+1))-a*c*fg[1] == a*b


def check_partner(p, length):
    """Independent cyclic labels only, without an admitted datum."""
    terms = {(i,(i+1)%length): 1 for i in range(length)}
    assert len(terms) == length
    vectors = []
    for i,j in terms:
        degree = [0]*length
        degree[i] += p*p
        degree[j] += p
        vectors.append(tuple(degree))
    assert len(set(vectors)) == length
    # A global simultaneous sign fixes every term. A sign on a single
    # endpoint changes exactly the incident edges.
    assert (p*p+p) % 2 == 0 and p*p % 2 == p % 2 == 1


def main():
    expected = {3:[2,1,2],5:[4,1,2],13:[12,1,2],17:[16,2,4],19:[18,1,2]}
    for p, depths in expected.items():
        old,fg,log,xi,v0,v1,y1 = one_curve_channels(p)
        assert [val(x,p) for x in old] == depths
        check_reconstruction(p,log,fg)
        for length in (1,2,4,6):
            check_partner(p,length)
        def residue_mod_p2(value):
            assert value.denominator % p
            return value.numerator * pow(value.denominator, -1, p*p) % (p*p)
        residues = (residue_mod_p2(xi[1]), residue_mod_p2(fg[1]))
        criterion = unit_residue(log[1],p,1)
        assert (criterion == 0) == (val(log[1],p) >= 2)
        assert (residues[0] == residues[1]) == (val(log[1],p) >= 2)
        if p == 17:
            third_left = p*(p+1)*y1*v0
            assert val(third_left,p) == val(v1,p) == 2
            assert val(third_left+v1,p) == 3
        print(f"p={p}: comparison {depths}; FG {[val(x,p) for x in fg]}; "
              f"log {[val(x,p) for x in log]}; V0,V_m {[val(x,p) for x in (v0,v1)]}; "
              f"Xi1,FG1 mod p^2 {residues}; criterion {criterion}", flush=True)
    print("No d=230999 or admitted M3 numerical witness evaluated.")


if __name__ == "__main__":
    main()
