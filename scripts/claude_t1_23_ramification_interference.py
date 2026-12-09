#!/usr/bin/env python3
"""T1.23 — Ramification-induced interference: exact elementary-divisor checks.

By the pinned lift equivariance (Kernel.lift_equivariant, G.onHom_scalarFin, pairChar), a
central translation z on X_j passes through every theta lift with a unit character factor
c_j(z) = a_j(z)^{n_{j+1}} b_j(z)^{-n_j}.  On a C'-orbit of classes the ramifying operator
therefore becomes, after the lifts, the twisted operator

    R_C = prod_w (1 - C_w z_w)   on   O[C'] (x) W,    C_w a root of unity.

C_w lies in mu_{N-1} when the chain characters are tame at w (as in the pin).
Theorem I: for C_w in mu_n (n = N-1) every nonzero elementary divisor of R_C is a unit, at
every prime.  So ramification produces exact cancellation (a kernel) and no additional p-adic
divisibility, even when p | n and some eigenvalues 1 - C zeta are non-units.

The checks are done over Z on Z[zeta_d][C'] (rank phi(d) * n^s), which settles all p at once.
Control: C of order d not dividing n produces torsion (genuine interference divisibility).
That case is excluded for tame characters, but it is kept as a counterexample.

Deterministic; no pinned file is read or modified.
"""
import itertools
import sys
from math import gcd

from sympy import Matrix, ZZ, Poly, cyclotomic_poly, symbols, totient, factorint, Rational
from sympy.matrices.normalforms import smith_normal_form

t = symbols("t")


def companion(d):
    """Multiplication by zeta_d on Z[zeta_d] in the basis 1, t, ..., t^{phi-1}."""
    coeffs = Poly(cyclotomic_poly(d, t), t).all_coeffs()[::-1]  # c0..c_phi (monic)
    k = len(coeffs) - 1
    K = Matrix.zeros(k, k)
    for i in range(k - 1):
        K[i + 1, i] = 1
    for i in range(k):
        K[i, k - 1] = -coeffs[i]
    return K


def shift(n):
    P = Matrix.zeros(n, n)
    for g in range(n):
        P[(g + 1) % n, g] = 1
    return P


def kron(*ms):
    out = ms[0]
    for m in ms[1:]:
        out = Matrix(out.shape[0] * m.shape[0], out.shape[1] * m.shape[1],
                     lambda i, j: out[i // m.shape[0], j // m.shape[1]] * m[i % m.shape[0], j % m.shape[1]])
    return out


def invariants(A):
    S = smith_normal_form(A, domain=ZZ)
    nz = [abs(S[i, i]) for i in range(min(S.shape)) if S[i, i] != 0]
    return nz, A.shape[0] - len(nz)


def order(a, d):
    """order of zeta_d^a"""
    return d // gcd(a, d)


def eig_valuations(n, d, k, p):
    """p-adic valuations of eigenvalues 1 - zeta_d^k * zeta_n^i (excluding zero eigenvalues)."""
    L = n * d // gcd(n, d)
    vals = set()
    for i in range(n):
        a = (k * (L // d) + i * (L // n)) % L
        m = order(a, L)
        if m == 1:
            continue
        f = factorint(m)
        if list(f) == [p]:
            e = f[p]
            vals.add(Rational(1, p ** (e - 1) * (p - 1)))
        else:
            vals.add(0)
    return sorted(vals)


def twisted_R(n, s, ds_ks):
    """R_C = prod_w (1 - C_w z_w) on Z[zeta_D] (x) Z[Z/n]^{(x)s}; C_w = zeta_D^{k_w}."""
    D = ds_ks[0]
    K = companion(D)
    e = K.shape[0]
    I_e = Matrix.eye(e)
    P = shift(n)
    I_n = Matrix.eye(n)
    R = Matrix.eye(e * n ** s)
    for w, kw in enumerate(ds_ks[1]):
        factors = [K ** kw] + [P if v == w else I_n for v in range(s)]
        R = (Matrix.eye(e * n ** s) - kron(*factors)) * R
    return R, e


def main():
    print("Theorem I: R_C = 1 - C z on Z[zeta_d][Z/n], C = zeta_d^k in mu_n (d | n)")
    for n in [2, 3, 4, 6, 8, 9, 12]:
        for d in sorted(x for x in range(1, n + 1) if n % x == 0):
            for k in sorted(set([1] if d > 1 else [0])):
                R, e = twisted_R(n, 1, (d, [k]))
                nz, ker = invariants(R)
                ok = all(x == 1 for x in nz)
                ps = sorted(factorint(n))
                ev = {p: [str(v) for v in eig_valuations(n, d, k, p)] for p in ps}
                print(f"  n={n:2d} d={d:2d}: rank={R.shape[0]:3d} kernel={ker} (phi(d)={e})"
                      f"  nonzero invariants all 1: {ok}   eigenvalue p-valuations {ev}")
    print("Theorem I, s = 2 (tensor): R_C = (1 - C1 z1)(1 - C2 z2)")
    for n, d, k1, k2 in [(3, 3, 1, 2), (4, 4, 1, 3), (4, 2, 1, 1), (6, 3, 1, 1), (2, 1, 0, 0)]:
        R, e = twisted_R(n, 2, (d, [k1, k2]))
        nz, ker = invariants(R)
        print(f"  n={n} d={d} k=({k1},{k2}): rank={R.shape[0]} kernel={ker}"
              f"  nonzero invariants all 1: {all(x == 1 for x in nz)}")
    print("Control (excluded by tameness): C of order d not dividing n")
    for n, d in [(3, 2), (2, 3), (4, 3), (3, 4), (5, 2), (2, 5)]:
        R, e = twisted_R(n, 1, (d, [1]))
        nz, ker = invariants(R)
        print(f"  n={n} d={d}: kernel={ker} nonunit invariants={[x for x in nz if x != 1]}")


if __name__ == "__main__":
    main()
