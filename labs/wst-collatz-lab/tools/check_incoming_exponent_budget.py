# SPDX-License-Identifier: MIT
"""Exact incoming exponent-budget relaxation for a minimal-depth P2 failure."""
from fractions import Fraction

def f(x):
    return Fraction(3*x+1, 3*x)

def cost(y,m):
    """Least incoming exponent with interior predecessor >m and 3∤z."""
    if not (m > 1 and m % 2 and y >= m and y % 2 and y % 3):
        raise ValueError("invalid target/terminal")
    for a in range(1,6):
        v = (1 << a)*y
        if v % 3 == 1 and v % 9 != 1 and v-1 > 3*m:
            return a
    raise AssertionError("c<=5 theorem violated")

def envelope(n,m,k,A):
    if not (1 < n <= m and n % 4 == 3 and m % 2 and m % 3 and k >= 2
            and A >= k and (1 << A) > 3**k):
        raise ValueError("invalid minimal-depth crossing parameter")
    x1 = (3*n+1)//2
    if x1 <= m:
        raise ValueError("x1 must exceed terminal minimum")
    N = k-2
    C = A-1-cost(m,m)
    # Retain all up to (3m+1)/2; eventually costs 1..4 occur infinitely.
    # Each cost class needs only its N smallest eligible values.
    classes = [[] for _ in range(6)]
    independent = []
    x = m+2
    while (2*x <= 3*m+1 or any(len(classes[c]) < N for c in range(1,5))
           or len(independent) < N):
        if x != x1 and x % 3 and (3*x >= 4*m-1 or x % 4 == 3):
            c = cost(x,m)
            if len(classes[c]) < N:
                classes[c].append(x)
            if len(independent) < N:
                independent.append(x)
        x += 2
    one = Fraction(1)
    base = one
    for x in independent:
        base *= f(x)
    if C < 0:
        return base, None
    # Count/sum of least incoming exponents, with no ordering assumption.
    d = {(0,0): one}
    for c in range(1,6):
        for x in classes[c]:
            e = d.copy()
            for (i,j), p in d.items():
                if i == N or j+c > C:
                    continue
                key = i+1,j+c
                q = p*f(x)
                if key not in e or q > e[key]:
                    e[key] = q
            d = e
    feasible = [p for (i,j),p in d.items() if i == N and (C-j)%2 == 0]
    best = max(feasible) if feasible else None
    if best is not None:
        assert best <= base
    return base, best

def main():
    # Upper cost 5, terminal mod9 obstruction, tail class examples.
    assert cost(5,5) == 3  # magnitude alone rules out a=1
    assert cost(7,7) == 4  # a=2 produces predecessor divisible by 3
    assert cost(17,17) == 5 # a=3 produces predecessor divisible by 3
    counts, examples = [0,0,0], []
    for m in range(7,150,4):
        if m % 3 == 0:
            continue
        for k in range(3,26):
            P = 3**k
            A = P.bit_length()
            D = 1 << A
            base, best = envelope(m,m,k,A)
            counts[0] += 1
            if best is None:
                counts[1] += 1
                continue
            counts[2] += best < base
            multiplier = f(m)*f((3*m+1)//2)
            if multiplier*best < Fraction(D,P) <= multiplier*base:
                examples.append((m,k,A))
    assert counts == [552,16,536]
    assert examples == [(19,10,16),(43,22,35),(95,17,27),(103,17,27),(107,17,27)]
    for bad in [(7,11,3,5),(5,5,3,5),(7,9,3,5),(7,7,2,3)]:
        try:
            envelope(*bad)
        except ValueError:
            pass
        else:
            raise AssertionError("invalid input accepted")
    print(counts, examples)

if __name__ == "__main__":
    main()
