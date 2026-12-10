"""T1.19 residual cancellation in the two-layer composite (exploratory; exact).
Model: the rank chain of PR #61/#62 (prev: 2-place Sym^A x Sym^B on Hom(C^1, C^N); last: Hom(C^N, C^M)), A = kp, B = k,
forward teeth (k < p in the PR #62 models; for k >= p the reverse teeth are absent, as in the forward-only toy).
[P] Closed forms (checked against layer_K):
  K_prev[a, nu_p] = A! B! varpi^{-(A+B)} c^n/n! [Gamma^n]_{a - nu_p},
  K_last[r, (a, (rho, beta))] = a! varpi^{-(A+B)} c^m/m! kappa_m(r - rho) [Gamma^m]_{a - beta},
  composite[r, (rho, beta, nu_p)] = A! B! varpi^{-2(A+B)} c^{m+n}/(m! n!) kappa_m(r - rho) S(beta, m; nu_p, n),
  S = <u^beta Gamma^m, u^{nu_p} Gamma^n> = sum_a a! [Gamma^m]_{a-beta} [Gamma^n]_{a-nu_p}  (apolar pairing),
with Gamma(u) = sum_c u_{tau c}^p u_{g c} (N coordinates), X(x) = sum_b x_{tau b}^p x_{g b} (M coordinates),
kappa_m = coefficients of X^m.  Each column has a single (m, n), so the residual cancellation at a column is exactly
v(S) - (min term valuation of S): cancellation inside one apolar pairing of Gamma-powers.
[P] Wilson: (pj)! = (-1)^j p^j j! (mod p^{j + v(j!) + 1}); hence all terms of <Gamma^m, Gamma^m> agree modulo the next
power and <Gamma^m, Gamma^m> = C(m+N-1, N-1) (-1)^m (m!)^2 p^m (mod p^{m + 2v(m!) + 1}): a gain iff p | C(m+N-1, N-1)
(a base-p carry between m and N-1, Kummer)."""
import sys, os, itertools, time
from fractions import Fraction as Fr
from math import factorial, comb, prod
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from claude_t1_composite_inputs import F

def vp(n, p):
    n = abs(n); v = 0
    while n % p == 0: n //= p; v += 1
    return v

def compositions(m, N):
    if N == 1: yield (m,); return
    for i in range(m + 1):
        for rest in compositions(m - i, N - 1): yield (i,) + rest

def gamma_pow(m, N, p):
    """[Gamma^m]: dict exponent (u_tau_0..N-1, u_g_0..N-1) -> multinomial."""
    out = {}
    for mc in compositions(m, N):
        out[tuple(p*x for x in mc) + mc] = factorial(m)//prod(factorial(x) for x in mc)
    return out

def comps_vec(tot_t, tot_g, N):
    return [a + b for a in compositions(tot_t, N) for b in compositions(tot_g, N)]

def pairing(beta, m, nup, n, N, p):
    """S and its minimum term valuation."""
    Gm, Gn = gamma_pow(m, N, p), gamma_pow(n, N, p)
    S, tmin = 0, None
    for g, c in Gm.items():
        a = tuple(x + y for x, y in zip(beta, g))
        g2 = tuple(x - y for x, y in zip(a, nup))
        if min(g2) < 0 or g2 not in Gn: continue
        t = prod(factorial(x) for x in a)*c*Gn[g2]; S += t
        tv = vp(t, p); tmin = tv if tmin is None or tv < tmin else tmin
    return S, tmin


def leading_sum_gain(beta, m, nup, n, N, p):
    """[P] Wilson-Lucas predictor.  For a composition mc of m (nc = mc + delta), write b_c = beta_tau,c + p m_c = b0_c + p b'_c
    (0 <= b0_c < p).  Then each term of S equals +-p^{sum b'_c} m! n! prod b0_c! * Lam(mc) * (1 + O(p)) with the same sign,
    Lam(mc) = prod_c b'_c!/m_c! * (beta_g,c + m_c)!/n_c!.  So S gains over its minimal terms iff the residues of the
    minimal-valuation Lam's sum to 0 mod p."""
    Gm, Gn = gamma_pow(m, N, p), gamma_pow(n, N, p)
    lam = []
    for mc in compositions(m, N):
        g = tuple(p*x for x in mc) + mc
        a = tuple(x + y for x, y in zip(beta, g))
        g2 = tuple(x - y for x, y in zip(a, nup))
        if min(g2) < 0 or g2 not in Gn: continue
        nc = g2[N:]
        L = Fr(1)
        for c in range(N):
            b = a[c]; b1 = b // p
            L *= Fr(factorial(b1), factorial(mc[c])) * Fr(factorial(beta[N + c] + mc[c]), factorial(nc[c]))
        lam.append(L)
    if len(lam) == 0: return None
    vmin = min(vp(x.numerator, p) - vp(x.denominator, p) for x in lam)
    res = 0
    for x in lam:
        if vp(x.numerator, p) - vp(x.denominator, p) == vmin:
            q = x / Fr(p)**vmin
            res = (res + q.numerator * pow(q.denominator, -1, p)) % p
    return res == 0

def verify_predictor(cases):
    tot = agree = gains = 0
    for (p, k, N) in cases:
        A, B = k*p, k
        for m in range(B + 1):
            for n in range(B + 1):
                if p*m > A or p*n > A: continue
                for beta in comps_vec(A - p*m, B - m, N):
                    for nup in comps_vec(A - p*n, B - n, N):
                        S, t = pairing(beta, m, nup, n, N, p)
                        if t is None: continue
                        actual = (S == 0) or vp(S, p) > t
                        pred = leading_sum_gain(beta, m, nup, n, N, p)
                        tot += 1; agree += (pred == actual); gains += actual
    print(f"[P]+[K] Wilson-Lucas leading-sum predictor of pairing gains: {agree}/{tot} pairings agree ({gains} with a gain), "
          f"cases {cases}")
    assert agree == tot

def wilson_check():
    n = 0
    for p in (3, 5, 7):
        for N in (2, 3, 4, 5):
            for m in range(0, 16):
                S, tmin = pairing(tuple([0]*(2*N)), m, tuple([0]*(2*N)), m, N, p)
                assert tmin == m + 2*vp(factorial(m), p)
                gain = vp(S, p) > tmin
                assert gain == (comb(m + N - 1, N - 1) % p == 0), (p, N, m)
                n += 1
    print(f"[P]+[K] <Gamma^m, Gamma^m> gains over its terms iff p | C(m+N-1, N-1): checked {n} cases (p = 3,5,7; N <= 5; m < 16)")

def analyse(p, k, N, M, want_rows_detail=False):
    F.p, F.m = p, p*p - 1
    A, B = k*p, k
    vc = F.varpi_pow(p + 1).scale(Fr(1, p)).val(); rho = Fr(1, p*p - 1)
    # pairing minima per (m, n): actual v(S) and tropical (min term)
    Smin, Tmin = {}, {}
    for m in range(B + 1):
        for n in range(B + 1):
            if p*m > A or p*n > A: continue
            best_s = best_t = None
            for beta in comps_vec(A - p*m, B - m, N):
                for nup in comps_vec(A - p*n, B - n, N):
                    S, t = pairing(beta, m, nup, n, N, p)
                    if t is None: continue
                    if S != 0:
                        vs = vp(S, p); best_s = vs if best_s is None or vs < best_s else best_s
                    best_t = t if best_t is None or t < best_t else best_t
            if best_t is not None: Smin[(m, n)], Tmin[(m, n)] = best_s, best_t
    # X^m coefficients (M coordinates)
    Xp = {m: {tuple(p*x for x in mb) + mb: factorial(m)//prod(factorial(x) for x in mb) for mb in compositions(m, M)} for m in range(B + 1)}
    const_c = vp(factorial(A), p) + vp(factorial(B), p) - 2*rho*(A + B)
    const_l = -rho*(A + B); const_p = vp(factorial(A), p) + vp(factorial(B), p) - rho*(A + B)
    # prev row profile R(a)
    alphas = comps_vec(A, B, N)
    def R(a):
        best = None
        for n in range(B + 1):
            if p*n > A: continue
            for g, c in gamma_pow(n, N, p).items():
                if all(x <= y for x, y in zip(g, a)):
                    v = n*vc - vp(factorial(n), p) + vp(c, p)
                    best = v if best is None or v < best else best
        return const_p + best
    Rv = {a: R(a) for a in alphas}; minR = min(Rv.values())
    Q = {}
    for m in range(B + 1):
        if p*m > A: continue
        best = None
        Gm = gamma_pow(m, N, p)
        for a in alphas:
            cand = [vp(c, p) for g, c in Gm.items() if all(x <= y for x, y in zip(g, a))]
            if cand:
                v = sum(vp(factorial(x), p) for x in a) + min(cand)
                best = v if best is None or v < best else best
        if best is not None: Q[m] = best
    def Lmin_over_alpha(r):
        """min_a L_r(a) = const_l + min_m [m vc - v(m!) + Kmin_m(r) + Q_m], Q_m = min_a [v(a!) + min_{g <= a} v([Gamma^m]_g)]."""
        best = None
        for m, q in Q.items():
            km = kmin(r, m)
            if km is None: continue
            v = const_l + m*vc - vp(factorial(m), p) + km + q
            best = v if best is None or v < best else best
        return best
    def kmin(r, m):
        cand = [vp(c, p) for e, c in Xp[m].items() if all(x <= y for x, y in zip(e, r))]
        return min(cand) if cand else None
    rows = comps_vec(A, B, M)
    tot = {"actual": Fr(0), "trop": Fr(0), "plain": Fr(0)}; per_row = []
    for r in rows:
        act = trop = None
        for (m, n) in Smin:
            km = kmin(r, m)
            if km is None: continue
            base = const_c + (m + n)*vc - vp(factorial(m), p) - vp(factorial(n), p) + km
            if Smin[(m, n)] is not None:
                a_ = base + Smin[(m, n)]; act = a_ if act is None or a_ < act else act
            t_ = base + Tmin[(m, n)]; trop = t_ if trop is None or t_ < trop else trop
        if act is None: continue
        plain = Lmin_over_alpha(r) + minR
        assert act >= trop >= plain, (r, act, trop, plain)
        tot["actual"] += act; tot["trop"] += trop; tot["plain"] += plain
        per_row.append((act - trop, trop - plain, act, trop, plain))
    resid = [x[0] for x in per_row]; tgain = [x[1] for x in per_row]
    unif = (min(x[2] for x in per_row), min(x[3] for x in per_row), min(x[4] for x in per_row))
    pg = {mn: Smin[mn] - Tmin[mn] for mn in Smin if Smin[mn] is not None}
    return dict(rows=len(per_row), tot=tot, resid_max=max(resid), resid_mean=sum(resid)/len(resid),
                tgain_max=max(tgain), tgain_mean=sum(tgain)/len(tgain), uniform=unif, pairing_gain=pg)

def report(p, k, N, M):
    t0 = time.time(); R = analyse(p, k, N, M)
    t = R["tot"]; u = R["uniform"]
    pg = ", ".join(f"{mn}:{g}" for mn, g in sorted(R["pairing_gain"].items()) if g)
    print(f"   p={p} k={k} N={N} M={M}: rows {R['rows']}; sums actual {t['actual']} | tropical {t['trop']} | plain {t['plain']}; "
          f"residual per row max {R['resid_max']} mean {float(R['resid_mean']):.3f}; tropical gain per row max {R['tgain_max']} "
          f"mean {float(R['tgain_mean']):.3f}; uniform minima actual/trop/plain {u[0]}/{u[1]}/{u[2]}; pairing gains (m,n):g [{pg}] "
          f"({time.time()-t0:.0f}s)")
    return R

if __name__ == "__main__":
    # usage: python3 claude_t1_19_residual_cancellation.py [p k N M ...]   (default: checks + the PR #62 models)
    if len(sys.argv) > 1:
        a = list(map(int, sys.argv[1:]))
        for i in range(0, len(a), 4): report(*a[i:i + 4])
        sys.exit(0)
    wilson_check()
    verify_predictor([(3, 1, 2), (3, 2, 2), (3, 3, 2), (3, 4, 2), (5, 2, 2), (5, 4, 2), (3, 2, 3), (3, 3, 3), (5, 3, 3), (7, 3, 2)])
    print("Toy composites via the closed forms (N = 2, M = 3 is the PR #62 rank chain):")
    R1 = report(3, 1, 2, 3); R2 = report(3, 2, 2, 3)
    assert (R1["tot"]["actual"], R1["tot"]["trop"], R1["tot"]["plain"]) == (0, 0, -15)
    assert (R2["tot"]["actual"], R2["tot"]["trop"], R2["tot"]["plain"]) == (84, Fr(81, 2), Fr(-87, 2))
    print("   (matches the T1.18 matrix computation: 0/0/-15 and 84/81/2/-87/2)")
    print("All checks passed.")
