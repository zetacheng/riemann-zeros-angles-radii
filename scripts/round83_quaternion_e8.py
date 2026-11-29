#!/usr/bin/env python3
"""Exact finite quotients of inert Gaussian norm blocks."""


def valuation(n: int, p: int) -> int:
    assert n != 0
    depth = 0
    while n % p == 0:
        depth += 1
        n //= p
    return depth


def lift_unit_norm(p: int, target: int, digits: int) -> tuple[int, int]:
    """Lift a norm preimage modulo p one digit at a time."""
    assert target % p != 0 and digits >= 1
    a, b = next((a, b) for a in range(p) for b in range(p)
                if (a * a + b * b - target) % p == 0)
    if a == 0:
        a, b = b, a
    inverse = pow(2 * a, -1, p)
    modulus = p
    for _ in range(digits - 1):
        error = (a * a + b * b - target) // modulus
        a += modulus * ((-error * inverse) % p)
        modulus *= p
    assert (a * a + b * b - target) % modulus == 0
    return a, b


def main() -> None:
    for p in (3, 7, 11):
        assert all((t * t + 1) % p != 0 for t in range(p))
        residue_norms = {(a * a + b * b) % p
                         for a in range(p) for b in range(p) if a or b}
        assert residue_norms == set(range(1, p))
        for k in (0, 1, 2):
            for unit in (1, 2):
                a, b = lift_unit_norm(p, -unit, 12)
                # The first quaternion block is pi^k times a + bi.
                c = p**k * unit
                first_norm = p**k * (a * a + b * b)
                assert valuation(first_norm, p) == k
                assert valuation(first_norm + c, p) >= 12 + k
                # The second quaternion block is 1.
                print(f"p={p:2} c={c:3} block depths=({k},0) "
                      f"doubled scalar depth={valuation(first_norm + c, p)}")


if __name__ == "__main__":
    main()
