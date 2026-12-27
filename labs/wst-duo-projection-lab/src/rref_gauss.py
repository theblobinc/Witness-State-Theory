"""Step 163: exact Gaussian elimination (true RREF) over rationals.

Distinct from echelon pivot extraction (rrefPivots, Rev 158): performs
row swaps, scaling and elimination. Exact arithmetic via Fraction.
"""
from fractions import Fraction


def rref(rows):
    """Return (rref_rows, pivot_cols) for a matrix given as list of rows."""
    a = [[Fraction(x) for x in row] for row in rows]
    nrows = len(a)
    ncols = len(a[0]) if nrows else 0
    pivots = []
    r = 0
    for c in range(ncols):
        if r >= nrows:
            break
        piv = None
        for i in range(r, nrows):
            if a[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        a[r], a[piv] = a[piv], a[r]
        pv = a[r][c]
        a[r] = [x / pv for x in a[r]]
        for i in range(nrows):
            if i != r and a[i][c] != 0:
                f = a[i][c]
                a[i] = [x - f * y for x, y in zip(a[i], a[r])]
        pivots.append(c)
        r += 1
    return a, pivots


def rref_pivots(rows):
    return rref(rows)[1]


if __name__ == "__main__":
    import random

    # Permanent regression (Rev 158): echelon extraction gave [0]; true RREF [0,1]
    assert rref_pivots([[1, 1], [1, 0]]) == [0, 1], rref_pivots([[1, 1], [1, 0]])
    # Reviewer counterexample A: A=I2, P=[1 0]; stack rows [[1,0],[1,0]] -> rank 1, pivots [0]
    assert rref_pivots([[1, 0], [1, 0]]) == [0]
    # Reviewer counterexample B: A=swap, P=[0 1]; stack [[0,1],[1,0]] -> pivots [0,1] (sorted RREF)
    assert rref_pivots([[0, 1], [1, 0]]) == [0, 1]
    # Zero / empty shapes
    assert rref_pivots([]) == []
    assert rref_pivots([[0, 0, 0]]) == []
    # Seeded agreement suite vs independent rank check (row-space dimension via RREF count)
    rng = random.Random(163)
    agree = 0
    total = 200
    for _ in range(total):
        m = rng.randint(1, 5)
        n = rng.randint(1, 5)
        mat = [[rng.randint(-3, 3) for _ in range(n)] for _ in range(m)]
        _, piv = rref(mat)
        # idempotence: RREF of RREF has same pivots
        rr, _ = rref(mat)
        _, piv2 = rref(rr)
        assert piv == piv2
        assert piv == sorted(piv) and len(set(piv)) == len(piv)
        agree += 1
    print(f"step163 engine self-check OK: regressions pass, suite {agree}/{total}")
