#!/usr/bin/env python3
"""Exact rational controls for sparse R3 half-defect margin certificate.
The decimal convergence display is illustrative, not a proof by sampling.
"""
from fractions import Fraction
from math import comb, sqrt, pi
import json

def r(l):
    return Fraction(comb(l,l//2), 2**l)

def exact_model(name,b,m):
    if name=='all_tate':
        u=lambda j:(b-2)**j
        h=b**m
    elif name=='sign':
        u=lambda j:(b-2)**j if j%2==0 else 0
        h=(b**m+(4-b)**m)//2
    elif name=='torus':
        assert b==4
        u=lambda j:comb(j,j//2) if j%2==0 else 0
        h=comb(2*m,m)
    else: raise ValueError(name)
    h1=sum(comb(m,l)*2**l*u(m-l) for l in range(m+1))
    c=sum(comb(m,l)*comb(l,l//2)*u(m-l) for l in range(m+1))
    assert h==h1
    return h,c

def interval(b,m,h,L,U):
    t=min(Fraction(1),Fraction(sum(comb(m,l)*2**l*(b-2)**(m-l)
                    for l in range(m+1) if l<L or l>U),h))
    return (1-t)*r(U),(1-t)*r(L)+t

def main():
    cases=[('all_tate',2),('all_tate',7),('sign',5),('torus',4)]
    checks=0; out=[]
    for name,b in cases:
        for m in range(1,81):
            h,c=exact_model(name,b,m)
            ratio=Fraction(c,h)
            for L,U in [(0,m),(m//b,min(m,(3*m+b-1)//b)),(m//2,m//2)]:
                lo,hi=interval(b,m,h,L,U)
                assert lo<=ratio<=hi,(name,b,m,L,U,lo,ratio,hi)
                checks+=1
        row={'model':name,'b':b,'target_sqrt_b_over_pi':round(sqrt(b/pi),9),'samples':[]}
        for m in [16,64,256,1024]:
            h,c=exact_model(name,b,m)
            row['samples'].append({'m':m,'sqrt_m_c_over_h':round(sqrt(m)*float(Fraction(c,h)),9)})
        out.append(row)
    print(json.dumps({'exact_interval_checks':checks,'failures':0,
          'convergence_illustration':out},sort_keys=True))
if __name__=='__main__':main()
