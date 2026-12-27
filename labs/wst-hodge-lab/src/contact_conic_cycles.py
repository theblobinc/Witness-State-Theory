"""Exact new complete intersections from three contact-conic identities."""
from fractions import Fraction
import cycle_certificates as cc
from cubic_pair_cycles import triple
from vanishing_periods import SQRT3

TYPES=("aoki","diagonal","weighted")
KINDS=("aoki-diagonal", "weighted-linear", "aoki-weighted", "diagonal-weighted", "weighted-weighted")
DEG=(12,6,12,12,12)

def monic_div(p,q,i):
    """Exact division with respect to x_i; q monic quadratic in x_i."""
    out={}
    while p:
        e=max(p,key=lambda e:e[i])
        if e[i]<2:raise ValueError("nonzero remainder")
        ee=list(e);ee[i]-=2
        t={tuple(ee):p[e]};out=cc.pa(out,t)
        p=cc.pa(p,cc.neg(cc.pm(t,q)))
    return out

def contact(kind,i):
    a,b,c=map(cc.x,range(i,i+3))
    if kind=="aoki":
        q,g=cc.quadratic(a,b,c);s=cc.pa(cc.pp(b,3),cc.pp(c,3))
    elif kind=="diagonal":
        q,g=triple(a,b,c);s=cc.ps(cc.pm(cc.pm(a,b),c),SQRT3)
    elif kind=="weighted":
        q=cc.plus(cc.pp(a,2),cc.ps(cc.pp(b,2),cc.fp(cc.C,2)),cc.pp(c,2))
        s=cc.ps(cc.pm(b,cc.pa(cc.pp(b,2),cc.ps(cc.pp(c,2),cc.C))),cc.fm(cc.I,SQRT3))
        g=monic_div(cc.pa(cc.plus(*(cc.pp(x,6) for x in (a,b,c))),cc.neg(cc.pp(s,2))),q,i)
    else:raise ValueError(kind)
    if cc.pa(cc.pm(q,g),cc.pp(s,2))!=cc.plus(*(cc.pp(x,6) for x in (a,b,c))):raise ValueError("contact identity")
    return q,g,s

def factors(kind):
    l,r=kind.split("-")
    q,g,s=contact(l,0)
    if r=="linear":
        a,b,c=map(cc.x,range(3,6))
        p,h=cc.linear(b,c);t=cc.pp(a,3)
    else:p,h,t=contact(r,3)
    t=cc.ps(t,cc.I)
    return [(q,g),(p,h),(cc.pa(s,t),cc.pa(s,cc.neg(t)))]

def residue(kind):
    pairs=factors(kind)
    if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(6))):raise ValueError("factor identity")
    det=cc.determinant([p for pair in pairs for p in pair])
    if not det or any(sum(e)!=12 or max(e)>4 for e in det):raise ValueError("residue degree")
    degree=DEG[KINDS.index(kind)]
    expected=Fraction(66 if degree==6 else 120)-Fraction(degree*degree,6)
    if cc.pair(det,det)!=(expected,)+(Fraction(0),)*11:raise ValueError("self-pair")
    return det

if __name__=="__main__":
    for kind in KINDS:print(kind,len(residue(kind)),cc.pair(residue(kind),residue(kind)))
