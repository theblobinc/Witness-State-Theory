"""Construct the old target cone from the new explicit E and known curves.
No appeal to Lefschetz (1,1), RR effectivity, or division by three.
Classical residue-period and ambient integral comparison still required.
"""
import json
from pathlib import Path
import numpy as np
import cycle_certificates as cc
from divisor_explicit_norm import equations,det4,surface_period
from fourfold_cold_replay import (evaluate,lift,cone_seed,cone_poly,coefficient_transform,
                                  plane_pair,residue_seed,shift,G,P6,sha)
from divisor_equation_target import row
from shioda_surface import lattice

def embed(f):
    out={}
    for e,v in f.items():
        if any(e[4:]):raise ValueError("surface polynomial")
        out[e[:3]+(0,0,e[3])]=cc.fm(v,cc.fp(cc.MU,10*e[3]))
    return out
def run(w):
    def get(n):return json.loads((w/(n+'.json')).read_bytes())
    target=get('divisor-equation-target');cert=get('cone-completion');basis=get('translate-basis-certificate')
    pg=basis['groups'][0]
    plane=coefficient_transform(residue_seed(pg['family']),tuple(pg['permutation']),shift(pg['translate_indices'][0]))
    q,A,c,cg,_=equations(2,1,-1)
    pairs=[(embed(q),embed(A)),(embed(c),embed(cg)),cc.linear(cc.x(3),cc.x(4))]
    if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(6))):raise ValueError("cone Fermat identity")
    geom=cc.determinant([f for pair in pairs for f in pair])
    e=surface_period(det4([q,A,c,cg]))
    if not np.array_equal(e,target['periods']):raise ValueError("E class")
    ep=evaluate(geom);ell=plane_pair(geom,plane,6)
    if not np.array_equal(ep,lift(e)):raise ValueError("explicit E cone comparison")
    total=ep.copy();plane_total=ell-target['hyperplane_shift'];degree=6-6*target['hyperplane_shift']
    controls=[]
    for t in target['shift_terms']:
        k=t['kind'];p=tuple(t['permutation']);s=np.array(t['shift'])
        r=cone_seed(k,p)[((G-np.r_[s,0,0])%6)@P6]
        if not np.array_equal(r,lift(row(t,signed=False))):raise ValueError("curve cone comparison")
        pl=plane_pair(coefficient_transform(cone_poly(k,p),tuple(range(6)),-np.r_[s,0,0]),plane,1 if k=='line' else 6)
        coeff=t['coefficient']*t['sign']
        total-=coeff*r;plane_total-=coeff*pl;degree-=t['coefficient']*t['degree']
        controls.append({'kind':k,'coefficient':coeff,'period_sha256':sha(r),'plane_pairing':pl})
    v=np.array(cert['surface_periods'],dtype=np.int64)
    if not np.array_equal(total,lift(v)) or plane_total!=-1 or degree!=0:raise ValueError("explicit D cone")
    if sha(total)!=get('direct-cone-relation')['cone_period_sha256']:raise ValueError("old cone hash")
    return {'schema':'wst-hodge-explicit-divisor-cone/v1','scope':'Explicit signed integral algebraic cycles, no geometric division or Lefschetz existence step; residue/Betti comparison and integral ambient lattice identification still classical prerequisites.','explicit_E_cone_period_sha256':sha(ep),'explicit_E_cone_plane_pairing':ell,'shift_controls':controls,'hyperplane_coefficient':-target['hyperplane_shift'],'D_cone_period_sha256':sha(total),'D_cone_plane_pairing':plane_total,'D_cone_degree':degree,'entrywise_comparisons':(len(controls)+1)*7776}
if __name__=='__main__':
    import sys
    r=run(Path(sys.argv[1]));Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+'\n');print({k:v for k,v in r.items() if k!='shift_controls'})
