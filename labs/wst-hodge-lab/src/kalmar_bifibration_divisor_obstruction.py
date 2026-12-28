"""Exact discriminants of both genus-one fibrations, and ruling lattice data.
No Picard-rank assertion is inferred from the smoothness of the fibrations.
"""
from pathlib import Path
import argparse,json
import sympy as s
from kalmar_conductor_surface_family import table

x,y=s.symbols('x y')
PAIRS=[(2,3),(2,5),(2,7),(2,11),(2,19),(3,7),(3,19),(5,7),(5,11)]

def fibration(T):
    a=[sum(T[i][j]*x**i for i in range(5)) for j in range(5)]
    I=s.expand(12*a[0]*a[4]-3*a[1]*a[3]+a[2]**2)
    J=s.expand(72*a[0]*a[2]*a[4]+9*a[1]*a[2]*a[3]-27*a[0]*a[3]**2-27*a[1]**2*a[4]-2*a[2]**3)
    disc=s.Poly(4*I**3-J**2,x)
    assert disc.degree()==24 and s.gcd(disc,disc.diff()).degree()==0
    F=sum(a[j]*y**j for j in range(5))
    assert s.Poly(s.resultant(F,s.diff(F,y),y),x)==s.Poly(a[4]*disc.as_expr()/27,x)
    # At infinity, the leading coefficient is the discriminant
    # of the leading binary quartic, and is nonzero.
    edge=[T[-1][j] for j in range(5)]
    eI=12*edge[0]*edge[4]-3*edge[1]*edge[3]+edge[2]**2
    eJ=72*edge[0]*edge[2]*edge[4]+9*edge[1]*edge[2]*edge[3]-27*edge[0]*edge[3]**2-27*edge[1]**2*edge[4]-2*edge[2]**3
    assert 4*eI**3-eJ**2==disc.LC()!=0
    # A simple discriminant zero gives precisely one double root,
    # hence an irreducible nodal genus-one fiber (not a split fiber).
    return {'discriminant_coefficients_high_to_low':list(map(int,disc.all_coeffs())),'degree':24,
            'squarefree':True,'resultant_identity':True,'infinity_discriminant':int(disc.LC()),
            'geometric_irreducible_nodal_fibers':24,'reducible_fibers':0}

def run():
    rows=[]
    for p,q in PAIRS:
        T=table(p,q)
        TT=[list(v) for v in zip(*T)];assert TT==table(q,p)
        a,b=fibration(T),fibration(TT)
        rows.append({'primes':[p,q],'x_projection':a,'y_projection':b,
                     'constant_opposite_coordinate_section_possible':False})
        print(p,q,'24 + 24 irreducible nodal fibers',flush=True)
    gram=s.Matrix([[0,2],[2,0]])
    assert gram.det()==-4 and gram.eigenvals()=={-2:1,2:1}
    return {'schema':'wst-kalmar-bifibration-divisor-obstruction/v1','rows':rows,
            'ruling_gram_matrix':[[0,2],[2,0]],'ruling_discriminant':-4,'ruling_signature':[1,1],
            'rational_invariant_H2_rank':2,'rational_anti_invariant_H2_rank':20,
            'scope':'Exact bivariate discriminants on both projections; no constant section, no reducible fibers, known ruling lattice U(2). Invariant rational cohomology from double-cover quotient. No Picard-rank upper bound beyond K3 Hodge numbers, no section/torsor decision for nonconstant sections.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--json-out',type=Path,required=True);a=p.parse_args();a.json_out.write_text(json.dumps(run(),sort_keys=True,separators=(',',':'))+'\n')
