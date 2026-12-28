"""Exact local-point obstructions, hence period=index=2 over Q(base).
For each explicit fiber, all residue classes of P1(Z/p^k) are tested
in two primitive charts; no modular square value means no Q_p point.
"""
import argparse,json,hashlib
from pathlib import Path
from kalmar_conductor_surface_family import table
# Explicit candidate witnesses discovered by modular search.
# (prime-pair, projection direction): (local prime, max exponent, base [a:b]).
W={(2,3,0):(2,6,2,1),(2,3,1):(2,6,1,0),
   (2,5,1):(109,2,65,1),
   (2,7,0):(2,6,2,1),(2,7,1):(2,6,1,0),
   (2,11,0):(2,6,2,1),(2,11,1):(2,6,1,0),
   (2,19,0):(2,6,2,1),(2,19,1):(2,6,1,0),
   (3,7,0):(3,4,2,1),
   (3,19,0):(3,4,2,1),(3,19,1):(7,2,1,1),
   (5,7,0):(2,6,1,2),(5,7,1):(2,6,1,0),
   (5,11,0):(2,6,1,2),(5,11,1):(2,6,1,0)}

def homogeneous(C,a,b):
    n=len(C)-1
    return sum(c*a**(n-i)*b**i for i,c in enumerate(C))
def check_fiber(T,a,b,p,k):
    M=p**k
    assert a%p or b%p
    c=[sum(T[i][j]*a**i*b**(4-i) for i in range(5)) for j in range(5)]
    # Distinct residue values suffice for obstruction and compact replay.
    sq=set(v*v%M for v in range(M))
    values=[set(),set()]
    for i in range(M):
        values[0].add(sum(c[j]*i**j for j in range(5))%M)
    for i in range(0,M,p):
        values[1].add(sum(c[j]*i**(4-j) for j in range(5))%M)
    if any(v&sq for v in values):return None
    return {'prime':p,'exponent':k,'modulus':M,'base_homogeneous_coordinates':[a,b],
            'fiber_coefficients_low_to_high':c,'projective_residue_classes':M+M//p,
            'square_residue_count':len(sq),'affine_value_residues':sorted(values[0]),'reciprocal_value_residues':sorted(values[1]),
            'square_intersections':[0,0]}
def run(discriminants):
    data=json.loads(discriminants.read_text());rows=[]
    for row in data['rows']:
        p,q=row['primes'];T=table(p,q)
        for flip in (0,1):
            key=(p,q,flip);r={'primes':[p,q],'direction':'y_to_x' if flip else 'x_to_y'}
            if key in W:
                tab=[list(v) for v in zip(*T)] if flip else T
                l,maxk,a,b=W[key]
                d=row['y_projection' if flip else 'x_projection']['discriminant_coefficients_high_to_low']
                discr=homogeneous(d,a,b);assert discr!=0
                witness=None
                for k in range(1,maxk+1):
                    witness=check_fiber(tab,a,b,l,k)
                    if witness is not None:break
                assert witness is not None
                r.update({'local_obstruction':witness,'fiber_discriminant_nonzero':True,'fiber_discriminant':str(discr),
                          'rational_section_over_Q_base_function_field':False,'period_over_Q_base_function_field':2,'index_over_Q_base_function_field':2})
                print(p,q,flip,l,k,(a,b),witness['projective_residue_classes'],flush=True)
            else:
                r['status']='not decided by this local certificate set'
            rows.append(r)
    return {'schema':'wst-kalmar-local-section-obstruction/v1','discriminant_input_sha256':hashlib.sha256(discriminants.read_bytes()).hexdigest(),'rows':rows,
            'scope':'No Q(base)-rational section for stated fibrations, via a smooth rational base fiber with no Q_p point; period and index exactly 2 since the other ruling supplies a degree 2 divisor. No claim over Qbar(base), or on the two unresolved directions.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--discriminants',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args();a.json_out.write_text(json.dumps(run(a.discriminants),sort_keys=True,separators=(',',':'))+'\n')
