"""Scalar order-20 annihilator qualification for enlarged-support reduction."""
import argparse,json
from pathlib import Path
from math import factorial
import numpy as np
from kalmar_compact_gauss_manin import columns,build,verify
from kalmar_exact_gauss_manin import grid,polys,table,multiply_Q,Rank
from kalmar_cyclic_rank_probe import arrays,inv,convolution

def run(c):
    verify(c);r=c['pole_level'];z=c['specialization'];m=c['modulus'];P=polys(table(*c['primes']));B=list(map(tuple,c['basis_monomials']));d=len(B)
    Ls={(ax,a):v for ax,a,v in columns(r,P)};Hs={(ax,a):v for ax,a,v in columns(r+1,P)}
    L=[Ls[ax,tuple(a)] for ax,a in c['lower_divergences']]+[{a:[1,0]} for a in B]
    H=[multiply_Q(P,a) for a in B]+[Hs[ax,tuple(a)] for ax,a in c['upper_divergences']]
    L0,L1=arrays(L,grid(r),m);H0,H1=arrays(H,grid(r+1),m)
    Li=inv((L0+z*L1)%m,m);Hi=inv((H0+z*H1)%m,m)
    Q={a:-z*v for a,v in P.items()};Q[0,0]+=1
    coeffs=[convolution(Q,Q),{a:-2*v for a,v in convolution(Q,P).items()},convolution(P,P)]
    b=[];w=np.zeros(len(L0),dtype=np.int64)
    for k in range(d+1):
        rhs=np.array([coeffs[k].get(a,0)%m for a in grid(r)],dtype=np.int64) if k<3 else np.zeros(len(L0),dtype=np.int64)
        w=Li@((rhs-L1@w)%m)%m;b.append(w[-d:].copy())
    rhs=np.zeros((len(H0),d),dtype=np.int64);idx={a:i for i,a in enumerate(grid(r+1))}
    for j,a in enumerate(B):
        for v,k in P.items():rhs[idx[(a[0]+v[0],a[1]+v[1])],j]=(2*r+1)*pow(2,-1,m)*k%m
    C=[];w=Hi@rhs%m
    for k in range(d):
        C.append(w[:d].T.copy());w=(-Hi@((H1@w)%m))%m
    # Formal solution matrix about z, independently verify its ODE recurrence.
    F=[np.eye(d,dtype=np.int64)]
    for n in range(d):
        R=sum((C[k]@F[n-k])%m for k in range(n+1))%m
        F.append(R*pow(n+1,-1,m)%m)
        assert np.array_equal((n+1)*F[-1]%m,R)
    rows=[];rank=Rank(m)
    for n in range(d+1):
        v=sum((b[k]@F[n-k])%m for k in range(n+1))%m
        row=[int(x)*factorial(n)%m for x in v]
        if n<d:assert rank.append(row), (c['primes'],n)
        rows.append(row)
    W=np.array(rows[:d],dtype=np.int64);v=np.array(rows[d],dtype=np.int64)
    lam=v@inv(W,m)%m;assert np.array_equal(lam@W%m,v)
    return {'certificate':c,'cyclic_rank':d,'pivot_product_mod_p':rank.det,
            'specialized_monic_coefficients_low_to_high':[int(-x%m) for x in lam]+[1],
            'derivative_rows':rows}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--certificates',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args();out=[]
    for c in json.loads(a.certificates.read_text())['certificates']:
        r=run(c);s=run(build(*c['primes'],z=23,modulus=65519))
        out.append({'primary':r,'independent_control':s});print(c['primes'],r['cyclic_rank'],s['cyclic_rank'],flush=True)
    a.json_out.write_text(json.dumps({'schema':'wst-kalmar-compact-cyclic-order20/v1','pencils':out,'scope':'exact rational order-20 annihilator represented by finite determinant formula; cyclic rank within reduction, no irreducibility or individual-period minimality claim'},sort_keys=True,separators=(',',':'))+'\n')
