"""Exact CM type and diagonal Galois tensor certificate for degree 114."""
import json
from math import gcd
from itertools import combinations_with_replacement
import sympy as S
m=114
A=(39,57,63,80,103);B=(1,25,43,57,102)
U=[u for u in range(1,m) if gcd(u,m)==1]
def age(a,u):return sum(u*x%m for x in a)//m
def run():
    assert sum(A)%m==sum(B)%m==0 and gcd(m,*A)==gcd(m,*B)==1
    a={u:age(A,u) for u in U};b={u:age(B,u) for u in U}
    assert set(a.values())==set(b.values())=={2,3}
    assert all(a[u]+b[u]==5 for u in U)
    assert all(a[u]==b[m-u] for u in U)
    stab=[v for v in U if all(a[u]==a[u*v%m] for u in U)]
    assert stab==[1]
    # No same-level Fermat curve triple with matching type.
    matches=[[],[]]
    for x,y in combinations_with_replacement(range(1,m),2):
        z=(-x-y)%m
        if z<y:continue
        s=[age((x,y,z),u) for u in U]
        for i,T in enumerate((a,b)):
            if s==[T[u]-1 for u in U]:matches[i].append([x,y,z])
    assert matches==[[],[]]
    # e = (1/m) sum zeta^j tensor zeta^-j, in the monomial basis
    # of K tensor K. Represent each side mod Phi_m, then form e.
    x=S.symbols('x');P=S.Poly(S.cyclotomic_poly(m,x),x);d=P.degree()
    powers=[]
    for j in range(m):
        r=S.rem(S.Poly(x**j,x),P);powers.append([int(r.nth(i)) for i in range(d)])
    E=[[sum(powers[j][i]*powers[(-j)%m][k] for j in range(m)) for k in range(d)] for i in range(d)]
    # At equal embeddings multiplication returns 1; every anti-diagonal
    # projection is governed by geometric sums of a root of unity.
    p=S.Poly(sum(E[i][k]*x**(i+k) for i in range(d) for k in range(d)),x)
    assert S.rem(p,P)==S.Poly(m,x)
    for u in U:
        assert [sum(powers[((1-u)*j)%m][i] for j in range(m)) for i in range(d)] == ([m]+[0]*(d-1) if u==1 else [0]*d)
    # Rational geometric projector via Ramanujan sums, checked at all characters.
    ram=[]
    for j in range(m):
        c=sum(int(d*S.mobius(m//d)) for d in S.divisors(gcd(m,j)))
        assert [sum(powers[(-u*j)%m][i] for u in U) for i in range(d)]==[c]+[0]*(P.degree()-1)
        ram.append(c)
    for k in range(m):
        assert [sum(ram[j]*powers[(k*j)%m][i] for j in range(m)) for i in range(d)]==([m]+[0]*(d-1) if gcd(k,m)==1 else [0]*d)
    gA=(23,0,0,23);gB=(1,0,0,0)
    assert sum(x*y for x,y in zip(A,gA))%m==sum(x*y for x,y in zip(B,gB))%m==1
    # Explicit conjugation x^j -> x^-j.
    J=S.Matrix.hstack(*(S.Matrix(powers[(-j)%m]) for j in range(d)))
    assert J*J==S.eye(d)
    return dict(schema="wst-fermat-114-cm-diagonal/v1",degree=m,field_rank=d,units=U,
      age_A=[a[u] for u in U],age_B=[b[u] for u in U],CM_type_A=[u for u in U if a[u]==2],
      CM_type_B=[u for u in U if b[u]==2],type_stabilizer=stab,curve_same_level_matches=matches,
      primitive_projector_ramanujan=ram,automorphism_A=gA,automorphism_B=gB,diagonal_tensor_denominator=m,diagonal_tensor_numerators=E,conjugation=[[int(v) for v in row] for row in J.tolist()],
      scope="Exact Hodge-type/field arithmetic. Actual CM abelian factors are obtained only through geometric H1-support correspondences.")
if __name__=="__main__":print(json.dumps(run(),sort_keys=True,separators=(",",":")))
