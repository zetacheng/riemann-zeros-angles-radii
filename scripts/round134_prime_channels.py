#!/usr/bin/env python3
"""Exact scalar, matrix and correspondence controls. No admitted chart is used."""

from collections import Counter
from itertools import product
from math import gcd, prod

COUNTS = Counter()


def check(condition):
    COUNTS["assertions"] += 1
    assert condition


def comp(f, g, m):
    a, b = f
    c, d = g
    return (a * c % m, (a * d + b) % m)


def affine_controls(p, k):
    m = p**k
    all_states = range(m)
    COUNTS["local scalar states"] += m
    samples = all_states if k == 1 else sorted({0, 1, 2, p, m - 2, m - 1})
    maps = list(product(samples, repeat=2))
    for a, b in maps:
        fixed = [x for x in all_states if (a * x + b) % m == x]
        COUNTS["fixed-point evaluations"] += m
        g = gcd(a - 1, m)
        check(len(fixed) == (g if b % g == 0 else 0))
        f = (a, b)
        check((comp(f, f, m) == f) == (a * a % m == a and a * b % m == 0))
        if gcd(a, m) > 1:
            check(len(fixed) == 1)
            for start in all_states:
                x = start
                for _ in range(k):
                    x = (a * x + b) % m
                COUNTS["contraction inputs"] += 1
                check(x == fixed[0])
        else:
            inv = pow(a, -1, m)
            check(comp((inv, -inv * b), f, m) == (1, 0))
    for f, g in product(maps, repeat=2):
        COUNTS["affine ordered pairs"] += 1
        a, b = f
        c, d = g
        delta = ((a - 1) * d - (c - 1) * b) % m
        left, right = comp(f, g, m), comp(g, f, m)
        check((left == right) == (delta == 0))
        for x in (0, 1, m - 1):
            COUNTS["sampled ordering inputs"] += 1
            check((left[0] * x + left[1] - right[0] * x - right[1]) % m == delta)
        if k > 1:
            small = m // p
            reduce = lambda pair: tuple(x % small for x in pair)
            check(reduce(left) == comp(reduce(f), reduce(g), small))


def matrix_ops(m, d):
    def mul(a, b):
        return tuple(sum(a[d * i + z] * b[d * z + j] for z in range(d)) % m
                     for i in range(d) for j in range(d))

    def add(a, b):
        return tuple((i + j) % m for i, j in zip(a, b))

    def scale(c, a):
        return tuple(c * i % m for i in a)

    zero = (0,) * (d * d)
    ident = tuple(int(i == j) % m for i in range(d) for j in range(d))
    return mul, add, scale, zero, ident


def cyclic(p, m, root):
    mul, add, scale, zero, ident = matrix_ops(p, m)
    u = tuple(pow(root, i, p) if i == j else 0 for i in range(m) for j in range(m))
    t = tuple(int(i == (j + 1) % m) for i in range(m) for j in range(m))
    check(mul(u, t) == scale(root, mul(t, u)))
    u_pow = ident
    powers = []
    t_pow = ident
    for r in range(m):
        powers.append(u_pow)
        u_pow = mul(u_pow, u)
        check(mul(u, t_pow) == scale(pow(root, r, p), mul(t_pow, u)))
        t_pow = mul(t_pow, t)
    check(u_pow == t_pow == ident)
    projectors = []
    total = zero
    for j in range(m):
        s = zero
        for r, power in enumerate(powers):
            s = add(s, scale(pow(root, -j * r, p), power))
        e = scale(pow(m, -1, p), s)
        projectors.append(e)
        total = add(total, e)
    check(total == ident)
    for i, j in product(range(m), repeat=2):
        COUNTS["cyclic projector pairs"] += 1
        check(mul(projectors[i], projectors[j]) == (projectors[i] if i == j else zero))
    for i in range(m):
        check(mul(t, projectors[i]) == mul(projectors[(i + 1) % m], t))


def split_and_synthesis(p, k):
    m = p**k
    mul, add, scale, zero, i = matrix_ops(m, 2)
    u, t = (1, 0, 0, m - 1), (0, 1, 1, 0)
    w = mul(u, t)
    ops = (i, u, t, w)
    formulas = ((i, u, t, w), (u, i, w, t),
                (t, scale(-1, w), i, scale(-1, u)),
                (w, scale(-1, t), u, scale(-1, i)))
    for x, y in product(range(4), repeat=2):
        COUNTS["split table products"] += 1
        check(mul(ops[x], ops[y]) == formulas[x][y])
    plus = scale(pow(2, -1, m), add(i, u))
    minus = scale(pow(2, -1, m), add(i, scale(-1, u)))
    check(mul(plus, plus) == plus and mul(minus, minus) == minus)
    check(mul(plus, minus) == zero and add(plus, minus) == i)
    check(mul(t, plus) == mul(minus, t))
    for r in range(k + 1):
        d = p**r
        dil = ((1 + d) % m, 0, 0, 1)
        words = (i, t, dil, mul(t, t), mul(t, dil), mul(dil, t), mul(dil, dil))
        for a, b in product(words, repeat=2):
            COUNTS["synthesis word pairs"] += 1
            response = add(mul(a, b), scale(-1, mul(b, a)))
            check(all(x % d == 0 for x in response))
        response = add(mul(dil, t), scale(-1, mul(t, dil)))
        sliced = mul(plus, mul(response, minus))
        check(sliced == (0, d % m, 0, 0))
        generated = {scale(a, sliced)[1] for a in range(m)}
        COUNTS["synthesis coefficients"] += m
        check(generated == set(range(0, m, d)))


def response_invariants(p, k):
    m = p**k
    mul, add, scale, zero, _ = matrix_ops(m, 2)
    sign = (1, 0, 0, m - 1)
    states = tuple(product(range(m), repeat=2))
    for r, s in sorted({(0, k), (k, k), (1, min(2, k)), (0, 0)}):
        a = (0, p**r % m, p**s % m, 0)
        left, right = mul(a, sign), mul(sign, a)
        comm = add(left, scale(-1, right))
        anti = add(left, right)
        check(anti == zero)
        actual = {((comm[0] * x + comm[1] * y) % m, (comm[2] * x + comm[3] * y) % m)
                  for x, y in states}
        COUNTS["matrix response vector inputs"] += len(states)
        check(len(actual) == p**(2 * k - r - s))
        check((0, 0) in actual)


def prime_product():
    primes = (3, 5, 7)
    previous = None
    for k in (1, 2, 3):
        depths = {p: p**k for p in primes}
        n = prod(depths.values())
        mul, add, scale, zero, ident = matrix_ops(n, 2)
        total = zero
        selectors = []
        for p, m in depths.items():
            q = n // m
            e = q * pow(q, -1, m) % n
            for label in (0, 1):
                selector = (e, 0, 0, 0) if label == 0 else (0, 0, 0, e)
                selectors.append((p, label, selector))
                total = add(total, selector)
        check(total == ident)
        if previous is not None:
            smaller, old = previous
            for (_, _, selector), (_, _, old_selector) in zip(selectors, old):
                check(tuple(x % smaller for x in selector) == old_selector)
        previous = (n, selectors)
        sample = (2, 3, 5, 7)
        for p, a, left in selectors:
            for q, b, right in selectors:
                COUNTS["prime-channel pairs"] += 1
                check(mul(left, right) == (left if (p, a) == (q, b) else zero))
                if p != q:
                    check(mul(left, mul(sample, right)) == zero)
                    candidates = range(depths[q])
                    check([x for x in candidates if depths[p] * x % depths[q] == 0] == [0])
                    COUNTS["additive image candidates"] += len(candidates)
        delta = 3 * 5**2
        check(delta % 3 == 0 and delta % 9 != 0 and delta % 25 == 0
              and delta % 125 != 0 and delta % 7 != 0)


def dyadic_and_reverse():
    for k in (1, 2, 3):
        m = 2**k
        states = list(product(range(m), repeat=2))
        diag_image = set()
        swap_image = set()
        diag_kernel = set()
        swap_kernel = set()
        minus_image = set()
        minus_kernel = set()
        for x, y in states:
            diag_image.add((2 * x % m, 0))
            swap_image.add(((x + y) % m,) * 2)
            minus_image.add(((x - y) % m, (y - x) % m))
            if (x - y) % m == 0:
                minus_kernel.add((x, y))
            if 2 * x % m == 0:
                diag_kernel.add((x, y))
            if (x + y) % m == 0:
                swap_kernel.add((x, y))
        COUNTS["dyadic vector states"] += len(states)
        check(len(diag_image) == m // 2 and len(diag_kernel) == 2 * m)
        check(len(swap_image) == m and len(swap_kernel) == m)
        check(minus_image == swap_kernel and swap_image == minus_kernel)
        check(len(minus_image & swap_image) == 2)
        check((1, 1) in swap_image and all(x % 2 == 0 for x, _ in diag_image))
    for p in (2, 3, 5, 7):
        m = p**2
        fibres = {x: tuple(y for y in range(m) if p * y % m == x) for x in range(m)}
        COUNTS["reverse input-output pairs"] += m**2
        for x, fibre in fibres.items():
            check(len(fibre) == (p if x % p == 0 else 0))
        check(Counter(y % p for y in fibres[0]) == Counter({0: p}))
        check(Counter(y % p for y in fibres[p]) == Counter({1: p}))
    # Same scalar response 2, distinct free-state commutator columns at different inputs.
    m = 7
    f, g = (3, 0), (1, 1)
    left, right = comp(f, g, m), comp(g, f, m)
    check((left[1], right[1]) != ((left[0] + left[1]) % m, (right[0] + right[1]) % m))
    # A unit at modulus 2 is odd, so any affine automorphism pair commutes there.
    check(all(comp(f, g, 2) == comp(g, f, 2)
              for f, g in product(((1, 0), (1, 1)), repeat=2)))


if __name__ == "__main__":
    for prime in (3, 5, 7):
        for depth in (1, 2, 3):
            affine_controls(prime, depth)
            split_and_synthesis(prime, depth)
            response_invariants(prime, depth)
    for arguments in ((3, 2, 2), (5, 4, 2), (7, 3, 2)):
        cyclic(*arguments)
    # A primitive-order element need not be principal over a product ring.
    root = (2, 1)
    check(tuple(x*x % 3 for x in root) == (1, 1) and root != (1, 1))
    check(tuple((1+x) % 3 for x in root) != (0, 0))
    prime_product()
    dyadic_and_reverse()
    for name, count in sorted(COUNTS.items()):
        print(f"{name}: {count}")
    print("Exact controls only. No admitted arithmetic data tested.")
