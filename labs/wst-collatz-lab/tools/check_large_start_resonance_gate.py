# SPDX-License-Identifier: MIT
"""Exact near-resonance arithmetic gate for large-start first-crossing P2."""
from math import gcd, isqrt

def sign(p,q):
    """Sign of p/q-log2(3), by integer powers only."""
    if p < 0 or q < 1:
        raise ValueError("positive denominator and nonnegative numerator required")
    d=(1<<p)-3**q
    assert d!=0
    return 1 if d>0 else -1

def convergents(limit):
    if limit<1:
        raise ValueError("positive denominator cap required")
    p0,p1,q0,q1=0,1,1,0
    i=0
    out=[]
    while True:
        side=-1 if i%2==0 else 1
        a=0
        t=1
        while True:
            p=t*p1+p0
            q=t*q1+q0
            if sign(p,q)!=side:
                break
            if q>limit:
                return out
            a=t
            t+=1
        assert a>=1
        p,q=a*p1+p0,a*q1+q0
        out.append((p,q,side,a))
        p0,p1,q0,q1=p1,p,q1,q
        i+=1

def multiplier_cap(p,q):
    E=(1<<p)-3**q
    if E<=0:
        raise ValueError("upper approximation required")
    return isqrt(3**q//(3*q*E))

def candidates(limit):
    out=[]
    for p,q,side,_ in convergents(limit):
        if side>0:
            cap=min(multiplier_cap(p,q),limit//q)
            out.extend((d*q,d*p) for d in range(1,cap+1))
    return sorted(out)

def exact_gap_scan(limit):
    P,U=1,0
    hits=[]
    for k in range(1,limit+1):
        U=3*U+(1<<(P.bit_length()-1))
        P*=3
        A=P.bit_length()
        E=(1<<A)-P
        if 3*k*E<=P:
            hits.append((k,A,U//E))
    return hits

def main():
    conv=convergents(1000)
    assert conv==[(1,1,-1,1),(2,1,1,1),(3,2,-1,1),(8,5,1,2),
                  (19,12,-1,2),(65,41,1,3),(84,53,-1,1),
                  (485,306,1,5),(1054,665,-1,2)]
    caps=[(p,q,multiplier_cap(p,q)) for p,q,s,_ in conv if s>0]
    assert caps==[(2,1,1),(8,5,1),(65,41,0),(485,306,1)]
    allowed=candidates(1000)
    hits=exact_gap_scan(1000)
    assert allowed==[(1,2),(5,8),(306,485)]
    assert hits==[(1,2,1),(5,8,24),(306,485,72058)]
    assert all(T<k*k for k,A,T in hits if k>1)
    assert all((k,A) in allowed for k,A,_ in hits)
    # Exact margin gate, including two higher A buckets at every depth.
    upper={(p,q) for p,q,s,_ in conv if s>0}
    P,U,checked=1,0,0
    for k in range(1,1001):
        U=3*U+(1<<(P.bit_length()-1))
        P*=3
        for A in range(P.bit_length(),P.bit_length()+3):
            d=gcd(A,k)
            if (A//d,k//d) not in upper:
                E=(1<<A)-P
                assert E*k*k>d*d*U
                checked+=1
    assert checked==2927
    print('nonconvergent margin checks', checked)
    for bad in [0,-1]:
        try:
            convergents(bad)
        except ValueError:
            pass
        else:
            raise AssertionError("invalid cap accepted")
    print("convergents",conv,"caps",caps,"gap hits",hits)

if __name__=="__main__":
    main()
