"""Independent symbolic verification from displayed equations and saved
unit-ideal witness. Does not import lab coefficient or determinant code."""
from pathlib import Path
from itertools import combinations
import json
import sympy as s

def run(w):
    cert=json.loads((w/'divisor-smoothness.json').read_bytes())
    m,t=s.symbols('m t')
    x,y,z,v=s.symbols('x0:4'); X=(x,y,z,v)
    # Reduce using independent multivariate Groebner polynomial division.
    ring=s.groebner([m**4-m**2+1,t**3-2],m,t,*X,order='lex')
    def red(f): return ring.reduce(s.expand(f))[1]
    i=m**3;r=2*m-i;a=m**8*t;u=red(a*a);b=red(i*r*a)
    R=red(u*v*v+b*x*v-2*x*x)
    P=red(i*r*v**3-3*u*x*v*v-2*b*x*x*v+3*x**3)
    B=R+u*z*z;Q=y*y+B
    C=red(P-r*z*(a*R+z*z));Cg=C.subs(z,-z)
    A=y**4-B*y*y+B*B
    if red(sum(h**6 for h in X)-Q*A-C*Cg)!=0:raise ValueError('Fermat identity')
    if red(b*b+8*u-5*u)!=0 or red(u**3-4)!=0:raise ValueError('rank four')
    if s.Poly(C,y).degree()!=0 or C==0:raise ValueError('CI')
    p=cert['prime'];mm=cert['mu'];tt=cert['cube_root_two']
    if (mm**4-mm**2+1)%p or (tt**3-2)%p or pow(mm,6,p)!=p-1:raise ValueError('specialization')
    q=Q.subs({m:mm,t:tt});c=C.subs({m:mm,t:tt})
    jac=[s.diff(q,h)*s.diff(c,k)-s.diff(q,k)*s.diff(c,h) for h,k in combinations(X,2)]
    results=[]
    if sorted(a['chart'] for a in cert['charts'])!=list(range(4)):raise ValueError('chart coverage')
    for chart in cert['charts']:
        j=chart['chart'];Z=tuple(h for n,h in enumerate(X) if n!=j)
        gens=[s.Poly(f.subs(X[j],1),*Z,modulus=p) for f in [q,c,*jac]]
        data=[{tuple(e):int(v)%p for e,v in g.terms() if v} for g in gens]
        saved=[{tuple(e):v%p for e,v in g if v%p} for g in chart['generator_terms']]
        if data!=saved:raise ValueError('generator mismatch')
        v=s.Poly(0,*Z,modulus=p)
        for n,e,k in chart['unit_identity_terms']:
            v+=gens[n]*s.Poly(k*s.prod(h**a for h,a in zip(Z,e)),*Z,modulus=p)
        if v!=s.Poly(1,*Z,modulus=p):raise ValueError('unit identity')
        results.append({'chart':j,'checked_generators':len(gens),'checked_multiplier_terms':len(chart['unit_identity_terms'])})
    return {'schema':'wst-hodge-explicit-equation-review/v1','method':'Independent SymPy Groebner reduction over Q, independent Jacobian reconstruction and finite-field polynomial products; no imports of original equation or certificate generator.',
    'norm_identity':True,'quadric_rank':4,'cubic_not_multiple':True,'specialization_prime':p,'charts':results,
    'scope':'Independent software review in same lab; external review and full Lean geometry remain outstanding.'}
if __name__=='__main__':
    import sys
    r=run(Path(sys.argv[1]));Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+'\n');print(r)
