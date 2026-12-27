"""Residual-character comparison for the octic (no general transfer theorem).
Explicit geometric product of the contact surface curve with itself maps
four-to-one onto the (2,2,4) CI, up to fixed orientation convention.
Test all permutations of the two coordinate triples.
"""
from pathlib import Path
from itertools import permutations,product
import json
import numpy as np
from higher_cone_comparison import run as curve
from octic_contact_completion import exact_period
from fermat_product_frontier import push
from fermat_surface_lattice import chars,digest
from fermat_cone_frontier import labels

def parity(p):return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
def permute(v,g,p,m):
    n=g.shape[1]-1;x=g[:,np.argsort(p)]
    ix=((x[:,:n]-x[:,n:])%m)@np.array([m**j for j in range(n-1,-1,-1)])
    return parity(p)*v[ix]

def run():
    m=8;_,v,_=curve(m,True);w,meta=exact_period()
    g3=np.column_stack([np.array(list(product(range(m),repeat=3)),dtype=np.int32),np.zeros(m**3,dtype=np.int32)])
    g5=labels(m,True).astype(np.int32)
    P=push(m,v,v)
    if not np.array_equal(P,-4*w):raise ValueError('explicit product image')
    H=chars(m,4);S=chars(m,2)
    residual={a for a in H if not any(a[i]+a[j]==m for i in range(6) for j in range(i+1,6))}
    # A primitive target component can receive source Hodge contributions
    # only for the two glued characters below. Character lines are 1D.
    reachable=set();unreachable=set()
    for a in residual:
        t=sum(a[3:])%m;b=a[:3]+(t,);c=a[3:]+((-t)%m,)
        if b in S and c in S:
            if t!=4 or tuple(sorted(a[:3]))!=tuple(sorted(a[3:])) or tuple(sorted(a[:3])) not in ((1,5,6),(2,3,7)):
                raise ValueError('unexpected split')
            reachable.add(a)
        else:unreachable.add(a)
    covered=set();controls=[]
    for p in permutations(range(3)):
        for q in permutations(range(3)):
            lp=p+(3,);rp=q+(3,);perm=p+tuple(3+j for j in q)
            x=permute(v,g3,lp,m);y=permute(v,g3,rp,m)
            z=permute(w,g5,perm,m)
            if not np.array_equal(push(m,x,y),-4*z):raise ValueError('permuted product control')
            support={tuple(a[j] for j in perm) for a in meta['support']}
            covered|=support&residual
            controls.append({'left':list(p),'right':list(q),'image_period_sha256':digest(z)})
    if covered!=reachable:raise ValueError('split support coverage')
    return {'schema':'wst-hodge-octic-residual-product-comparison/v1','fixed_split_reachable':len(reachable),
      'fixed_split_unreachable':len(unreachable),'covered_reachable':len(covered),
      'controls':controls,'entrywise_comparisons':len(controls)*len(w),'generic_geometric_degree':4,'orientation_factor':-1,
      'scope':'Explicit geometric image control and block-equivariance; residual scalar comparison extends by multiplicity one, cone span handles integral differences at 2. Classical residue, Pham, Lefschetz, and Shioda-Katsura resolution/functoriality inputs only.'}
if __name__=='__main__':
    import sys
    r=run();Path(sys.argv[1]).write_text(json.dumps(r,sort_keys=True,indent=2)+'\n');print({k:v for k,v in r.items() if k!='controls'})
