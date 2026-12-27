"""Exact residue period computations for explicit sextic surface curves."""
from collections import Counter
from itertools import permutations
import numpy as np
import cycle_certificates as cc
from contact_conic_cycles import contact
from vanishing_periods import ROOTS,SQRT3
from shioda_surface import G3,line

def factors(kind):
    a,b,c,d=map(cc.x,range(4))
    if kind=="line":return [cc.linear(a,b),cc.linear(c,d)]
    q,g,s=contact(kind,0);t=cc.ps(cc.pp(d,3),cc.I)
    return [(q,g),(cc.pa(s,t),cc.pa(s,cc.neg(t)))]

def residue(kind):
    pairs=factors(kind)
    if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(4))):raise ValueError("factor identity")
    polys=[p for t in pairs for p in t]
    out={}
    for p in permutations(range(4)):
        term=cc.const(cc.ONE)
        for i,j in enumerate(p):term=cc.pm(term,cc.derivative(polys[i],j),4)
        out=cc.pa(out,cc.neg(term) if sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))%2 else term)
    if not out or any(sum(e)!=8 or max(e)>4 or e[4:]!=(0,0) for e in out):raise ValueError("surface residue")
    return out

def gamma27(a):
    n=Counter(a);e=-n[1]+4*n[5]+3*n[4];f=n[1]-n[4]-n[5]
    if len(a)!=4 or sum(a)!=12 or e<0 or not -3<=f<=3 or 2*n[1]+n[2]-n[4]-2*n[5]:raise ValueError("gamma")
    return cc.scale(cc.fm(cc.fp(cc.C,e),cc.fp(SQRT3,abs(f))),3**(3+min(f,0)))

def raw(kind):
    out=np.zeros((216,12),dtype=np.int64)
    for e,v in residue(kind).items():
        a=tuple(x+1 for x in e[:4]); w=cc.fm(v,gamma27(a))
        for x in a:w=cc.fm(w,cc.add(ROOTS[x],cc.scale(cc.ONE,-1)))
        phase=G3@np.array(a[:3])%6
        out+=np.array([cc.fm(w,z) for z in ROOTS],dtype=np.int64)[phase]
    return out

def periods(kind):
    r=raw(kind)
    # Surface integral-period normalization: compare line direct product
    # of first differences; gamma/reflection supplies common scale.
    control=raw("line");expected=line()
    norm=control[np.flatnonzero(expected)[0]]*expected[np.flatnonzero(expected)[0]]
    j=int(np.flatnonzero(norm)[0]);d=int(norm[j])
    if not np.array_equal(control,expected[:,None]*norm):raise ValueError("line normalization")
    if np.any(r[:,j]%d):raise ValueError("nonintegral curve period")
    out=r[:,j]//d
    if not np.array_equal(r,out[:,None]*norm):raise ValueError("nonrational curve")
    return out

if __name__=="__main__":
    for k in ('line','aoki','diagonal','weighted'):
        v=periods(k);print(k,len(residue(k)),np.unique(v,return_counts=True),flush=True)
