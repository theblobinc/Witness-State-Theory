"""Certify regular-sequence hypotheses for every seed family in final span.
Two disjoint irreducible linear/quadratic forms, then nonzero normal form
of final generator, or (surface) one irreducible form then nonzero remainder.
Quadrics are certified rank >=3 over the characteristic-zero coefficient field.
"""
from pathlib import Path
import json
from itertools import combinations, permutations
import cycle_certificates as cc
import cubic_pair_cycles as cubic
import contact_conic_cycles as contact
import surface_curves as surface
from divisor_explicit_norm import equations

def deg(p):
    d={sum(e) for e in p}
    if len(d)!=1 or not p:raise ValueError('nonhomogeneous')
    return d.pop()
def support(p):return {j for e in p for j,v in enumerate(e) if v}
def determinant(m):
    n=len(m);out=cc.Z
    for p in permutations(range(n)):
        a=cc.ONE
        for i,j in enumerate(p):a=cc.fm(a,m[i][j])
        out=cc.add(out,cc.scale(a,(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))))
    return out
def irreducible(p):
    d=deg(p)
    if d==1:return {'degree':1,'support':sorted(support(p))}
    if d!=2:raise ValueError('not linear/quadratic')
    # Twice the symmetric Gram matrix; rank >=3 implies geometric irreducibility.
    for inds in combinations(sorted(support(p)),3):
        m=[]
        for i in inds:
            row=[]
            for j in inds:
                e=[0]*6;e[i]+=1;e[j]+=1
                row.append(cc.scale(p.get(tuple(e),cc.Z),2 if i==j else 1))
            m.append(row)
        z=determinant(m)
        if z!=cc.Z:return {'degree':2,'support':sorted(support(p)),'nonzero_rank3_minor_indices':list(inds),'minor':list(z)}
    raise ValueError('no rank-three minor')
def remainder(p,q):
    d=deg(q)
    axes=[j for j in support(q) if all(e[j]!=d or v==cc.ONE for e,v in q.items()) and q.get(tuple(d if i==j else 0 for i in range(6)))==cc.ONE]
    if not axes:raise ValueError('not monic')
    j=min(axes);p=p.copy()
    while True:
        e=next((e for e in p if e[j]>=d),None)
        if e is None:return p,j
        f=list(e);f[j]-=d
        p=cc.pa(p,cc.neg(cc.pm({tuple(f):p[e]},q)))
def audit(pairs,n):
    fs=[f for f,g in pairs]
    if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(n))):raise ValueError('factor identity')
    # Choose lower degrees first; for planes any two linear forms.
    fs=sorted(fs,key=deg)
    chosen=fs[:-1]
    if any(support(p)&support(q) for p,q in combinations(chosen,2)):raise ValueError('not disjoint')
    cert=[irreducible(p) for p in chosen]
    r=fs[-1];axes=[]
    for q in chosen:r,j=remainder(r,q);axes.append(j)
    if not r:raise ValueError('zero in quotient')
    e=min(r)
    return {'degrees':[deg(f) for f in fs],'irreducible_prefix':cert,'division_axes':axes,
      'nonzero_remainder_term':{'exponent':list(e),'coefficient':list(r[e])}}
def run():
    out={}
    for k in ['linear','aoki-shioda','type3',*cubic.KINDS,*contact.KINDS]:
        pairs=cc.factors(k) if k in ('linear','aoki-shioda','type3') else cubic.factors(k) if k in cubic.KINDS else contact.factors(k)
        out[k]=audit(pairs,6)
    for k in ['line','aoki','diagonal','weighted']:out['surface-'+k]=audit(surface.factors(k),4)
    q,a,c,cg,_=equations(2,1,-1);out['surface-explicit']=audit([(q,a),(c,cg)],4)
    return {'schema':'wst-hodge-complete-intersection-audit/v1','families':out,'scope':'Exact factor identity, disjoint geometrically irreducible prefix, nonzero polynomial remainder. Classical domain/regular sequence and cone polynomial extension argument in accompanying note; not a scheme-level Lean theorem.'}
if __name__=='__main__':
    import sys
    r=run();Path(sys.argv[1]).write_text(json.dumps(r,sort_keys=True,indent=2)+'\n');print(len(r['families']))
