"""Recover exact Jacobian-ring target polynomials, not approximated Taylor series."""
import json,hashlib,math
from pathlib import Path
from itertools import product
from fractions import Fraction
import numpy as np
import cycle_certificates as cc
import translate_basis as tb
from vanishing_periods import weight,ROOTS,DEN
from orbit_saturation import Orbit,sha

def extract(basis,targets,orbits,m,g):
    cert=json.loads(Path(basis).read_bytes());tb.verify(cert)
    target_list=json.loads(Path(targets).read_bytes());o=json.loads(Path(orbits).read_bytes())
    if hashlib.sha256(json.dumps(target_list,sort_keys=True,separators=(",",":")).encode()).hexdigest()!=o["target_list_sha256"]:
        raise ValueError("target digest")
    eng=Orbit(cert)
    descriptors=[(group["family"],group["permutation"],t) for group in cert["groups"] for t in group["translate_indices"]]
    if len(descriptors)+1!=len(m):raise ValueError("matrix mismatch")
    a=np.array(list(product(range(5),repeat=5)),dtype=np.int64);powers=eng.powers
    lookup=a@powers
    out=[]
    for rep in o["representatives"]:
        index=rep["target_index"];r=target_list[index];d=r["divisor"];numer={}
        for i,c in r["numerator_terms"]:
            if i==len(descriptors):continue # h^2 has zero primitive residue
            kind,perm,t=descriptors[i];tr=tb.translate(t)
            for key,v in eng.coeff(kind,perm).items():
                z=ROOTS[sum(x*y for x,y in zip(key,tr))%6]
                vv=cc.scale(cc.fm(v,z),c)
                numer[key]=cc.add(numer.get(key,cc.Z),vv)
        numer={k:v for k,v in numer.items() if v!=cc.Z}
        # primitive intersection norm
        q=cc.pair({tuple(x-1 for x in k):v for k,v in numer.items()}, {tuple(x-1 for x in k):v for k,v in numer.items()})
        if q!=(Fraction(r["primitive_square"]*d*d),)+(Fraction(0),)*11:raise ValueError("residue square mismatch")
        # Independently regenerate all integral affine pairings directly from the polynomial.
        acc=np.zeros((3125,12),dtype=np.int64);bound=0
        for k,v in numer.items():
            w=cc.fm(v,weight(k));vs=[cc.fm(w,z) for z in ROOTS]
            bound+=max(abs(x) for v in vs for x in v)
            if bound>=2**63:raise OverflowError("period sum")
            acc+=np.array(vs,dtype=np.int64)[eng.phases[lookup,eng.idx[k]]]
        if np.any(acc[:,1:]) or np.any(acc[:,0]%(DEN*d)):raise ValueError("period integrality")
        c=np.zeros(len(m),dtype=np.int64)
        for i,v in r["numerator_terms"]:c[i]=v
        expected=c@m
        if np.any(expected%d) or not np.array_equal(acc[:,0]//(DEN*d),expected[:-1]//d) or sha(expected//d)!=r["period_sha256"]:
            raise ValueError("period reconstruction mismatch")
        if int(c@g[:,-1]):raise ValueError("degree")
        common=d
        for v in numer.values():
            for x in v:common=math.gcd(common,abs(x))
        reduced={k:tuple(x//common for x in v) for k,v in numer.items()}
        result={"target_index":index,"primitive_square":r["primitive_square"],"divisor_in_cycle_basis":d,
                "residue_denominator":d//common,"support_size":len(reduced),"monomials":[[list(x-1 for x in k),list(v)] for k,v in sorted(reduced.items())],
                "period_sha256":r["period_sha256"],"periods_replayed":3125,"integer_accumulator_bound":bound}
        out.append(result);print({k:v for k,v in result.items() if k!="monomials"},flush=True)
    return {"schema":"wst-hodge-exact-geometric-target-polynomials/v1","ring":"Q(mu,c)[x0,...,x5]/(x_i^5); mu^4-mu^2+1=0,c^3=2; coefficients ordered c^j mu^i, j=0..2,i=0..3","degree":12,"targets":out,"scope":"exact Griffiths residue polynomial representatives for Hodge classes; not defining equations of algebraic cycles"}
if __name__=="__main__":
    import sys
    result=extract(*sys.argv[1:4],np.load(sys.argv[4],allow_pickle=False),np.load(sys.argv[5],allow_pickle=False))
    Path(sys.argv[6]).write_text(json.dumps(result,sort_keys=True,separators=(",",":"))+"\n")
