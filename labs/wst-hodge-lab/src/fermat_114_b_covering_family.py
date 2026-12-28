#!/usr/bin/env python3
"""Exact polynomial non-toric covering configuration for degree-114 B quotient.

The maps to (P^1)^3 are rational; normalized cyclic pullbacks are connected
higher-genus curves. The finite checks certify the input to the geometric
log-canonical uniruledness argument, not a rational ruling or Lean geometry.
"""
import json
from math import gcd
from functools import reduce
from collections import Counter
import sympy as S

N = 114
B = (1,25,43,57,102)
# zero,pole,one weights; build order
T = ((1,43,70),(25,44,45),(69,102,57))
s = S.Symbol('s')

def root_poly(roots):
    return S.Poly(S.prod(s-r for r in roots),s,domain=S.QQ)

def run():
    a = root_poly(range(1,4))
    b = root_poly(range(5,12))
    f = root_poly((13,14))
    r = root_poly(range(21,40))
    l = root_poly((41,))
    m = root_poly((43,))
    n = root_poly((0,))
    c = f.eval(0)**5*m.eval(0)/(a.eval(0)*b.eval(0)*l.eval(0))
    z1,p1 = c*a*b*l,f**5*m
    g = (z1-p1).exquo(n)
    z2,p2 = 3*a**5*f,b*g
    h = z2-p2
    z3,p3 = 5*b*h,a*f*r
    q = z3-p3
    # block, multiplicities; coordinates ordered (zero,pole,one).
    # Each pattern tuple entry is (value index,order), 0 means absent.
    rows = [
        ('a',a,((1,1),(1,5),(2,1))),
        ('b',b,((1,1),(2,1),(1,1))),
        ('f',f,((2,5),(1,1),(2,1))),
        ('g',g,((3,1),(2,1),(0,0))),
        ('h',h,((0,0),(3,1),(1,1))),
        ('r',r,((0,0),(0,0),(2,1))),
        ('q',q,((0,0),(0,0),(3,1))),
        ('l',l,((1,1),(0,0),(0,0))),
        ('m',m,((2,1),(0,0),(0,0))),
        ('n',n,((3,1),(0,0),(0,0))),
    ]
    prime=1000003
    def mod(p):
        return S.Poly.from_list([int(c.p)*pow(int(c.q),-1,prime)%prime for c in p.all_coeffs()],s,modulus=prime)
    mod_polys=[mod(p) for _,p,_ in rows]
    for i,mp in enumerate(mod_polys):
        assert mp.degree()==rows[i][1].degree()
        assert S.gcd(mp,mp.diff()).degree()==0
        for earlier in mod_polys[:i]:
            assert S.gcd(mp,earlier).degree()==0
    pols=((z1,p1,z1-p1),(z2,p2,z2-p2),(z3,p3,z3-p3))
    for i,ps in enumerate(pols):
        for value,poly in enumerate(ps,1):
            product=S.Poly(1,s,domain=S.QQ)
            for _,block,pat in rows:
                v,e=pat[i]
                if v==value:product*=block**e
            assert poly.monic()==product.monic()
        assert len(set(p.degree() for p in ps))==1
    # At a fixed nonspecial s0, scalar evaluation Jacobian on the
    # finite etale labelled-root cover is lower triangular. The
    # diagonal entries are Fi(s0)/ci; the root n varies with c.
    eval_point=-1
    assert all(mp.eval(eval_point)%prime for mp in mod_polys)
    def mod_scalar(x):
        return int(x.p)*pow(int(x.q),-1,prime)%prime
    evaluations=[mod_scalar(ps[0].eval(eval_point)/ps[1].eval(eval_point)) for ps in pols]
    assert all(v not in (0,1) for v in evaluations)
    diagonals=[mod_scalar(ps[0].eval(eval_point)/ps[1].eval(eval_point)/k)
               for ps,k in zip(pols,(c,3,5))]
    assert all(diagonals)
    jacobian_det=1
    for val in diagonals:jacobian_det=jacobian_det*val%prime
    assert jacobian_det
    bal=[[0]*3 for _ in T]; weights=[]; cert=[]
    for name,p,pat in rows:
        count=p.degree()
        ones=[i for i,(v,e) in enumerate(pat) if v==3]
        assert len(ones)<=1 and all(pat[i][1]==1 and not any(v for v,_ in pat[:i]) for i in ones)
        for i,(v,e) in enumerate(pat):
            if v:bal[i][v-1]+=count*e
        W=sum(T[i][v-1]*e for i,(v,e) in enumerate(pat) if v)
        k=gcd(W,N)
        weights.append(W); cert.append(dict(block=name,count=count,pattern=pat,weight=W,gcd=k))
    assert bal==[[11]*3,[17]*3,[24]*3]
    D=sum(x[0] for x in bal); R=sum(x['count']*x['gcd'] for x in cert)
    assert D==52 and R==5932 and R-N*D==4
    assert reduce(gcd,weights,N)==1
    special_points=sum(x['count'] for x in cert)
    genus=1-N+(N*special_points-R)//2
    assert special_points==85 and genus==1766
    # Birational base change chart: order (1,43,25,102,57), z5=1.
    # x=-z1/z2, y=-z3/(z1+z2), w=-(z1+z2+z3)/z4.
    x,y,w=S.symbols('x y w')
    z4=1/(w-1)
    p234=-w/(w-1)
    p12=p234/(1-y)
    z3c=-y*p12
    z2c=p12/(1-x)
    z1c=-x*z2c
    assert S.cancel(1+z1c+z2c+z3c+z4)==0
    assert S.cancel(-z1c/z2c-x)==0
    assert S.cancel(-z3c/(z1c+z2c)-y)==0
    assert S.cancel(-(z1c+z2c+z3c)/z4-w)==0
    # Monomial exponent check avoids expanding high powers:
    # z1 = +xy^0 w/[(w-1)(1-y)(1-x)]
    # z2 = -w/[(w-1)(1-y)(1-x)]
    # z3 = +yw/[(w-1)(1-y)], z4=1/(w-1)
    # exponent order x,y,w, (1-x),(1-y),(w-1)
    e=((1,0,1,-1,-1,-1),(0,0,1,-1,-1,-1),(0,1,1,0,-1,-1),(0,0,0,0,0,-1))
    factors=(x,y,w,1-x,1-y,w-1)
    signs=(1,-1,1,1)
    for zi,sign,ei in zip((z1c,z2c,z3c,z4),signs,e):
        assert S.cancel(zi-sign*S.prod(v**k for v,k in zip(factors,ei)))==0
    kummer_sign=S.prod(sign**k for sign,k in zip(signs,(1,43,25,102)))
    assert kummer_sign==-1
    exponents=tuple(sum(k*v for k,v in zip((1,43,25,102),col)) for col in zip(*e))
    assert exponents==(1,25,69,-44,-69,-171)
    assert tuple(v%N for v in exponents)==(1,25,69,70,45,57)
    assert tuple((v-(v%N))//N for v in exponents)==(0,0,0,-1,-1,-2)
    assert all(sum(t)==N*1 or sum(t)==N*2 for t in T)
    return dict(schema='wst-fermat-114-B-covering-family/v1',degree=N,character=B,
        triples_zero_pole_one=T,polynomial_roots={'a':list(range(1,4)),'b':list(range(5,12)),'f':[13,14],'r':list(range(21,40)),'l':[41],'m':[43],'n':[0]},
        f1_scalar=str(c),f2_scalar=3,f3_scalar=5,good_reduction_prime=prime,
        evaluation_point=eval_point,evaluations_mod_prime=evaluations,
        scalar_jacobian_diagonal_mod_prime=diagonals,scalar_jacobian_determinant_mod_prime=jacobian_det,
        blocks=cert,multidegrees=[11,17,24],total_degree=D,special_points=special_points,
        gcd_reward=R,canonical_threshold=N*D,canonical_upper_bound=N*D-R,
        connected=True,normalized_cyclic_pullback_genus=genus,
        quotient_chart_order=[1,43,25,102,57],quotient_monomial_exponents=exponents,quotient_kummer_sign=int(kummer_sign),kummer_generator_multiplier='(1-x)*(1-y)*(w-1)^2',
        scope='Exact polynomial and exponent checks; geometric covering-family dominance and log canonical formula documented separately. Pullbacks are higher-genus covering curves, not rational curves.')
if __name__=='__main__':print(json.dumps(run(),indent=2,sort_keys=True))
