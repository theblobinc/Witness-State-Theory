# SPDX-License-Identifier: MIT
"""Exact signed endpoint-displacement dual test, with scoped controls."""
from math import gcd

def data(word):
    A,S=0,0
    for a in word:
        if a<1:
            raise ValueError("positive exponents required")
        S=3*S+(1<<A)
        A+=a
    P=3**len(word)
    D=1<<A
    if D<=P:
        raise ValueError("positive final ratio gap required")
    return A,D,P,S

def displacement(word, minimum=3):
    if minimum<1 or minimum%2==0:
        raise ValueError("positive odd minimum required")
    A,D,P,S=data(word)
    E=D-P
    t0=0 if E==1 else (S*pow(2*D,-1,E))%E
    cap=(S-minimum*E)//(2*D)
    t=t0+E*((cap-t0)//E)
    n=(S-2*D*t)//E
    m=n+2*t
    assert (S-2*D*t)%E==0
    assert n>=minimum and n%2 and m>0 and m%2
    assert (t0<=cap)==(t>=0)
    return n,m,t,t0,cap

def iterate(n,word):
    x=n
    for a in word:
        y=3*x+1
        witness=(y & -y).bit_length()-1
        assert witness==a
        x=y>>a
    return x

def words(k):
    P=3**k
    Amin=P.bit_length()
    def rec(j,A,w):
        if j==k:
            for a in range(Amin,Amin+3):
                if a>A:
                    yield tuple(w+[a-A])
            return
        B=(3**j).bit_length()-1
        for a in range(A+1,B+1):
            yield from rec(j+1,a,w+[a-A])
    yield from rec(1,0,[])

def main():
    counts=[0]*6
    per=[]
    for k in range(1,11):
        local=0
        for word in words(k):
            A,D,P,S=data(word)
            E=D-P
            n,m,t,t0,cap=displacement(word)
            r=((D-S)*pow(P,-1,2*D))%(2*D)
            if r==1:
                r+=2*D
                counts[1]+=1
            assert r==n and iterate(n,word)==m
            h=gcd(S,E)
            assert h==gcd(t,E)
            H=(k-1)//6
            if h>H and h<E:
                assert t<0
                counts[2]+=1
            if t<0:
                assert -t>=E-t0>=h
                if h>1:
                    counts[3]+=1
            else:
                counts[4]+=1
            counts[5]+=E==1
            counts[0]+=1
            local+=1
        per.append(local)
    assert counts==[2370,1,373,308,0,1]
    assert per==[3,3,6,9,21,36,90,255,519,1428]
    # Cycle positive branch at the excluded start 1.
    assert displacement((2,),minimum=1)==(1,1,0,0,0)
    # Strict ascent with final D>P but earlier crossing, so NOT P2 failure.
    w=(4,1,1,1,1,2,2,1,2,1,1,2,1,1,1,2,3)
    assert data(w)==(27,134217728,129140163,1106233681)
    assert displacement(w)==(165,167,1,1,4)
    assert iterate(165,w)==167
    assert (1<<w[0])>3
    for bad in [(),(1,),(0,)]:
        try:
            displacement(bad)
        except ValueError:
            pass
        else:
            raise AssertionError("invalid word accepted")
    print(counts,per,"cycle and non-first-crossing ascent controls passed")

if __name__=="__main__":
    main()
