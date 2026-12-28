# SPDX-License-Identifier: MIT
"""Exact finite first-crossing survivor densities and density-decay check."""
from fractions import Fraction

def row(k):
    if k < 0:
        raise ValueError("nonnegative depth required")
    W=[1]
    for j in range(1,k+1):
        B=(3**j).bit_length()-1
        V=[0]*(B+1)
        prefix=0
        for a in range(1,B+1):
            if a-1<len(W):
                prefix+=W[a-1]
            V[a]=prefix
        W=V
    return W

def density(k):
    W=row(k)
    B=len(W)-1
    survivors=sum(w*(1<<(B-a)) for a,w in enumerate(W))
    return Fraction(survivors,1<<B),survivors,1<<B

def classify(n,k):
    x=n
    A=0
    no_cross=no_desc=True
    for j in range(1,k+1):
        y=3*x+1
        a=(y & -y).bit_length()-1
        x=y>>a
        A+=a
        no_cross &= (1<<A)<3**j
        no_desc &= x>=n
    return no_cross,no_desc

def cutoff(k):
    t=0
    for r in range(1,k+1):
        P=3**r
        B=sum(3**(r-1-j)*(1<<((3**j).bit_length()-1)) for j in range(r))
        t=max(t,B//((1<<P.bit_length())-P))
    return t

def main():
    expected=[(1,2),(3,8),(4,16),(13,64),(19,128),(64,512),
              (226,2048),(367,4096),(1295,16384),(2114,32768),
              (7495,131072),(27328,524288)]
    assert density(0)==(Fraction(1),1,1)
    for k,(s,q) in enumerate(expected,1):
        p,count,period=density(k)
        assert (count,period)==(s,q)
        if k<=8:
            observed=0
            for n in range(1,2*period,2):
                w,d=classify(n,k)
                observed+=w
                assert not w or d
                assert not (d and not w) or n<=cutoff(k)
                assert classify(n+2*period,k)[0]==w
            assert observed==count
    for k in range(1,101):
        p,_,_=density(k)
        B=(3**k).bit_length()-1
        assert p <= Fraction(3,5)**k*Fraction(4,3)**B
        assert p**5 <= Fraction(65536,84375)**k
    try:
        density(-1)
    except ValueError:
        pass
    else:
        raise AssertionError("negative depth accepted")
    print("depths 1-8 direct residue check; 1-100 exact bound; expected 1-12 verified")

if __name__=="__main__":
    main()
