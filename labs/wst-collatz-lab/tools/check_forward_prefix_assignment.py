# SPDX-License-Identifier: MIT
"""Exact forward-prefix assignment envelope for minimal-depth P2."""
from fractions import Fraction
from itertools import combinations
from math import prod

def f(x):
    return Fraction(3*x+1, 3*x)

def lower(n,k,A,j):
    if not (1 <= j < k):
        raise ValueError("proper positive prefix required")
    P = 3**j
    b = min(P.bit_length()-1, A-(k-j))
    if b < j:
        raise ValueError("impossible exponent budget")
    D = 1 << b
    S = P-2**j
    return (P*n+S+D-1)//D

def eligible(x,m,x1):
    return x > m and x % 2 and x % 3 and x != x1 and (
        3*x >= 4*m-1 or x % 4 == 3)

def greedy(L,m,x1):
    chosen = []
    x = m
    for bound in sorted(L):
        x = max(x+1, bound)
        while not eligible(x,m,x1):
            x += 1
        chosen.append(x)
    return chosen

def envelope(n,m,k,A):
    if not (1 < n <= m and n % 4 == 3 and m % 2 and m % 3 and
            k >= 2 and A >= k and 2**A > 3**k):
        raise ValueError("invalid minimal-depth crossing parameter")
    x1 = (3*n+1)//2
    if x1 <= m:
        raise ValueError("x1 must exceed terminal minimum")
    L = [lower(n,k,A,j) for j in range(2,k)]
    base = prod(map(f,greedy([m+1]*(k-2),m,x1)),start=Fraction(1))
    bound = prod(map(f,greedy(L,m,x1)),start=Fraction(1))
    assert bound <= base
    return base,bound

def check_assignment():
    for n,m,k in [(7,7,4),(11,11,5),(19,19,5),(23,29,5)]:
        A=(3**k).bit_length()
        L=sorted(lower(n,k,A,j) for j in range(2,k))
        x1=(3*n+1)//2
        g=greedy(L,m,x1)
        pool=[x for x in range(m+1,g[-1]+9) if eligible(x,m,x1)]
        feasible=[prod(map(f,c),start=Fraction(1)) for c in combinations(pool,len(L))
                  if all(x >= a for x,a in zip(c,L))]
        assert max(feasible)==prod(map(f,g),start=Fraction(1))

def check_prefixes():
    starts=checked=0
    for n in range(3,200,2):
        x,A=n,0
        rec=[]
        for k in range(1,25):
            y=3*x+1
            a=(y & -y).bit_length()-1
            x=y>>a
            A+=a
            rec.append((x,A))
            if 2**A>3**k:
                starts+=1
                for j,(xj,Aj) in enumerate(rec[:-1],1):
                    assert 2**Aj*xj-3**j*n >= 3**j-2**j
                    assert xj >= lower(n,k,A,j)
                    checked+=1
                break
    assert (starts,checked)==(91,141)

def main():
    check_assignment()
    check_prefixes()
    tests=strict=0
    examples=[]
    for m in range(7,150,4):
        if m%3==0:
            continue
        for k in range(3,26):
            P=3**k
            A=P.bit_length()
            base,bound=envelope(m,m,k,A)
            tests+=1
            strict+=bound<base
            multiplier=f(m)*f((3*m+1)//2)
            if multiplier*bound < Fraction(2**A,P) <= multiplier*base:
                examples.append((m,k,A))
    assert (tests,strict,examples)==(552,368,[(107,17,27)])
    for bad in [(7,11,3,5),(5,5,3,5),(7,9,3,5),(7,7,2,3)]:
        try:
            envelope(*bad)
        except ValueError:
            pass
        else:
            raise AssertionError("invalid input accepted")
    print(tests,strict,examples,"checked prefixes: 141")

if __name__=="__main__":
    main()
