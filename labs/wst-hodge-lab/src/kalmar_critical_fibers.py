"""Exact critical fiber elimination for Kalmár K3 pencils.
For z != 0, boundary branch points are smooth if four edge quartics
are squarefree and corners nonzero. In the torus, critical points
satisfy xF_x-2F=yF_y-2F=0, and singular parameter z=x²y²/F.
A linear subresultant and degree-32 resultant give a rational
univariate representation; substitution is checked exactly.
"""
import argparse,json,hashlib
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table
from kalmar_exact_gauss_manin import Rank
x,y=s.symbols('x y')
def poly(f):return s.Poly(f,x,domain=s.QQ)
def coefficients(f):return [str(v) for v in reversed(f.all_coeffs())]
def run(p,q,mod=65521):
    T=table(p,q)
    F=sum(T[i][j]*x**i*y**j for i in range(5) for j in range(5))
    A=x*s.diff(F,x)-2*F;B=y*s.diff(F,y)-2*F
    S=s.subresultants(A,B,y)
    assert s.degree(S[-2],y)==1 and s.degree(S[-1],y)==0
    R=poly(S[-1]).monic();U=poly(S[-2].coeff(y,1));V=poly(S[-2].coeff(y,0))
    assert R.degree()==32 and R.TC()!=0
    assert s.gcd(R,R.diff()).degree()==s.gcd(R,U).degree()==s.gcd(R,V).degree()==0
    # Scale linear subresultant together to integer primitive pair.
    def numerator(G):
        # U^4 G(x,-V/U), computed modulo R with exact QQ polys.
        return sum((poly(s.Poly(G,y).nth(j))*(-V)**j*U**(4-j) for j in range(5)),poly(0)).rem(R)
    assert numerator(A).is_zero and numerator(B).is_zero
    # On A=B=0 the logarithmic Hessian of P is proportional to
    # [[D_x A,D_y A],[D_y A,D_y B]]. The U^4 factors cancel in nonvanishing.
    hxx=numerator(x*s.diff(A,x));hxy=numerator(y*s.diff(A,y));hyy=numerator(y*s.diff(B,y))
    assert s.gcd(R,(hxx*hyy-hxy*hxy).rem(R)).degree()==0
    N=numerator(F);D=(poly(x)**2 * V**2 * U**2).rem(R)
    assert s.gcd(R,N).degree()==s.gcd(R,D).degree()==0
    edges=[poly(sum(T[i][0]*x**i for i in range(5))),poly(sum(T[i][4]*x**i for i in range(5))),poly(sum(T[0][i]*x**i for i in range(5))),poly(sum(T[4][i]*x**i for i in range(5)))]
    assert all(E.degree()==4 and E.TC()!=0 and s.gcd(E,E.diff()).degree()==0 for E in edges)
    # Prove distinct critical values by nonzero Krylov determinant modulo p.
    def ff(f):
        return s.Poly.from_dict({k:int(c.p)*pow(int(c.q),-1,mod)%mod for k,c in f.terms()},x,modulus=mod)
    rr=ff(R); nn=ff(N);dd=ff(D)
    assert rr.degree()==32 and s.gcd(rr,rr.diff()).degree()==0 and s.gcd(rr,nn).degree()==0
    zz=(dd*s.invert(nn,rr)).rem(rr)
    rank=Rank(mod);w=s.Poly(1,x,modulus=mod)
    for i in range(32):
        assert rank.append([int(w.nth(k))%mod for k in range(32)])
        w=(w*zz).rem(rr)
    return {'primes':[p,q],'critical_point_resultant_monic':coefficients(R),
            'linear_subresultant_U':coefficients(U),'linear_subresultant_V':coefficients(V),
            'critical_parameter_numerator_D':coefficients(D),'critical_parameter_denominator_N':coefficients(N),
            'critical_parameter_polynomial':'Res_x(R(x), z*N(x)-D(x))',
            'finite_nonzero_singular_parameters':32,'distinct_modular_krylov_rank':len(rank.basis),
            'modulus':mod,'pivot_product_mod_p':rank.det,'edge_squarefree_checks':4,
            'exact_substitution_checks':2,'nondegenerate_critical_points':32}
def main():
    p=argparse.ArgumentParser();p.add_argument('--pairs',default='2,3');p.add_argument('--json-out',type=Path,required=True);p.add_argument('--full-json-out',type=Path);a=p.parse_args()
    out=[]
    for pair in a.pairs.split(';'):
        P,Q=map(int,pair.split(','));r=run(P,Q);out.append(r);print(P,Q,r['finite_nonzero_singular_parameters'],flush=True)
    def canonical(x):return json.dumps(x,sort_keys=True,separators=(',',':'))
    full={'schema':'wst-kalmar-critical-fibers/v1','pencils':out,'scope':'Exact singular parameter resultant representation, not expanded or numerically localized. z=0 is degenerate; z=infinity smooth by prior certificate.'}
    if a.full_json_out:a.full_json_out.write_text(canonical(full)+'\n')
    rows=[]
    for r in out:
        compact={k:v for k,v in r.items() if not isinstance(v,list) or k=='primes'}
        compact['polynomial_hashes']={k:{'coefficients':len(v),'sha256':hashlib.sha256(canonical(v).encode()).hexdigest()} for k,v in r.items() if isinstance(v,list) and k!='primes'}
        rows.append(compact)
    a.json_out.write_text(canonical({'schema':'wst-kalmar-critical-fibers-compact/v1','full_sha256':hashlib.sha256((canonical(full)+'\n').encode()).hexdigest(),'pencils':rows,'scope':full['scope']})+'\n')
if __name__=='__main__':main()
