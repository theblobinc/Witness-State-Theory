# SPDX-License-Identifier: MIT
"""Exact predecessor-quota envelope for a minimal-depth P2 failure."""
from fractions import Fraction

def f(x):
    return Fraction(3*x+1, 3*x)

def envelope(n, m, k):
    if not (1 < n <= m and n % 4 == 3 and m % 2 and m % 3 and k >= 2):
        raise ValueError("requires n≡3 mod4, odd m>=n>1, 3∤m, k>=2")
    x1 = (3*n+1)//2
    if x1 <= m:
        raise ValueError("terminal-minimum hypothesis requires x1>m")
    N = k-1
    lows = [x for x in range(m+2, (4*m-2)//3+1, 2)
            if x % 3 and x % 4 == 3]
    pairs = [(x, (3*x+1)//2) for x in lows]
    partners = {y for _, y in pairs}
    free0, free1 = [], []
    x = m+2
    while len(free1) < N:
        if x % 3 and 3*x >= 4*m-1 and x not in partners:
            category = free1 if 3*x > 8*m-1 else free0
            if len(category) < N:
                category.append(x)
        x += 2
    one = Fraction(1)
    groups = []
    for x, y in pairs:
        demand = int(x % 3 == 2 and x != x1)
        groups.append([(0,0,one), (1,0,f(y)), (2,-demand,f(x)*f(y))])
    for x in free0:
        groups.append([(0,0,one), (1,0,f(x))])
    for x in free1:
        groups.append([(0,0,one), (1,1,f(x))])
    # (cardinality,balance) -> maximal exact product.
    d = {(0,0): one}
    for g in groups:
        e = {}
        for (c,b), p in d.items():
            for dc,db,w in g:
                if c+dc > N:
                    continue
                key = (c+dc, b+db)
                q = p*w
                if key not in e or q > e[key]:
                    e[key] = q
        d = e
    ordinary = max(p for (c,b), p in d.items() if c == N)
    quota = max(p for (c,b), p in d.items() if c == N and b >= 0)
    assert quota <= ordinary
    return ordinary, quota

def main():
    tested = strict = 0
    examples = []
    for m in range(7,150,4):
        if m % 3 == 0:
            continue
        for k in range(3,26):
            ordinary, quota = envelope(m,m,k)
            tested += 1
            strict += quota < ordinary
            P = 3**k
            D = 1 << P.bit_length()
            if f(m)*quota < Fraction(D,P) <= f(m)*ordinary:
                examples.append((m,k,P.bit_length()))
    assert (tested, strict, examples) == (552,406,[(107,17,27)])
    # The first-interior exception is non-vacuous: n=23,m=29 yields
    # x1=35, an eligible low with residue 2 modulo 3.
    assert envelope(23,29,4)[1] <= envelope(23,29,4)[0]
    for invalid in [(7,11,3),(5,5,3),(7,9,3),(7,7,1)]:
        try:
            envelope(*invalid)
        except ValueError:
            pass
        else:
            raise AssertionError("invalid input accepted")
    print(tested, strict, examples)

if __name__ == "__main__":
    main()
