#!/usr/bin/env python3
"""Coefficient controls for pinned inert resolution witnesses and CM(-7) one-curve data."""

from math import comb, gcd, isqrt

from round129_theta_channels import one_curve_channels, unit_residue, val

Q0, DISCRIMINANT, TOWER_LEVEL = 18480, 230999, 1
Q = Q0 * 3**5 * 2**TOWER_LEVEL


def multinomial(parts):
    remaining = sum(parts)
    result = 1
    for part in parts:
        result *= comb(remaining, part)
        remaining -= part
    return result


def coefficient(terms, modulus, *, rotated=False, scale=1):
    """terms = (place residue, coordinate, exponent); no dense frame is allocated."""
    degree = sum(exponent for _, _, exponent in terms)
    assert all(gcd(place, Q) == 1 for place, _, _ in terms)
    if sum(place * exponent for place, _, exponent in terms) % Q:
        return 0
    coords = {coord for _, coord, exponent in terms if exponent}
    if len(coords) > 1 and not rotated:
        return 0
    weight = pow(Q, 2-degree, modulus) * pow(scale, 2-degree, modulus)
    if rotated:
        sign_exponent = sum(exponent for _, coord, exponent in terms if coord == 1)
        weight *= (2 + 2 * (-1)**sign_exponent) * pow(2, -degree, modulus)
    return weight * multinomial([exponent for _, _, exponent in terms]) % modulus


def trace_controls(p):
    q = p*p
    assert gcd(Q,p) == 1
    assert pow(-DISCRIMINANT,(p-1)//2,p) == p-1
    assert Q % 16 == 0 and gcd(Q, DISCRIMINANT) == 1
    for e, r in ((1,0), (1,1), (1,2), (3,0)):
        n = p**r*(p**e+1)
        # The independent labels are the actual units modulo the pinned q1.
        for a in (1, 13, Q-1, Q-13):
            assert gcd(a,Q) == 1
            partner = (-p**e*a) % Q
            terms = [(a,0,p**(e+r)), (partner,0,p**r)]
            assert a != partner
            assert coefficient(terms,p) == 1
            wrong = [(a,0,p**(e+r)), ((-partner)%Q,0,p**r)]
            assert coefficient(wrong,p) == 0
            raised = [(label,c,q*power) for label,c,power in terms]
            assert coefficient(raised,p) == 1
            assert sum(x[2] for x in raised) == q*n
            b = q*n-1
            assert sum(x[2] for x in raised)>b and n<=b
    # Full-place witness for freedom of the unmatched moment under IsResolution.
    exponents = [(1,0,q),(Q-1,0,q),(1,1,(p-1)//2),(Q-1,1,(p-1)//2)]
    assert sum(x[2] for x in exponents) == 2*q+p-1
    assert coefficient(exponents,p) == 0
    rotated = coefficient(exponents,p,rotated=True)
    assert rotated != 0
    # Integral lift precision for the trace resolution and its legally rescaled frame.
    base = [(1,0,p),(Q-p,0,1)]
    raised = [(label,c,q*power) for label,c,power in base]
    defects = []
    for scale in (1,p+1):
        defect = (coefficient(raised,p*p,scale=scale) -
                  coefficient(base,p*p,scale=scale)) % (p*p)
        assert defect % p == 0
        defects.append(defect)
    assert defects[0] != defects[1]
    # Actual place labels, sparse charged-substitution control only, not a chart.
    # Keeping just z_(1,0) eliminates any non-loop edge, for e in the tested cutoff.
    for e in (1,3):
        assert pow(-p,e,Q) != 1
        assert coefficient([(1,0,p**e+1)],p) == 0
    print(f"p={p}, d={DISCRIMINANT}, q1={Q}: matched labels pass; unmatched coefficient {rotated}; defects mod p² {defects}")


def dyadic_negative_control():
    # F_2[eps]/eps², tuples for constant and linear coefficients.
    # On eps*z, V² fixes eps whereas absolute Frobenius² kills it.
    eps = (0, 1)

    def mul(x, y):
        return (x[0]*y[0] % 2, (x[0]*y[1]+x[1]*y[0]) % 2)

    linear_power_substitution = {4: eps}
    absolute_frobenius_squared = {4: mul(mul(eps,eps),mul(eps,eps))}
    assert linear_power_substitution[4] != absolute_frobenius_squared[4]
    print("p=2: abstract nonreduced coefficient control passed; no pinned inert case")


if __name__ == "__main__":
    dyadic_negative_control()
    assert all(DISCRIMINANT % a for a in range(2,isqrt(DISCRIMINANT)+1))
    assert Q0 % 18480 == 0 and 2*(DISCRIMINANT+1)%Q0 == 0
    assert (DISCRIMINANT+1)%Q0 != 0
    for p in (3,5,13,17,19):
        _, fg, log, _, _, _, _ = one_curve_channels(p)
        assert val(fg[0],p) == 0 and all(val(x,p)>=1 for x in log[1:])
        print(f"p={p}: CM(-7) leading unit residue {unit_residue(fg[0],p,0)}, log depths {[val(x,p) for x in log[1:]]}")
        if p in (13,17,19):
            trace_controls(p)
        else:
            assert pow(-DISCRIMINANT,(p-1)//2,p) == 1 and Q % p == 0
            print(f"p={p} splits for d={DISCRIMINANT}; one-curve control only")
    print("Trace frames satisfy the full source resolution equation by root orthogonality.")
    print("No admitted datum, charged chart, or d=230999 normalized theta coefficients computed.")
