"""Exclude translated power graphs of degrees 1 through 4 over Qbar.

A graph y=(x^d+b)/a, a!=0, has clearing factor a^4, a square.
The polynomial in x has degree 4+4d and constant leading coefficient T44.
Normalize by T44 (a square over Qbar), force the monic square root from
the first 2+2d coefficients, and eliminate b via exact resultants.
No finite-field or bounded-height restriction on either parameter.
"""
import argparse,json,hashlib
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table
x,a,b=s.symbols('x a b')
PAIRS=[(2,3),(2,5),(2,7),(2,11),(2,19),(3,7),(3,19),(5,7),(5,11)]

def run_chart(T,d):
    f=s.Poly(sum(T[i][j]*a**(4-j)*x**i*(x**d+b)**j for i in range(5) for j in range(5)),x)
    n=2+2*d
    assert f.degree()==2*n and f.LC()==T[4][4] and T[4][4]!=0
    v=[s.Poly(t/T[4][4],a,b,domain=s.QQ) for t in f.all_coeffs()]
    h=[s.Poly(1,a,b,domain=s.QQ)]
    zero=s.Poly(0,a,b,domain=s.QQ)
    for j in range(1,n+1):
        h.append((v[j]-sum((h[k]*h[j-k] for k in range(1,j)),zero)).mul_ground(s.Rational(1,2)))
    eq=[(v[j]-sum((h[k]*h[j-k] for k in range(max(0,j-n),min(n,j)+1)),zero)).clear_denoms()[1].primitive()[1] for j in range(n+1,2*n+1)]
    eq=[s.Poly(p.as_expr(),b,a,domain=s.ZZ) for p in eq]
    g=s.Poly(0,a,domain=s.QQ);results=[]
    for j in range(1,len(eq)):
        r=s.Poly(eq[0].resultant(eq[j]).as_expr(),a,domain=s.QQ)
        g=s.gcd(g,r)
        if not r.is_zero:
            results.append({'tail_indices':[n+1,n+1+j],'resultant_degree':r.degree(),
                            'primitive_resultant_sha256':hashlib.sha256(str(r.clear_denoms()[1].primitive()[1].as_expr()).encode()).hexdigest()})
        if g.degree()==0:break
    if not g.is_zero:
        while g.degree()>0 and g.TC()==0:g=g.exquo(s.Poly(a,a,domain=s.QQ))
    return {'resultants':results,'nonzero_slope_gcd':None if g.is_zero else list(map(str,g.monic().all_coeffs())),
            'status':'excluded_over_Qbar' if g.degree()==0 else 'inconclusive'}

def run():
    rows=[]
    for P,Q in PAIRS:
        T=table(P,Q);charts=[]
        for flip in (0,1):
            B=[list(v) for v in zip(*T)] if flip else T
            for d in range(1,5):
                for rx in (0,1):
                    for ry in (0,1):
                        A=[[B[4-i if rx else i][4-j if ry else j] for j in range(5)] for i in range(5)]
                        r=run_chart(A,d);r.update({'reverse_x':bool(rx),'reverse_y':bool(ry),'degree':d,'swap_projections':bool(flip)})
                        charts.append(r);print(P,Q,flip,d,rx,ry,r['status'],flush=True)
        rows.append({'primes':[P,Q],'charts':charts})
    return {'schema':'wst-kalmar-translated-power-graph-exclusion/v1','rows':rows,
            'scope':'All graphs y=(x^d+b)/a over Qbar for a nonzero, d=1..4, in four inversion charts and both projection directions. Includes all degree-one graphs sending at least one of {0,infinity} to one of {0,infinity}; not general Mobius or general higher-degree graphs. Some charts overlap.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--json-out',type=Path,required=True);a0=p.parse_args()
    a0.json_out.write_text(json.dumps(run(),sort_keys=True,separators=(',',':'))+'\n')
