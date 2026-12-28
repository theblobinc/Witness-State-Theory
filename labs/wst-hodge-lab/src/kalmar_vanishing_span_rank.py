"""Replay exact prerequisites for the global invariant-cycle rank argument.
The geometric proof is in KALMAR_VANISHING_SPAN_RANK20.md, not formal code.
"""
import argparse,json,hashlib
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table
x=s.symbols('x')

def run(crit,smooth):
    C=json.loads(crit.read_text());S=json.loads(smooth.read_text())
    rows=[];by={tuple(v['primes']):v for v in S['rows']}
    for r in C['pencils']:
        p,q=r['primes'];T=table(p,q)
        edges=[T[0],T[-1],[v[0] for v in T],[v[-1] for v in T]]
        for e in edges:
            f=s.Poly(sum(v*x**i for i,v in enumerate(e)),x)
            assert f.degree()==4 and f.TC()!=0 and s.gcd(f,f.diff()).degree()==0
        assert r['finite_nonzero_singular_parameters']==r['nondegenerate_critical_points']==32
        assert r['edge_squarefree_checks']==4 and r['distinct_modular_krylov_rank']==32
        assert by[p,q]['verified_charts']==4
        rows.append({'primes':[p,q],'edge_irreducibility_prerequisites':4,'nonzero_corners':4,
                     't_zero_smoothness_charts':4,'finite_morse_critical_values':32,
                     'boundary_components':4,'boundary_pair_intersection_curves':8,
                     'torus_open_H2_anti_rank':0,'localization_H2_anti_rank':0,
                     'global_invariant_cycle_consequence_vanishing_span_rank':20,
                     'gram_inertia_positive_negative_zero':[2,18,12]})
        print(p,q,'rank 20 by geometric argument; exact prerequisites replayed')
    assert len(rows)==9
    return {'schema':'wst-kalmar-vanishing-span-rank/v1','critical_receipt_sha256':hashlib.sha256(crit.read_bytes()).hexdigest(),
            'smoothness_receipt_sha256':hashlib.sha256(smooth.read_bytes()).hexdigest(),'rows':rows,
            'scope':'Paper-level deduction using global invariant-cycle theorem and cohomological localization. Edge and corner prerequisites replayed, earlier exact critical and smoothness receipts bound by hashes; no explicit integral Gram entries or kernel proof.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--critical',type=Path,required=True);p.add_argument('--smoothness',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    a.json_out.write_text(json.dumps(run(a.critical,a.smoothness),sort_keys=True,separators=(',',':'))+'\n')
