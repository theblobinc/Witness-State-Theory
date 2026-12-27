"""Exact geometric controls for one line factor and arbitrary left glue."""
from itertools import permutations
from pathlib import Path
import json
import numpy as np
import cycle_certificates as cc
from surface_curves import factors,periods,residue
from shioda_surface import G3, G5, push, line, hodge, lattice
from orbit_saturation import Orbit,DEGREES,sha
from contact_conic_cycles import contact

def sign(p):return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
def permute_period(v,p):
    g=np.column_stack([G3,np.zeros(216,dtype=np.int64)])[:,np.argsort(p)]
    g=(g[:,:3]-g[:,3:])%6
    return sign(p)*v[g@np.array([36,6,1])]

def embed_poly(poly,p):
    out={}
    for e,v in poly.items():
        ee=tuple(e[j] for j in p)
        out[ee[:3]+(0,0,ee[3])]=cc.fm(v,cc.fp(cc.MU,10*ee[3]))
    return out

def image_with_line(kind,p):
    pairs=[tuple(embed_poly(f,p) for f in pair) for pair in factors(kind)]
    pairs.append(cc.linear(cc.x(3),cc.x(4)))
    if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(6))):raise ValueError("image equation")
    return cc.determinant([f for pair in pairs for f in pair])

def run(basis):
    o=Orbit(basis);reports=[]
    for kind in ("line","aoki","diagonal","weighted"):
        v=periods(kind)
        for j in range(4):
            p=list(range(4));p[j],p[3]=p[3],p[j];p=tuple(p)
            key="left-"+kind+"-"+str(j)
            DEGREES[key]=1 if kind=="line" else 6;o.polys[key]=image_with_line(kind,p)
            actual=o.base(key,tuple(range(6)))[0].reshape((6,)*5)
            pushed=push(permute_period(v,p),line())
            if not np.array_equal(pushed,-actual):raise ValueError("line control "+key)
            reports.append({"kind":kind,"permutation":list(p),"degree":DEGREES[key],"factor":-1,"period_sha256":sha(actual)})
    # Both factors conics, with their special cubic glue. The geometric
    # map generically has degree 3; record multiplicity rather than divide.
    for l,r in (("aoki","aoki"),("aoki","diagonal"),("aoki","weighted"),("diagonal","diagonal"),("diagonal","weighted"),("weighted","weighted")):
        q,g,s=contact(l,0);p,h,t=contact(r,3);t=cc.ps(t,cc.I)
        pairs=[(q,g),(p,h),(cc.pa(s,t),cc.pa(s,cc.neg(t)))]
        if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(6))):raise ValueError("image factor")
        key=l+"-"+r;DEGREES[key]=12;o.polys[key]=cc.determinant([f for pair in pairs for f in pair])
        actual=o.base(key,tuple(range(6)))[0].reshape((6,)*5)
        if not np.array_equal(push(periods(l),periods(r)),-3*actual):raise ValueError("pair control")
        reports.append({"kind":key,"degree":12,"factor":-3,"period_sha256":sha(actual)})
    # All primitive surface characters lie in the rational span of line
    # and Aoki curve orbits, since every character line is 1-dimensional.
    supports={}
    for kind in ("line","aoki"):
        supports[kind]={tuple(e[j]+1 for j in p) for e in residue(kind) for p in permutations(range(4))}
    h=set(hodge(2))
    if supports["line"]|supports["aoki"]!=h:raise ValueError("surface spanning")
    m,_=lattice();Z=np.array([[1,0],[0,1],[-1,1],[-1,0],[0,-1],[1,-1]])
    r={a for a in h if np.any(m[70]@Z[-G3@np.array(a[:3])%6])}
    if not r<=supports["line"]:raise ValueError("right input not in rational line span")
    return {"schema":"wst-hodge-shioda-geometric-controls/v1","controls":reports,"line_orbit_support":len(supports["line"]),"line_aoki_union":len(h),"right_index":70,"right_fourier_support":[list(a) for a in sorted(r)],"right_in_rational_line_span":True}
if __name__=="__main__":
    import sys
    r=run(json.loads(Path(sys.argv[1]).read_bytes()))
    Path(sys.argv[2]).write_text(json.dumps(r,indent=2,sort_keys=True)+"\n")
    print("CONTROLS",len(r["controls"]),"line",r["line_orbit_support"],"union",r["line_aoki_union"],"right",len(r["right_fourier_support"]),flush=True)
