"""General degree integral Fourier-function surface lattice, no sextic tables.
Hodge functions on (Z/m)^3 are integral evaluations on primitive Pham
generators. Geometric identification uses classical Pham and Lefschetz (1,1).
"""
from itertools import product
from math import gcd
from pathlib import Path
import hashlib,json
import numpy as np
from sympy import Poly,cyclotomic_poly,Symbol
from sympy import factorint
from shioda_surface import relation_rows
from independent_rank import rank_mod2,rank_mod3

def digest(a):return hashlib.sha256(np.asarray(a,dtype='<i8').tobytes()).hexdigest()
def units(m):return [k for k in range(1,m) if gcd(k,m)==1]
def chars(m,n):
    U=units(m)
    return {a for a in product(range(1,m),repeat=n+2)
            if all(sum(k*x%m for x in a)==(n//2+1)*m for k in U)}
def root_coeff(m):
    x=Symbol('x');p=Poly(cyclotomic_poly(m,x),x);d=p.degree()
    return np.array([[int(Poly(x**j,x).rem(p).nth(i)) for i in range(d)] for j in range(m)],dtype=np.int64)
def basis(m):
    G=np.array(list(product(range(m),repeat=3)),dtype=np.int64)
    H=chars(m,2);todo=set(H);rows=[];orbits=[]
    while todo:
        a=min(todo);orb={tuple(k*x%m for x in a) for k in units(m)}
        if not orb<=H:raise ValueError('Galois orbit')
        todo-=orb
        d=gcd(m,*a);order=m//d
        co=root_coeff(order)
        phase=(G@np.array(a[:3])//d)%order
        rows.extend(co[phase].T);orbits.append({'character':list(a),'order':order,'size':len(orb)})
    v=np.array(rows,dtype=np.int64);r=len(H)
    if v.shape!=(r,m**3):raise ValueError('rank count')
    initial=digest(v);steps={}
    for p in map(int,factorint(m)):
        rounds=[]
        for _ in range(20):
            deps=relation_rows(v,p)
            if not deps:break
            w=v.copy()
            for i,c in deps:
                if c[i]!=1 or np.any(c[i+1:]):raise ValueError('nontriangular relation')
                if int(np.max(np.abs(c)))*int(np.max(np.abs(v)))*r>=2**63:raise OverflowError('saturation')
                z=c@v
                if np.any(z%p):raise ValueError('division')
                w[i]=z//p
            v=w;rounds.append(len(deps))
        else:raise ValueError('saturation limit')
        if p in (2,3) and (rank_mod2 if p==2 else rank_mod3)(v)!=r:raise ValueError('independent rank')
        steps[str(p)]=rounds
    # Orbit-sum relations for all four homogeneous coordinates.
    grid=v.reshape((-1,m,m,m))
    if any(np.any(grid.sum(axis=k)) for k in (1,2,3)):raise ValueError('affine relation')
    if np.any(sum(np.roll(grid,(i,i,i),axis=(1,2,3)) for i in range(m))):raise ValueError('fourth relation')
    return v,{'degree':m,'rank':r,'initial_sha256':initial,'basis_sha256':digest(v),'saturation_rounds':steps,
      'orbit_count':len(orbits),'orbits':orbits,'max_abs_entry':int(np.max(np.abs(v))),'all_primitive_relations':True,
      'scope':'Saturated integral Fourier function lattice; geometry via classical Pham, integral duality and Lefschetz (1,1).'}
if __name__=='__main__':
    import sys
    m=int(sys.argv[1]);v,r=basis(m);Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+'\n');print({k:x for k,x in r.items() if k!='orbits'})
