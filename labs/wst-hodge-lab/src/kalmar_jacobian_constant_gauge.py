"""Universal explicit quartic-to-Jacobian comparison; exact report audit.

The base extension is only needed to choose a root as group origin.
The holomorphic differential multiplier is constant, and the full
second-kind cohomology change of basis descends to the original field.
"""
import argparse,json,hashlib
from pathlib import Path
from fractions import Fraction
import sympy as s
from kalmar_conductor_surface_family import table
from kalmar_elliptic_fiber_exact import x,y,monic_pf,primitive_triple

def universal():
    r,b1,b2,b3,b4,t,Z=s.symbols('r b1 b2 b3 b4 t Z')
    f=b1*(y-r)+b2*(y-r)**2+b3*(y-r)**3+b4*(y-r)**4
    a=[s.expand(f).coeff(y,i) for i in range(5)]
    I=12*a[0]*a[4]-3*a[1]*a[3]+a[2]**2
    J=72*a[0]*a[2]*a[4]+9*a[1]*a[2]*a[3]-27*a[0]*a[3]**2-27*a[1]**2*a[4]-2*a[2]**3
    assert s.expand(I-(b2*b2-3*b1*b3))==0
    assert s.expand(J-(9*b1*b2*b3-27*b1*b1*b4-2*b2**3))==0
    U=9*b1*Z+3*b2
    assert s.expand(U**3-27*I*U-27*J-729*b1*b1*(b1*Z**3+b2*Z**2+b3*Z+b4))==0
    U=U.subs(Z,1/(y-r))
    # V=27*b1*w/(y-r)^2. Test coefficient of dy/w in pullback dU/V.
    hol=s.cancel(s.diff(U,y)*(y-r)**2/(27*b1))
    assert hol==-s.Rational(1,3)
    # d(w/(y-r)) = E*dy/w. U*dU/V = (-a2-3h)*dy/w+6d(w/(y-r)).
    E=s.cancel(s.diff(f,y)/(2*(y-r))-f/(y-r)**2)
    h=2*a[4]*y*y+a[3]*y
    assert s.cancel(U*hol+a[2]+3*h-6*E)==0
    return {'symbolic_identities':5,'map':{'U':'9*b1/(y-r)+3*b2','V':'27*b1*w/(y-r)^2','b_i':'F^(i)(r)/i!, r a simple root'},
            'pullback_holomorphic':'-1/3 * dy/w','pullback_second_kind':'(-a2-3*h) dy/w + 6 d(w/(y-r))','basis_matrix':[['-1/3','0'],['-a2','-3']],'basis_determinant':1}

def check_cubic(W,U):
    K=s.QQ.frac_field(x)
    poly=lambda e:s.Poly(e,U,domain=K)
    f=poly(W);fy=f.diff();fx=poly(s.diff(W,x));inv=s.invert(fy,f)
    out=[]
    for P in [-fx/2,-poly(U)*fx/2]:
        H=(-2*P*inv).rem(f)
        Q=(P-H.diff()*f+H*fy/2).exquo(f)
        assert Q.degree()<=1
        assert (P-Q*f-H.diff()*f+H*fy/2).is_zero
        out.extend([Q.nth(0),Q.nth(1)])
    return s.Matrix(2,2,out)

def coeffs(r):
    return [s.Poly.from_list(v,x).as_expr() for v in r]

def recurrence_failures(P,series):
    # Exact test up through coefficient x^(N-3).
    S=[list(map(Fraction,reversed(row))) for row in P]
    c=list(map(Fraction,series));errors=[]
    for n in range(len(c)-2):
        val=sum(S[0][j]*(n-j+2)*(n-j+1)*c[n-j+2] for j in range(min(n+1,len(S[0]))))
        val+=sum(S[1][j]*(n-j+1)*c[n-j+1] for j in range(min(n+1,len(S[1]))))
        val+=sum(S[2][j]*c[n-j] for j in range(min(n+1,len(S[2]))))
        if val:errors.append(n)
    return errors

def run(exact,report,receipt):
    universal_result=universal();rows=[];raw=json.loads(report.read_text());U=s.Symbol('U')
    for row in json.loads(exact.read_text())['pencils']:
        p,q=row['primes'];T=table(p,q)
        a=[sum(T[i][j]*x**i for i in range(5)) for j in range(5)]
        I=s.expand(12*a[0]*a[4]-3*a[1]*a[3]+a[2]**2)
        J=s.expand(72*a[0]*a[2]*a[4]+9*a[1]*a[2]*a[3]-27*a[0]*a[3]**2-27*a[1]**2*a[4]-2*a[2]**3)
        G=s.Matrix([[-s.Rational(1,3),0],[-a[2],-3]]);assert G.det()==1
        Mq=s.Matrix(2,2,[s.sympify(v,locals={'x':x}) for v in row['connection']])
        Mj=check_cubic(U**3-27*I*U-27*J,U)
        delta=(G.diff(x)+G*Mq-Mj*G).applyfunc(s.cancel);assert delta==s.zeros(2)
        pj=monic_pf(list(Mj));assert primitive_triple(*pj)==row['scalar_coefficients_high_to_low']
        rr={'primes':[p,q],'cubic_reduction_identities':2,'connection_intertwiner_equalities':4,'scalar_operator_common_primitive_identical':True,'holomorphic_multiplier':'-1/3','second_kind_basis_det':1}
        if (p,q)==(2,3):
            for k,val in [('I_x',I),('J_x',J),('Delta_x',4*I**3-J**2)]:
                assert s.expand(s.sympify(raw['jacobian_invariants'][k],locals={'x':x})-val)==0
            report_M=s.Matrix([[s.sympify(v,locals={'x':x}) for v in r] for r in raw['gm_connection']])
            assert (report_M-Mj).applyfunc(s.cancel)==s.zeros(2)
            correct=row['scalar_coefficients_high_to_low'];delivered=[list(map(int,raw['picard_fuchs'][k+'_coeffs_high_to_low'])) for k in ('A2','A1','A0')]
            P,Q=coeffs(correct),coeffs(delivered)
            ratios=[s.cancel(p.subs(x,0)/q.subs(x,0)) for p,q in zip(P,Q)]
            errors=[sum(v!=0 for v in s.Poly(p-r*q,x).all_coeffs()) for p,q,r in zip(P,Q,ratios)]
            assert len(set(ratios))>1 or any(errors)
            ss=raw['series_at_0'];audit={}
            for k,v in ss.items():
                if isinstance(v,list):
                    audit[k]={'terms':len(v),'failed_coefficients_delivered_operator':recurrence_failures(delivered,v),'failed_coefficients_correct_operator':recurrence_failures(correct,v)}
            rr['report_audit']={'exact_invariants_match':True,'all_four_connection_entries_match':True,'constant_term_ratios_correct_over_delivered':list(map(str,ratios)),'nonmatching_coefficients_after_separate_rescaling':errors,'series_audit':audit}
        rows.append(rr);print(p,q,rr.get('report_audit','four exact connection equalities'),flush=True)
    L=json.loads(receipt.read_text())
    return {'schema':'wst-kalmar-jacobian-constant-gauge/v1','universal':universal_result,'rows':rows,
            'input_sha256':{p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in (exact,report,receipt)},
            'external_lean_static_audit':{'modules':L['modules'],'theorems_lemmas':L['theorems_lemmas'],'defs':L['defs'],'totals':L['totals'],'clean':L['clean'],'kernel_verified':False,'package_available_for_independent_replay':False},
            'scope':'Exact algebraic identities and connections over Q(x); root choice changes origin, not the holomorphic differential scalar. Not a rational section or a Fermat bridge; supplied Lean static receipt not independently recompiled.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exact',type=Path,required=True);p.add_argument('--report',type=Path,required=True);p.add_argument('--lean-receipt',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    a.json_out.write_text(json.dumps(run(a.exact,a.report,a.lean_receipt),sort_keys=True,separators=(',',':'))+'\n')
