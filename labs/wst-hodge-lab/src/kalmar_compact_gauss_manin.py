"""Compact-support pole reduction for Kalmár double-cover periods.

Enlarge the primitive support in the differentiated coordinate by one.
Extreme outer coefficients cancel identically. This removes the
spurious 12 directions of the earlier restricted-support presentation.
"""
import argparse,json
from pathlib import Path
from kalmar_exact_gauss_manin import grid,polys,table,divergence,multiply_Q,Rank,evaluated

def columns(r,P):
    allowed=set(grid(r))
    for ax in (0,1):
        bounds=[2*r-2,2*r-2];bounds[ax]+=1
        for a in ((i,j) for i in range(-bounds[0],bounds[0]+1) for j in range(-bounds[1],bounds[1]+1)):
            raw=divergence(r,P,ax,a)
            col={k:v for k,v in raw.items() if v!=[0,0]}
            assert set(col)<=allowed, (r,ax,a)
            yield ax,a,col

def build(p,q,z=17,modulus=65521):
    from kalmar_exact_gauss_manin import grid
    P=polys(table(p,q));r=2;rows=grid(r);R=Rank(modulus);lo=[];B=[]
    for ax,a,col in columns(r,P):
        if R.append(evaluated(col,rows,z,modulus)):lo.append([ax,list(a)])
    for a in rows:
        if R.append(evaluated({a:[1,0]},rows,z,modulus)):B.append(a)
    assert len(B)==20,(p,q,len(B));assert len(lo)==61
    upper=grid(r+1);S=Rank(modulus);hi=[]
    for a in B:assert S.append(evaluated(multiply_Q(P,a),upper,z,modulus))
    for ax,a,col in columns(r+1,P):
        if S.append(evaluated(col,upper,z,modulus)):hi.append([ax,list(a)])
    assert len(S.basis)==len(upper) and len(hi)==149
    return {'primes':[p,q],'pole_level':r,'specialization':z,'modulus':modulus,
            'basis_monomials':B,'lower_divergences':lo,'upper_divergences':hi,
            'lower_size':len(rows),'upper_size':len(upper),'dimension':len(B),
            'lower_pivot_product_mod_p':R.det,'upper_pivot_product_mod_p':S.det,
            'support':'primitive differentiated coordinate extended by one; zero outer coefficients removed'}

def verify(c):
    P=polys(table(*c['primes']));r=c['pole_level'];z=c['specialization'];mod=c['modulus'];B=list(map(tuple,c['basis_monomials']))
    assert r==2 and len(B)==20
    for lev,key,pivot in [(r,'lower_divergences','lower_pivot_product_mod_p'),(r+1,'upper_divergences','upper_pivot_product_mod_p')]:
        rows=grid(lev);R=Rank(mod);lookup={(ax,a):col for ax,a,col in columns(lev,P)}
        if lev==r+1:
            for a in B:assert R.append(evaluated(multiply_Q(P,a),rows,z,mod))
        for ax,a in c[key]:assert R.append(evaluated(lookup[ax,tuple(a)],rows,z,mod))
        if lev==r:
            for a in B:assert R.append(evaluated({a:[1,0]},rows,z,mod))
        assert len(R.basis)==len(rows) and R.det==c[pivot]!=0

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--pairs',default='2,3');p.add_argument('--json-out',type=Path,required=True);a=p.parse_args();out=[]
    for pair in a.pairs.split(';'):
        P,Q=map(int,pair.split(','));c=build(P,Q);verify(c);out.append(c);print(P,Q,c['dimension'],flush=True)
    a.json_out.write_text(json.dumps({'schema':'wst-kalmar-compact-gauss-manin/v1','certificates':out},sort_keys=True,separators=(',',':'))+'\n')
