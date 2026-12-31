#!/usr/bin/env python3
"""Exact arithmetic regression for the R3 Tate-padding elimination identities.
Not verification of the geometric premises or a Hodge leaf closure.
"""
from math import comb
import json,random

def star(a,b):
    return [sum(comb(m,l)*a[l]*b[m-l] for l in range(m+1)) for m in range(len(a))]

def B(n,x): return star([n**l for l in range(len(x))],x)

def sub(x,y): return [a-b for a,b in zip(x,y)]

def central(u): return star([comb(m,m//2) for m in range(len(u))],u)

def F(h,f,c): return [a-2*b-d for a,b,d in zip(h,f,c)]

def main():
    rng=random.Random(20261230)
    count=0
    for n in (0,1,2,10,35831807):
        for _ in range(100):
            u=[1]+[rng.randrange(1,1000) for m in range(1,16)]
            h=B(2,u); c=central(u)
            D=[0]+[rng.randrange(a+1) for a in h[1:]]
            f=[rng.randrange(a+1) for a in D]
            a=sub(h,D)
            hy=B(n,h); ay=B(n,a); Dy=B(n,D); cy=central(B(n,u))
            fy=[f[m]+sum(comb(m,l)*n**l*D[m-l] for l in range(1,m+1)) for m in range(len(h))]
            assert sub(hy,ay)==Dy
            assert cy==B(n,c)
            assert B(2,B(n,u))==hy
            rhs=B(n,F(h,f,c)); gap=sub(D,f)
            exact=[rhs[m]-2*sum(comb(m,l)*n**l*gap[m-l] for l in range(1,m+1)) for m in range(len(h))]
            assert F(hy,fy,cy)==exact
            assert all(x<=y for x,y in zip(exact,rhs))
            assert all(x<=y for x,y in zip(fy,Dy))
            count+=1
    # exact parity example, including very large engineered Tate rank
    parity_count=0
    for n in (0,1,2,10,1000,35831807):
        for m in range(1,41):
            h=(n+3)**m; signed=(n+1)**m; D=(h-signed)//2
            c=sum(comb(m,l)*comb(l,l//2)*(n+1)**(m-l) for l in range(m+1))
            assert h-2*D==signed
            assert c>=signed
            assert h-2*D-c<=0
            parity_count+=1
    print(json.dumps({'identity_cases': count,'powers_per_case':16,'formal_parity_cases':parity_count,'failures':0,'scope':'integer convolution and formal parity; no geometric or Lean qualification'},sort_keys=True))
if __name__=='__main__': main()
