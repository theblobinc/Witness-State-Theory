"""Explicit characteristic-zero lift of the symmetric norm candidates.
All polynomial and period checks use exact integers in Q(mu,c).
The residue-to-Betti identification remains the classical comparison.
"""
from itertools import permutations
import json
from pathlib import Path
from fractions import Fraction
import numpy as np
import cycle_certificates as cc
from surface_curves import gamma27,raw as surface_raw,periods
from vanishing_periods import SQRT3,ROOTS
from shioda_surface import G3,line
from cone_completion import pairing
from divisor_equation_target import row,encode_poly

def det4(polys):
    out={}
    for p in permutations(range(4)):
        v=cc.const(cc.ONE)
        for i,j in enumerate(p):v=cc.pm(v,cc.derivative(polys[i],j),4)
        if sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))%2:v=cc.neg(v)
        out=cc.pa(out,v)
    return out
def surface_period(det):
    out=np.zeros((216,12),dtype=np.int64);bound=0
    for e,v in det.items():
        if sum(e)!=8 or max(e)>4 or any(e[4:]):raise ValueError("residue degree")
        a=tuple(x+1 for x in e[:4]);w=cc.fm(v,gamma27(a))
        for x in a:w=cc.fm(w,cc.add(ROOTS[x],cc.scale(cc.ONE,-1)))
        values=np.array([cc.fm(w,z) for z in ROOTS],dtype=np.int64)
        bound+=int(np.max(np.abs(values)))
        if bound>=2**63:raise OverflowError("period bound")
        out+=values[(G3@np.array(a[:3]))%6]
    ctrl=surface_raw("line");l=line();norm=ctrl[np.flatnonzero(l)[0]]*l[np.flatnonzero(l)[0]]
    j=int(np.flatnonzero(norm)[0]);d=int(norm[j])
    if np.any(out[:,j]%d):raise ValueError("nonintegral period")
    v=out[:,j]//d
    if not np.array_equal(out,v[:,None]*norm):raise ValueError("irrational period")
    return v
def equations(phase,sign0,signk):
    # c0^3=2, i^2=-1, s^2=3; p0=±i*s, u=c0^2.
    # Phase rotates c0 by a third root of unity.
    c0=cc.fm(cc.C,cc.fp(cc.MU,4*phase));u=cc.fm(c0,c0)
    p0=cc.scale(cc.fm(cc.I,SQRT3),sign0);k=cc.scale(SQRT3,signk)
    b=cc.fm(p0,c0)
    x,y,t,z=map(cc.x,range(4))
    R=cc.plus(cc.ps(cc.pp(z,2),u),cc.ps(cc.pm(x,z),b),cc.ps(cc.pp(x,2),cc.integer(-2)))
    P=cc.plus(cc.ps(cc.pp(z,3),p0),cc.ps(cc.pm(x,cc.pp(z,2)),cc.scale(u,-3)),
              cc.ps(cc.pm(cc.pp(x,2),z),cc.scale(b,-2)),cc.ps(cc.pp(x,3),cc.integer(3)))
    B=cc.pa(R,cc.ps(cc.pp(t,2),u));q=cc.pa(cc.pp(y,2),B)
    A=cc.plus(cc.pp(y,4),cc.neg(cc.pm(B,cc.pp(y,2))),cc.pp(B,2))
    odd=cc.ps(cc.pm(t,cc.pa(cc.ps(R,c0),cc.pp(t,2))),k)
    c=cc.pa(P,odd);cg=cc.pa(P,cc.neg(odd))
    F=cc.plus(*(cc.pp(v,6) for v in (x,y,t,z)))
    if cc.pa(cc.pm(q,A),cc.pm(c,cg))!=F:raise ValueError("sextic identity")
    # Quadratic rank: x1^2 and u*x2^2 nonzero; binary block discriminant
    # b^2 - 4*(-2)*u = 5u != 0. Thus q rank four.
    if cc.add(cc.fm(b,b),cc.scale(u,8))!=cc.scale(u,5):raise ValueError("rank-four identity")
    return q,A,c,cg,{"phase":phase,"sign_p0":sign0,"sign_k":signk}
def run(target):
    w=np.array(target["periods"],dtype=np.int64);found=[];records=[]
    for phase,sign0,signk in [(p,s,k) for p in range(3) for s in (1,-1) for k in (1,-1)]:
        q,A,c,cg,params=equations(phase,sign0,signk)
        v=surface_period(det4([q,A,c,cg]))
        # Sign/order is checked against actual degree-normalized controls;
        # do not change it to make a match.
        matches=[n for n,a in [("plus",w),("minus",-w)] if np.array_equal(v,a)]
        controls=[]
        for t in target["intersection_controls"]:
            a=row(t,signed=False);degree=t["curve_degree"]
            m=pairing(v,a,2)+degree
            if m.denominator!=1:raise ValueError("intersection")
            controls.append(int(m))
        line_matches=[s for s in ("plus","minus") if all(a==t["intersection_"+s] for a,t in zip(controls,target["intersection_controls"]) if t["kind"]=="line")]
        full_matches=[s for s in ("plus","minus") if all(a==t["intersection_"+s] for a,t in zip(controls,target["intersection_controls"]))]
        rec=dict(params,period_matches=matches,line_matches=line_matches,full_intersection_matches=full_matches,
                 primitive_square=str(pairing(v,v,2)),periods=v.tolist())
        records.append(rec)
        if matches and matches==full_matches:
            found.append(dict(rec,quadric=encode_poly(q),cubic=encode_poly(c),quartic_cofactor=encode_poly(A),opposite_cubic=encode_poly(cg)))
    return {"schema":"wst-hodge-explicit-divisor-norm/v1","scope":"Exact characteristic-zero polynomial identity and period/degree comparison conditional on classical complete-intersection residue and integral Betti identification. The displayed q,c define an actual complete intersection; no assumption of irreducibility of the curve.","candidates":records,"matching_equations":found}
if __name__=="__main__":
    import sys
    t=json.loads(Path(sys.argv[1]).read_bytes());r=run(t)
    Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
    print([(x['phase'],x['sign_p0'],x['sign_k'],x['period_matches'],x['line_matches'],x['full_intersection_matches'],x['primitive_square']) for x in r['candidates']])
    print("EXACT MATCHES",len(r["matching_equations"]))
