"""Exact polynomial curl syzygies and cross-system right-factor controls.

For each pole level the exhibited curl syzygies show the selected
divergence columns span ALL allowed divergences over Q(z). A modular
rank witness proves these explicit syzygies are independent.
"""
import argparse,json
from pathlib import Path
from collections import defaultdict
import numpy as np
from kalmar_exact_gauss_manin import grid,polys,table,divergence,multiply_Q,Rank
from kalmar_compact_gauss_manin import columns,verify
from kalmar_cyclic_rank_probe import arrays,inv

def curl_certificate(c):
    verify(c);P=polys(table(*c['primes']));mod=c['modulus'];z=c['specialization'];out=[]
    for r in (2,3):
        cols={(ax,a):v for ax,a,v in columns(r,P)};keys=list(cols);R=Rank(mod);n=2*r-3
        for i in range(-n,n+1):
            for j in range(-n,n+1):
                a=(i,j)
                # (D_y potential,-D_x potential) in the two primitive slots.
                terms={}
                for ax,sign in [(0,1),(1,-1)]:
                    for v,coeff in divergence(r-1,P,1-ax,a).items():
                        if coeff!=[0,0]:terms[ax,v]=[sign*k for k in coeff]
                assert set(terms)<=set(cols)
                total=defaultdict(lambda:[0,0,0])
                for key,(s,t) in terms.items():
                    for u,(v,w) in cols[key].items():
                        C=total[u];C[0]+=s*v;C[1]+=s*w+t*v;C[2]+=t*w
                assert all(v==[0,0,0] for v in total.values())
                assert R.append([(terms.get(k,(0,0))[0]+z*terms.get(k,(0,0))[1])%mod for k in keys])
        expected=(4*r-5)**2
        assert len(R.basis)==expected
        assert len(keys)-expected==len(grid(r))-20
        out.append({'pole':r,'primitive_columns':len(keys),'exact_independent_curl_syzygies':expected,
                    'divergence_rank':len(keys)-expected,'pivot_product_mod_p':R.det})
    return out

def system(c,compact,z,mod):
    P=polys(table(*c['primes']));r=c['pole_level'];B=list(map(tuple,c['basis_monomials']));d=len(B)
    if compact:
        lo={(ax,a):v for ax,a,v in columns(r,P)};hi={(ax,a):v for ax,a,v in columns(r+1,P)}
        L=[lo[ax,tuple(a)] for ax,a in c['lower_divergences']]
        H=[hi[ax,tuple(a)] for ax,a in c['upper_divergences']]
    else:
        L=[divergence(r,P,ax,tuple(a)) for ax,a in c['lower_divergences']]
        H=[divergence(r+1,P,ax,tuple(a)) for ax,a in c['upper_divergences']]
    L+= [{a:[1,0]} for a in B]
    H=[multiply_Q(P,a) for a in B]+H
    L0,L1=arrays(L,grid(r),mod);H0,H1=arrays(H,grid(r+1),mod)
    Li=inv((L0+z*L1)%mod,mod);Hi=inv((H0+z*H1)%mod,mod)
    rhs=np.zeros((len(H0),d),dtype=np.int64);idx={a:i for i,a in enumerate(grid(r+1))}
    for j,a in enumerate(B):
        for v,k in P.items():rhs[idx[(a[0]+v[0],a[1]+v[1])],j]=(2*r+1)*pow(2,-1,mod)*k%mod
    C=(Hi@rhs%mod)[:d].T
    return B,Li,L1,C

def factor_control(old,new):
    z=new['specialization'];mod=new['modulus']
    B32,_,_,C32=system(old,False,z,mod);B20,Li,L1,C20=system(new,True,z,mod)
    rows=grid(2);idx={a:i for i,a in enumerate(rows)}
    rhs=np.zeros((len(rows),len(B32)),dtype=np.int64)
    for j,a in enumerate(B32):rhs[idx[a],j]=1
    W=Li@rhs%mod;T=W[-20:].T
    Tprime=(-Li@((L1@W)%mod)%mod)[-20:].T
    assert np.array_equal((Tprime+T@C20)%mod,(C32@T)%mod)
    rank=Rank(mod)
    for v in T:rank.append(list(map(int,v)))
    assert len(rank.basis)==20
    return {'specialization':z,'modulus':mod,'map_rank':len(rank.basis),'intertwining_checked':True}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--old',type=Path,required=True);p.add_argument('--compact',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    old={tuple(c['primes']):c for c in json.loads(a.old.read_text())['certificates']};out=[]
    for c in json.loads(a.compact.read_text())['certificates']:
        pair=tuple(c['primes']);f=factor_control(old[pair],c);r=curl_certificate(c)
        out.append({'primes':pair,'curl':r,'factor_control':f});print(pair,r[0]['exact_independent_curl_syzygies'],r[1]['exact_independent_curl_syzygies'],f['map_rank'],flush=True)
    a.json_out.write_text(json.dumps({'schema':'wst-kalmar-compact-relation-certificate/v1','pencils':out,'scope':'exact polynomial curl identities and rank certificates; modular intertwining control supports the paper-level derivative proof'},sort_keys=True,separators=(',',':'))+'\n')
