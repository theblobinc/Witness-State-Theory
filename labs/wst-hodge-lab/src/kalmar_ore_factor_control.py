"""Independent specialized Ore product check L32 = Q12 L20.

Compute coefficient jets of L20 through order 12 from the exact
Gauss-Manin system; use the Leibniz rule on D^i L20. This independently
tests the paper-level right-factor proof without expansion over Q(z).
"""
import argparse,json
from pathlib import Path
from math import factorial,comb
import numpy as np
from kalmar_compact_gauss_manin import columns,verify
from kalmar_exact_gauss_manin import grid,polys,table,multiply_Q
from kalmar_cyclic_rank_probe import arrays,inv,convolution

def jet(c,extra=12):
    verify(c);r=c['pole_level'];z=c['specialization'];m=c['modulus'];P=polys(table(*c['primes']));B=list(map(tuple,c['basis_monomials']));d=len(B);nmax=d+extra
    Ls={(ax,a):v for ax,a,v in columns(r,P)};Hs={(ax,a):v for ax,a,v in columns(r+1,P)}
    L=[Ls[ax,tuple(a)] for ax,a in c['lower_divergences']]+[{a:[1,0]} for a in B]
    H=[multiply_Q(P,a) for a in B]+[Hs[ax,tuple(a)] for ax,a in c['upper_divergences']]
    L0,L1=arrays(L,grid(r),m);H0,H1=arrays(H,grid(r+1),m)
    Li=inv((L0+z*L1)%m,m);Hi=inv((H0+z*H1)%m,m)
    Q={a:-z*v for a,v in P.items()};Q[0,0]+=1
    coeffs=[convolution(Q,Q),{a:-2*v for a,v in convolution(Q,P).items()},convolution(P,P)]
    b=[];w=np.zeros(len(L0),dtype=np.int64)
    for k in range(nmax+1):
        rhs=np.array([coeffs[k].get(a,0)%m for a in grid(r)],dtype=np.int64) if k<3 else np.zeros(len(L0),dtype=np.int64)
        w=Li@((rhs-L1@w)%m)%m;b.append(w[-d:].copy())
    rhs=np.zeros((len(H0),d),dtype=np.int64);idx={a:i for i,a in enumerate(grid(r+1))}
    for j,a in enumerate(B):
        for v,k in P.items():rhs[idx[(a[0]+v[0],a[1]+v[1])],j]=(2*r+1)*pow(2,-1,m)*k%m
    C=[];w=Hi@rhs%m
    for k in range(nmax):
        C.append(w[:d].T.copy());w=(-Hi@((H1@w)%m))%m
    F=[np.eye(d,dtype=np.int64)]
    for n in range(nmax):
        F.append(sum((C[k]@F[n-k])%m for k in range(n+1))%m*pow(n+1,-1,m)%m)
    Y=[sum((b[k]@F[n-k])%m for k in range(n+1))%m for n in range(nmax+1)]
    # W_k contains coefficient of h^k in the derivative rows of Y.
    W=[np.array([Y[j+k]*(factorial(j+k)*pow(factorial(k),-1,m)%m)%m for j in range(d)],dtype=np.int64) for k in range(extra+1)]
    rhs=[Y[d+k]*(factorial(d+k)*pow(factorial(k),-1,m)%m)%m for k in range(extra+1)]
    Wi=inv(W[0],m);lam=[]
    for k in range(extra+1):
        v=(rhs[k]-sum((lam[j]@W[k-j])%m for j in range(k)))%m
        lam.append(v@Wi%m)
        assert np.array_equal(sum((lam[j]@W[k-j])%m for j in range(k+1))%m,rhs[k])
    # Ordinary derivative values of coefficient a_j(z), with a_d=1.
    jets=np.zeros((extra+1,d+1),dtype=np.int64)
    for k in range(extra+1):jets[k,:d]=(-lam[k]*(factorial(k)%m))%m
    jets[0,d]=1
    return jets

def ore_check(c,old):
    m=c['modulus'];d=c['dimension'];n=32
    assert old['modulus']==m and old['specialization']==c['specialization']
    jets=jet(c,n-d)
    # Exact modular Leibniz coefficient rows D^i L_d at point z0.
    A=np.zeros((n-d+1,n+1),dtype=np.int64)
    for i in range(n-d+1):
        for j in range(d+1):
            for k in range(i+1):
                A[i,i-k+j]=(A[i,i-k+j]+comb(i,k)*int(jets[k,j]))%m
    v=np.array(old['specialized_monic_coefficients_low_to_high'],dtype=np.int64)
    rest=v.copy();q=np.zeros(n-d+1,dtype=np.int64)
    for i in range(n-d,-1,-1):
        q[i]=rest[d+i];rest=(rest-q[i]*A[i])%m
    assert not np.any(rest) and np.array_equal(q@A%m,v) and q[-1]==1
    return {'primes':c['primes'],'specialization':c['specialization'],'modulus':m,'left_quotient_order':12,
            'left_quotient_coefficients_low_to_high_mod_p':list(map(int,q)),
            'all_33_product_coefficients_verified':True,'compact_coefficient_jet_order':12}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--old',type=Path,required=True);p.add_argument('--compact',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    old={tuple(r['primes']):r for r in json.loads(a.old.read_text())['rows']};out=[]
    for c in json.loads(a.compact.read_text())['certificates']:
        r=ore_check(c,old[tuple(c['primes'])]);out.append(r);print(c['primes'],r['left_quotient_order'],flush=True)
    a.json_out.write_text(json.dumps({'schema':'wst-kalmar-ore-specialization-control/v1','pencils':out,'scope':'modular specialized full coefficient comparison; rational right-factor proof is in compact reduction note'},sort_keys=True,separators=(',',':'))+'\n')
