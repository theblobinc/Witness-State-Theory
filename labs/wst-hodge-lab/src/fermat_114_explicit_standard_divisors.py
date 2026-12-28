#!/usr/bin/env python3
"""Exact Fourier intersection certificates for d=2,3 standard surface words."""
import sympy as S
from math import gcd
import json
M=114
x=S.Symbol('x');phi=S.Poly(S.cyclotomic_poly(M,x),x);n=phi.degree()
R=[tuple(int(S.Poly(x**j,x).rem(phi).nth(i)) for i in range(n)) for j in range(M)]
def average(table,a,d,expect):
    v=[0]*n
    for j,k,inter in table:
        exponent=(a*j+k)%M
        for i,c in enumerate(R[exponent]):v[i]+=inter*c
    assert v==[expect*len(table)]+[0]*(n-1),(d,a,v)
def run():
    q2=M//2;q3=M//3
    self2=M*(2+q2-M)
    tab2=[]
    for j in range(M):
        for h in (0,1):
            inter=(self2 if h==0 else M*q2) if j==0 else M*((h==0)+(h==j%2))
            tab2.append((j,57*(j+h),inter))
    self3=M*(3+q3-M)
    tab3=[]
    for j in range(M):
        for r in range(3):
            s=(j-r)%3
            inter=(self3 if r==s==0 else 3*q3**2) if j==0 else M*((r==s)+(r==0)+(s==0))
            tab3.append((j,38*(r+2*s),inter))
    for d,tab,expect in [(2,tab2,-57),(3,tab3,-38)]:
        for a in range(1,M):
            if d*a%M:
                w=[(a+j*M//d)%M for j in range(d)]+[(-d*a)%M]+([57] if d==2 else [])
                assert all(0<b<M for b in w)
                assert all(sum(u*b%M for b in w)==2*M for u in range(1,M) if gcd(u,M)==1)
                average(tab,a,d,expect)
    U,V,W=S.symbols('U V W')
    for delta in (-1,1):assert S.expand(U**2+V**2+2*delta*U*V-(U+delta*V)**2)==0
    assert S.expand(U**3+V**3+W**3-3*U*V*W-(U+V+W)*(U**2+V**2+W**2-U*V-U*W-V*W))==0
    return dict(schema='wst-fermat-114-explicit-standard-divisors/v1',degree=M,
       d2=dict(equations=['x2^2=lambda*x0*x1','x3^57=i*(x0^57-x1^57)'],field=['lambda^57=-2','i^2=-1'],
           translates=len(tab2),self_intersection=self2,nonzero_projection=-57,words=M-2),
       d3=dict(equations=['x3^3=lambda*x0*x1*x2','x0^38+x1^38+x2^38=0'],field=['lambda^38=-3','omega^2+omega+1=0'],
           translates=len(tab3),self_intersection=self3,nonzero_projection=-38,words=M-3),
       intersection_table_summary={'d2_j0':[self2,M*q2],'d2_j_nonzero_even':[2*M,0],'d2_j_odd':[M,M],
           'd3_j0':[self3,3*q3**2,3*q3**2],'d3_j_nonzero':'114*(indicator(r=s)+indicator(r=0)+indicator(s=0)), r+s=j mod3'},
       scope='Exact Fourier sums for intersection tables justified by the smooth complete-intersection and local intersection argument in companion note. These are actual supplemental surface divisors, not the exceptional beta cycle.')
if __name__=='__main__':print(json.dumps(run(),indent=2,sort_keys=True))
