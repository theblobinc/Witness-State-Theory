"""Universal quartic-to-Jacobian descent and degree-four correspondence.

The field-extension map uses either infinity point. Its sum with the
conjugate gives a base-field map; all polynomial and differential
identities are verified universally, then specialized to 18 pencils.
Degree/minimality use the written genus-one torsor argument in the note.
"""
import argparse,json,hashlib
from pathlib import Path
import sympy as sp
from kalmar_conductor_surface_family import table
from kalmar_local_section_obstruction import check_fiber
x,y,w,s,b,c,d,e=sp.symbols('x y w s b c d e')
PAIRS=[(2,3),(2,5),(2,7),(2,11),(2,19),(3,7),(3,19),(5,7),(5,11)]

def universal():
    a=s*s
    F=a*y**4+b*y**3+c*y*y+d*y+e
    I=12*a*e-3*b*d+c*c
    J=72*a*c*e+9*b*c*d-27*a*d*d-27*b*b*e-2*c**3
    X=2*s*w+2*a*y*y+b*y
    A=b*b-4*a*c-4*a*X
    B=-2*b*X-4*a*d
    Y=-((4*a*y+b)*w+s*sp.diff(F,y))
    U=9*X+3*c;V=27*Y
    reduce=lambda q:sp.rem(sp.Poly(sp.expand(q),w),sp.Poly(w*w-F,w)).as_expr()
    assert reduce(V**2-U**3+27*I*U+27*J)==0
    assert reduce(4*s*Y-2*A*y-B)==0
    assert reduce(w*sp.diff(U,y)+sp.diff(U,w)*sp.diff(F,y)/2+V/3)==0
    # Inverse on dense open A != 0: y=(4sY-B)/(2A), w=(X-2a*y^2-b*y)/(2s).
    assert sp.expand(2*s*w-X+2*a*y*y+b*y)==0
    Up=U.subs(s,-s);Vp=V.subs(s,-s)
    Fy=sp.diff(F,y);Fyy=sp.diff(Fy,y);Fyyy=sp.diff(Fyy,y)
    assert sp.expand(Up-U+36*s*w)==0
    assert sp.expand(Vp-V-54*s*Fy)==0
    M=-3*Fy/(2*w)
    assert sp.expand((Up-U)*M-(Vp-V))==0
    # Sum under elliptic chord addition: U0=Un/(4F), V0=Vn/(8w^3).
    Un=9*Fy**2-12*F*Fyy
    Vn=27*Fy**3-54*F*Fy*Fyy+36*F**2*Fyyy
    assert reduce(Un-9*Fy**2+4*w*w*(U+Up))==0
    assert reduce(Vn-((-3*Fy)*(4*w*w*U-Un)-8*w**3*V))==0
    # Test the descended map equation and holomorphic form, denominator cleared.
    assert sp.expand(Vn**2-Un**3+432*I*Un*F**2+1728*J*F**3)==0
    assert sp.expand(3*(sp.diff(Un,y)*F-Un*Fy)+Vn)==0
    # Infinity-minus translation vector on E (expansion of the negative sheet).
    Tu=9*b*b/(4*a)-6*c
    Tv=27*s*(d-b*c/(2*a)+b**3/(8*a*a))
    assert sp.cancel(Tv**2-Tu**3+27*I*Tu+27*J)==0
    assert Tu.subs(s,-s)==Tu and Tv.subs(s,-s)==-Tv
    return {'infinity_map':{'X':'2*s*w+2*a*y^2+b*y','Y':'-((4*a*y+b)*w+s*F_y)','U':'9*X+3*c','V':'27*Y',
            'inverse_y':'(4*s*Y-B)/(2*A), A=b^2-4*a*c-4*a*X, B=-2*b*X-4*a*d','inverse_w':'(X-2*a*y^2-b*y)/(2*s)',
            'relative_differential':'-1/3','U_conjugate_difference':'-36*s*w','V_conjugate_difference':'54*s*F_y',
            'translation_point':{'U':'9*b^2/(4*a)-6*c','V':'27*s*(d-b*c/(2*a)+b^3/(8*a^2))'}},
            'descended_map':{'U':'(9*F_y^2-12*F*F_yy)/(4*F)','V':'(27*F_y^3-54*F*F_y*F_yy+36*F^2*F_yyy)/(8*w^3)',
                             'relative_differential':'-2/3','definition':'phi_s+phi_minus_s = [2]phi_s-T','degree':4},
            'all_universal_polynomial_checks_pass':True,'universal_assertion_count':13}

def run(local,prior_dir):
    u=universal()
    raw=json.loads(local.read_text())
    prior_files=[prior_dir/v for v in ('kalmar-picard-trace-bound-remaining.json','kalmar-picard-trace-bound-2-7-p5.json','kalmar-d4-reduction-p3.json','kalmar-rdp-reduction-bounds.json')]
    pic={}
    for path in prior_files:
        data=json.loads(path.read_text())
        for r in data.get('rows',[data]):
            key=tuple(r['primes']);bound=r.get('geometric_picard_rank_upper_bound',r.get('geometric_picard_rank_upper_bound_via_potential_good_reduction'))
            assert bound is not None
            pic[key]=min(pic.get(key,22),bound)
    assert set(pic)==set(PAIRS)
    lr={(tuple(r['primes']),r['direction']):r for r in raw['rows']}
    rows=[]
    for P,Q in PAIRS:
        T=table(P,Q)
        for flip in (0,1):
            tab=[list(v) for v in zip(*T)] if flip else T
            direction='y_to_x' if flip else 'x_to_y'
            # x is always the base, y the fiber variable in this code.
            aa=[sum(tab[i][j]*x**i for i in range(5)) for j in range(5)]
            f=sum(aa[j]*y**j for j in range(5));a0,a1,a2,a3,a4=aa
            I=12*a0*a4-3*a1*a3+a2*a2
            J=72*a0*a2*a4+9*a1*a2*a3-27*a0*a3*a3-27*a1*a1*a4-2*a2**3
            D=sp.Poly(4*I**3-J**2,x);assert D.degree()==24 and sp.gcd(D,D.diff()).degree()==0
            assert sp.Poly(a4,x).degree()==4
            jnum=sp.Poly(4*I**3,x)
            assert not (jnum.diff()*D-jnum*D.diff()).is_zero
            # Separability of F in y follows from nonzero discriminant, also verify gcd.
            fq=sp.Poly(f,y,domain=sp.QQ.frac_field(x));assert sp.gcd(fq,fq.diff()).degree()==0
            # Independently replay both denominator-cleared descended identities
            # after substituting the actual integer coefficients (not just universal substitution).
            fp=sp.Poly(f,x,y);ip=sp.Poly(I,x,y);jp=sp.Poly(J,x,y)
            fy=fp.diff(y);fyy=fy.diff(y);fyyy=fyy.diff(y)
            un=9*fy**2-12*fp*fyy
            vn=27*fy**3-54*fp*fy*fyy+36*fp**2*fyyy
            assert (vn**2-un**3+432*ip*un*fp**2+1728*jp*fp**3).is_zero
            assert (3*(un.diff(y)*fp-un*fy)+vn).is_zero
            # For these concrete models a4 has a simple factor, hence not a square even over Qbar(x).
            a4p=sp.Poly(a4,x);assert sp.gcd(a4p,a4p.diff()).degree()==0
            r=lr[((P,Q),direction)];witness=r.get('local_obstruction');period2=False
            if witness:
                A,B=witness['base_homogeneous_coordinates'];p=witness['prime'];k=witness['exponent']
                assert check_fiber(tab,A,B,p,k)==witness
                discr=sum(D.nth(i)*A**i*B**(24-i) for i in range(25));assert discr!=0
                assert r['period_over_Q_base_function_field']==2
                period2=True
            row={'primes':[P,Q],'direction':direction,'branch_separable':True,'a4_squarefree_degree4':True,'j_nonconstant':True,
                 'discriminant_degree':24,'actual_model_map_equation_exact':True,'actual_model_differential_exact':True,'descended_map_degree':4,'relative_differential':'-2/3',
                 'rational_period2_local_obstruction_replayed':period2,
                 'geometric_picard_upper_bound_source_and_jacobian':pic[(P,Q)],'geometric_jacobian_mordell_weil_rank_upper_bound':pic[(P,Q)]-2,
                 'minimum_nonconstant_degree_over_Q_base_to_its_Jacobian':4 if period2 else 'not_determined (1 or 4)'}
            print(P,Q,direction,'period2',period2,flush=True);rows.append(row)
    return {'schema':'wst-kalmar-quartic-descent-correspondence/v1','universal':u,
            'local_witness_sha256':hashlib.sha256(local.read_bytes()).hexdigest(),'picard_input_sha256':{v.name:hashlib.sha256(v.read_bytes()).hexdigest() for v in prior_files},'rows':rows,
            'scope':'Explicit base-field map from each generic quartic fiber to its own Jacobian; degree and minimum degree from paper-level torsor and nonisotrivial endomorphism argument. Graph closure gives a surface correspondence, not a Fermat correspondence or geometric section obstruction.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--local',type=Path,required=True);p.add_argument('--prior-dir',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    a.json_out.write_text(json.dumps(run(a.local,a.prior_dir),sort_keys=True,separators=(',',':'))+'\n')
