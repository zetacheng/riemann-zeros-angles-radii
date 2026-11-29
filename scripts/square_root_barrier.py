#!/usr/bin/env python3
"""Exact rational exponent models for Round 72.

Coordinates are (alpha, beta, gamma, T). A row means a dot product <= bound.
The models test exponent inequalities, with the illustrative H0 upper exponent e_K = 5.
The remaining local, rank, and scale-supply hypotheses
are separate and are recorded in the report.
"""
from argparse import ArgumentParser
from fractions import Fraction as F
from itertools import combinations


def row(name, coefficients, bound):
    return name, tuple(map(F, coefficients)), F(bound)


def solve_equalities(rows):
    matrix = [list(coefficients) + [bound] for _, coefficients, bound in rows]
    size = len(matrix)
    for column in range(size):
        pivot = next((i for i in range(column, size) if matrix[i][column]), None)
        if pivot is None:
            return None
        matrix[column], matrix[pivot] = matrix[pivot], matrix[column]
        scale = matrix[column][column]
        matrix[column] = [value / scale for value in matrix[column]]
        for i in range(size):
            if i != column:
                scale = matrix[i][column]
                matrix[i] = [a - scale * b for a, b in zip(matrix[i], matrix[column])]
    return tuple(line[-1] for line in matrix)


def residual(constraint, point):
    _, coefficients, bound = constraint
    return bound - sum(a * b for a, b in zip(coefficients, point))


def optimum(rows):
    vertices = set()
    for equalities in combinations(rows, 4):
        point = solve_equalities(equalities)
        if point is not None and all(residual(r, point) >= 0 for r in rows):
            vertices.add(point)
    return min(vertices, key=lambda p: (p[3], p[2], p[1], p[0]), default=None)


def model(eps, width=None, supply=False, increasing_power=1, rank_exponent=F(5)):
    rows = [
        row("m >= 1", (-1, 0, 0, 0), 0),
        row("H0 upper m", (1, 0, 0, 0), F(1, 2) + eps / 2),
        row("H0 x*m <= k", (1, -1, 0, 0), -1),
        row("H0 k <= x^e_K", (0, 1, 0, 0), rank_exponent),
        row("O23 f <= k", (0, -1, 1, 0), 0),
        row("n >= 1", (0, 0, -1, 0), 0),
        row("word supply", (5, -1, 1, 0), -eps),
        row("x/m", (-1, 0, 0, -1), -1),
        row("xm/k", (1, -1, 0, -1), -1),
        row("increasing cost", (increasing_power, 0, 0, -1), 0),
        row("k/n^2", (0, 1, -2, -1), 0),
    ]
    if width is not None:
        rows += [row("fixed gamma upper", (0, 0, 1, 0), width),
                 row("fixed gamma lower", (0, 0, -1, 0), -width)]
    if supply:
        rows += [row("H12 lower m", (-1, 0, 0, 0), eps - F(1, 2)),
                 row("H12 k/w^2", (0, 1, -2, 0), F(1, 2) - eps)]
    return rows


def report(label, rows):
    point = optimum(rows)
    if point is None:
        print(f"{label} | infeasible")
        return
    active = ", ".join(constraint[0] for constraint in rows if residual(constraint, point) == 0)
    print(f"{label} | alpha,beta,gamma,T = {', '.join(map(str, point))} | {active}")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--epsilon", type=F, default=F(1, 100))
    args = parser.parse_args()
    eps = args.epsilon
    if not 0 < eps <= F(1, 100):
        parser.error("epsilon must be in (0, 1/100]")
    leading = model(F(0))
    assert optimum(leading) == (F(1, 2), F(9, 2), F(2), F(1, 2))
    report("M9 leading exponents", leading)
    width = 2 + 8 * eps
    supplied = model(eps, width, supply=True)
    report("H0/H12 exponent bounds arithmetically free", supplied)
    historical = F(1, 2) - eps / 16, F(9, 2) + 10 * eps, width, F(1, 2) + eps / 16
    assert all(residual(c, historical) >= 0 for c in supplied)
    assert residual(next(c for c in supplied if c[0] == "word supply"), historical) == 21 * eps / 16
    print("O23/H12 chosen powers |", ", ".join(map(str, historical)))
    for omitted in ("word supply", "increasing cost", "x/m", "H0 upper m", "H12 k/w^2"):
        report(f"M9 without {omitted}", [r for r in supplied if r[0] != omitted])
    report("counterfactual: remove H0 upper m, H12 and increasing cost",
           [r for r in model(eps, width) if r[0] not in {"H0 upper m", "increasing cost"}])
    for power in (1, 2, 3):
        report(f"x/m + m^{power}, other leading M9 terms", model(F(0), increasing_power=power))
    for alpha in (F(9, 20), F(49, 100), F(1, 2), F(51, 100), F(11, 20)):
        constrained = model(F(0), F(2))
        # Free the explicitly prescribed H0 upper bound for the sensitivity test.
        constrained = [r for r in constrained if r[0] != "H0 upper m"]
        constrained += [row("fixed alpha upper", (1, 0, 0, 0), alpha),
                        row("fixed alpha lower", (-1, 0, 0, 0), -alpha)]
        report(f"fixed alpha={alpha}, gamma=2", constrained)
        print(f"  readable retained-cost exponent = {max(1-alpha, alpha)}"
              f" | log_N exponent over log_b = {alpha} | f exponent = {22*alpha}")


if __name__ == "__main__":
    main()
