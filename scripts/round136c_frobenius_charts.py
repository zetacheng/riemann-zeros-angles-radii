#!/usr/bin/env python3
"""Exact chart and determinant controls, with labelled resolution and geometric inputs."""

from math import comb, factorial

from round129_theta_channels import one_curve_channels, val
from round136_theta_moments import Q, coefficient, trace_controls
from round136b_integral_theta_factor import geometric_factor_control


def digit_sum(n, p):
    total = 0
    while n:
        n, digit = divmod(n, p)
        total += digit
    return total


def finite_field_controls(p):
    # Over F_p, a monic cubic is irreducible exactly when it has no root.
    a, b = next((a, b) for a in range(p) for b in range(1, p)
                if all((x**3+a*x+b) % p for x in range(p)))
    zero, one, root = (0, 0, 0), (1, 0, 0), (0, 1, 0)

    def add(x, y):
        return tuple((u+v) % p for u, v in zip(x,y))

    def mul(x, y):
        coefficients = [0]*5
        for i, u in enumerate(x):
            for j, v in enumerate(y):
                coefficients[i+j] += u*v
        for n in (4,3):
            coefficients[n-2] -= a*coefficients[n]
            coefficients[n-3] -= b*coefficients[n]
        return tuple(c % p for c in coefficients[:3])

    def power(x, n):
        result = one
        while n:
            if n % 2:
                result = mul(result,x)
            x = mul(x,x)
            n //= 2
        return result

    q = p*p
    twisted = power(root,q)
    assert twisted != root
    assert power(twisted,p) == root
    assert power(zero,q) == zero
    # Polynomial comparisons by coefficient expansion, rather than equality of field functions.
    scale = add(root,one)
    for a0, a1 in ((root,one), (twisted,root), (one,zero)):
        for j in range(q+1):
            actual = mul(scale,mul(power(a0,j),power(a1,q-j)))
            actual = tuple(c*(comb(q,j) % p) % p for c in actual)
            expected = (mul(scale,power(a0,q)) if j == q else
                        mul(scale,power(a1,q)) if j == 0 else zero)
            assert actual == expected
    # Two labelled partner rows with cancelling bilinear sums. Apply the twist to each coefficient.
    values = (root,root)
    partners = (one,(p-1,0,0))
    for exponent in (p,q*p):
        null = zero
        for x, y in zip(values,partners):
            null = add(null,mul(power(x,exponent),power(y,1 if exponent == p else q)))
        assert null == zero


def nilpotent_and_integral_controls(p):
    q = p*p
    # Z[t]/(t^q-p), represented at p-adic precision p².
    # This retains v(t)=1/q and t^q=p, unlike a residue field control.
    def monomial(n):
        power, remainder = divmod(n,q)
        return pow(p,power,p*p), remainder
    assert monomial(1) != (0,0) and monomial(q) == (p,0)
    # Any lift of the q-power on this residue sends t into (p), whose qth power is zero.
    assert pow(p,q,p*p) == 0 and p % (p*p) != 0
    for k in range(1,q):
        exact = val(comb(q,k),p)
        assert exact == (digit_sum(k,p)+digit_sum(q-k,p)-1)//(p-1)
        assert exact == (1 if k % p == 0 else 2)
        for w1,w2 in ((0,0),(1,1),(0,1),(2,1)):
            # Factorial-weighted output in the indicated monomial.
            coefficient = comb(q,k)*p**(k*w1+(q-k)*w2)
            assert val(coefficient,p) == exact+k*w1+(q-k)*w2
            assert val(coefficient*factorial(k)*factorial(q-k),p) == p+1+k*w1+(q-k)*w2
    assert val(comb(q,p),p) == 1
    assert val(p**q-p,p) == 1


def determinant_and_precision_controls(p):
    q = p*p
    for n in range(1,4):
        assert val(factorial(q*n),p)-val(factorial(n),p) == (q-1)*n//(p-1)
    # A single column of height q has degree q and block-row degree 1.
    assert q % q == 0 and 1 % q != 0
    # For a repeated height-one column with multiplicity q the actual row is q!.
    source, beta = 2,p
    input_row = beta*factorial(q)
    output_row = factorial(q)*(beta*source)
    assert output_row == input_row*source
    assert val(input_row,p) == p+2
    # Exact one-coordinate necessity on finite product carriers.
    for r, v in ((0,1),(1,0),(1,2),(2,1)):
        for required in range(1,5):
            errors = range(0,p**required,p**min(required,r))
            assert all(p**v * error % p**required == 0 for error in errors) == (v+r >= required)


def labelled_controls(p):
    trace_controls(p)
    assert pow(p,2,Q) != 1
    # The unramified Frobenius permutes labels by multiplication by p².
    original = [(1,0,p),(Q-p,0,1)]
    changed = [(place*p*p % Q,c,k) for place,c,k in original]
    assert coefficient(original,p*p) == coefficient(changed,p*p)
    assert (changed[0][0]*(-p)) % Q == changed[1][0]
    terms = [(1,0,p*p),(Q-1,0,p*p),(1,1,(p-1)//2),(Q-1,1,(p-1)//2)]
    changed = [(place*p*p % Q,c,k) for place,c,k in terms]
    before = [coefficient(terms,p,rotated=b) for b in (False,True)]
    after = [coefficient(changed,p,rotated=b) for b in (False,True)]
    assert before == after and before[0] != before[1]
    print(f"p={p}: unramified label permutation preserves matched edge and unmatched pair {after}")


if __name__ == "__main__":
    for prime in (3,5,13,17,19):
        finite_field_controls(prime)
        nilpotent_and_integral_controls(prime)
        determinant_and_precision_controls(prime)
        _, _, _, xi, _, _, _ = one_curve_channels(prime)
        assert val(xi[0],prime) == 0
        geometric_factor_control(prime)
        print(f"p={prime}: twisted substitution, null equations, lift obstruction, "
              f"sharp depth 1 at ({prime},{prime*prime-prime}), weighted depth {prime+1}, "
              "degree and observation controls passed")
        if prime in (13,17,19):
            labelled_controls(prime)
    print("The geometric factor coefficients are one-curve CM(-7) data.")
    print("The labelled frames are resolution controls; no full admitted destination chart was constructed.")
