"""Exact finite checks of Round 91 identities and their possible obstructions."""

from fractions import Fraction
from itertools import combinations


def determinant(matrix):
    rows = [[Fraction(entry) for entry in row] for row in matrix]
    result = Fraction(1)
    for j in range(len(rows)):
        pivot = next((i for i in range(j, len(rows)) if rows[i][j]), None)
        if pivot is None:
            return Fraction(0)
        if pivot != j:
            rows[pivot], rows[j] = rows[j], rows[pivot]
            result = -result
        result *= rows[j][j]
        for i in range(j + 1, len(rows)):
            ratio = rows[i][j] / rows[j][j]
            rows[i] = [x - ratio * y for x, y in zip(rows[i], rows[j])]
    return result


def multiply(left, right):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*right)] for row in left]


def minor(matrix, rows, columns):
    return determinant([[matrix[i][j] for j in columns] for i in rows])


def valuation(value, prime):
    if value == 0:
        raise ValueError("valuation check requires a nonzero rational")
    num, den = Fraction(value).as_integer_ratio()
    order = 0
    for term, sign in ((abs(num), 1), (den, -1)):
        while term % prime == 0:
            term //= prime
            order += sign
    return order


def frame_check():
    # Rank-two frame factorization with four columns. The two equal columns
    # illustrate that the wedge counts subsets and some minors vanish.
    left = [[1, 1, 2, 0], [0, 0, 1, 2]]
    right = [[1, 0], [2, 0], [0, 1], [-1, 2]]
    indices = (0, 1)
    terms = [minor(left, indices, s) * minor(right, s, indices)
             for s in combinations(range(4), 2)]
    assert terms == [0, 1, 4, 2, 8, 4]
    assert determinant(multiply(left, right)) == sum(terms)
    print("Exterior-power expansion agrees with the determinant over the integers.")


def local_check():
    # W = span((1, 2)), Q = (1/5) Z_5 times its primitive generator.
    # The other diagonal block has W = span((1, 0)) and no projection cost.
    # A and B are inclusion matrices into Q in the two blocks together.
    inclusion = [[5, 0], [0, 1]]
    for diagonal, expected_cost in [(1, 0), (2, 1), (6, 0)]:
        # Ambient U on the first block is diag(1, diagonal), hence C on W
        # is (1 + 4*diagonal)/5. All the examples are positive definite.
        compressed = [[Fraction(1 + 4 * diagonal, 5), 0], [0, 1]]
        image = multiply(inclusion, compressed)
        clear = valuation(determinant(inclusion), 5)
        credit = valuation(determinant(image), 5)
        order = valuation(determinant(compressed), 5)
        assert order == credit - clear
        assert max(0, -order) == expected_cost
        if diagonal == 6:
            assert order > 0
    print("The same projection permits no, exact, or excess integral credit.")


def height_check():
    # Exact additive height-budget arithmetic in normalized units.
    arch, finite, hecke = Fraction(12), Fraction(15), Fraction(17)
    delta, k, rank = Fraction(2, 3), 3, 5
    arch_new, clearing_budget = Fraction(11), Fraction(2)
    budget = arch + finite + hecke
    new = arch_new + rank * clearing_budget + hecke - k * delta
    saving = arch - arch_new + finite - rank * clearing_budget + k * delta
    assert new + saving == budget
    print("The finite and archimedean savings and the six-row saving add exactly.")


if __name__ == "__main__":
    frame_check()
    local_check()
    height_check()
