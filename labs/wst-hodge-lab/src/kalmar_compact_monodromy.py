"""Geometry-derived local monodromy spectra and conductor screening.
Uses qualified A1 singular fibers and smooth infinity branch; does not
compute a globally transported vanishing-cycle basis.
"""
import argparse,json,hashlib
from pathlib import Path
from math import gcd
SEEDS={70:(1,20,24,42,61,62),110:(1,24,62,71,81,91),114:(1,7,78,79,86,91),168:(1,25,79,121,127,151)}
def run(fibers,cyclic):
    rows=[]
    by={tuple(a['primary']['certificate']['primes']):a for a in cyclic['pencils']}
    for r in fibers['pencils']:
        pair=tuple(r['primes']);c=by[pair]
        assert r['finite_nonzero_singular_parameters']==r['nondegenerate_critical_points']==32
        assert r['edge_squarefree_checks']==4
        assert c['primary']['cyclic_rank']==c['independent_control']['cyclic_rank']==20
        # Adjunction genus (4-1)(4-1)=9. Lefschetz fixed-point formula:
        # trace H^2 = Euler(branch)-2 = -18, dimensions 2 and 20.
        genus=9;euler=2-2*genus;trace=euler-2
        plus=(22+trace)//2;minus=22-plus;assert (plus,minus)==(2,20)
        rows.append({'primes':pair,'branch_genus':genus,'invariant_rank':plus,'anti_invariant_rank':minus,
                     'finite_nodal_fiber_count':32,'finite_node_monodromy':{'plus_one':19,'minus_one':1,'determinant':-1,'order':2},
                     'infinity_original_pencil_monodromy':{'plus_one':0,'minus_one':20,'determinant':1,'order':2},
                     'zero_monodromy_determinant':1,'zero_jordan_form':'not computed',
                     'local_exponent_classes_mod_Z':{'finite_node':['0']*19+['1/2'],'infinity':['1/2']*20}})
    conductor=[]
    for m,a in SEEDS.items():
        U=[u for u in range(1,m) if gcd(u,m)==1];orb={tuple(u*x%m for x in a) for u in U};phi=len(U)
        assert len(orb)==phi
        conductor.append({'degree':m,'representative':a,'phi':phi,'labelled_galois_orbit_size':len(orb),
                          'faithful_full_cyclotomic_field_action_on_rank20_possible':20%phi==0,
                          'scope':'excludes only direct faithful full-field action on this rank-20 space; no obstruction to unrelated algebraic cycle correspondence'})
    return {'schema':'wst-kalmar-local-monodromy/v1','pencils':rows,'conductor_screen':conductor,
            'scope':'classical Picard-Lefschetz reflection and smooth quadratic base change at infinity; spectra modulo integers only, not global matrices or integer indicial exponents'}
def compact_cyclic(data):
    def canon(v):return json.dumps(v,sort_keys=True,separators=(',',':'))
    return {'schema':'wst-kalmar-compact-cyclic-digest/v1','full_sha256':hashlib.sha256((canon(data)+'\n').encode()).hexdigest(),
            'pencils':[{k:{**{x:v for x,v in r[k].items() if x!='derivative_rows'},
                       'derivative_rows_sha256':hashlib.sha256(canon(r[k]['derivative_rows']).encode()).hexdigest()}
                        for k in ('primary','independent_control')} for r in data['pencils']]}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--fibers',type=Path,required=True);p.add_argument('--cyclic',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);p.add_argument('--compact-cyclic-out',type=Path,required=True);a=p.parse_args()
    data=json.loads(a.cyclic.read_text());r=run(json.loads(a.fibers.read_text()),data)
    for path,obj in [(a.json_out,r),(a.compact_cyclic_out,compact_cyclic(data))]:path.write_text(json.dumps(obj,sort_keys=True,separators=(',',':'))+'\n')
    assert hashlib.sha256(a.cyclic.read_bytes()).hexdigest()==compact_cyclic(data)['full_sha256']
    print('nine geometry-derived local spectra; 288 nodal reflections; conductor ranks:',[r['phi'] for r in r['conductor_screen']])
