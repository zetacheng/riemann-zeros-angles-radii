#!/usr/bin/env python3
"""Reproduce the critical-pole and real-axis certificates from Round 73.

Requires python-flint 0.9.0. See the report for the two error bounds.
Run without arguments for the two point checks, or with --real-axis for the
full compact interval certificate. Both modes use complex and real balls.
"""
from argparse import ArgumentParser
from concurrent.futures import ProcessPoolExecutor
from time import monotonic
from itertools import product
from math import gcd, isqrt, prod
from flint import acb, arb, ctx

PRIME = 9239
MODULUS = 18480
FACTORS = ((2, 4, 5), (3, 1, 2), (5, 1, 2), (7, 1, 3), (11, 1, 2))
RESIDUES = {j * j % PRIME for j in range(1, PRIME)}

def legendre(n):
    n %= PRIME
    return 0 if not n else 1 if n in RESIDUES else -1

def units(exponents):
    """Index the CRT product of cyclic unit groups and its primitive characters."""
    modulus = prod(p**a for (p, _, _), a in zip(FACTORS, exponents))
    axes, local = [], []
    for (p, _, g), a in zip(FACTORS, exponents):
        if not a or (p == 2 and a == 1):
            continue
        pa = p**a
        if p == 2:
            orders = (2, 2**(a-2)) if a > 2 else (2,)
            generators = (pa-1, 5) if a > 2 else (pa-1,)
        else:
            orders, generators = ((p-1)*p**(a-1),), (g,)
        local_map = {prod(pow(g, j, pa) for g,j in zip(generators, js)) % pa: js
                     for js in product(*(range(order) for order in orders))}
        axes.extend(orders)
        local.append((pa, local_map))
    coordinates = {n: sum((lookup[n % p] for p, lookup in local), ())
                   for n in range(modulus) if gcd(n, modulus) == 1}
    strides = [prod(axes[i+1:]) for i in range(len(axes))]
    sizes = list(product(*(range(order) for order in axes)))
    ids = {n: sum(j * s for j,s in zip(js,strides)) for n,js in coordinates.items()}
    # A character is primitive iff nontrivial on every one-step reduction kernel.
    kernels = [[js for n,js in coordinates.items() if (n-1) % (modulus//p) == 0]
               for (p, _, _), a in zip(FACTORS, exponents) if a]
    common = prod(axes)
    def exponent(k, js):
        return sum(i*j*(common//order) for i,j,order in zip(k,js,axes)) % common
    primitive = [(i, exponent(k, coordinates[-1 % modulus]) != 0,
                  exponent(k, coordinates[PRIME % modulus]))
                 for i,k in enumerate(sizes)
                 if all(any(exponent(k, j) for j in ker) for ker in kernels)]
    return modulus, axes, strides, ids, primitive

def positive_dft(values, axes, strides):
    for order, stride in zip(axes, strides):
        block = order * stride
        for start in range(0, len(values), block):
            for offset in range(start, start + stride):
                ix = range(offset, offset+block, stride)
                # FLINT's inverse has positive exponent and is divided by order.
                transformed = acb.dft([values[i] for i in ix], inverse=True)
                for i, value in zip(ix, transformed):
                    values[i] = value * order
    return values

def phase(rational):
    return acb(0, 2*arb.pi()*rational).exp()

def verify(s):
    """Check all twists at a point or vertical enclosure on the critical line."""
    minimum = arb(10)
    count = 0
    failed = []
    for exponents in product(*(range(a+1) for _,a,_ in FACTORS)):
        r, axes, strides, ids, primitive = units(exponents)
        if not primitive:
            continue
        Q = PRIME*r
        z_factor = arb.pi()/Q
        cutoff = 6*(isqrt(Q)+1)
        tail = (-(z_factor*(cutoff+1)**2)).exp() / (
            1-(-(z_factor*(2*cutoff+3))).exp())
        error = arb(0, tail)
        gauss = [acb(0) for _ in ids]
        for n,i in ids.items():
            gauss[i] = phase(arb(n)/r)
        positive_dft(gauss,axes,strides)
        parity = {a for _,a,_ in primitive}
        accum = {a:[acb(0) for _ in ids] for a in parity}
        values = {a: (s+1-a)/2 for a in parity}
        for n in range(1,cutoff+1):
            i = ids.get(n % r)
            symbol = legendre(n)
            if i is None or not symbol:
                continue
            z = acb(z_factor*n*n)
            weight = ((-s)*arb(n).log()).exp() * symbol
            for a in parity:
                accum[a][i] += weight*z.gamma_upper(values[a])
        for a in parity:
            positive_dft(accum[a],axes,strides)
        common = prod(axes)
        scale = phase(-s.imag * (arb(Q)/arb.pi()).log() / (2*arb.pi()))
        for i,base_parity,at_d in primitive:
            a = 1 - base_parity
            root = phase(arb(at_d)/common) * legendre(r) * gauss[i] * acb(0,1)**(1-a) / arb(r).sqrt()
            term = accum[base_parity][i] + acb(error,error)
            value = term + root*scale*term.conjugate()
            if value.contains(0):
                failed.append((r,i,str(value)))
            else:
                lower = value.abs_lower()
                if lower < minimum:
                    minimum = lower
            count += 1
    print(s, 'count', count, 'minimum', minimum, 'failed', len(failed), failed[:4], flush=True)
    return count, failed

DEGREE = 28
START = monotonic()

def clenshaw(coefficients, x):
    first, second = acb(0), acb(0)
    for a in reversed(coefficients[1:]):
        first, second = 2*x*first - second + a, first
    return x*first - second + coefficients[0]

def certify(coeffs, error):
    # |T'_k| <= k² on [-1, 1]. Centres and radii below are exactly dyadic.
    slope = sum(j*j*c.abs_upper() for j,c in enumerate(coeffs))
    intervals = [(arb(0), arb(1), 0)]
    depth = 0
    while intervals:
        center, radius, step = intervals.pop()
        value = clenshaw(coeffs, center).abs_lower()
        depth = max(step,depth)
        if value > error + slope*radius:
            continue
        if step == 24:
            return False, depth
        half = radius/2
        intervals.extend([(center-half, half, step+1), (center+half, half, step+1)])
    return True, depth

def verify_modulus(exponents):
    """Interpolate and bound every twisted primitive lift from one base conductor."""
    ctx.prec = 112
    r, axes, strides, ids, primitive = units(exponents)
    if not primitive:
        return (0, 0, 0)
    Q = PRIME*r
    sf = arb.pi()/Q
    cutoff = 4*(isqrt(Q)+1)
    tail = (-(sf*(cutoff+1)**2)).exp()/(1-(-(sf*(2*cutoff+3))).exp())
    error = acb(arb(0,tail),arb(0,tail))
    parity = {a for _,a,_ in primitive}
    gauss = [acb(0) for _ in ids]
    for n,i in ids.items():
        gauss[i] = phase(arb(n)/r)
    positive_dft(gauss,axes,strides)
    common = prod(axes)
    roots = [phase(arb(at_d)/common)*legendre(r)*gauss[i]*acb(0,1)**a / arb(r).sqrt()
             for i,a,at_d in primitive]
    rows = [[] for _ in primitive]
    angles = [arb.pi()*(2*j+1)/(2*DEGREE) for j in range(DEGREE)]
    factors = []
    for n in range(1,cutoff+1):
        symbol = legendre(n)
        i = ids.get(n%r)
        if i is not None and symbol:
            factors.append((i, symbol, arb(n).log(), acb(sf*n*n)))
    L = (arb(Q)/arb.pi()).log()
    for angle in angles:
        s = (3+angle.cos())/4
        dual = 1-s
        bins = {a: [acb(0) for _ in ids] for a in parity}
        dual_bins = {a: [acb(0) for _ in ids] for a in parity}
        shapes = {a: ((s+1-a)/2,(dual+1-a)/2) for a in parity}
        for i, symbol, logr, z in factors:
            u = (-s*logr).exp()*symbol
            v = (-dual*logr).exp()*symbol
            for a in parity:
                p, q = shapes[a]
                bins[a][i] += z.gamma_upper(p)*u
                dual_bins[a][i] += z.gamma_upper(q)*v
        for a in parity:
            positive_dft(bins[a],axes,strides)
            positive_dft(dual_bins[a],axes,strides)
        scale = ((arb(1)/2-s)*L).exp()
        for row,(i,a,_),root in zip(rows,primitive,roots):
            row.append(bins[a][i]+error+scale*root*(dual_bins[a][i]+error).conjugate())
    cosines = [[(k*x).cos()*(2 if k else 1)/DEGREE for x in angles] for k in range(DEGREE)]
    interpolation_error = arb(6)*10**18/8**DEGREE
    maximum = 0
    for row, (i,_,_) in zip(rows,primitive):
        coeffs = [sum(a*b for a,b in zip(weights,row)) for weights in cosines]
        good, depth = certify(coeffs, interpolation_error)
        if not good:
            raise RuntimeError(f"uncertified modulus {r}, index {i}, depth {depth}")
        maximum = max(maximum,depth)
    return r,len(primitive),maximum


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--real-axis", action="store_true")
    parser.add_argument("--workers", type=int, default=4)
    args = parser.parse_args()
    if args.workers < 1:
        parser.error("--workers must be positive")
    if not (PRIME % MODULUS == MODULUS//2-1 and PRIME % 8 == 7
            and gcd(PRIME, MODULUS) == 1
            and all(PRIME % i for i in range(2, isqrt(PRIME)+1))):
        raise RuntimeError("inadmissible pair")
    if args.real_axis:
        levels = list(product(*(range(a+1) for _,a,_ in FACTORS)))
        levels.sort(key=lambda e: prod(p**a for (p,_,_),a in zip(FACTORS,e)), reverse=True)
        count = 0
        with ProcessPoolExecutor(args.workers) as pool:
            for r, current, depth in pool.map(verify_modulus, levels):
                count += current
                if current:
                    print(r, current, depth, "total", count,
                          "seconds", round(monotonic()-START), flush=True)
        if count != 3840:
            raise RuntimeError(f"wrong character count: {count}")
    else:
        ctx.prec = 128
        for s in (acb.zeta_zero(1), acb(arb(1)/2)):
            if not s.is_finite():
                raise RuntimeError("nonfinite input to point certificate")
            count, failed = verify(s)
            if count != 3840 or failed:
                raise RuntimeError(f"uncertified point: {s}")


if __name__ == "__main__":
    main()
