"""Exact multivariate gradient-to-surface controls, not a Hodge conjecture proof."""
import argparse
from fractions import Fraction
from itertools import product
import json
from pathlib import Path
import sympy as sp
from kalmar_k3_toric_period import table as original_table
from sympy.polys.rings import ring

def smooth_good_reduction(tab):
    """A common good odd prime gives smoothness over C by properness of the singular locus."""
    for prime in [101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199]:
        R,y,x=ring("y,x",sp.GF(prime))
        charts=[]
        for ix,iy in [(0,0),(1,0),(0,1),(1,1)]:
            G=sum(tab[i][j]*x**(4-i if ix else i)*y**(4-j if iy else j) for i in range(5) for j in range(5))
            A=G.resultant(G.diff(y)); B=G.resultant(G.diff(x))
            if not A or not B or A.gcd(B)!=1: break
            charts.append({"inverted_x":ix,"inverted_y":iy,"resultant_degrees":[A.degree(),B.degree()],"gcd":"1"})
        if len(charts)==4: return {"prime":prime,"charts":charts}
    raise AssertionError("no good-reduction certificate in prime list")

def weighted_grid(primes, N=4):
    """Exponent-grid recurrence and independent rational generating identity."""
    indices = sorted(product(range(N+1), repeat=len(primes)), key=lambda a:(sum(a),a))
    zero = (0,)*len(primes)
    C = {zero:1}
    def wt(a):
        return sp.prod(1 if i==0 else (p-1)*p**(i-1) for p,i in zip(primes,a))
    for a in indices[1:]:
        C[a] = int(sum(wt(b)*C[tuple(i-j for i,j in zip(a,b))]
                       for b in product(*(range(i+1) for i in a)) if b != zero))
    # D=2*prod(1-p_i*x_i)-prod(1-x_i), numerator prod(1-p_i*x_i)
    numerator = {b:int(sp.prod(-p if j else 1 for p,j in zip(primes,b)))
                 for b in product((0,1),repeat=len(primes))}
    D = {b:2*v-(-1)**sum(b) for b,v in numerator.items()}
    for a in indices:
        assert sum(v*C[tuple(i-j for i,j in zip(a,b))] for b,v in D.items()
                   if all(j<=i for i,j in zip(a,b))) == numerator.get(a,0)
    return C

def gradient_slice(C, freeze):
    r = len(next(iter(C)))
    x = sp.symbols('x0:'+str(r))
    w = sp.Symbol('w')
    F = sum(v*sp.prod(t**i for t,i in zip(x,a)) for a,v in C.items())
    # Specialize all but the first two base coordinates: honest algebraic section.
    sub = dict(zip(x[2:],freeze))
    assert len(sub)==r-2
    G = sp.expand(F.subs(sub))
    H = w*w-G
    A,B = sp.diff(G,x[0]),sp.diff(G,x[1])
    coords = (x[0],x[1],w)
    U,V=sp.Matrix([2*w,0,A]),sp.Matrix([0,2*w,B])
    grad=sp.Matrix([sp.diff(H,t) for t in coords])
    assert sp.expand(grad.dot(U))==sp.expand(grad.dot(V))==0
    bracket = V.jacobian(coords)*U-U.jacobian(coords)*V
    assert all(sp.expand(e)==0 for e in (w*bracket+B*U-A*V))
    # normalize by 2w on unramified patch; bracket is then zero exactly.
    u,v=U/(2*w),V/(2*w)
    assert all(sp.cancel(e)==0 for e in (v.jacobian(coords)*u-u.jacobian(coords)*v))
    assert sp.expand(sp.Matrix.hstack(U,V)[:2,:].det()-4*w*w)==0
    # Ambient gradients: constraints w²-F, x_i-freeze_i; pivot determinant 2w.
    ambient = (x[0],x[1],w,*x[2:])
    constraints=sp.Matrix([w*w-F,*[t-a for t,a in sub.items()]])
    J=constraints.jacobian(ambient)
    assert sp.expand(J[:,2:].det()-2*w)==0
    # Coefficients of restriction; direct smoothness checks projective boundary.
    P=sp.Poly(G,x[0],x[1])
    tab=[[int(P.coeff_monomial(x[0]**i*x[1]**j)) for j in range(5)] for i in range(5)]
    assert P.degree(x[0])==P.degree(x[1])==4
    good=smooth_good_reduction(tab)
    charts=len(good["charts"])
    assert charts==4
    return {'freeze':list(freeze),'table':tab,'equation':str(H),
            'complex_dimension':2,'ambient_complex_dimension':r+1,
            'gradient_rank':r-1,'pivot_minor':'2*w','rank_domain':'w != 0',
            'tangent_fields':['(2*w,0,G_x)','(0,2*w,G_y)'],
            'bracket_identity':'w*[U,V]=-G_y*U+G_x*V',
            'normalized_commute':True,'smooth_projective_branch_charts':charts,'good_reduction_certificate':good,
            'global_model':'double cover of P1 x P1 branched on smooth (4,4) curve',
            'classical_surface_type':'K3','ruling_intersection':[[0,2],[2,0]]}

def fermat_control():
    x=sp.symbols('x0:6')
    H=sum(t**6 for t in x)
    # In the number field Q(i),  i^6=-1: three paired linear equations.
    lin=sp.Matrix([x[1]-sp.I*x[0], x[3]-sp.I*x[2], x[5]-sp.I*x[4]])
    sub={x[1]:sp.I*x[0],x[3]:sp.I*x[2],x[5]:sp.I*x[4]}
    assert sp.expand(H.subs(sub))==0
    J=lin.jacobian(x)
    assert J[:,[1,3,5]].det()==1
    # tangent rank 3 in affine cone, quotient radial direction gives surface.
    assert J.rank()==3
    vol=Fraction(6); cross=Fraction(1); self_int=Fraction(3-3*6+6**2)
    p_squared=self_int-2*cross/vol+vol/(vol**2)
    assert p_squared==Fraction(125,6)
    assert cross-vol/vol==0
    return {'projective_equations':[str(f) for f in lin], 'field':'Q(i)',
            'containment_identity':True,'cone_jacobian_rank':3,
            'projective_complex_dimension':2,'self_intersection':str(self_int),
            'primitive_pairing':str(p_squared),'primitive_hyperplane_pairing':'0',
            'scope':'known algebraic plane; not a construction for arbitrary Hodge classes'}

def transcendental_control():
    x,y,z=sp.symbols('x y z')
    coords=(x,y,z)
    U,V=sp.Matrix([1,y,0]),sp.Matrix([0,0,1])
    assert V.jacobian(coords)*U-U.jacobian(coords)*V==sp.zeros(3,1)
    assert sp.Matrix.hstack(U,V)[[0,2],:].det()==1
    return {'fields':['d/dx+y*d/dy','d/dz'],'bracket_zero':True,
            'leaf':'y=exp(x), z arbitrary','complex_leaf_dimension':2,
            'zariski_closure_dimension':3,
            'proof':'For polynomial sum P_j(x,z)y^j, specialize z to constants. Divide identity by exp(J*x) for maximal j=J. As real x tends to +infinity lower terms tend to zero; a nonzero polynomial P_J cannot tend to zero. Hence all P_j vanish.',
            'scope':'explicit counterexample to inferring an algebraic surface from commuting algebraic tangent fields'}

def run():
    rows=[]
    for m,primes in [(70,(2,5,7)),(110,(2,5,11)),(114,(2,3,19)),(168,(2,3,7))]:
        C=weighted_grid(primes)
        out=[]
        for freeze in [(0,),(1,)]:
            row=gradient_slice(C,freeze)
            if freeze==(0,):
                pair=weighted_grid(primes[:2])
                assert row['table']==[[pair[i,j] for j in range(5)] for i in range(5)]
                if primes[:2]==(2,3):
                    assert row['table']==original_table()
            out.append(row)
            print(m,primes,freeze,'4 charts verified',flush=True)
        rows.append({'degree_index':m,'prime_axes':primes,'grid_entries':len(C),'slices':out})
    return {'schema':'wst-kalmar-gradient-surface/v1','rows':rows,
            'fermat_control':fermat_control(),'nonalgebraic_control':transcendental_control(),
            'scope':'exact algebraic slice and tangent identities; classical geometry interpretation; no correspondence to a new Fermat seed or arbitrary Hodge class'}

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--json-out',type=Path,required=True)
    args=parser.parse_args()
    args.json_out.write_text(json.dumps(run(),indent=2,sort_keys=True)+'\n')
