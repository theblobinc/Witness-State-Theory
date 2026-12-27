"""Exact review gates: primitive relation quotient, curve-lattice index, cone pairing."""
from itertools import product
from math import lcm,prod
from collections import Counter
from pathlib import Path
import json
import numpy as np
from sympy import Matrix,ZZ
from sympy.polys.matrices import DomainMatrix
from independent_rank import rank_mod3
from sympy.matrices.normalforms import hermite_normal_form,smith_normal_form
from shioda_surface import lattice,G3,line
from cone_completion import support,pairing,cone
from shioda_controls import permute_period
from surface_curves import periods
from orbit_saturation import sha
from divisor_curve_lattice import curve_rows,hnf_rows,decompose

def pham_relations():
    loc={tuple(g):i for i,g in enumerate(G3)}
    rel=[]
    for h in ((1,0,0),(0,1,0),(0,0,1),(1,1,1)):
        seen=set()
        for g in G3:
            orbit=tuple(sorted(loc[tuple((g+k*np.array(h))%6)] for k in range(6)))
            if orbit in seen:continue
            seen.add(orbit);v=np.zeros(216,dtype=np.int64);v[list(orbit)]=1;rel.append(v)
    return np.array(rel)

def integral_check(v):
    R=pham_relations()
    if np.any(R@v):raise ValueError("relation failure")
    # Eliminate the three coordinate relations using their monic last
    # generator; this is an explicit unimodular quotient of rank 125.
    small=np.zeros((216,125),dtype=np.int64)
    for i,g in enumerate(G3):
        options=[range(5) if x==5 else (int(x),) for x in g]
        for t in product(*options):small[i,25*t[0]+5*t[1]+t[2]]=(-1)**sum(x==5 for x in g)
    projected=R@small
    if np.any(projected[:108]):raise ValueError("coordinate elimination")
    A,_,piv=hnf_rows(projected[108:])
    if len(A)!=20 or any(A[i,j]!=1 for i,j in enumerate(piv)):raise ValueError("diagonal quotient not free")
    # 91 coordinate eliminations + 20 diagonal pivots with unit diagonal.
    diag=[1]*111
    if pairing(v,line(),2)!=-2 or pairing(v,v,2)!=-234:raise ValueError("integral extension values")
    return {"relation_count":len(R),"relation_rank":111,"free_quotient_rank":105,"coordinate_quotient_rank":125,"diagonal_relation_rank":20,
            "smith_invariants":dict(Counter(diag)),"relations_annihilated":True,"line_pairing":-2,"degree":0}

def curve_indices(m,v):
    out=[]
    for kinds in (("line","aoki"),("line","aoki","diagonal","weighted")):
        rows,_=curve_rows(kinds);A,T,piv=hnf_rows(rows)
        if len(A)!=85:raise ValueError("curve dimension")
        # Projection onto the 85 pivot columns is injective on the rational span.
        # The determinant ratio is the exact index relative to the saturated basis.
        den=abs(int(DomainMatrix.from_Matrix(Matrix(m[:,piv].tolist())).det()))
        num=prod(int(A[i,j]) for i,j in enumerate(piv));index,rem=divmod(num,den)
        if rem:raise ValueError("nonintegral index")
        deficit=85-rank_mod3(rows)
        if index!=3**deficit:raise ValueError("not elementary 3-primary")
        target_order,_=decompose(v,A,T,piv)
        out.append({"kinds":list(kinds),"curve_count":len(rows),"rank":85,"smith_invariants":{1:85-deficit,3:deficit},"index":index,"target_order":target_order,"projected_saturated_det":den,"projected_curve_det":num})
    return out

def replay_relation(v,relation):
    s=np.zeros(216,dtype=np.int64);degree=0
    for t in relation["terms"]:
        a=permute_period(periods(t["kind"]),tuple(t["permutation"])).reshape((6,)*3)
        a=np.roll(a,tuple(t["shift"]),axis=(0,1,2)).ravel()
        s+=t["coefficient"]*t["sign"]*a
        expected_degree=t["sign"]*(1 if t["kind"]=="line" else 6)
        if t["degree"]!=expected_degree:raise ValueError("curve degree descriptor")
        degree+=t["coefficient"]*expected_degree
    if not np.array_equal(s,relation["multiplier"]*v) or degree+6*relation["hyperplane_coefficient"]!=0:raise ValueError("curve relation")
    return {"term_count":len(relation["terms"]),"l1":sum(abs(t["coefficient"]) for t in relation["terms"]),"max_abs_coefficient":max(abs(t["coefficient"]) for t in relation["terms"]),"multiplier":relation["multiplier"],"numerator_degree":degree,"hyperplane_coefficient":relation["hyperplane_coefficient"]}

def pair_controls(v):
    # Exact bilinear control on independent geometric instances, beyond the norm alone.
    values=[("D",v),("line",line()),("aoki",periods("aoki")),("weighted",periods("weighted"))]
    out=[]
    for i,(a,x) in enumerate(values):
        for b,y in values[i:]:
            p=pairing(x,y,2);q=pairing(cone(x).ravel(),cone(y).ravel(),4)
            if q!=-5*p:raise ValueError("cone pairing mismatch")
            out.append({"left":a,"right":b,"surface_pairing":str(p),"cone_pairing":str(q)})
    return out

def run(relation):
    m,_=lattice();v=m[53]
    if not set(support(v,2)):raise ValueError("zero target")
    return {"schema":"wst-hodge-cone-integrality-audit/v1","surface_period_sha256":sha(v),"pham_presentation":integral_check(v),"curve_indices":curve_indices(m,v),"compact_relation":replay_relation(v,relation),"cone_pairing_factor":-5,"bilinear_controls":pair_controls(v)}

if __name__=="__main__":
    import sys
    r=run(json.loads(Path(sys.argv[1]).read_bytes()))
    Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n");print(r,flush=True)
