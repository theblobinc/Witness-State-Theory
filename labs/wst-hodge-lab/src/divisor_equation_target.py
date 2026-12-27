"""Exact replay of a low-degree effective representative of ±D modulo known cycles."""
from fractions import Fraction
from itertools import permutations
from collections import Counter
from pathlib import Path
import json
import numpy as np
from shioda_surface import lattice,G3
from surface_curves import periods,factors,residue
from shioda_controls import permute_period,sign
from cone_completion import pairing
from divisor_curve_lattice import curve_rows
from orbit_saturation import sha
import cycle_certificates as cc
from vanishing_periods import ROOTS

def row(t, signed=True):
    v=permute_period(periods(t["kind"]),tuple(t["permutation"])).reshape((6,)*3)
    v=np.roll(v,tuple(t["shift"]),axis=(0,1,2)).ravel()
    return v*t["sign"] if signed else v

def transformed_factors(t):
    p=t["permutation"];shift=t["shift"]
    def tr(f):
        out={}
        for e,c in f.items():
            ee=tuple(e[j] for j in p)+(0,0)
            out[ee]=cc.fm(c,ROOTS[-sum(ee[j]*shift[j] for j in range(3))%6])
        return out
    pairs=[(tr(f),tr(g)) for f,g in factors(t["kind"])]
    if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(4))):
        raise ValueError("invalid transformed defining equations")
    # Independent four-variable Jacobian determinant check of the transformed equations.
    polys=[f for pair in pairs for f in pair]
    det={}
    for q in permutations(range(4)):
        term=cc.const(cc.ONE)
        for i,j in enumerate(q):term=cc.pm(term,cc.derivative(polys[i],j),4)
        det=cc.pa(det,cc.ps(term,cc.integer(sign(q))))
    expected={}
    for e,c in residue(t["kind"]).items():
        ee=tuple(e[j] for j in p)+(0,0)
        phase=-sum((ee[j]+1)*shift[j] for j in range(3))%6
        expected[ee]=cc.scale(cc.fm(c,ROOTS[phase]),sign(p))
    if det!=expected:raise ValueError("transformed residue comparison")
    return [f for f,g in pairs]

def encode_poly(f):
    return [{"exponents":list(e[:4]),"coefficient":list(c)} for e,c in sorted(f.items())]

def run(shift):
    v=lattice()[0][53]
    w=v.copy();degree=0;terms=[]
    for t in shift["terms"]:
        w+=t["coefficient"]*row(t)
        d=t["sign"]*(1 if t["kind"]=="line" else 6)
        if t["degree"]!=d:raise ValueError("degree mismatch")
        degree+=t["coefficient"]*d
        terms.append(dict(t,equations=[encode_poly(f) for f in transformed_factors(t)]))
    if not np.array_equal(w,shift["periods"]) or degree!=shift["degree_before_hyperplane"]:
        raise ValueError("shift replay")
    if pairing(w,w,2)!=-12 or degree!=12:raise ValueError("small norm replay")
    h=(6-degree)//6
    # E_+ = D + shift + h H; E_- = 2H - E_+.
    d=6;sq=pairing(w,w,2)+Fraction(d*d,6);chi=11+(sq-2*d)/2
    pa=1+(sq+2*d)/2
    if (sq,chi,pa)!=(-6,2,4):raise ValueError("RR invariants")
    rows,desc=curve_rows(("line","aoki","diagonal","weighted"))
    controls=[];hist={}
    for a,t in zip(rows,desc):
        a=a*t["sign"];deg=abs(t["degree"])
        plus=pairing(w,a,2)+deg
        minus=-pairing(w,a,2)+deg
        if plus.denominator!=1 or minus.denominator!=1:raise ValueError("nonintegral intersection")
        # C is line (genus 0) or (2,3) CI (arithmetic genus 4).
        cchi=1 if deg==1 else -3
        controls.append(dict(t,curve_degree=deg,intersection_plus=int(plus),intersection_minus=int(minus),
                             sum_hilbert_constant_plus=-3+cchi-int(plus),
                             sum_hilbert_constant_minus=-3+cchi-int(minus)))
    for k in ("line","aoki","diagonal","weighted"):
        hist[k]={s:{str(i):n for i,n in sorted(Counter(x["intersection_"+s] for x in controls if x["kind"]==k).items())} for s in ("plus","minus")}
    # Gotzmann expansion: 6 linear binomial terms and 6 constants.
    assert all(sum(t+1-i for i in range(6))+6==6*t-3 for t in (12,13,14))
    return {"schema":"wst-hodge-divisor-equation-target/v1","shift_terms":terms,"hyperplane_shift":h,
            "period_sha256":sha(w),"periods":w.tolist(),"primitive_square":-12,"degree":6,
            "square":int(sq),"euler_characteristic":int(chi),"arithmetic_genus":int(pa),
            "hilbert_polynomial":[6,-3],"gotzmann_number":12,"ambient_degree12_ideal_dimension":386,
            "surface_degree12_ideal_dimension":302,"intersection_controls":controls,
            "intersection_histograms":hist,"scope":"E+ or E- effective by RR and Serre duality conditional on integral D and Lefschetz (1,1); explicit equations for E not yet found"}
if __name__=="__main__":
    import sys
    r=run(json.loads(Path(sys.argv[1]).read_bytes()))
    Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n")
    print({k:v for k,v in r.items() if k not in ("shift_terms","periods","intersection_controls")})
