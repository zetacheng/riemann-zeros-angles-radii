"""Exact pinned parameter/order tests and separate finite-field covariance controls."""
from math import gcd, isqrt
from fractions import Fraction

Q0 = 18480
PRIMES = (13, 17, 19, 479, 5519, 10559, 10799, 12239, 14159, 17519, 18959)


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def log_floor(n, base):
    exponent = 0
    while n >= base:
        n //= base
        exponent += 1
    return exponent


def orbit(g, modulus):
    assert gcd(g, modulus) == 1
    values, x = {1: 0}, g % modulus
    while x != 1:
        assert x not in values
        values[x] = len(values)
        x = x * g % modulus
    return values


def pinned_rows(d, s, primes):
    assert prime(d) and d % Q0 == Q0 // 2 - 1
    q1 = Q0 * 3 ** (log_floor(s, 3) + 5) * 2**s
    assert gcd(q1, d) == 1
    print(f"d={d} s={s} q0={Q0} q1={q1} |Phi|={(q1 // Q0) * sum(gcd(a, Q0) == 1 for a in range(Q0))}")
    print("p chi radius o0 o1 rel_order collision_label step_order rel_exponent mirror_local p_gear_local")
    results = {}
    for p in primes:
        assert prime(p) and gcd(p, q1 * d) == 1
        symbol = -1 if pow(-d, (p - 1) // 2, p) == p - 1 else 1
        assert pow(p, (d - 1) // 2, d) == symbol % d
        gear0, gear1 = orbit(-p, Q0), orbit(-p, q1)
        p_orbit, relative = orbit(p, q1), orbit(p * p, q1)
        o0, o1 = len(gear0), len(gear1)
        mirror = p_orbit.get(-1 % q1)
        odd_mirror = mirror is not None and mirror % 2 == 1
        assert odd_mirror == (o1 % 2 == 1)
        assert ((-p) % q1 in relative) == odd_mirror
        for e in (1, 3, 5, o0 if o0 % 2 else 1):
            assert ((-pow(p, e, q1)) % q1 in relative) == odd_mirror
        label = pow(-p, o0, q1) if o0 % 2 else None
        step_order = o1 // gcd(o1, o0) if label is not None else None
        if label is not None:
            assert label % Q0 == 1 and len(orbit(label, q1)) == step_order
            assert (step_order % 2 == 1) == (label in relative)
        radius = Fraction(1, p*p - 1) if symbol == -1 else "-"
        print(p, symbol, radius, o0, o1, len(relative), label, step_order,
              relative.get(label), -1 % q1 in relative, p % q1 in relative)
        results[p] = symbol, o0, o1, relative.get(label)
    return results


def finite_field_control():
    """F_9 = F_3[w]/(w^2+1). Verify an orbit constraint with rank two over F_9."""
    k = [(a, b) for a in range(3) for b in range(3)]
    one, zero, w = (1, 0), (0, 0), (0, 1)

    def add(x, y):
        return ((x[0] + y[0]) % 3, (x[1] + y[1]) % 3)

    def mul(x, y):
        return ((x[0]*y[0] - x[1]*y[1]) % 3, (x[0]*y[1] + x[1]*y[0]) % 3)

    def sigma(x):
        ans = (x[0], -x[1] % 3)
        assert ans == mul(x, mul(x, x))
        return ans

    # The transported pair is the swapped conjugate pair. T^2=1 on the entire rank-two space.
    def transport(pair):
        return sigma(pair[1]), sigma(pair[0])

    for x in k:
        for y in k:
            assert transport(transport((x, y))) == (x, y)
    fixed = [(x, sigma(x)) for x in k]
    assert all(transport(pair) == pair for pair in fixed)
    assert add(sigma(w), mul((2, 0), w)) != zero  # minor of (1,1) and (w,sigma(w))
    assert transport((w, w)) != (w, w)  # multiply the fixed vector (1,1) by w
    u0 = w
    u1 = next(x for x in k if mul(x, sigma(u0)) == one)
    assert mul(u1, u0) != one
    for x in k:
        assert mul(u1, sigma(mul(u0, sigma(x)))) == mul(mul(u1, sigma(u0)), x) == x
    print("F9 controls: 81 pairs, 9 fixed graph points, rank-two minor, scalar and twisted-unit tests")


def separated_projection_control():
    """Check integral splitting at unequal depths in Z/81, as an algebra control."""
    modulus = 81
    inv_two = pow(2, -1, modulus)
    box = {(3*a, 9*b) for a in range(27) for b in range(9)}
    span = {(3*(x + y) % modulus, 9*(x - y) % modulus)
            for x in range(modulus) for y in range(modulus)}
    assert span == box
    for a, b in box:
        flipped = a, -b % modulus
        even = tuple((x + y)*inv_two % modulus for x, y in zip((a, b), flipped))
        odd = tuple((x - y)*inv_two % modulus for x, y in zip((a, b), flipped))
        assert even == (a, 0) and odd == (0, b)
    assert ((3, 0) in span and (0, 9) in span)
    print(f"Parity projection control: {len(box)} pairs at unequal coordinate depths")


def main():
    base = pinned_rows(230999, 1, PRIMES)
    assert all(base[p][0] == -1 and base[p][1] % 2 == 0 for p in (13, 17, 19))
    assert base[10559][:2] == (1, 3)  # excluded: split at d=230999
    assert base[479] == (-1, 15, 1215, 615)
    assert all(base[p][0] == -1 and base[p][3] is None for p in (5519, 10799, 12239, 14159, 18959))
    small = pinned_rows(46199, 0, (10559,))
    assert small[10559][0:2] == (-1, 3) and small[10559][3] is not None
    first = next(d for d in range(Q0 // 2 - 1, 46199 + 1, Q0)
                 if prime(d) and pow(-d, (10559 - 1) // 2, 10559) == 10558)
    assert first == 46199
    pinned_rows(9239, 0, (479,))
    finite_field_control()
    separated_projection_control()


if __name__ == "__main__":
    main()
