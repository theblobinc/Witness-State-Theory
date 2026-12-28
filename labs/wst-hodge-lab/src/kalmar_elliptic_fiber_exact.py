"""Direct second-kind differential reduction on the original quartic.

This x-fibration of the fixed K3 is distinct from the z-deformation
of the whole K3. No inferred torsor gauge or numerical fitting.
"""
import argparse,json,hashlib
from pathlib import Path
from math import gcd,lcm
from functools import reduce
import sympy as s
from kalmar_conductor_surface_family import table
x,y=s.symbols('x y')
K=s.QQ.frac_field(x)
def poly(f):return s.Poly(f,y,domain=K)
def reduce_quartic(P,F,h):
    Fy=F.diff()
    H=(-2*P*s.invert(Fy,F)).rem(F)
    Q=(P-H.diff()*F+H*Fy/2).exquo(F)
    assert Q.degree()<=2
    b=s.cancel(Q.nth(2)/h.nth(2));a=Q.nth(0)
    assert Q==poly(a)+b*h
    assert poly(P-(poly(a)+b*h)*F-H.diff()*F+H*Fy/2).is_zero
    return a,b,H
def monic_pf(M):
    a,b,c,d=M
    e=s.cancel(s.diff(a,x)+a*a+b*c);f=s.cancel(s.diff(b,x)+a*b+b*d)
    assert b!=0
    return s.cancel(-f/b),s.cancel(a*f/b-e)
def primitive_triple(p,q):
    D=s.lcm(s.Poly(s.denom(p),x),s.Poly(s.denom(q),x)).as_expr()
    polys=[s.Poly(s.cancel(v*D),x,domain=s.QQ) for v in (1,p,q)]
    m=lcm(*(int(c.q) for P in polys for c in P.all_coeffs()))
    ints=[[int(c*m) for c in P.all_coeffs()] for P in polys]
    g=reduce(gcd,(abs(v) for L in ints for v in L));sgn=1 if ints[0][0]>0 else -1
    return [[sgn*v//g for v in L] for L in ints]
def run(p,q,report=None):
    T=table(p,q);E=sum(T[i][j]*x**i*y**j for i in range(5) for j in range(5));F=poly(E)
    a=[F.nth(i) for i in range(5)]
    # h=2a4*y²+a3*y. At y=infinity, h*dy/w has a double pole but
    # zero residue on each sheet; dy/w holomorphic.
    h=poly(2*a[4]*y*y+a[3]*y)
    Fx=poly(s.diff(E,x));hx=poly(s.diff(h.as_expr(),x))
    A,B,H=reduce_quartic(-Fx/2,F,h);C,D,G=reduce_quartic(hx*F-h*Fx/2,F,h)
    p1,p0=monic_pf((A,B,C,D));triple=primitive_triple(p1,p0)
    # Independently verify common rescaling and scalar elimination.
    PP=[s.Poly.from_list(v,x).as_expr() for v in triple]
    assert s.cancel(PP[1]/PP[0]-p1)==s.cancel(PP[2]/PP[0]-p0)==0
    I=s.expand(12*a[0]*a[4]-3*a[1]*a[3]+a[2]**2)
    J=s.expand(72*a[0]*a[2]*a[4]+9*a[1]*a[2]*a[3]-27*a[0]*a[3]**2-27*a[1]**2*a[4]-2*a[2]**3)
    Delta=s.Poly(4*I**3-J**2,x)
    assert Delta.degree()==24 and s.gcd(Delta,Delta.diff()).degree()==0
    assert s.Poly(s.resultant(E,s.diff(E,y),y),x)==s.Poly(a[4]*Delta.as_expr()/27,x)
    # Leading coefficient contains actual singular locus; apparent factors possible.
    assert s.rem(s.Poly(PP[0],x),Delta).is_zero
    out={'primes':[p,q],'basis_h':str(h.as_expr()),'connection':list(map(str,(A,B,C,D))),
         'exact_primitives':[str(H.as_expr()),str(G.as_expr())],
         'scalar_coefficients_high_to_low':triple,'degrees':[len(v)-1 for v in triple],
         'discriminant_degree':24,'discriminant_squarefree':True,'resultant_identity':True}
    if report is not None:
        raw=report.read_bytes();R=json.loads(raw);Jm=[s.sympify(v,locals={'x':x}) for row in R['gm_connection'] for v in row]
        j1,j0=monic_pf(Jm)
        assert s.cancel(j1-p1)==s.cancel(j0-p0)==0
        delivered=[s.Poly.from_list(list(map(int,R['picard_fuchs'][k+'_coeffs_high_to_low'])),x).as_expr() for k in ('A2','A1','A0')]
        scales=[s.cancel(PP[i].subs(x,0)/delivered[i].subs(x,0)) for i in range(3)]
        errors=[sum(v!=0 for v in s.Poly(PP[i]-scales[i]*delivered[i],x).all_coeffs()) for i in range(3)]
        out['uploaded_report_audit']={'sha256':hashlib.sha256(raw).hexdigest(),'direct_quartic_and_jacobian_monic_operators_identical':True,
            'constant_term_ratios_corrected_over_delivered':list(map(str,scales)),
            'nonmatching_coefficients_after_constant_term_rescaling':errors,
            'delivered_relative_scaling_correct':len(set(scales))==1 and not any(errors),
            'scope':'no x-dependent gauge needed for the scalar holomorphic period equation; leading coefficient nonsquare does not exclude other rational points'}
    return out
def compact(data):
    def enc(obj):return json.dumps(obj,sort_keys=True,separators=(',',':'))
    return {'schema':'wst-kalmar-elliptic-fiber-compact/v1',
            'full_sha256':hashlib.sha256((enc(data)+'\n').encode()).hexdigest(),
            'pencils':[r if r['primes']==[2,3] else {**{k:v for k,v in r.items() if k not in ('connection','exact_primitives','scalar_coefficients_high_to_low')},'row_sha256':hashlib.sha256(enc(r).encode()).hexdigest()} for r in data['pencils']],
            'scope':data['scope']}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--pairs',default='2,3');p.add_argument('--report',type=Path);p.add_argument('--json-out',type=Path,required=True);p.add_argument('--compact-json-out',type=Path);a=p.parse_args();out=[]
    for pair in a.pairs.split(';'):
        P,Q=map(int,pair.split(','));r=run(P,Q,a.report if (P,Q)==(2,3) else None);out.append(r);print(P,Q,r['degrees'],r.get('uploaded_report_audit',''),flush=True)
    data={'schema':'wst-kalmar-elliptic-fiber-exact/v1','pencils':out,'scope':'direct x-fiber order-two scalar annihilator; distinct from compact z-deformation order20'}
    a.json_out.write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
    if a.compact_json_out:a.compact_json_out.write_text(json.dumps(compact(data),sort_keys=True,separators=(',',':'))+'\n')
