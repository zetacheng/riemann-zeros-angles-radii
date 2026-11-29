#!/usr/bin/env python3
"""Round 85 exact models and certified Arb enclosures (python-flint 0.9.0)."""

from fractions import Fraction
from math import comb, factorial


def exact_models():
    for m in (1, 4, 16):
        a = 2 * m
        for n in range(m + 1):
            error = sum(Fraction(factorial(n) * (1 + 2 ** (2*j - 1)),
                                 factorial(n - j) * (2*a)**j * factorial(2*j))
                        for j in range(1, n + 1))
            assert error <= Fraction(1, 2)
    q2 = Fraction(1, 4)
    assert (-1 + 2*q2) * (-1 + 6*q2) == Fraction(-1, 4)
    assert Fraction(1164, 1000) - Fraction(1123, 1000) == Fraction(41, 1000)
    assert Fraction(8, 3)**9 > 18**3 and 3 * 3**2 > 18
    assert sum(comb(30, k) for k in range(31)) == 2**30
    print("Exact coefficient bounds, phase counterexample and tail constants checked")


def spectral_certificate():
    from flint import acb, acb_series, arb, ctx

    ctx.prec = 180
    ctx.cap = 4
    log_pi = arb.pi().log()

    def laguerre_and_derivative(x):
        s = acb_series([acb(arb(1)/2, x), acb(0, 1)], prec=4)
        xi = (s * (s-1)/2) * ((-s/2) * log_pi).exp() * (s/2).gamma() * s.zeta()
        f, df, ddf, dddf = [xi[k].real * factorial(k) for k in range(4)]
        return df*df - f*ddf, df*ddf - f*dddf

    scale = 10**126
    left = scale * laguerre_and_derivative(arb(198))[0]
    right = scale * laguerre_and_derivative(arb(397)/2)[0]
    assert arb('1.122') < left < arb('1.123')
    assert arb('1.164') < right < arb('1.165')
    assert left.rad() < arb('1e-49') and right.rad() < arb('1e-49')
    assert right - left > arb('0.041')
    window = arb('198.00005', arb('0.00005'))
    assert window.contains(arb(198)) and window.contains(arb(198) + arb(1)/10000)
    derivative = scale * laguerre_and_derivative(window)[1]
    assert arb('0.1') < derivative < arb('0.4')
    print("Scaled endpoint Laguerre balls", left, right)
    print("Scaled derivative on [198,198.0001]", derivative)


def direct_kernel_certificate():
    from flint import acb, arb, ctx

    ctx.prec = 360
    shells, cutoff = 16, 3
    pi = arb.pi()
    tolerance = arb('1e-100')

    def phi(s):
        a = pi * (2*s).exp()
        return (s/2).exp() * sum((a*n*n) * (2*a*n*n - 3) * (-a*n*n).exp()
                                  for n in range(1, shells + 1))

    def truncated_kernel(r):
        t = r.sqrt()
        assert 0 < t < cutoff

        def left(u, analytic):
            # Change of variables maps both integrals to exact endpoints 0 and 1.
            s = t*u
            return 2*t*s*s*phi(s+t)*phi(t-s)

        def right(u, analytic):
            s = t + (cutoff-t)*u
            return 2*(cutoff-t)*s*s*phi(s+t)*phi(s-t)

        # Both parameter functions are entire in u, including at the split t.
        first = acb.integral(left, 0, 1, abs_tol=tolerance, rel_tol=tolerance, eval_limit=30000)
        second = acb.integral(right, 0, 1, abs_tol=tolerance, rel_tol=tolerance, eval_limit=30000)
        return (first + second).real

    # The uniform real-argument shell error and the real past-cutoff error.
    delta = 4 * (-arb(3)*(shells + 1)**2/2).exp()
    shell_error = 360 * delta
    tail_error = 1360 * (-arb(3)/2*(arb(6).exp())).exp()
    assert shell_error < arb('1e-184') and tail_error < arb('1e-259')

    base, step, order = arb(49)/50, arb(1)/1000, 30
    vals = [truncated_kernel(base + k*step) for k in range(order + 1)]
    estimate = sum((-1)**k * comb(order, k)*v for k, v in enumerate(vals))
    truncation = 2**order * (shell_error + tail_error)
    assert estimate.rad() < arb('1e-92') and truncation < arb('1e-174')
    signed_difference = estimate + arb(0, truncation)
    for degree in range(order):
        earlier = sum((-1)**k * comb(degree, k)*vals[k] for k in range(degree + 1))
        assert earlier + arb(0, 2**degree * (shell_error + tail_error)) > 0
    assert arb('-6.047e-64') < signed_difference < arb('-6.045e-64')
    print("Quadrature/arithmetic radius", estimate.rad())
    print("Weighted shell and s-tail error", truncation)
    print("30th forward difference at 0.98, step 0.001", signed_difference)


if __name__ == "__main__":
    exact_models()
    spectral_certificate()
    direct_kernel_certificate()
