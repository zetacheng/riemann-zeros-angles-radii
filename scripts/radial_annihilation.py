#!/usr/bin/env python3
"""Compare finite backward-heat polynomials and initial pair velocities.

The displaced configurations are toy models. Zeta heights from the repository
supply only seed abscissae. The softened kernel is used for initial velocities
only and has no polynomial heat interpretation. Requires NumPy.
"""
import json
from pathlib import Path

import numpy as np


def heated_roots(initial_roots, time):
    """Apply the terminating backward-heat series to a monic polynomial."""
    derivative = np.poly(initial_roots).real
    coefficients = derivative.copy()
    factor = 1.0
    for k in range(1, len(initial_roots) // 2 + 1):
        derivative = np.polyder(derivative, 2)
        factor *= -time / k
        coefficients[-len(derivative):] += factor * derivative
    return np.roots(coefficients)


def velocity(roots, softening=0.0):
    differences = np.subtract.outer(roots, roots)
    squared_distances = np.abs(differences) ** 2 + softening**2
    np.fill_diagonal(squared_distances, np.inf)
    return np.sum(2 * differences.conjugate() / squared_distances, axis=1)


def snapshot(roots, initial_radial_rates, tolerance=1e-6):
    radial_rates = np.sort(-roots.imag / 2)
    return {
        "maximum_absolute_radial_rate": float(np.max(np.abs(radial_rates))),
        "total_signed_radial_rate": float(np.sum(radial_rates)),
        "total_absolute_radial_rate": float(np.sum(np.abs(radial_rates))),
        "radial_square": float(np.dot(radial_rates, radial_rates)),
        "ordered_radial_rates": radial_rates.tolist(),
        "ordered_radial_rate_changes_not_branch_impulses": (
            radial_rates - initial_radial_rates
        ).tolist(),
        "real_roots_counted_with_multiplicity": int(np.sum(np.abs(roots.imag) < tolerance)),
        "root_count": len(roots),
        "angular_span_at_log_base_one": float(np.ptp(roots.real) / 2),
    }


def experiment(initial_roots):
    roots = np.array(initial_roots, dtype=complex)
    upper = np.flatnonzero(roots.imag > 0)
    raw = velocity(roots)
    soft = velocity(roots, softening=0.5)
    initial_radial_rates = np.sort(-roots.imag / 2)
    times = {0.0, 0.1, 0.2, 0.48, 0.5, 0.7, 1.0, round(max(abs(roots.imag))**2 / 2 + 0.025, 12)}
    return {
        "initial_upper_roots": [
            {
                "abscissa": float(roots[i].real),
                "altitude": float(roots[i].imag),
                "pair_radial_rate_difference": float(roots[i].imag),
                "initial_altitude_velocity": float(raw[i].imag),
                "initial_other_root_contribution": float(raw[i].imag + 1 / roots[i].imag),
                "initial_altitude_velocity_softened": float(soft[i].imag),
            }
            for i in upper
        ],
        "samples": {
            str(time): snapshot(heated_roots(roots, time), initial_radial_rates)
            for time in sorted(times)
        },
    }


def main():
    data = Path(__file__).resolve().parents[1] / "data" / "zeros_1200.json"
    heights = np.array(json.loads(data.read_text())[:4], dtype=float)
    abscissae = 2 * (heights - heights[0])
    cases = {
        "isolated_pair": [1j, -1j],
        "pair_and_central_real_root": [1j, -1j, 0],
        "two_pairs_quartic": [1j, -1j, 2j, -2j],
        "three_pairs_sextic": [1j, -1j, 2j, -2j, 3j, -3j],
    }
    for scale in (1.0, 0.15):
        a, b, c, d = scale * abscissae
        cases[f"offset_height_seed_toy_{scale}"] = [
            a + 0.4j, a - 0.4j, b + 0.8j, b - 0.8j, c, d,
        ]

    assert np.isclose(velocity(np.array(cases["two_pairs_quartic"]))[0].imag, 1 / 3)
    assert np.allclose(np.sort(heated_roots(np.array([1j, -1j]), 1).real), [-1, 1])

    out = {name: experiment(roots) for name, roots in cases.items()}
    print(json.dumps(out, indent=2, allow_nan=False))


if __name__ == "__main__":
    main()
