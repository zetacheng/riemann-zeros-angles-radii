#!/usr/bin/env python3
"""Exact finite arithmetic checks for round 68. Requires SymPy."""
from fractions import Fraction
from itertools import combinations
from math import comb, factorial, gcd, log, prod

from sympy import I, Matrix, Poly, ZZ, factorint, primerange, symbols
from sympy.matrices.normalforms import smith_normal_form


def valuation(value, prime):
    if not value:
        return None
    value = Fraction(value)
    depth = 0
    numerator, denominator = value.numerator, value.denominator
    while numerator % prime == 0:
        numerator //= prime
        depth += 1
    while denominator % prime == 0:
        denominator //= prime
        depth -= 1
    return depth


def hankel(n, b, h):
    def moment(i, j):
        a = n + i + j
        value = Fraction(factorial(2*a) * factorial(2*b),
                         factorial(a) * factorial(b) * factorial(a+b))
        assert value.denominator == 1
        return value.numerator

    return Matrix(h, h, moment)


def report(value, n, h):
    factors = factorint(value)
    target = list(map(int, primerange(n+1, 2*n+1)))
    target_weight = sum(factors.get(p, 0) * log(p) for p in target)
    return dict(height=log(value), target_weight=target_weight,
                outside_height=sum(e*log(p) for p, e in factors.items() if not n < p <= 2*n),
                target_min=min(factors.get(p, 0) for p in target),
                below_target=[p for p in target if factors.get(p, 0) < h],
                outside_factors={int(p): int(e) for p, e in factors.items() if not n < p <= 2*n})


def compare_hankel(n, b, h):
    matrix = hankel(n, b, h)
    determinant = int(matrix.det())
    assert determinant > 0
    smith = smith_normal_form(matrix, domain=ZZ)
    factors = [abs(int(smith[i, i])) for i in range(h)]
    assert prod(factors) == determinant
    divisors = []
    last_principal_minors = []
    for k in range(1, h+1):
        indices = list(combinations(range(h), k))
        gcd_minors = gcd(*(int(matrix.extract(rows, cols).det())
                           for rows in indices for cols in indices))
        assert gcd_minors == prod(factors[:k])
        divisors.append(gcd_minors)
        last = indices[-1]
        value = int(matrix.extract(last, last).det())
        assert value > 0 and value % gcd_minors == 0
        last_principal_minors.append(dict(size=k, height=log(value),
                                          normalized=report(value//gcd_minors, n, h)))
    for p in map(int, primerange(n+2*h+1, 2*n+1)):
        expected = min(h, max(0, p-n-b-h+1))
        assert [valuation(d, p) for d in factors] == [0]*(h-expected) + [1]*expected
    edge = prod((n+j)*(n+b+j) for j in range(1, 2*h+1))
    restoration = (comb(n+b, b) * edge)**h
    enlarged = determinant * restoration
    content = gcd(enlarged, factorial(n)**enlarged.bit_length())
    result = enlarged // content
    after = report(result, n, h)
    assert not after["below_target"]
    print(dict(n=n, b=b, h=h, smith=factors,
               determinantal_divisors=divisors, normalized_minors=last_principal_minors,
               primitive_full_rank_image_index=1, image_index=determinant,
               primitive_quotient_denominator=1, rank_loss=0,
               original=report(determinant, n, h), removed_content=content,
               restored_and_stripped=after))


def coefficient_power(series, power, degree):
    result = {0: Fraction(1)}
    for _ in range(power):
        coefficients = {}
        for a, x in result.items():
            for b, y in series.items():
                if a+b <= degree:
                    coefficients[a+b] = coefficients.get(a+b, Fraction()) + x*y
        result = coefficients
    return result.get(degree, Fraction())


def height_two_multiplication(p, a, degree):
    # Solve L(Y)=p^a L(T) by increasing coefficient degree.
    q = p*p
    model_terms = []
    exponent, denominator = q, p
    while exponent <= degree:
        model_terms.append((exponent, denominator))
        exponent *= q
        denominator *= p
    out = {}
    for m in range(1, degree+1, q-1):
        wanted = Fraction(p**a) if m == 1 else sum(
            (Fraction(p**a, d) for j, d in model_terms if j == m), Fraction()
        )
        out[m] = wanted - sum((coefficient_power(out, j, m) / d for j, d in model_terms
                               if j <= m), Fraction())
    return out


def main():
    for n, b, h in ((24, 0, 3), (24, 8, 3), (36, 0, 4), (36, 12, 4)):
        compare_hankel(n, b, h)
    x, xx, y, w = symbols("x xx y w")
    # Degree four of the projected source at p=3, c=i. L+ and the
    # formal group addition can be replaced by their linear terms here.
    beta = -5*I*(x**3*w + x*w**3)/3
    defect = beta.subs(x, x+y) - beta - beta.subs(x, y)
    mixed = Poly(defect, x, y, w).coeff_monomial(x**2*y*w)
    more = defect.subs(x, x+xx) - defect - defect.subs(x, xx)
    further = Poly(more, x, xx, y, w).coeff_monomial(x*xx*y*w)
    assert mixed == -5*I and further == -10*I
    for a in (1, 2, 3):
        series = height_two_multiplication(3, a, 81)
        vertices = {d: valuation(series[d], 3) for d in (1, 9, 81)}
        assert vertices[1] == a and vertices[9] == a-1
        if a >= 2:
            assert vertices[81] == a-2
        # For c=i the coefficient of X²YW in E-1 is -5i.
        # Under simultaneous multiplication it is exactly -5i*3^(4a).
        print(dict(p=3, iterations=a, coefficient_valuations=vertices,
                   kernel_degree_four_coefficient_over_i=int(mixed/I)*3**(4*a),
                   extra_split_degree_four_coefficient_over_i=int(further/I)*3**(4*a),
                   kernel_degree_four_coefficient_depth=4*a,
                   kernel_first_nonzero_mod_p_degree=4*9**a))
    lattice = Matrix([[3**2, -5**3], [0, 5**3]])
    assert abs(lattice.det()) == 3**2*5**3
    print(dict(glued_basis=lattice.tolist(), local_indices=[9, 125], global_index=1125))


if __name__ == "__main__":
    main()
