"""Exact Round 124 checks. M2 evaluates derived formulas, not M3 jets."""
from fractions import Fraction
from itertools import product
from math import factorial, isqrt


def digits(n, p, width):
    out = []
    for _ in range(width):
        n, d = divmod(n, p)
        out.append(d)
    return tuple(out)


def combine(columns, p):
    out, carry = [], 0
    for entry in columns:
        carry, digit = divmod(carry + entry, p)
        out.append(digit)
    return tuple(out)


def multiply(a, b, p):
    return combine((sum(a[i] * b[j - i] for i in range(j + 1)) for j in range(len(a))), p)


def valuation(n, p):
    """Exact for n != 0 by division until the first nonzero remainder."""
    assert n != 0
    exponent = 0
    while n % p == 0:
        n //= p
        exponent += 1
    assert n % p
    return exponent


def gear_checks(p):
    for a, b in product(range(-2 * p, 2 * p + 1), repeat=2):
        first, second = digits(a, p, 4), digits(b, p, 4)
        assert combine((x + y for x, y in zip(first, second)), p) == digits(a + b, p, 4)
        assert combine((x - y for x, y in zip(first, second)), p) == digits(a - b, p, 4)
        assert multiply(first, second, p) == digits(a * b, p, 4)
        assert (0, *first[:-1]) == digits(p * a, p, 4)
        for k in range(5):
            assert (first[:k] == second[:k]) == ((a - b) % (p**k) == 0)
        differing = next((j for j in range(4) if first[j] != second[j]), 4)
        expected = 4 if a == b else min(4, valuation(a - b, p))
        assert differing == expected
    terms = (p**2, -(1 + p**3) * p**2, p**4)
    columns = zip(*(digits(x, p, 7) for x in terms))
    assert combine(map(sum, columns), p) == digits(sum(terms), p, 7)
    least = min(valuation(x, p) for x in terms)
    assert all(x % (p**least) == 0 for x in terms)
    scaled_sum = sum(x // (p**least) for x in terms)
    assert valuation(scaled_sum, p) == 2 and scaled_sum // (p*p) % p == 1


def unramified_checks(p):
    """Finite quotient of Z_p[u]/(u²-d), with d nonsquare modulo p."""
    d = next(n for n in range(2, p) if pow(n, (p - 1) // 2, p) == p - 1)
    precision = 3
    modulus = p**precision

    def mul(x, y):
        return ((x[0] * y[0] + d*x[1]*y[1]) % modulus,
                (x[0]*y[1] + x[1]*y[0]) % modulus)

    def power(x, n):
        result = (1, 0)
        while n:
            if n % 2:
                result = mul(result, x)
            x = mul(x, x)
            n //= 2
        return result

    def sigma(x):
        return x[0], (-x[1]) % modulus

    def teich(a):
        x = a
        for _ in range(precision):
            x = power(x, p*p)
        assert power(x, p*p) == x
        assert tuple(v % p for v in x) == a
        return x

    lifted_digits = [(1, 1), (2 % p, 1), (0, 1)]
    value = [0, 0]
    transformed = [0, 0]
    for j, digit in enumerate(lifted_digits):
        lift = teich(digit)
        frobenius_digit = (digit[0], -digit[1] % p)
        assert sigma(lift) == teich(frobenius_digit)
        for i, (v, w) in enumerate(zip(lift, teich(frobenius_digit))):
            value[i] = (value[i] + (p**j)*v) % modulus
            transformed[i] = (transformed[i] + (p**j)*w) % modulus
    assert sigma(tuple(value)) == tuple(transformed)
    assert (power((1 + p, 0), p)[0] - 1) % (p*p) == 0
    assert sigma((1 + p, 0))[0] % (p*p) != 1
    assert (2 % p) != 0  # Trace of the unit 1.


def pairing_checks(p):
    # M1: (AC-BD) T^a, equal factorial weights a!, signed determinant terms.
    a = p + 1
    weight = factorial(a)
    for b, depth in ((2, 0), (1 + p, 1), (1 + p**3, 3)):
        assert min(valuation(weight, p), valuation(-b*weight, p)) == 1
        total = (1 - b) * weight
        assert valuation(total, p) == 1 + depth
        assert (1 - b) % (p**depth) == 0
        assert (1 - b) % (p**(depth + 1)) != 0

    # M1 permutations on an even partner orbit. These signed data either
    # anti-match under the one-step shift or fail at the affected residues.
    permutation = (1, 2, 3, 0)
    for terms, compatible in (((1, -1, 1, -1), True), ((1, -1, 1, -2), False)):
        paired = [terms[i] + terms[j] for i, j in enumerate(permutation)]
        assert all(t % p == 0 for t in paired) == compatible
        assert (sum(terms) % p == 0) == compatible

    # M1 ramified proxy pi^(p-1)=p, exact distinct exponent classes modulo p-1.
    # Using W=1+p*X^(p+1) and E=pi*X^(p+1), replacement can lose exactness.
    base = valuation(factorial(p + 1), p)
    delta = Fraction(1, p - 1)
    w_val, err_val = base + 1, base + delta
    exact = min(w_val, err_val)  # Unequal fractional parts rule out cancellation.
    assert exact == err_val < w_val
    # In a second ramified example pi²=p, multiplication shifts two positions.
    # For p^r + pi*p^s the two summands again have distinct valuation classes.
    r, s = 2, 1
    assert min(Fraction(r), Fraction(s) + Fraction(1, 2)) == Fraction(3, 2)


def m2_small():
    """Instantiate the pre-registered source parameters and exact degree-2 formula."""
    p, q0 = 13, 18480

    def prime(d):
        return d >= 2 and all(d % x for x in range(2, isqrt(d) + 1))

    d = q0//2 - 1
    while d % p != 2 or not prime(d):
        d += q0
    assert prime(d) and d % q0 == 9239
    assert pow((-d) % p, (p - 1)//2, p) == p - 1
    q1 = q0 * 3**5  # towerDeg at s=0
    assert q1 > p + 1 and q1 % p and q1 % 16 == 0
    assert [k for k in range(1, 5) if pow(-p, k, 16) == 1] == [4]
    # a=0, g=I, L=pI. Hence m=2 and each nonzero term has valuation 2+2rho.
    lam = 2 + Fraction(2, p*p - 1)
    for b in (2, 1 + p):
        normalized = (1, -b)
        assert all(valuation(t, p) == 0 for t in normalized)
        gain = valuation(sum(normalized), p)
        assert gain == b // p
        print(f"M2 p={p}, q0={q0}, d={d}, q1={q1}: b={b}, "
              f"term minimum={lam}, paired valuation={lam + gain}, "
              f"normalized sum mod p^{gain + 1}={sum(normalized) % p**(gain + 1)}")


if __name__ == "__main__":
    assert digits(12, 3, 3) == (0, 1, 1)
    assert digits(3, 3, 3) == (0, 1, 0)
    assert digits(9, 3, 3) == (0, 0, 1)
    for prime in (3, 5, 13, 17, 19, 23):
        gear_checks(prime)
        unramified_checks(prime)
        pairing_checks(prime)
        print(f"p={prime}: M0/M1 exact identities passed")
    m2_small()
