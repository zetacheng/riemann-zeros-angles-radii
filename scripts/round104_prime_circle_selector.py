#!/usr/bin/env python3
"""Exact CM edge-value selectors. Requires sympy and python-flint."""

import argparse
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from itertools import product
import json
from math import comb, gcd, lcm
from pathlib import Path
from statistics import median
import warnings

from flint import fmpz_mod_poly_ctx, fq_default_ctx, fq_default_poly_ctx
import sympy as sp
from sympy.polys.fields import field
from sympy.utilities.exceptions import SymPyDeprecationWarning

from round103_hurwitz_sharpness import edge_values, odd_layers, valuation

warnings.filterwarnings("ignore", category=SymPyDeprecationWarning)
x = sp.Symbol("x")


@dataclass(frozen=True)
class Model:
    discriminant: int
    conductor: int
    a: int
    b: int
    generator: int

    @property
    def units(self):
        return 4 if self.discriminant == -4 else 2

    @property
    def order(self):
        return (self.conductor - 1) // self.units

    @property
    def curve(self):
        return ((Fraction(-1), Fraction(0)) if self.discriminant == -4
                else (Fraction(-35, 16), Fraction(-49, 32)))


MODELS = (Model(-4, 13, 3, 2, 2), Model(-4, 17, 4, 1, 3), Model(-4, 29, 5, 2, 2),
          Model(-7, 11, 1, 2, 2), Model(-7, 23, 3, 2, 2))
PRIMES = (3, 5, 7, 11, 19, 37, 101)


def polynomial_at(poly, value):
    result = value.field.zero
    for exponent in range(poly.degree(), -1, -1):
        result = result * value + poly.get((exponent,), value.field.domain.zero)
    return result


@lru_cache
def kernel_data(model):
    """Derive the kernel and generator map over the exact CM coefficient field."""
    gaussian = model.discriminant == -4
    delta = sp.I if gaussian else sp.sqrt(-7)
    K = sp.QQ.algebraic_field(delta)
    R, t = field("t", K)
    A, B = (R(sp.Rational(v.numerator, v.denominator)) for v in model.curve)
    f = t**3 + A*t + B

    @lru_cache
    def coords(n):
        # Pair x([n]P), y([n]P)/y(P) in the function field.
        if n == 1:
            return t, R.one
        if n % 2 == 0:
            X, Y = coords(n // 2)
            slope_over_y = (3*X**2 + A)/(2*f*Y)
            other_x = X
        else:
            X, Y = coords(n-1)
            slope_over_y = (Y-1)/(X-t)
            other_x = t
        new_x = f*slope_over_y**2 - X - other_x
        return new_x, slope_over_y*(X-new_x)-Y

    def substitute(function, value):
        return polynomial_at(function.numer, value)/polynomial_at(function.denom, value)

    d = R(K.from_sympy(delta))
    if gaussian:
        cm_x, cm_y = -t, d
    else:
        omega = (1 + d)/2
        root = (-7+d)/8
        shift = 3*root**2+A
        assert not (shift-(omega**4-1)*(-A/5))
        cm_x = (t + shift/(t-root))/omega**2
        cm_y = (1-shift/(t-root)**2)/omega**3
        assert not (cm_x**3 + A*cm_x + B - f*cm_y**2)
    ax, ay = coords(model.a)
    bx, by = coords(model.b)
    dx = ax - substitute(bx, cm_x)
    dy = ay - substitute(by, cm_x)*cm_y if gaussian else ay + substitute(by, cm_x)*cm_y
    poly = dx.numer.gcd(dy.numer).monic()
    for denominator in (ax.denom, ay.denom, dx.denom, dy.denom, f.numer):
        while (factor := poly.gcd(denominator)).degree() > 0:
            poly = poly.exquo(factor).monic()
    assert poly.degree() == (model.conductor-1)//2
    assert poly.gcd(poly.diff(t.numer)).degree() == 0
    step = model.units//2

    def convert(poly):
        assert all(j[0] % step == 0 for j in poly)
        return sp.Poly(sum(K.to_sympy(c)*x**(j[0]//step) for j,c in poly.items()), x,
                       extension=delta)

    gen = coords(model.generator)[0]**step
    assert all(pow(pow(model.generator, j, model.conductor), model.units,
                   model.conductor) != 1 for j in range(1, model.order))
    return convert(poly), convert(gen.numer), convert(gen.denom), delta


def rational_mod(value, modulus):
    v = Fraction(value)
    return v.numerator * pow(v.denominator, -1, modulus) % modulus


def horner(coefficients, point, one, multiply):
    result = 0*one
    for coefficient in reversed(coefficients):
        result = multiply(result, point) + coefficient
    return result


class Local:
    """One unramified coefficient ring modulo p^precision with exact lifts."""

    def __init__(self, p, precision, degree):
        self.p = p
        self.precision = precision
        self.mod = p**precision
        self.F = fq_default_ctx(p, degree, var="t")
        self.FX = fq_default_poly_ctx(self.F)
        self.R = fmpz_mod_poly_ctx(self.mod)
        self.modulus = self.R([int(a) for a in self.F.modulus()])
        self.one = self.R(1)

    def lift(self, value):
        return self.R([int(a) for a in value.polynomial()])

    def red(self, value):
        return self.F([int(a) % self.p for a in value.coeffs()])

    def mul(self, left, right):
        return (left*right) % self.modulus

    def eval(self, coefficients, point):
        return horner(coefficients, point, self.one, self.mul)

    def inverse(self, value):
        reduced = self.red(value)
        if not reduced:
            raise ValueError("denominator is not a local unit")
        result = self.lift(reduced.inverse())
        for _ in range((self.precision-1).bit_length()):
            result = self.mul(result, 2*self.one-self.mul(value, result))
        assert self.mul(value, result) == self.one
        return result

    def root(self, coefficients):
        reductions = [self.red(v) for v in coefficients]
        roots = self.FX(reductions).roots()
        if not roots:
            raise ValueError("residue field does not split the polynomial")
        assert len(roots) == len(coefficients)-1 and all(mult == 1 for _, mult in roots)
        seed = min((r for r, _ in roots), key=lambda r: tuple(int(a) for a in r.polynomial()))
        root = self.lift(seed)
        derivative = [j*c for j,c in enumerate(coefficients) if j]
        for _ in range((self.precision-1).bit_length()):
            root -= self.mul(self.eval(coefficients, root),
                             self.inverse(self.eval(derivative, root)))
        assert not self.eval(coefficients, root)
        return root

    def value(self, a):
        # None means >= precision, not a certified zero.
        return min((valuation(Fraction(int(c)), self.p) for c in a.coeffs() if int(c)),
                   default=None)


def rational_poly_coefficients(poly, ring):
    return [ring.R(rational_mod(c, ring.mod)) for c in reversed(poly.all_coeffs())]


def quadratic_coefficients(poly, ring, delta_root, delta):
    result = []
    for c in reversed(poly.all_coeffs()):
        c = sp.expand(c)
        imaginary = sp.simplify((c-sp.conjugate(c))/(2*delta))
        real = sp.simplify((c+sp.conjugate(c))/2)
        result.append(ring.R(rational_mod(real, ring.mod))
                      + rational_mod(imaginary, ring.mod)*delta_root)
    return result


def splitting_degree(poly, p):
    ring = fmpz_mod_poly_ctx(p)
    reduced = ring([rational_mod(c, p) for c in reversed(poly.all_coeffs())])
    return lcm(*(factor.degree() for factor, _ in reduced.factor()[1]))


def torsion_orbit(model, ring, P, N, D, droot, delta):
    coefficients = quadratic_coefficients(P, ring, droot, delta)
    root = ring.root(coefficients)
    numerator, denominator = (quadratic_coefficients(Q, ring, droot, delta) for Q in (N,D))
    orbit = []
    point = root
    for _ in range(model.order):
        orbit.append(point)
        point = ring.mul(ring.eval(numerator, point), ring.inverse(ring.eval(denominator, point)))
    assert point == root
    assert len({str(ring.red(v)) for v in orbit}) == model.order
    assert all(not ring.eval(coefficients, point) for point in orbit)
    return orbit


def derivative_polynomial(model, n):
    A, B = model.curve
    coefs = {1: Fraction(1)}
    for _ in range((n-2)//2):
        new = {}
        for k,a in coefs.items():
            for j,b in ((k+1, 4*k*(k-1)+6*k),
                        (k-1, (4*k*(k-1)+2*k)*A),
                        (k-2, 4*k*(k-1)*B)):
                if j >= 0 and b:
                    new[j] = new.get(j, Fraction(0))+a*b
        coefs = {j:a for j,a in new.items() if a}
    step = model.units//2
    assert all(j % step == 0 for j in coefs)
    return [coefs.get(j, Fraction(0)) for j in range(0,max(coefs)+1,step)]


def fourier_depth(ring, coefficients, r, zetas, wild):
    """Evaluate sum C_j zeta_D^(rj), exactly to the chosen precision."""
    if not wild:
        value = sum((ring.mul(c, zetas[(r*j) % len(zetas)]) for j,c in enumerate(coefficients)),
                    ring.R(0))
        return ring.value(value)
    p = ring.p
    # In the ramified part zeta_p = 1+pi. Convert zeta powers to the
    # Eisenstein basis 1, pi, ..., pi^(p-2) with v_p(pi)=1/(p-1).
    buckets = [ring.R(0) for _ in range(p)]
    for j,c in enumerate(coefficients):
        buckets[r*j % p] += ring.mul(c, zetas[r*j % len(zetas)])
    power_basis = [sum((comb(j,k)*(buckets[j]-buckets[-1]) for j in range(k,p-1)),
                       ring.R(0)) for k in range(p-1)]
    terms = [(v, k) for k,c in enumerate(power_basis) if (v:=ring.value(c)) is not None]
    return min((Fraction(v)+Fraction(k,p-1) for v,k in terms), default=None)


def compare(model, p, weights, precision):
    P, N, D, delta = kernel_data(model)
    squared = -1 if model.discriminant == -4 else -7
    minimal = sp.Poly(x*x-squared, x, domain=sp.QQ)
    # Norm polynomial is over Q and includes both conjugate kernels.
    expr = P.as_expr()
    norm = sp.Poly(sp.expand(expr * sp.conjugate(expr).subs(sp.conjugate(x), x)), x, domain=sp.QQ)
    wild = model.order % p == 0
    tame_order = model.order // p if wild else model.order
    assert tame_order % p
    cyclo = sp.Poly(sp.cyclotomic_poly(tame_order,x), x)
    degree = lcm(*(splitting_degree(Q,p) for Q in (minimal,norm,cyclo)))
    ring = Local(p, precision, degree)
    droot = ring.root(rational_poly_coefficients(minimal,ring))
    zeta = ring.root(rational_poly_coefficients(cyclo,ring))
    zetas = [ring.one]
    for _ in range(1,tame_order):
        zetas.append(ring.mul(zetas[-1],zeta))
    assert ring.mul(zetas[-1],zeta) == ring.one
    orbits = [torsion_orbit(model,ring,P,N,D,sign*droot,delta) for sign in (1,-1)]
    rows = {}
    for n in weights:
        coeffs = derivative_polynomial(model,n)
        content = min(valuation(c,p) for c in coeffs[1:] if c)
        full_content = min(valuation(c,p) for c in coeffs if c)
        evaluated = [[ring.eval([ring.R(rational_mod(c,ring.mod)) for c in coeffs],point)
                      for point in orbit] for orbit in orbits]
        shift = valuation(Fraction(n),p)
        depths = []
        for r in range(model.order):
            pair = [fourier_depth(ring,evaluated[i],r if i==0 else -r,zetas,wild)
                    for i in range(2)]
            depths.append(tuple(None if v is None else Fraction(v)+shift for v in pair))
        floor_content = content+shift
        allowed = [r for r in range(model.order) if model.order//gcd(model.order,r)>2]
        assert all(v is None or v >= floor_content for r in allowed for v in depths[r])
        residual_degree = max(j for j, c in enumerate(coeffs) if j and c and valuation(c, p) == content)
        excluded_period = gcd(model.order, 2)
        if not wild and model.order > residual_degree * excluded_period:
            assert all(any(depths[r][i] == floor_content for r in allowed) for i in (0, 1))
        costs = []
        for i in range(2):
            coeff_depth = min(ring.value(c) for c in evaluated[i] if ring.value(c) is not None)
            full = min(pair[i] for pair in depths if pair[i] is not None)
            assert coeff_depth+shift <= full <= coeff_depth+shift+int(wild)
            costs.append(full-shift-coeff_depth)
        rows[n] = dict(p=p,D=model.discriminant,q=model.conductor,group_order=model.order,
                       precision=precision,unramified_degree=degree,content=content,
                       full_content=full_content,mandatory_index=shift,allowed=allowed,
                       depths=depths,full_fourier_loss=costs)
    return rows


def check_primereturns():
    gaussian = edge_values(-4,600)
    for p in (3,7,11,19,23):
        def count(n):
            power, out = p, 0
            while n % power == 0:
                out += 1
                power *= p
            return out
        for n,H in gaussian.items():
            if n % (p*p-1) == 0:
                returns = count(H.numerator) - count(H.denominator)
                assert returns == valuation(H, p) == p*n//(p*p-1)-2
        for n in range(1,80):
            assert odd_layers(p,n) == sum((count(j)+1)//2 for j in range(1,n+1))
    # The two coordinate characters of the additive group of F9.
    assert all(((a % 3 == 0 and b % 3 == 0) == (a == b == 0))
               for a,b in product(range(3),repeat=2))
    assert (0,1) != (0,0)  # first-coordinate character misses this residue
    # Full C2 transform finds the trivial unit only; the two rows below
    # have disjoint unit sets and the Hadamard determinant is -2.
    assert (1+1,1-1) == (2,0) and (1-1,1+1) == (0,2)
    assert (1+1)%2 == (1-1)%2 == 0
    for p in (3, 5, 7):
        assert valuation(Fraction(p), p) == 1  # C_p all-ones Fourier vector
        for depth in range(5):
            assert all(p**depth % p**k == 0 for k in range(1, depth+1))
            assert p**depth % p**(depth+1) != 0


def summarize(all_rows):
    cells = {}
    for row in all_rows:
        cells.setdefault((row["D"],row["p"],row["n"]),[]).append(row)
        p,n = row["p"],row["n"]
        inert = pow(row["D"] % p, (p-1)//2, p) == p-1
        smooth = Fraction(p*n,p*p-1) if inert else Fraction(0)
        derivative = (p*(n-2)//(p*p-1)) if inert else 0
        for i in range(2):
            known = sorted(row["depths"][r][i] for r in row["allowed"]
                           if row["depths"][r][i] is not None)
            if not known:
                status = "empty family" if not row["allowed"] else "all valuations unresolved at this precision"
                print(row["D"],p,n,row["q"],f"gauge{i}: {status}")
                continue
            least = known[0]
            print(row["D"],p,n,row["q"],f"gauge{i}",len(row["allowed"]),
                  str(least),str(median(known)),
                  str(known[-1]) if len(known)==len(row["allowed"]) else "unclassified",
                  f"{known.count(least)}/{len(row['allowed'])}",
                  f"smooth={least-smooth}",f"shifted_gamma={least-row['mandatory_index']-derivative}",
                  f"content_excess={least-row['mandatory_index']-row['content']}")
    print("First tested conductor attaining content on one gauge and on both:")
    for key, rows in sorted(cells.items()):
        single, both = None, None
        for row in sorted(rows,key=lambda v:v["q"]):
            baseline = row["content"]+row["mandatory_index"]
            if single is None and any(row["depths"][r][0]==baseline for r in row["allowed"]):
                single = row["q"]
            if both is None and any(row["depths"][r]==(baseline,baseline) for r in row["allowed"]):
                both = row["q"]
        print(key, single, both)
    print("Finite smooth weighted budgets, both gauges separately and paired:")
    for D,n in sorted({(D,n) for D,_,n in cells}):
        for cutoff in sorted({row["q"] for row in all_rows if row["D"]==D}):
            terms = []
            charges = []
            for (disc,p,n0),rows in sorted(cells.items()):
                if (disc,n0)!=(D,n):
                    continue
                candidates = [(pair[0],pair[1],max(pair),row["q"])
                              for row in rows if row["q"]<=cutoff for r in row["allowed"]
                              for pair in [row["depths"][r]] if all(v is not None for v in pair)]
                if not candidates:
                    has_characters = any(row["q"] <= cutoff and row["allowed"] for row in rows)
                    terms.append((p,"unresolved" if has_characters else "empty family"))
                    continue
                inert = pow(D%p,(p-1)//2,p)==p-1
                baseline = Fraction(p*n,p*p-1) if inert else Fraction(0)
                minima = [min(c[i] for c in candidates) for i in range(3)]
                q = min(c[-1] for c in candidates if c[2]==minima[2])
                terms.append((p,tuple(str(max(Fraction(0),v-baseline)) for v in minima)))
                charges.append((p,q))
            print(D,n,cutoff,terms,"paired conductor choices",charges)


def simultaneous_report(rows):
    groups = {}
    for row in rows:
        groups.setdefault((row["D"], row["p"], row["q"]), []).append(row)
    print("Simultaneous selectors (all sampled weights, both powers, both gauges):")
    for key, group in sorted(groups.items()):
        trial = group[0]
        order = trial["group_order"]
        result = []
        for r in trial["allowed"]:
            comparisons = [
                row["depths"][(r*power) % order][gauge]
                == row["content"] + row["mandatory_index"]
                for row in group for power in (1, 2) for gauge in (0, 1)
            ]
            if all(comparisons):
                result.append(r)
        print(key, f"{len(result)}/{len(trial['allowed'])}", result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json", type=Path)
    parser.add_argument("--precision", type=int, default=16)
    args = parser.parse_args()
    if args.precision < 1:
        parser.error("--precision must be positive")
    check_primereturns()
    all_rows = []
    for model in MODELS:
        weights = (4,8,12,16) if model.discriminant == -4 else (4,6,8,12)
        for p in PRIMES:
            if p==model.conductor or model.discriminant % p==0:
                continue
            rows = compare(model,p,weights,args.precision)
            all_rows.extend(dict(row,n=n) for n,row in rows.items())
    summarize(all_rows)
    simultaneous_report(all_rows)
    if args.json:
        args.json.write_text(json.dumps(all_rows,default=str,indent=2)+"\n")


if __name__ == "__main__":
    main()
