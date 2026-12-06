"""Independent test of the CM theta coupling mechanism on classical CM curves.

theta(z) = sigma(z) exp(-e2* z^2/2) (Bannai-Kobayashi normalisation), g = -log(theta/z).
For a prime p, q = p^2 for inert p.  We test, using exact rationals only:
 A1  W = exp(-(g - g_flat)) satisfies v(w_n) + n/(q-1) >= 0          (integral after z -> varpi z)
 A2  p*g_{p+1} is a p-adic unit, and v(p g_n) + (n-p-1)/(q-1) >= 0 on the flat degrees
 A3  flat coefficients that survive mod p occur only at degrees p^(2j+1) + p^(2k)
 A4  same coefficient lambda at p+1 and p(p+1):  p^2 g_{p(p+1)} == p g_{p+1} * (p t_q)  mod p,
     where t_q is the z^{p^2} coefficient of the formal parameter T(z) = -x/Y.
Here g_flat is the part of g in degrees n == p+1 (mod q-1).
 A5  coefficientwise: with varpi^(q-1) = 1/t_q, Xi_n == lambda * [z^n]Y^(p+1) mod p on every flat degree.
Controls C1-C3: no exponential removed, non-CM e2* for d = 7, split primes.
All checks are finite truncations (degrees n <= N); they are evidence, not proofs.
e2* = 0 for d = 1, 3 (unit symmetry); e2* = 1 for d = 7 (CM-isogeny proof in the exploration note).
"""
from fractions import Fraction as Fr
import sys

CURVES = {  # Y^2 = x^3 + a x + b,  e2* in the wp-normalisation (g2=-4a, g3=-4b)
    1: (-1, 0, Fr(0)),
    3: (0, 1, Fr(0)),
    7: (-35, -98, Fr(1)),
}


def vp(x, p):
    if x == 0:
        return float("inf")
    n, d, v = x.numerator, x.denominator, 0
    while n % p == 0:
        n //= p; v += 1
    while d % p == 0:
        d //= p; v -= 1
    return v


def wp_coeffs(g2, g3, K):
    c = {2: Fr(g2, 20), 3: Fr(g3, 28)}
    for k in range(4, K + 1):
        c[k] = Fr(3, (2*k + 1)*(k - 3)) * sum(c[m]*c[k - m] for m in range(2, k - 1))
    return c


def mul(a, b, N):
    r = [Fr(0)]*(N + 1)
    for i, x in enumerate(a):
        if x:
            for j in range(0, N + 1 - i):
                if b[j]:
                    r[i + j] += x*b[j]
    return r


def exp_series(f, N):  # f[0] == 0
    e = [Fr(0)]*(N + 1); e[0] = Fr(1)
    df = [k*f[k] for k in range(N + 1)]
    for n in range(1, N + 1):
        e[n] = sum(df[k]*e[n - k] for k in range(1, n + 1)) / n
    return e


def run(d, p, N):
    a, b, e2 = CURVES[d]
    g2, g3 = -4*a, -4*b
    K = N//2 + 2
    c = wp_coeffs(g2, g3, K)
    g = [Fr(0)]*(N + 1)
    g[2] += e2/2
    for k in range(2, K + 1):
        if 2*k <= N:
            g[2*k] += c[k]/(2*k*(2*k - 1))
    q = p*p
    flat = [g[n] if n % (q - 1) == (p + 1) % (q - 1) and n > 0 else Fr(0) for n in range(N + 1)]
    rest = [-(g[n] - flat[n]) for n in range(N + 1)]
    W = exp_series(rest, N)
    A1 = min(vp(W[n], p) + Fr(n, q - 1) for n in range(1, N + 1))
    lam = p*g[p + 1]
    A2u = vp(lam, p)
    A2 = min(vp(p*flat[n], p) + Fr(n - p - 1, q - 1) for n in range(p + 1, N + 1) if flat[n])
    hermitian = {p**(2*j + 1) + p**(2*k) for j in range(4) for k in range(4)}
    surv = [n for n in range(p + 1, N + 1) if flat[n] and vp(p*flat[n], p) + Fr(n - p - 1, q - 1) < 1]
    A3 = all(n in hermitian for n in surv)
    A4 = None
    if p*(p + 1) <= N:
        # formal parameter T(z) = -2 wp / wp' as a power series in z, to degree q
        M = q + 2
        wp = {-2: Fr(1)}; wp.update({2*k - 2: c[k] for k in range(2, M//2 + 3)})
        # write T = z * U(z^2)... compute by series division: T * wp' = -2 wp, shift by z^3
        P = [Fr(0)]*(M + 4); D = [Fr(0)]*(M + 4)       # z^2*wp and -z^3*wp'/2
        for e, v in wp.items():
            if 0 <= e + 2 <= M + 3: P[e + 2] += v
            if 0 <= e + 2 <= M + 3: D[e + 2] += -Fr(e, 2)*v
        # T = -2 wp / wp' = z * (z^2 wp) / (-z^3 wp'/2)
        inv = [Fr(0)]*(M + 4); inv[0] = 1/D[0]
        for n in range(1, M + 4):
            inv[n] = -sum(D[k]*inv[n - k] for k in range(1, n + 1))/D[0]
        U = mul(P, inv, M + 3)
        tq = U[q - 1]                                  # coefficient of z^q in T = z*U
        lhs = p*p*g[p*(p + 1)]
        rhs = lam*(p*tq)
        A4 = (vp(tq, p), vp(lhs - rhs, p) >= 1 and vp(lhs, p) == 0)
    return A1, A2u, A2, surv, A3, A4



def formal_param(c, M):
    """Coefficients t_n of T(z) = -2 wp(z)/wp'(z) = -x/Y, for n <= M."""
    wp = {-2: Fr(1)}; wp.update({2*k - 2: c[k] for k in range(2, M//2 + 3) if k in c})
    P = [Fr(0)]*(M + 2); D = [Fr(0)]*(M + 2)
    for e, v in wp.items():
        if 0 <= e + 2 <= M + 1:
            P[e + 2] += v; D[e + 2] += -Fr(e, 2)*v
    inv = [Fr(0)]*(M + 2); inv[0] = 1/D[0]
    for n in range(1, M + 2):
        inv[n] = -sum(D[k]*inv[n - k] for k in range(1, n + 1))/D[0]
    U = mul(P, inv, M + 1)
    return [Fr(0)] + U[:M]          # t_n = U[n-1]


def coefficientwise(d, p, N):
    """A5: with varpi^(q-1) := 1/t_q (a valid choice of radius), check coefficient by coefficient
    (i)  in the mu_(q-1)-equivariant degrees n == 1 mod q-1, T(varpi z)/varpi == sum_j z^(q^j) mod p;
         the remaining degrees of the naive parameter -x/Y are only reported (they need not vanish mod p,
         since -x/Y is not the equivariant parameter of the pinned source)
    (ii) Xi_n = -p g_n varpi^(n-p-1) == lambda * [n = (p^e+1)p^r, e odd]  mod p  on all flat degrees,
         lambda = -p g_{p+1}.  Returns the minimal valuation of the differences (must be >= 1)."""
    a, b, e2 = CURVES[d]
    q = p*p
    c = wp_coeffs(-4*a, -4*b, N//2 + 3)
    t = formal_param(c, N)
    tq = t[q]; w = 1/tq                      # varpi^(q-1)
    vq = Fr(1, q - 1)
    worst_eq = None; worst_ne = None
    for n in range(2, N + 1):
        if (n - 1) % (q - 1) == 0:          # mu_(q-1)-equivariant degrees: exact comparison
            v = vp(t[n]*w**((n - 1)//(q - 1)) - (1 if n in {q**j for j in range(4)} else 0), p)
            worst_eq = v if worst_eq is None else min(worst_eq, v)
        elif t[n]:                           # non-equivariant degrees of the naive parameter -x/Y
            v = vp(t[n], p) + (n - 1)*vq
            worst_ne = v if worst_ne is None else min(worst_ne, v)
    g = [Fr(0)]*(N + 1); g[2] += e2/2
    for k in range(2, N//2 + 3):
        if 2*k <= N:
            g[2*k] += c[k]/(2*k*(2*k - 1))
    lam = -p*g[p + 1]
    herm = {(p**e + 1)*p**r for e in range(1, 8, 2) for r in range(6)}
    worst_X = None
    for n in range(p + 1, N + 1, q - 1):
        Xi = -p*g[n]*w**((n - p - 1)//(q - 1))
        v = vp(Xi - (lam if n in herm else 0), p)
        worst_X = v if worst_X is None else min(worst_X, v)
    return worst_eq, worst_X, vp(lam, p), worst_ne

def theta_over_z(d, N, e2=None):
    a, b, e2d = CURVES[d]
    e2 = e2d if e2 is None else e2
    c = wp_coeffs(-4*a, -4*b, N//2 + 2)
    g = [Fr(0)]*(N + 1); g[2] += e2/2
    for k in range(2, N//2 + 3):
        if 2*k <= N:
            g[2*k] += c[k]/(2*k*(2*k - 1))
    return g, exp_series([-x for x in g], N)


def a1_with(d, p, N, e2):
    q = p*p
    g, _ = theta_over_z(d, N, e2)
    flat = [g[n] if n % (q - 1) == (p + 1) % (q - 1) and n > 0 else Fr(0) for n in range(N + 1)]
    W = exp_series([-(g[n] - flat[n]) for n in range(N + 1)], N)
    return min(vp(W[n], p) + Fr(n, q - 1) for n in range(1, N + 1))


if __name__ == "__main__":
    # e2* = 0 for d = 1, 3 by unit symmetry; e2* = 1 for d = 7 (q-series evaluation to 60 digits).
    print("Inert primes: A1, v(p g_{p+1}), A2, surviving flat degrees, A3, A4")
    for d, p, N in [(1, 3, 40), (1, 7, 58), (1, 11, 134), (3, 5, 152), (3, 11, 134),
                    (7, 3, 40), (7, 5, 32), (7, 13, 184)]:
        A1, lu, A2, surv, A3, A4 = run(d, p, N)
        pred = sorted(n for n in {p**(2*j + 1) + p**(2*k) for j in range(4) for k in range(4)} if n <= N)
        print(d, p, N, A1, lu, A2, surv, A3, A4, flush=True)
        assert A1 == 0 and lu == 0 and A2 == 0 and A3 and surv == pred and A4 == (-1, True)
    print("A5 coefficientwise: min v(Y_eq - sum z^(q^j)), min v(Xi - lambda*Y^(p+1)), v(lambda), min v(non-equivariant)")
    for d, p, N in [(1, 3, 40), (1, 7, 58), (1, 11, 134), (3, 5, 152), (3, 11, 134),
                    (7, 3, 40), (7, 5, 32), (7, 13, 184)]:
        r = coefficientwise(d, p, N); print(d, p, N, r, flush=True)
        assert r[0] >= 1 and r[1] >= 1 and r[2] == 0 and r[3] > 0
    print("C1 inert theta/z without the Hermitian exponential (expect < 0)")
    for d, p in [(1, 3), (3, 5), (7, 5)]:
        N = p*(p + 1) + 2; g, th = theta_over_z(d, N)
        m = min(vp(th[n], p) + Fr(n, p*p - 1) for n in range(1, N + 1)); print(d, p, m); assert m < 0
    print("C2 d = 7 with e2* = 0, 1, 2 (only the CM value 1 should give 0)")
    for p in (3, 5, 13):
        r = [a1_with(7, p, p*(p + 1) + 2, Fr(e)) for e in (0, 1, 2)]; print(p, r)
        assert r[1] == 0 and r[0] < 0 and r[2] < 0
    print("C3 split theta/z at radius 1/(p-1) (expect >= 0)")
    for d, p in [(1, 5), (1, 13), (3, 7), (3, 13), (7, 11), (7, 23)]:
        N = 3*p; g, th = theta_over_z(d, N)
        m = min(vp(th[n], p) + Fr(n, p - 1) for n in range(1, N + 1)); print(d, p, m); assert m >= 0
    print("All checks passed.")
