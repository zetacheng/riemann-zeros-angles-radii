#!/usr/bin/env python3
"""T1.22 — Source form image and arithmetic admissibility: exact checks.

The pinned source lattice (range_sourceFormOfValues, classAut_eq_bot_of_le_chosenLevel) is
free on the classes of X_0.  The chosen scalings z_w (w | pi) generate a group C' of class
translations; with representatives chosen along C'-orbits they act by permutation, and C'
acts freely on classes (note §2).  Hence, orbitwise,

    (SourceForm, integralSourceForms) = (W, W_O) (x) (C[C'], O[C']),   C' = prod_w Z/(N-1),
    ramified = ker of all norms N_w = sum_i z_w^i.

This script checks, exactly over Z (hence at every prime p, including p | N-1):

  R1  the saturated ramified lattice  M = Q-ker(N_w for all w) cap Z[C']  equals
      I = prod_w (1 - z_w) Z[C']   (all nonzero Smith invariants of prod_w (1 - z_w) are 1);
  R2  rank M = (N-2)^f, so rank M / |C'| = ((N-2)/(N-1))^f >= 1 - f/(N-1)
      (consistency with le_finrank_ramifiedSourceForms);
  R3  evaluation at one class is onto Z (witness prod_w (1 - z_w) delta_x);
  R4  which coordinate sets U of one orbit are jointly surjective, M -> Z^U.

No randomness.  No pinned file is read or modified.
"""
import itertools
import sys

from sympy import Matrix, ZZ, gcd
from sympy.matrices.normalforms import smith_normal_form


def group(n, f):
    return list(itertools.product(range(n), repeat=f))


def mult_matrix(n, f, elems, idx, shift):
    """Matrix of translation by the group element `shift` on Z[C'] (columns = basis e_g)."""
    size = len(elems)
    T = [[0] * size for _ in range(size)]
    for g in elems:
        h = tuple((a + b) % n for a, b in zip(g, shift))
        T[idx[h]][idx[g]] = 1
    return Matrix(T)


def ramifying_matrix(n, f):
    elems = group(n, f)
    idx = {g: i for i, g in enumerate(elems)}
    P = Matrix.eye(len(elems))
    norms = []
    for w in range(f):
        unit = tuple(1 if k == w else 0 for k in range(f))
        Z = mult_matrix(n, f, elems, idx, unit)
        P = (Matrix.eye(len(elems)) - Z) * P
        Nw = Matrix.zeros(len(elems))
        Zi = Matrix.eye(len(elems))
        for _ in range(n):
            Nw += Zi
            Zi = Z * Zi
        norms.append(Nw)
    return elems, idx, P, norms


def nonzero_invariants(A):
    S = smith_normal_form(A, domain=ZZ)
    return [abs(S[i, i]) for i in range(min(S.shape)) if S[i, i] != 0]


def check(n, f, subsets=True):
    elems, idx, P, norms = ramifying_matrix(n, f)
    size = len(elems)
    out = {}
    # image of P lies in the ramified subspace
    out["P in ker N_w"] = all((Nw * P).is_zero_matrix for Nw in norms)
    stacked = Matrix.vstack(*norms)
    rank_ram = size - stacked.rank()
    inv = nonzero_invariants(P)
    out["rank ramified"] = rank_ram
    out["rank I"] = len(inv)
    out["(n-1)^f"] = (n - 1) ** f
    out["R1 index [M:I]"] = 1 if all(d == 1 for d in inv) else inv
    e = idx[tuple([0] * f)]
    out["R3 gcd row e"] = gcd(list(P.row(e)))
    box = [idx[g] for g in elems if all(a <= n - 2 for a in g)]
    sub = P.extract(box, list(range(size)))
    out["R4 box {0..N-3}^f: |B|, onto Z^B"] = (
        len(box), sub.rank() == len(box) and all(d == 1 for d in nonzero_invariants(sub)))
    if subsets and size <= 9:
        # R4: smallest non-surjective coordinate sets and largest surjective ones
        bad_minimal = []
        max_good = 0
        for k in range(1, size + 1):
            for U in itertools.combinations(range(size), k):
                sub = P.extract(list(U), list(range(size)))
                good = sub.rank() == k and all(d == 1 for d in nonzero_invariants(sub))
                if good:
                    max_good = max(max_good, k)
                elif not any(set(B) <= set(U) for B in bad_minimal):
                    bad_minimal.append(U)
        out["R4 max surjective |U|"] = max_good
        out["R4 minimal non-surjective U"] = [[elems[i] for i in U] for U in bad_minimal[:6]]
        out["R4 #minimal non-surjective"] = len(bad_minimal)
    return out


def main():
    cases = [(2, 1), (3, 1), (4, 1), (6, 1), (2, 2), (3, 2), (4, 2), (2, 3)]
    if len(sys.argv) > 1:
        cases = [tuple(map(int, a.split(","))) for a in sys.argv[1:]]
    for n, f in cases:
        res = check(n, f)
        print(f"N-1={n} f={f} |C'|={n**f}")
        for k, v in res.items():
            print(f"   {k}: {v}")


if __name__ == "__main__":
    main()
