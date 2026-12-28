# SPDX-License-Identifier: MIT
"""Exact finite low-band closure envelope, not a Collatz proof."""
from fractions import Fraction

def f(x):
    return Fraction(3*x+1, 3*x)

def envelope(m, k):
    if m <= 1 or m % 2 == 0 or m % 3 == 0 or k < 2:
        raise ValueError("positive odd m>1 coprime to 3 and k>=2 required")
    N = k-1
    lows = [x for x in range(m+2, (4*m-2)//3+1, 2)
            if x % 3 and x % 4 == 3]
    pairs = [(x, (3*x+1)//2) for x in lows]
    partners = {y for _, y in pairs}
    assert len(partners) == len(pairs)
    assert all(y > m and y % 6 in (1,5) and 3*y >= 4*m-1
               for _, y in pairs)
    eligible, free = [], []
    x = m+2
    while len(eligible) < N or len(free) < N:
        if x % 3:
            low = 3*x < 4*m-1
            if len(eligible) < N and (not low or x % 4 == 3):
                eligible.append(x)
            if not low and x not in partners and len(free) < N:
                free.append(x)
        x += 2
    independent = Fraction(1)
    for x in eligible:
        independent *= f(x)
    d = [Fraction(1)] + [None]*N
    for x, y in pairs + [(None, x) for x in free]:
        e = d.copy()
        for i, p in enumerate(d[:-1]):
            if p is None:
                continue
            q = p*f(y)
            if e[i+1] is None or q > e[i+1]:
                e[i+1] = q
            if x is not None and i+2 <= N:
                q *= f(x)
                if e[i+2] is None or q > e[i+2]:
                    e[i+2] = q
        d = e
    assert d[N] is not None and d[N] <= independent
    return independent, d[N]

def main():
    strict, tested, comparison = 0, 0, []
    for m in range(5, 202, 2):
        if m % 3 == 0:
            continue
        for k in range(2, 41):
            independent, paired = envelope(m, k)
            strict += paired < independent
            tested += 1
            P = 3**k
            D = 1 << P.bit_length()
            # Hypothetical endpoint equals start; no existence claimed.
            crossing = Fraction(D, P)
            if f(m)*paired < crossing <= f(m)*independent:
                comparison.append((m, k, P.bit_length()))
    assert tested == 2574
    assert strict == 1570
    assert comparison == [(109,17,27), (113,17,27)]
    for bad in [(1,2), (6,2), (9,2), (5,1)]:
        try:
            envelope(*bad)
        except ValueError:
            pass
        else:
            raise AssertionError("accepted invalid input")
    # Small no-low case: cardinality one selects the smallest high.
    assert envelope(5,2) == (f(7), f(7))
    print(tested, strict, comparison)

if __name__ == "__main__":
    main()
