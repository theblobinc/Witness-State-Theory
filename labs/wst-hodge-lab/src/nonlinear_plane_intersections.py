"""Exact characteristic-zero proper intersections of nonlinear seeds with a plane.

No residue polynomial is used to compute the local scheme lengths.
Nonproper intersections use exact residual ideal lengths and the Segre formula.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from pathlib import Path
import hashlib,json,math
import numpy as np
import cycle_certificates as cc
from plane_signed_pham import descriptor

def ring_setup():
    import sympy as sp
    from sympy.polys.rings import ring
    mu=sp.sqrt(3)/2+sp.I/2;c=2**sp.Rational(1,3)
    K=sp.QQ.algebraic_field(mu,c)
    R,*_=ring("U,V,W",K,order="grevlex")
    m=K.convert(mu);a=K.convert(c)
    basis=[a**(j//4)*m**(j%4) for j in range(12)]
    return R,basis

def restricted(poly,p,s,m,phase,R,basis):
    # Original variable j goes to target coordinate inv(p)[j],
    # multiplied by zeta**s_target. Then substitute the plane equations.
    inv=np.argsort(p);s=np.r_[s,0]
    mp={}
    for k,((i,j),t) in enumerate(zip(m,phase)):
        mp[i]=(k,1+2*t);mp[j]=(k,0)
    terms={}
    for e,v in poly.items():
        r=[0]*3;power=0
        for j,n in enumerate(e):
            if n:
                h=int(inv[j]);k,u=mp[h]
                r[k]+=n;power+=n*(u+2*int(s[h]))
        r=tuple(r)
        val=cc.fm(v,cc.fp(cc.MU,power%12))
        terms[r]=cc.add(terms.get(r,cc.Z),val)
    return R.from_dict({e:sum((int(a)*b for a,b in zip(v,basis)),R.domain.zero)
                        for e,v in terms.items() if v!=cc.Z})

def hilbert_numerator(lms):
    # Inclusion-exclusion for monomial ideal via dynamic lcm coefficients.
    d={(0,0,0):1}
    for m in lms:
        v=d.copy()
        for k,c in d.items():
            w=tuple(max(x,y) for x,y in zip(k,m))
            v[w]=v.get(w,0)-c
        d={k:c for k,c in v.items() if c}
    out=Counter()
    for e,c in d.items():out[sum(e)]+=c
    return {k:v for k,v in out.items() if v}

def projective_length(polys,R):
    from sympy.polys.groebnertools import groebner
    g=groebner([x for x in polys if x],R)
    lms=[tuple(x.LM) for x in g]
    h=hilbert_numerator(lms)
    if not h:return 0,lms
    # H(t)=N(t)/(1-t)^3; cancel zeros at t=1 exactly.
    order=next((i for i in range(max(h)+1) if sum(c*math.comb(k,i) for k,c in h.items() if k>=i)!=0),None)
    if order is None:raise ValueError("zero Hilbert numerator")
    dim=3-order
    if dim<=0:return 0,lms
    if dim>1:return None,lms
    length=sum(c*math.comb(k,2) for k,c in h.items() if k>=2)
    if length<0:raise ValueError("negative length")
    return length,lms

def geometric_intersection(fs,degs,R):
    length,lms=projective_length(fs,R)
    if length is not None:
        return {"length":length,"intersection":length,"leading_monomials":lms}
    nonzero=[f for f in fs if f]
    if not nonzero:
        value=sum(degs[i]*degs[j] for i in range(3) for j in range(i+1,3))-6*sum(degs)+36
        return {"entire_plane":True,"intersection":value}
    common=nonzero[0]
    for f in nonzero[1:]:common=common.gcd(f)
    d=sum(common.LM)
    if d<=0:raise ValueError("positive-dimensional intersection without gcd")
    residual=[f.exquo(common) for f in nonzero]
    ell,rlms=projective_length(residual,R)
    if ell is None:raise ValueError("non-finite residual")
    c1=sum(degs)-6
    return {"divisor_degree":d,"residual_length":ell,"intersection":ell-d*d+c1*d,
            "residual_leading_monomials":rlms}

def cone_summands(w):
    from surface_curves import factors as surface_factors
    from divisor_explicit_norm import equations
    from divisor_explicit_cone import embed
    def get(n):return json.loads((w/(n+".json")).read_bytes())
    q,_,c,_,_=equations(2,1,-1)
    linear=cc.linear(cc.x(3),cc.x(4))[0]
    terms=[(1,[embed(q),embed(c),linear],(0,0,0,0,0))]
    tar=get("divisor-equation-target")
    for t in tar["shift_terms"]:
        p=tuple(t["permutation"])
        def mapped(f):
            return embed({tuple(e[j] for j in p)+(0,0):v for e,v in f.items()})
        fs=[mapped(f) for f,g in surface_factors(t["kind"])]+[linear]
        terms.append((-t["coefficient"]*t["sign"],fs,tuple(-z for z in t["shift"])+(0,0)))
    return terms,-tar["hyperplane_shift"],get("cone-completion")["independent_orbit_words"]

def cone_reference(w,raw,m,phase,R,B):
    from orbit_closure import descriptor_after
    terms,h,words=cone_summands(w)
    records=[];cache={}
    for i,word in enumerate(words):
        value=h;details=[]
        for term,(coeff,fs,s) in enumerate(terms):
            d=("cone",tuple(range(6)),s)
            for j in word:
                d=descriptor_after(d,("shift",j) if j<5 else ("swap",j-5))
            _,p,s=d
            key=(term,p,s)
            if key not in cache:
                polys=[restricted(f,p,s,m,phase,R,B) for f in fs]
                degs=[sum(next(iter(f))) for f in fs]
                cache[key]=geometric_intersection(polys,degs,R)
            info=cache[key]
            value+=coeff*info["intersection"]
            details.append({"coefficient":coeff,**info})
        row=len(raw)-len(words)+i
        if value!=int(raw[row,-1]):raise ValueError(("cone reference pairing",i,value,int(raw[row,-1])))
        records.append({"row":row,"intersection":value,"summands":details,"hyperplane_coefficient":h})
    return {"orbit_rows":len(records),"summand_evaluations":len(words)*len(terms),
            "distinct_summand_descriptors":len(cache),"records":records}

def run(w):
    from fourfold_cold_replay import shift
    from explicit_spanning_replay import reconstruct
    import contact_conic_cycles as contact
    import cubic_pair_cycles as cubic
    def get(name):return json.loads((w/(name+".json")).read_bytes())
    basis=get("translate-basis-certificate")
    desc=[(g["family"],g["permutation"],t) for g in basis["groups"] for t in g["translate_indices"]]
    desc.append(("h2",None,None))
    for name in ("orbit-enlargement","orbit-closure-3","new-family-search","contact-conic-search"):
        r=get(name);desc.extend((d["family"],d["permutation"],d["translate_index"]) for d in r.get("added_cycles",r.get("additional_rows",[])))
    m,phase=descriptor(desc[0][1],shift(desc[0][2]))
    _,raw,_=reconstruct(w)
    R,B=ring_setup();records=[];hist=Counter();zero=Counter();excess=Counter()
    factors={}
    for i,(k,p,t) in enumerate(desc):
        if k in ("linear","h2"):continue
        if k not in factors:
            fs=cc.factors(k) if k in ("aoki-shioda","type3") else (contact.factors(k) if k in contact.KINDS else cubic.factors(k))
            factors[k]=[a for a,b in fs]
        s=shift(t)
        fs=[restricted(f,p,s,m,phase,R,B) for f in factors[k]]
        info=geometric_intersection(fs,[sum(next(iter(f))) for f in factors[k]],R)
        hist[k]+=1
        if info["intersection"]!=int(raw[i,-1]):raise ValueError(("seed reference pairing",i,k,info,int(raw[i,-1])))
        if "length" in info:zero[k]+=1
        else:excess[k]+=1
        records.append({"row":i,"family":k,**info})
    cone=cone_reference(w,raw,m,phase,R,B)
    return {"schema":"wst-hodge-nonlinear-plane-intersections/v1","rows_checked":len(records),
            "nonlinear_seed_rows_considered":sum(hist.values()),"proper_by_family":dict(zero),
            "excess_by_family":dict(excess),"reference_plane":{"matching":m,"phases":phase},
            "records":records,"cone":cone,"scope":"Actual characteristic-zero proper and residual/excess intersections agree with the reference-plane evaluation column only. Signed explicit cone combinations checked separately. No signed Pham or Lean geometry claim."}
if __name__=="__main__":
    import sys
    r=run(Path(sys.argv[1]));Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,separators=(",",":"))+"\n")
    print({k:v for k,v in r.items() if k not in ("records","cone")});print({k:v for k,v in r["cone"].items() if k!="records"})
