"""T1.20 B: height-2 columns on the minimal admissible chain 2 -> 3 -> 4 (exploratory; exact in Q(varpi)).
Each layer uses the polynomial functor (Lambda^2)^{(x) a} (x) (C)^{(x) b} per place (a columns of height 2, b of height 1),
in the basis of wedge/tensor monomials: entry = product of the column minors det z[I', I] (Cauchy-Binet gives exact
functoriality).  Coupling: forward teeth z_{tau,x}^p z_{g,x} over the coordinates x (partner degree < p, so no
reverse teeth fit).  K[i', (i, nu)] = sum_mu P_{i'i}[mu] mu! varpi^{-|mu|} [z^{mu - nu}] E.
Composite = K_last . (I x K_prev) over the common intermediate basis (outputs of prev = inputs of last).
For each composite row: actual minimum, tropical min_a (L_r(a) + R(a)), plain min L + min R; every cancelling column
is classified by the leading residues of its minimal alpha-terms: 'counting' (all residues equal, count = 0 mod p)
or 'signed' (residues not all equal: determinant signs / mixed units)."""
import sys, os, itertools, time
from fractions import Fraction as Fr
from math import factorial, prod
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from claude_t1_composite_inputs import F

def lead(x):
    """(valuation, index, residue mod p) of the leading term of x in Q(varpi)."""
    best = None
    for i, a in enumerate(x.c):
        if a:
            n, d, v = a.numerator, a.denominator, 0
            while n % F.p == 0: n //= F.p; v += 1
            while d % F.p == 0: d //= F.p; v -= 1
            val = v + Fr(i, F.m)
            if best is None or val < best[0]: best = (val, i, (n * pow(d, -1, F.p)) % F.p)
    return best

def layer(p, n, npr, cols_t, cols_g, reps_only=False):
    """cols_*: list of column heights at tau / g. Variables z[place][b][c], index place*npr*n + b*n + c."""
    NV = 2*npr*n; idx = lambda pl, b, c: pl*npr*n + b*n + c
    def colbasis(h, dim): return list(itertools.combinations(range(dim), h))
    ins = list(itertools.product(*[colbasis(h, n) for h in cols_t + cols_g]))
    outs = list(itertools.product(*[colbasis(h, npr) for h in cols_t + cols_g]))
    if reps_only:
        # rows related by permuting identical columns (same place, same height) have the same multiset of entries
        # (relabel the inputs by the same permutation; E and the minors are symmetric), so keep one per orbit
        groups = {}
        for t, h in enumerate(cols_t + cols_g): groups.setdefault(((t >= len(cols_t)), h), []).append(t)
        def canon(o):
            o = list(o)
            for g in groups.values():
                vals = sorted(o[t] for t in g)
                for t, v in zip(g, vals): o[t] = v
            return tuple(o)
        outs = sorted({canon(o) for o in outs})
    places = [0]*len(cols_t) + [1]*len(cols_g)
    def minor(pl, I2, I):
        if len(I) == 1: m = [0]*NV; m[idx(pl, I2[0], I[0])] = 1; return {tuple(m): 1}
        (r1, r2), (c1, c2) = I2, I
        a = [0]*NV; a[idx(pl, r1, c1)] += 1; a[idx(pl, r2, c2)] += 1
        b = [0]*NV; b[idx(pl, r1, c2)] += 1; b[idx(pl, r2, c1)] += 1
        return {tuple(a): 1, tuple(b): -1}
    def pmul(P, Q):
        R = {}
        for x, u in P.items():
            for y, v in Q.items():
                k = tuple(i + j for i, j in zip(x, y)); R[k] = R.get(k, 0) + u*v
        return {k: v for k, v in R.items() if v}
    capT = sum(cols_t); capG = sum(cols_g)
    def ok(m): return sum(m[:npr*n]) <= capT and sum(m[npr*n:]) <= capG
    teeth = []
    for b in range(npr):
        for c in range(n):
            m = [0]*NV; m[idx(0, b, c)] = p; m[idx(1, b, c)] = 1
            if ok(m): teeth.append(tuple(m))
    cp = F.varpi_pow(p + 1).scale(Fr(1, p))
    E = {tuple([0]*NV): F.const(1)}; term = dict(E); nn = 1
    while term:
        new = {}
        for a_, x in term.items():
            for t in teeth:
                k = tuple(i + j for i, j in zip(a_, t))
                if ok(k): new[k] = new.get(k, F.const(0)) + x*cp
        term = {k: v.scale(Fr(1, nn)) for k, v in new.items() if not v.iszero()}
        for k, v in term.items(): E[k] = E.get(k, F.const(0)) + v
        nn += 1
    D = capT + capG; base = F.varpi_pow(-D)
    K = {}
    for o in outs:
        for i in ins:
            P = {tuple([0]*NV): 1}
            for t, (I2, I) in enumerate(zip(o, i)): P = pmul(P, minor(places[t], I2, I))
            if not P: continue
            acc = {}
            for mu, cmu in P.items():
                fm = prod(factorial(x) for x in mu)
                for m, em in E.items():
                    nu = tuple(x - y for x, y in zip(mu, m))
                    if min(nu) < 0: continue
                    acc[nu] = acc.get(nu, F.const(0)) + em.scale(Fr(cmu*fm))
            for nu, x in acc.items():
                if not x.iszero(): K[(o, (i, nu))] = x*base
    return K, outs, ins

def analyse(p, cols_t, cols_g):
    t0 = time.time(); F.p, F.m = p, p*p - 1
    Kp, outp, inp = layer(p, 2, 3, cols_t, cols_g)
    Kl, outl, inl = layer(p, 3, 4, cols_t, cols_g, reps_only=True)
    print(f"      (layers built in {time.time()-t0:.0f}s; last-layer rows reduced to {len(outl)} orbit representatives)", flush=True)
    assert set(outp) == set(inl)
    R = {}
    for (a, c), x in Kp.items(): R[a] = min(R.get(a, x.val()), x.val())
    L = {}
    for (r, (a, nu)), x in Kl.items(): L[(r, a)] = min(L.get((r, a), x.val()), x.val())
    prow = {}
    for (a, c), x in Kp.items(): prow.setdefault(a, []).append((c, x))
    blocks = {}
    for (r, (a, nu)), x in Kl.items(): blocks.setdefault((r, nu), []).append((a, x))
    comp = {}; cls = {"counting": 0, "signed": 0, "exact zero": 0}; mins = {}; colinfo = {}
    for (r, nu), lst in blocks.items():
        acc = {}; terms = {}
        for a, x in lst:
            for c, y in prow.get(a, []):
                z = x*y; acc[c] = acc.get(c, F.const(0)) + z; terms.setdefault(c, []).append(z)
        for c, z in acc.items():
            ev = z.val() if not z.iszero() else None
            T = min(t.val() for t in terms[c])
            if ev is not None: comp[r] = min(comp.get(r, ev), ev)
            if ev is None or ev > T:
                ls = [lead(t) for t in terms[c] if t.val() == T]
                key = "exact zero" if ev is None else ("signed" if len({l[2] for l in ls}) > 1 else "counting")
                cls[key] += 1
                colinfo.setdefault(r, []).append((T, key))
    minR = min(R.values()); tot = {"actual": 0, "trop": 0, "plain": 0}; resid = []
    for r in outl:
        if r not in comp: continue
        Lr = {a: L[(r, a)] for a in inl if (r, a) in L}
        tr = min(Lr[a] + R[a] for a in Lr if a in R); pl = min(Lr.values()) + minR
        assert comp[r] >= tr >= pl
        tot["actual"] += comp[r]; tot["trop"] += tr; tot["plain"] += pl; resid.append(comp[r] - tr)
    rel = {"counting": 0, "signed": 0, "exact zero": 0}
    for r in comp:
        for (T, key) in colinfo.get(r, []):
            if T < comp[r]: rel[key] += 1          # columns that must cancel for row r to reach its minimum
    um = (min(comp.values()), min(min(L[(r, a)] + R[a] for a in inl if (r, a) in L and a in R) for r in comp),
          min(min(L[(r, a)] for a in inl if (r, a) in L) for r in comp) + minR)
    print(f"   p={p} tau columns {cols_t}, g columns {cols_g}: composite rows {len(comp)}; sums actual {tot['actual']} | "
          f"tropical {tot['trop']} | plain {tot['plain']}; residual per row max {max(resid)}; rows with residual > 0: "
          f"{sum(1 for x in resid if x > 0)}; uniform actual/trop/plain {um[0]}/{um[1]}/{um[2]}; cancelling columns {cls}; "
          f"of which below the row minimum {rel} "
          f"({time.time()-t0:.0f}s)")

if __name__ == "__main__":
    print("B. Height-2 columns on the chain 2 -> 3 -> 4:")
    cases = {"a": (3, [2, 2, 2], [1]), "b": (3, [2, 2, 2], [2]), "c": (3, [2, 2, 2], [1, 1]), "d": (3, [2, 2, 2, 1], [1])}
    for key in (sys.argv[1:] or cases):
        if key in cases: analyse(*cases[key])
    print("All checks passed.")

def plucker_check(trials=200, seed=20261208):
    """[P]+[K] Frobenius pairing matrix of two 2-frames: G_ij = sum_c u_ic^p v_jc. Cauchy-Binet gives exactly
    det G = sum_{c<c'} det(u^(p))_{cc'} det(v)_{cc'}, and det(u^(p))_S = det(u_S)^p (mod p), so
    det G = sum_{c<c'} Pl(u)_{cc'}^p Pl(v)_{cc'} (mod p): a common invariant in Plucker coordinates.
    The trace tr(X G^T), which is what the coupling restricts to, is NOT a function of the Plucker coordinates:
    replacing the u-frame by g.u (g in SL_2, so Pl(u) is fixed) changes it."""
    import random
    rnd = random.Random(seed)
    for p in (3, 5, 7):
        for _ in range(trials):
            N = rnd.choice([3, 4]); u = [[rnd.randrange(-9, 10) for _ in range(N)] for _ in range(2)]
            v = [[rnd.randrange(-9, 10) for _ in range(N)] for _ in range(2)]
            G = [[sum(u[i][c]**p * v[j][c] for c in range(N)) for j in range(2)] for i in range(2)]
            detG = G[0][0]*G[1][1] - G[0][1]*G[1][0]
            pl = lambda w, c, d: w[0][c]*w[1][d] - w[0][d]*w[1][c]
            rhs = sum(pl(u, c, d)**p * pl(v, c, d) for c in range(N) for d in range(c + 1, N))
            assert (detG - rhs) % p == 0
    # obstruction: an SL_2 change of the u-frame fixes Pl(u) but changes the trace coupling
    p = 3; u = [[1, 0, 0], [0, 1, 0]]; v = [[0, 1, 0], [1, 0, 0]]
    g = [[1, 1], [0, 1]]; gu = [[sum(g[i][k]*u[k][c] for k in range(2)) for c in range(3)] for i in range(2)]
    tr = lambda a, b: sum(sum(a[i][c]**p * b[i][c] for c in range(3)) for i in range(2))
    print(f"[P]+[K] det of the Frobenius pairing matrix = sum Pl(u)^p Pl(v) mod p: checked {3*trials} random frames; "
          f"obstruction: SL_2 frame change keeps Pl(u) but moves tr(G) from {tr(u, v)} to {tr(gu, v)}")

if __name__ == "__main__" and sys.argv[1:] == ["plucker"]:
    plucker_check()
