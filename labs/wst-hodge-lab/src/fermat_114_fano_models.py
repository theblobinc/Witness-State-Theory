"""Exact minimal multipliers and explicit toric models for the 114 carrier.

Arithmetic and branch-quartic calculation only. Batyrev's geometric
theorems are invoked separately in the audit note.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import gcd
from functools import reduce
import json
import sympy as sp

M=114
A=(39,57,63,80,103)
B=(1,25,43,57,102)
KA=[(0,2,0,0,0),(1,0,1,3,0),(1,0,3,0,0),(2,0,0,1,4)]
KB=[(0,0,0,0,19),(0,0,0,2,0),(0,1,5,0,1),(1,5,0,0,1),(3,1,2,0,0)]
LA=(Q(5,19),Q(2,5),Q(17,95),Q(34,285),Q(11,285))
RA=(Q(7,95),Q(2,5),Q(23,95),Q(46,285),Q(7,57))
LB=(Q(241,1425),Q(211,1425),Q(217,1425),Q(12,25),Q(24,475))

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def normal(k,a):return min(k)==0 and any(k) and dot(k,a)%M==0
def feasible(a,lam,t):
    assert sum(lam)==1 and min(lam)>0
    # If k_i>floor(t/lambda_i), it cannot be a violating or tight normal.
    bounds=[int(t/x) for x in lam]; count=0; active=[]
    for k in product(*(range(x+1) for x in bounds)):
        if not normal(k,a):continue
        count+=1; s=dot(k,lam);assert s>=t,(a,k,s)
        if s==t:active.append(k)
    return dict(bounds=bounds,checked=count,active=active,lambda_=list(map(str,lam)))

def dual(a,K,weights,t):
    assert all(normal(k,a) for k in K)
    assert sum(weights)==1 and all(x>0 for x in weights)
    assert all(dot(weights,col)==t for col in zip(*K))
    return list(map(str,weights))

def toric_rays(K):return [tuple(x-k[-1] for x in k[:-1]) for k in K]
def minors_index(rows,rank):return reduce(gcd,(abs(int(sp.Matrix(s).det())) for s in combinations(rows,rank)),0)

def run():
    ta,tb=Q(4,5),Q(24,25)
    fa,ga,fb=feasible(A,LA,ta),feasible(A,RA,ta),feasible(B,LB,tb)
    wa=dual(A,KA,[Q(2,5)]+[Q(1,5)]*3,ta)
    wb=dual(B,KB,[Q(i,25) for i in [1,12,2,3,7]],tb)
    assert set(fa['active'])&set(ga['active'])==set(KA)
    assert set(fb['active'])==set(KB)
    # Positive dual weights force every active equation at the optimum.
    # A: solution affine line, with the two extra normals cutting the endpoints.
    z=sp.symbols('z'); x=sp.symbols('x:5')
    sol=(sp.Rational(7,20)-sp.Rational(9,4)*x[4],sp.Rational(2,5),
         sp.Rational(3,20)+sp.Rational(3,4)*x[4],sp.Rational(1,10)+x[4]/2,x[4])
    assert list(sp.linsolve([sum(x)-1]+[dot(k,x)-sp.Rational(4,5) for k in KA],x))==[sol]
    lo=(0,0,1,1,13); hi=(7,0,0,1,1)
    assert normal(lo,A) and normal(hi,A)
    assert sp.expand(dot(lo,sol)-sp.Rational(4,5))==sp.Rational(57,4)*(x[4]-sp.Rational(11,285))
    assert sp.expand(dot(hi,sol)-sp.Rational(4,5))==sp.Rational(-57,4)*(x[4]-sp.Rational(7,57))
    assert sp.Matrix([list(k) for k in KB]).det()!=0
    # A: primitive base direction d in M_A and its dual splitting.
    d=(-18,0,6,4); r=(-5,-1,4,0)
    assert all((x-20*y)%M==0 for x,y in zip(d,A))
    assert dot(r,A[:4])%M==0 and dot(r,d)==M
    assert tuple((x-20*y)//M for x,y in zip(d,A))==(-7,-10,-11,-14)
    assert tuple((RA[i]-LA[i])*M/ta for i in range(4))==tuple(Q(3,2)*x for x in d)
    # m N_F parameterization r=(s,2t,s+2u,3(s-u)).
    # Conditions r dot d=0 and r dot A=0 mod m are equivalent to this integral form.
    ar=toric_rays(KA); coords=[]
    for v in ar:
        s,t,u=v[0],v[1]//2,(v[2]-v[0])//2
        assert v==(s,2*t,s+2*u,3*(s-u))
        coords.append((s,t,u))
    assert minors_index(coords,3)==1
    assert all(dot((2,1,1,1),col)==4 for col in zip(*KA))
    # B: m N_B has index m in Z^4; primitive rays generate it.
    br=toric_rays(KB)
    assert all(reduce(gcd,(*v,dot(v,B[:4])//M),0)==1 for v in br)
    assert minors_index(br,4)==M
    assert all(dot((1,12,2,3,7),col)==24 for col in zip(*KB))
    # A generic branch quartic is smooth since the q=1 specialization
    # has no projective critical points; verify each affine chart exactly.
    u,v,w=sp.symbols('u v w'); F=u*v*w**2+u*v**3+u**3*w+w**4
    checks=[]
    for y in (u,v,w):
        G=sp.groebner([sp.diff(F,x).subs(y,1) for x in (u,v,w)],
                     *[x for x in (u,v,w) if x!=y],domain=sp.QQ)
        assert list(G)==[1];checks.append(str(y))
    return dict(schema="wst-fermat-114-fano-models/v1",
      A=dict(minimal_multiplier="5/4",fine_interior_dimension=1,
             endpoints=[fa,ga],dual=wa,primitive_base_character=d,
             base_monomial="t^20*z1^-7*z2^-10*z3^-11*z4^-14",
             splitting=r,fan_rays=coords,weights=[2,1,1,1],
             generic_equation="q^-1*y1^2 + q^-5*y2*y3*y4^2 + q^4*y2*y3^3 + y2^3*y4 + y4^4",
             smooth_branch_specialization_q1_charts=checks),
      B=dict(minimal_multiplier="25/24",fine_interior_dimension=0,
             point=fb,dual=wb,fan_rays_scaled=br,weights=[1,12,2,3,7],
             equation="y4*y5^3 + y3*y4^5*y5 + y3^5*y5^2 + y2^2 + y1^19*y3*y4"),
      scope="Exact lattice and Groebner calculations; Batyrev Fano models are paper-level, not Lean geometry.")

if __name__=="__main__":print(json.dumps(run(),sort_keys=True,indent=2))
