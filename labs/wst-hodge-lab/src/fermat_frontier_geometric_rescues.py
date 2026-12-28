"""Exact replay of 168 signed certificate and 70/110 quotient identities.

Arithmetic only. See FERMAT_FRONTIER_GEOMETRIC_RESCUES.md for the
geometric arguments, known literature, and remaining obligations.
No external solver or approximations required to verify the witnesses.
"""
from collections import Counter
from itertools import permutations
from math import gcd
from fractions import Fraction as Q
import json
import sympy as sp

def hodge(m,w):
    assert len(w)%2==0 and all(0<x<m for x in w)
    assert all(sum(t*x%m for x in w)==len(w)//2*m for t in range(1,m) if gcd(t,m)==1)

def cancel(m,w):
    c=Counter(w);pairs=[]
    for x in range(1,m//2+1):
        y=m-x
        n=c[x]//2 if x==y else min(c[x],c[y])
        for _ in range(n):
            pairs.append([x,y]); c[x]-=1;c[y]-=1
    return sorted(c.elements()),pairs

def standard(m,d,a):
    assert m%d==0 and d*a%m
    return [(a+j*(m//d))%m for j in range(d)]+[(-d*a)%m]+([m//2] if d%2==0 else [])

def degree168():
    m=168;a=[1,25,79,121,127,151]
    # Reproducible literal witness, no optimization is trusted.
    specs=[("standard",2,1,1),("standard",2,9,-1),("standard",2,29,1),
           ("standard",3,9,1),("standard",3,25,1),("standard",3,27,1),
           ("standard",7,7,1),("surface",[2,58,126,150],1),
           ("surface",[7,84,119,126],-1)]
    factors=[]
    for s in specs:
        w=standard(m,s[1],s[2]) if s[0]=="standard" else s[1]
        hodge(m,w)
        v=[x if s[-1]>0 else m-x for x in w]
        hodge(m,v)
        factors.append(dict(spec=s,word=v))
    order=[1,7,8,6,3,2,0,4,5]
    cur=[];stages=[];peak=0
    for i in order:
        full=cur+factors[i]["word"]; hodge(m,full)
        out,pairs=cancel(m,full)
        assert Counter(full)==Counter(out)+Counter(x for p in pairs for x in p)
        hodge(m,out)
        stages.append(dict(factor=i,input=full,pairs=pairs,output=out))
        peak=max(peak,len(full));cur=out
    assert cur==a and peak==14
    assert sum(len(s["pairs"]) for s in stages)==17
    assert sum(len(f["word"]) for f in factors)==40
    return dict(degree=m,target=a,factors=factors,order=order,stages=stages,
                total_input_length=40,cancelled_pairs=17,maximum_join_length=peak)

def degree70():
    a=[1,20,24,42,61,62];m=70;hodge(m,a)
    A=sp.Matrix([[0,0,0,0,2,2],[0,0,0,7,0,1],[0,1,0,0,1,2],
                 [0,0,5,0,0,0],[6,0,0,0,2,0],[2,3,0,0,1,0]])
    w=sp.Matrix([1,2,2,1,2,3]);I=sp.eye(6);B=70*A.inv()
    assert A.det()==1400 and all(x.q==1 for x in B)
    assert A*B==B*A==70*I
    assert A*w==sp.ones(6,1)*10 and sum(w)==11
    assert B*sp.ones(6,1)==7*w
    aA=sp.Matrix([a])*A
    assert all(x%70==0 for x in aA)
    # quotient torus character alpha lifts as exponent aA/m in y coordinates.
    assert ((aA/70)*B)==sp.Matrix([a])
    return dict(degree=m,target=a,A=A.tolist(),B=B.tolist(),weights=list(w),
                weighted_degree=10,determinant=int(A.det()),alpha_A=list(aA),
                alpha_target_monomial=list(aA/70),index=sum(w)-10,
                degree140_pullback=[2*x for x in a])

def degree110():
    m=110;a=[1,31,81,91,71,55];hodge(m,a)
    assert len(set(a[:5]))==5
    orbit={p+(a[-1],) for p in permutations(a[:5])}
    assert len(orbit)==120
    assert {tuple(x%10 for x in v) for v in orbit}=={(1,1,1,1,1,5)}
    assert all(v[-1]%11==0 and sum(v[:5])%11==0 for v in orbit)
    # A transposition creates nonzero multiples of e_i-e_j mod 11.
    for i in range(5):
        for j in range(i+1,5): assert (a[i]-a[j])%11!=0
    assert 110**5//(10*11**4)==110000
    # Newton powers, e5=1 on n=1 chart.
    e=sp.symbols('e1:6');p=[sp.Integer(5)]
    for k in range(1,12):
        v=sum((-1)**(i-1)*e[i-1]*p[k-i] for i in range(1,min(k-1,5)+1))
        if k<=5:v+=(-1)**(k-1)*k*e[k-1]
        p.append(sp.expand(v))
    pol=sp.Poly(p[11].subs(e[4],1),e[3])
    assert pol.degree()==2
    assert pol.nth(2)==11*(2*e[0]**3-3*e[0]*e[1]+e[2])
    assert sp.expand(pol.as_expr().subs({e[0]:0,e[1]:0,e[2]:1}))==11*(e[3]**2+1)
    assert p[11].subs(e[4],0)!=0
    # Connect the other degree-110 seed to the same geometric anchor.
    surf=[24,79,62,55];b=[1,24,62,71,81,91];hodge(m,surf);hodge(m,b)
    assert Counter(a+surf)==Counter(b+[31,79,55,55])
    return dict(degree=m,target=a,permutation_orbit_size=len(orbit),
                diagonal_kernel_order=110000,group_order=13200000,
                conic_coefficients=[str(pol.nth(i)) for i in range(3)],
                conic_specialization="11*(e4**2+1)",
                other_seed=b,surface=surf,cancel_pairs=[[31,79],[55,55]])

def run():
    return dict(schema="wst-fermat-frontier-geometric-rescues/v1",
                degree168=degree168(),degree70=degree70(),degree110=degree110(),
                scope="Finite arithmetic replay; geometric conclusions depend on the separately documented classical theorems and quotient proofs.")

if __name__=="__main__":
    print(json.dumps(run(),sort_keys=True,indent=2,default=lambda x:int(x) if x.is_Integer else str(x)))
