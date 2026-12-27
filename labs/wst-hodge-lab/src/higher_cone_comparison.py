"""Exact residue normalization controls for octic and nonic surface curves.
General cone formula derived by duplication/reflection and linear factor.
These explicit curve orbits span the rational surface Hodge spaces.
"""
from itertools import permutations,product
from pathlib import Path
import json
import sympy as sp
import numpy as np
from fermat_surface_lattice import chars,root_coeff,digest
from fermat_cone_frontier import labels,delta

def polynomials(m):
    a,b,c,d,r=sp.symbols('a b c d r');x=(a,b,c,d)
    if m==8:
        q=a*a-r*b*c;g=sum((a*a)**(3-j)*(r*b*c)**j for j in range(4));P=b**4+c**4;Q=sp.I*d**4
        f=P+Q;h=P-Q;relation=r**4-2
    elif m==9:
        A,B,C=a**3,b**3,c**3;q=A+B+C;g=A*A+B*B+C*C-A*B-A*C-B*C
        P=r*a*b*c;Q=d**3;f=P+Q;h=P*P-P*Q+Q*Q;relation=r**3-3
    else:raise ValueError('degree')
    def reduce(z):return sp.Poly(sp.expand(z),r).rem(sp.Poly(relation,r)).as_expr()
    if reduce(q*g+f*h-sum(y**m for y in x))!=0:raise ValueError('equation')
    # Regular sequence: q irreducible and f is monic up to a nonzero
    # scalar in d. q is the rank-3 quadric or the smooth plane cubic.
    D=sp.Poly(sp.Matrix([q,g,f,h]).jacobian(x).det(),*x)
    coeff={tuple(i+1 for i in e):reduce(c) for e,c in D.terms() if max(e)<=m-2 and reduce(c)!=0}
    return r,coeff

def run(m,return_vectors=False):
    r,D=polynomials(m);root=root_coeff(m);n=root.shape[1]
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    def scale(a,k):return tuple(int(k)*x for x in a)
    def mul(a,b):
        z=np.zeros(n,dtype=np.int64)
        for i,x in enumerate(a):
            for j,y in enumerate(b):z+=int(x)*int(y)*root[(i+j)%m]
        return tuple(map(int,z))
    R=[tuple(map(int,x)) for x in root];one=R[0];diff=[add(x,scale(one,-1)) for x in R]
    sqrt2=add(R[1],R[7]) if m==8 else None
    g=np.array(list(product(range(m),repeat=3)),dtype=np.int32)
    f=np.zeros((len(g),n),dtype=np.int64);spec={}
    for a,z in D.items():
        # Gamma product / pi². Octic: r^5,r²,r³; nonic:
        # 4/r² or 4/r from the Gamma triplication identity.
        ((j,),co),=sp.Poly(z,r).terms()
        if m==8:
            p=j+{(1,4,5,6):5,(2,4,4,6):2,(2,3,4,7):3}[tuple(sorted(a))]
            # coefficients are pure imaginary: i=zeta²; r²=sqrt2.
            if p%2 or sp.re(co)!=0:raise ValueError('octic gamma')
            w=scale(R[2],int(sp.im(co))*2**(p//4))
            if p%4==2:w=mul(w,sqrt2)
        else:
            expected=2 if tuple(sorted(a))==(2,3,5,8) else 1
            if j!=expected:raise ValueError('nonic gamma')
            w=scale(one,int(co)*4)
        # Surface ordinary period coefficient -D*Gamma/(4*m^4*pi²).
        w=scale(w,-1)
        for x in a:w=mul(w,diff[x])
        spec[a]=w
        f+=np.array([mul(w,z) for z in R],dtype=np.int64)[(g@np.array(a[:3]))%m]
    den=4*m**4
    if np.any(f[:,1:]) or np.any(f[:,0]%den):raise ValueError('surface period')
    v=f[:,0]//den
    G=labels(m,True).astype(np.int32);z=np.zeros((len(G),n),dtype=np.int64)
    # Direct cone spectrum: residue determinant contributes m*mu^(m-u),
    # embedding contributes zeta^(sum base first-three); Gamma reflection
    # and pole-order normalization give -1/m*(1-zeta^-u).
    for a,w in spec.items():
        for u in range(1,m):
            ab=a[:3]+(u,m-u,a[3])
            w1=mul(scale(w,-1),mul(R[sum(a[:3])%m],add(one,scale(R[-u%m],-1))))
            z+=np.array([mul(w1,k) for k in R],dtype=np.int64)[(G[:,:5]@np.array(ab[:5]))%m]
    if np.any(z[:,1:]) or np.any(z[:,0]%(den*m)):raise ValueError('cone period')
    C=z[:,0]//(den*m)
    expected=-v[((G[:,:3]+1)%m)@np.array([m*m,m,1])]*delta(m)[(G[:,3]-G[:,4])%m]
    if not np.array_equal(C,expected):raise ValueError('cone comparison')
    H=chars(m,2);L={a for a in H if any(a[i]+a[j]==m for i in range(4) for j in range(i+1,4))}
    nonlinear={p for a in D for p in permutations(a)}
    if not nonlinear<=H or H!=nonlinear|L:raise ValueError('surface rational span')
    receipt={'degree':m,'surface_rank':len(H),'linear_support':len(L),'nonlinear_orbit_support':len(nonlinear),
    'union_support':len(nonlinear|L),'surface_period_sha256':digest(v),'cone_period_sha256':digest(C),
    'surface_max_abs_period':int(np.max(np.abs(v))),'cone_entrywise_comparisons':len(C),
    'nonlinear_seed_support':[list(a) for a in sorted(D)],
    'scope':'Explicit CI determinant and exact Gamma normalization; classical residue and integral Pham comparison as published inputs.'}
    return (receipt,v,C) if return_vectors else receipt
if __name__=='__main__':
    import sys
    result={'schema':'wst-hodge-higher-cone-comparison/v1','degrees':[run(m) for m in (8,9)]}
    Path(sys.argv[1]).write_text(json.dumps(result,sort_keys=True,indent=2)+'\n');print(result)
