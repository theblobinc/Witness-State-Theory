# SPDX-License-Identifier: MIT
"""Exact total-exponent residue counts and polynomial-descent envelope."""
from fractions import Fraction
from math import comb

def counts(k,B):
    if k < 1 or B < k:
        raise ValueError("requires B>=k>=1")
    words=sum(comb(a-1,k-1)*(1<<(B-a)) for a in range(k,B+1))
    bits=sum(comb(B,j) for j in range(k,B+1))
    assert words==bits
    return words,1<<B

def iterate(n,k):
    if n<=0 or n%2==0 or k<1:
        raise ValueError("positive odd start and positive depth required")
    x,A=n,0
    for _ in range(k):
        y=3*x+1
        a=(y & -y).bit_length()-1
        x=y>>a
        A+=a
    return x,A

def good_bound(n,k,B):
    P=3**k
    return Fraction(n*P,1<<(B+1)) + Fraction(P,1<<k) - 1

def main():
    for k in range(1,9):
        B=7*k//4
        N,Q=counts(k,B)
        bad=sum(iterate(n,k)[1]<=B for n in range(1,2*Q,2))
        assert bad==N
        for n in range(1,2*Q,2):
            assert (iterate(n,k)[1]<=B)==(iterate(n+2*Q,k)[1]<=B)
    for k in range(1,101):
        B=7*k//4
        N,Q=counts(k,B)
        p=Fraction(N,Q)
        assert p<=Fraction(3,4)**k*Fraction(7,6)**B
        assert p**4<=Fraction(823543,884736)**k
    rows=[]
    seen=good=0
    for L in range(4,13):
        X=1<<L
        k=4*L//7
        B=7*k//4
        N,Q=counts(k,B)
        observed=local_good=0
        for n in range(1,X+1,2):
            x,A=iterate(n,k)
            seen+=1
            if A<=B:
                observed+=1
            else:
                assert x<=good_bound(n,k,B)
                local_good+=1
        assert observed*Q<=N*(X//2+Q)
        good+=local_good
        rows.append((L,k,B,N,observed,local_good))
    assert (seen,good)==(4088,2530)
    assert rows==[(4,2,3,4,4,4),(5,2,3,4,8,8),(6,3,5,16,16,16),
                  (7,4,7,64,29,35),(8,4,7,64,64,64),(9,5,8,93,93,163),
                  (10,5,8,93,186,326),(11,6,10,386,386,638),
                  (12,6,10,386,772,1276)]
    for args in [(0,1),(2,1)]:
        try:
            counts(*args)
        except ValueError:
            pass
        else:
            raise AssertionError("invalid domain accepted")
    print("verified 1-8 periods, 1-100 decay, 4088 starts, 2530 good envelopes")

if __name__=="__main__":
    main()
