"""Exact finite controls for T2.2. These matrices are not pinned theta data."""

from itertools import product


def mul(a, b, p):
    x, y, z, w = a
    r, s, t, u = b
    return tuple(v % p for v in (x*r + y*t, x*s + y*u, z*r + w*t, z*s + w*u))


def determinant(a, p):
    x, y, z, w = a
    return (x*w - y*z) % p


def inv(a, p):
    x, y, z, w = a
    d = pow(determinant(a, p), -1, p)
    return tuple(d*v % p for v in (w, -y, -z, x))


def check_level_normalizer(p):
    full = {a for a in product(range(p), repeat=4) if determinant(a, p)}
    mirabolic = {a for a in full if a[2:] == (0, 1)}
    normalizer = {
        a for a in full
        if {mul(mul(a, b, p), inv(a, p), p) for b in mirabolic} == mirabolic
    }
    assert normalizer == {a for a in full if a[2] == 0}
    assert {
        mul((u, 0, 0, u), a, p) for u in range(1, p) for a in mirabolic
    } == normalizer
    assert {
        mul((u, 0, 0, 1), a, p) for u in range(1, p) for a in mirabolic
    } == mirabolic
    # A bordered terminal matrix fixes all matrices supported on the last row.
    for u, a, b in product(range(1, p), range(p), range(p)):
        assert mul((u, 0, 0, 1), (0, 0, a, b), p) == (0, 0, a, b)
    print(f"F_{p}: |GL_2|={len(full)}, |P|={len(mirabolic)}, |N(P)|={len(normalizer)}")


def check_threshold_return(p):
    one = list(product(range(p), repeat=2))
    two = list(product(range(p*p), repeat=2))
    assert all((x + p*y) % p == x for x, y in one)
    failures = [(x, y) for x, y in two if x == 0 and (x + p*y) % (p*p)]
    assert (0, 1) in failures
    print(f"p={p}: mod-p invariance, {len(failures)} forward depth-two failures")


def check_quaternion_corner():
    # Gaussian F_9, which is the mod-3 residue model of the unramified field.
    def fmul(a, b):
        x, y = a
        z, w = b
        return ((x*z - y*w) % 3, (x*w + y*z) % 3)

    def conjugate(a):
        return a[0], -a[1] % 3

    t = (0, 1)
    assert fmul(t, conjugate(t)) == (1, 0)
    assert fmul(t, t) == (2, 0)
    # The lower-left coefficient in the order embedding transforms by t^(-2).
    for b in product(range(3), repeat=2):
        left = fmul(fmul(conjugate(t), conjugate(b)), conjugate(t))
        right = conjugate(fmul(fmul(t, t), b))
        assert left == right
    print("F_9: norm-one square character nontrivial on the quaternion corner")


if __name__ == "__main__":
    for prime in (3, 5, 7):
        check_level_normalizer(prime)
        check_threshold_return(prime)
    check_quaternion_corner()
