"""Exact complex-ball validation of seven exceptional curves and a contraction chart.

The only proposed numerical inputs are rational disk centers. Rouche's
theorem proves one root per disk using rational bounds. All subsequent
nonzero tests use outward-rounded rational complex balls. No complex
floating-point evaluations enter the verifier.
"""
import json
from fractions import Fraction as F
from itertools import combinations
from math import comb
from pathlib import Path
import sympy as S

D=10**35
def down(x):return F(x.numerator*D//x.denominator,D)
def up(x):return -down(-x)
class Ball:
    def __init__(self,a=0,b=0,r=0):
        a,b,r=map(F,(a,b,r))
        self.a,self.b=down(a),down(b)
        self.r=up(r+abs(a-self.a)+abs(b-self.b))
    def ub(self):return abs(self.a)+abs(self.b)+self.r
    def lb(self):return max(F(0),max(abs(self.a),abs(self.b))-self.r)
    def __add__(self,y):
        y=asball(y);return Ball(self.a+y.a,self.b+y.b,self.r+y.r)
    __radd__=__add__
    def __neg__(self):return Ball(-self.a,-self.b,self.r)
    def __sub__(self,y):return self+-asball(y)
    def __rsub__(self,y):return asball(y)+-self
    def __mul__(self,y):
        y=asball(y)
        return Ball(self.a*y.a-self.b*y.b,self.a*y.b+self.b*y.a,
                    (abs(self.a)+abs(self.b))*y.r+(abs(y.a)+abs(y.b))*self.r+self.r*y.r)
    __rmul__=__mul__
    def inv(self):
        l=max(abs(self.a),abs(self.b));assert l>self.r
        z=self.a*self.a+self.b*self.b
        return Ball(self.a/z,-self.b/z,self.r/(l*(l-self.r)))
    def __truediv__(self,y):return self*asball(y).inv()
    def __rtruediv__(self,y):return asball(y)*self.inv()
    def __pow__(self,n):
        assert n>=0
        t=Ball(1);z=self
        while n:
            if n%2:t=t*z
            z=z*z;n//=2
        return t
def asball(x):return x if isinstance(x,Ball) else Ball(x)
def evalpoly(P,z):
    y=Ball()
    for c in P.all_coeffs():y=y*z+F(c)
    return y
CENTERS=[
 ("-1.2089852132114847","0"),
 ("-1.7352130637430452","-0.90208509449332"),
 ("-1.7352130637430452","0.90208509449332"),
 ("-0.9194354896126061","-1.1005017092975256"),
 ("-0.9194354896126061","2.261037583597666"),
 ("-0.5008346911235751","0.5802679371500703"),
 ("1.1307204571373028","-0.5802679371500703"),
]
RAD=F(1,10**12)
def root(P,a,b):
    z=Ball(a,b);n=P.degree()
    t=[evalpoly(P.diff((P.gen,k)),z)/S.factorial(k) for k in range(n+1)]
    assert t[1].lb()*RAD>t[0].ub()+sum(t[k].ub()*RAD**k for k in range(2,n+1))
    return Ball(a,b,RAD)
def curve(z,N,E,sgn):
    l=evalpoly(N,z)/evalpoly(E,z)
    p=(z**3+z)/2;r=(l+3*l*z*z-p*p)/2
    return (z,l,p,r,sgn)
def crossing(a,b):
    m,l,p,r,s=a; M,L,P,R,t=b;u=M-m;w=l-L
    assert u.lb()>0
    return s*(w*w+p*u*w+r*u*u)-t*(w*w+P*u*w+R*u*u)
# Section basis: weighted monomials (e,a,b,c) for y1^e u^a v^b w^c.
MON=[(0,a,b,3-a-b) for a in range(4) for b in range(4-a)]
MON += [(1,a,b,1-a-b) for a in range(2) for b in range(2-a)]
def pmul(a,b):
    c=[Ball() for _ in range(len(a)+len(b)-1)]
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]=c[i+j]+x*y
    return c
def ppow(a,k):
    c=[Ball(1)]
    for _ in range(k):c=pmul(c,a)
    return c
def restriction(curve):
    I=Ball(0,1)
    if curve is None: # hyperflex opposite E0^-; variables v,w
        pols=[[Ball(0)],[Ball(0),Ball(1)],[Ball(1),Ball(0)],[-I,Ball(0),Ball(0)]]
    else:
        m,l,p,r,s=curve
        pols=[[Ball(0),Ball(1)],[m,l],[Ball(1),Ball(0)],[s*I,s*I*p,s*I*r]]
    cs=[]
    for e,a,b,c in MON:
        v=[Ball(1)]
        for f,k in zip(pols,[a,b,c,e]):v=pmul(v,ppow(f,k))
        cs.append((v+[Ball()]*4)[:4])
    return list(map(list,zip(*cs)))
def nonzero_minor(A):
    A=[row[:] for row in A];rows=list(range(len(A)));cols=list(range(len(A[0])))
    piv=[]
    for k in range(10):
        i,j=max(((i,j) for i in range(k,len(rows)) for j in range(k,len(cols))),key=lambda ij:A[ij[0]][ij[1]].lb())
        assert A[i][j].lb()>0,(k,A[i][j].r)
        A[k],A[i]=A[i],A[k];rows[k],rows[i]=rows[i],rows[k]
        for a in A:a[k],a[j]=a[j],a[k]
        cols[k],cols[j]=cols[j],cols[k]
        piv.append(str(down(A[k][k].lb())))
        for i in range(k+1,len(rows)):
            f=A[i][k]/A[k][k]
            for j in range(k+1,len(cols)):A[i][j]=A[i][j]-f*A[k][j]
    return rows[:10],cols[:10],cols[10:],piv
def run(data):
    m,q=S.symbols('m q');P=S.Poly(S.sympify(data['specialization_resultant']),m)
    N,E=map(lambda x:S.Poly(x,m),S.fraction(S.sympify(data['l_formula']).subs(q,1)))
    roots=[root(P,*c) for c in CENTERS]
    for a,b in combinations(roots,2):assert (a-b).lb()>0
    cs=[curve(z,N,E,-1) for z in roots[:6]]
    C=curve(roots[6],N,E,1)
    # hyperflex E0+ disjoint from six negative curves, since at u=0
    # both square polynomials are w^2, but signs differ.
    lower=[crossing(a,b).lb() for a,b in combinations(cs,2)]
    assert all(x>F(1,1000) for x in lower)
    # C disjoint from E2,...,E6, and distinct from every E_i and opposite.
    lowC=[crossing(C,a).lb() for a in cs[1:]]
    assert all(x>F(1,1000) for x in lowC)
    # Contract via H = C + E0 + E1 = 3(-K) - (C' + E0' + E1').
    # The geometric line-class identity proves rank 10; verify one minor.
    A=restriction(None)+restriction((*cs[0][:-1],1))+restriction((*C[:-1],-1))
    ri,ci,free,piv=nonzero_minor(A)
    return dict(schema="wst-fermat-114-explicit-contraction/v1",specialization="q=1",
      root_centers=CENTERS,root_radius=str(RAD),rouche_certified=7,
      seven_disjoint=["hyperflex:+"]+[f"root_{i}:-" for i in range(6)],
      finite_line_checks=15,extra_curve="root_6:+",extra_curve_disjoint_with=[f"root_{i}:-" for i in range(1,6)],
      lower_bounds={"six_pairwise":str(down(min(lower))),"extra_five":str(down(min(lowC)))},
      monomial_order=MON,restriction_rows=["hyperflex:-","root_0:+","root_6:-"],
      minor_rows=ri,minor_columns=ci,free_columns=free,pivot_lower_bounds=piv,
      scope="Exact root isolation, nonintersection and restriction-minor witness at q=1. Algebraic germs lift to Q(q)-extension; contraction identity and geometric rank use classical del Pezzo theory.")
if __name__=="__main__":
    import sys
    data=json.loads(Path(sys.argv[1]).read_text())
    print(json.dumps(run(data),sort_keys=True,indent=2))
