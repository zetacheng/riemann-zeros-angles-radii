"""T1.20 A: higher-order carry cancellation in apolar pairings (exploratory; exact integers).
[P] Exact reduction: with w_j := (pj)!/(p^j j!) (a p-adic unit; w_j = +-Gamma_p(1+pj)),
   <Gamma^m, Gamma^m>_{N=2} = sum_j C(m,j)^2 (pj)! j! (p(m-j))! (m-j)! = (m!)^2 p^m * sum_{j=0}^m w_j w_{m-j},
so the full gain over the minimal terms is g(m) = v_p( sum_j w_j w_{m-j} ) (no Wilson truncation involved).
For general N: g_N(m) = v_p( sum_{|mc|=m} prod_c w_{m_c} ).  Compared with the Kummer count v_p(C(m+N-1, N-1))."""
import sys, os
from math import factorial, comb, prod
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from claude_t1_19_residual_cancellation import vp, compositions, pairing, gamma_pow, comps_vec

def w(j, p): return factorial(p*j) // (p**j * factorial(j))

def g_exact(m, N, p):
    tot = sum(prod(w(x, p) for x in mc) for mc in compositions(m, N))
    return vp(tot, p) if tot else None

if __name__ == "__main__":
    # sanity: the reduction equals the direct pairing valuation gain
    for p in (3, 5):
        for N in (2, 3):
            for m in range(0, 12):
                S, t = pairing(tuple([0]*(2*N)), m, tuple([0]*(2*N)), m, N, p)
                assert vp(S, p) - t == g_exact(m, N, p)
    print("[P]+[K] g_N(m) = v_p(sum prod w) equals the direct pairing gain (p = 3,5; N = 2,3; m < 12)")
    print("Family m = p^L - 1, N = 2 (Kummer carries of m + 1: L):")
    for p in (3, 5, 7):
        Ls = range(1, 6) if p == 3 else range(1, 4)
        out = []
        for L in Ls:
            m = p**L - 1; out.append(f"L={L} (m={m}): gain {g_exact(m, 2, p)}")
        print(f"   p={p}: " + "; ".join(out))
    print("All m, N = 2: gain vs Kummer v_p(m+1); listing every m where they differ:")
    for p in (3, 5, 7):
        lim = {3: 300, 5: 300, 7: 200}[p]
        diff = [(m, g_exact(m, 2, p), vp(m + 1, p)) for m in range(1, lim) if g_exact(m, 2, p) != vp(m + 1, p)]
        print(f"   p={p}, m < {lim}: {len(diff)} differences; first: {diff[:12]}")
    print("N = 3, 4: gain vs v_p(C(m+N-1, N-1)):")
    for p in (3, 5):
        for N in (3, 4):
            diff = [(m, g_exact(m, N, p), vp(comb(m + N - 1, N - 1), p)) for m in range(1, 90 if N == 3 else 50)
                    if g_exact(m, N, p) != vp(comb(m + N - 1, N - 1), p)]
            print(f"   p={p} N={N}: {len(diff)} differences; first: {diff[:10]}")
    print("All checks passed.")

def pairing_gain_distribution(p, k, N):
    from collections import Counter
    A, B = k*p, k; c = Counter()
    for m in range(B + 1):
        for n in range(B + 1):
            if p*m > A or p*n > A: continue
            for beta in comps_vec(A - p*m, B - m, N):
                for nup in comps_vec(A - p*n, B - n, N):
                    S, t = pairing(beta, m, nup, n, N, p)
                    if t is None: continue
                    c["zero" if S == 0 else vp(S, p) - t] += 1
    return dict(sorted(c.items(), key=lambda kv: (isinstance(kv[0], str), kv[0])))

def uniform_minima(p, k, N, M):
    """Uniform (over composite rows) minimum valuations: actual, tropical, plain (exact, with safe pruning)."""
    from fractions import Fraction as Fr
    from claude_t1_composite_inputs import F
    F.p, F.m = p, p*p - 1
    A, B = k*p, k
    vc = F.varpi_pow(p + 1).scale(Fr(1, p)).val(); rho = Fr(1, p*p - 1)
    const_c = vp(factorial(A), p) + vp(factorial(B), p) - 2*rho*(A + B)
    const_l = -rho*(A + B); const_p = vp(factorial(A), p) + vp(factorial(B), p) - rho*(A + B)
    base = {}
    for m in range(B + 1):
        for n in range(B + 1):
            if p*m <= A and p*n <= A: base[(m, n)] = (m + n)*vc - vp(factorial(m), p) - vp(factorial(n), p)
    order = sorted(base, key=lambda mn: base[mn])
    def best(kind):
        b = None
        for mn in order:
            if b is not None and base[mn] >= b: break
            m, n = mn; cand = None
            for beta in comps_vec(A - p*m, B - m, N):
                for nup in comps_vec(A - p*n, B - n, N):
                    S, t = pairing(beta, m, nup, n, N, p)
                    if t is None: continue
                    val = t if kind == "trop" else (vp(S, p) if S else None)
                    if val is not None and (cand is None or val < cand): cand = val
            if cand is not None:
                v = base[mn] + cand; b = v if b is None or v < b else b
        return const_c + b
    alphas = comps_vec(A, B, N)
    Q = {}
    for m in range(B + 1):
        if p*m > A: continue
        Gm = gamma_pow(m, N, p); bq = None
        for a in alphas:
            cand = [vp(cf, p) for g, cf in Gm.items() if all(x <= y for x, y in zip(g, a))]
            if cand:
                v = sum(vp(factorial(x), p) for x in a) + min(cand); bq = v if bq is None or v < bq else bq
        if bq is not None: Q[m] = bq
    Lmin = const_l + min(m*vc - vp(factorial(m), p) + q for m, q in Q.items())
    def R(a):
        bb = None
        for n in range(B + 1):
            if p*n > A: continue
            for g, cf in gamma_pow(n, N, p).items():
                if all(x <= y for x, y in zip(g, a)):
                    v = n*vc - vp(factorial(n), p) + vp(cf, p); bb = v if bb is None or v < bb else bb
        return const_p + bb
    minR = min(R(a) for a in alphas)
    return best("actual"), best("trop"), Lmin + minR

if __name__ == "__main__" and "--pairings" in sys.argv:
    for (p, k, N) in ((3, 2, 2), (3, 5, 2), (3, 8, 2), (5, 4, 2), (3, 4, 3)):
        print(f"   pairing gain distribution p={p} k={k} N={N}: {pairing_gain_distribution(p, k, N)}")
if __name__ == "__main__" and "--uniform" in sys.argv:
    for (p, k) in ((3, 1), (3, 2), (3, 7), (3, 8), (3, 9), (3, 25), (3, 26), (5, 4), (5, 23), (5, 24)):
        a, t, pl = uniform_minima(p, k, 2, 3)
        print(f"   uniform minima p={p} k={k} N=2: actual {a} | tropical {t} | plain {pl}; residual {a - t}, tropical gain {t - pl}")
