"""Alternative complete-intersection cycles from the cubic Fermat identity."""
from fractions import Fraction
import cycle_certificates as cc
from vanishing_periods import SQRT3
KINDS=("cubic-triple-linear","cubic-triple-pair")

def triple(a,b,c):
    a,b,c=[cc.pp(z,2) for z in (a,b,c)]
    q=cc.plus(a,b,c)
    g=cc.plus(*(cc.pp(z,2) for z in (a,b,c)),*(cc.neg(cc.pm(x,y)) for x,y in ((a,b),(a,c),(b,c))))
    return q,g

def factors(kind):
    a,b,c,d,e,f=map(cc.x,range(6))
    q=triple(a,b,c)
    abc=cc.pm(cc.pm(a,b),c)
    if kind==KINDS[0]:
        u=cc.ps(abc,SQRT3);v=cc.ps(cc.pp(f,3),cc.I)
        return [q,cc.linear(d,e),(cc.pa(u,v),cc.pa(u,cc.neg(v)))]
    if kind==KINDS[1]:
        u=abc;v=cc.ps(cc.pm(cc.pm(d,e),f),cc.I)
        return [q,triple(d,e,f),(cc.pa(u,v),cc.ps(cc.pa(u,cc.neg(v)),cc.integer(3)))]
    raise ValueError("kind")

def residue(kind):
    pairs=factors(kind)
    if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(6))):
        raise ValueError("factor identity")
    det=cc.determinant([p for pair in pairs for p in pair])
    if not det or any(sum(e)!=12 or max(e)>4 for e in det):raise ValueError("residue degree")
    degree=6 if kind==KINDS[0] else 12
    expected=Fraction(66 if degree==6 else 120)-Fraction(degree*degree,6)
    if cc.pair(det,det)!=(expected,)+(Fraction(0),)*11:raise ValueError("self-intersection")
    return det

if __name__=="__main__":
    for k in KINDS:print(k,len(residue(k)),cc.pair(residue(k),residue(k)))
