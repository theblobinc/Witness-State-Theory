"""Exact signed-twist Kummer boundary and first-order node smoothing."""
import argparse
import functools
import hashlib
import json
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table

PAIRS=[(2,3),(2,5),(2,7),(2,11),(2,19),(3,7),(3,19),(5,7),(5,11)]
x,y,z=s.symbols("x y z")
def twisted_grid(p,q):
    # Polynomials in z, ordered by total exponent. Every nonorigin divisor
    # strictly reduces total exponent.
    T=[[s.Poly(0,z,domain=s.ZZ) for j in range(5)] for i in range(5)]
    T[0][0]=s.Poly(1,z,domain=s.ZZ)
    for i in range(5):
        for j in range(5):
            if not i+j:continue
            T[i][j]=s.Poly(z,z)*sum(
                (int(s.totient(p**a*q**b))*T[i-a][j-b]
                 for a in range(i+1) for b in range(j+1) if a+b),
                s.Poly(0,z,domain=s.ZZ))
    return T

def signed_factor(p,var):
    return 1+(1-p)*sum(var**i for i in range(1,5))

def companion(f,var):
    f=s.Poly(f,var,domain=s.QQ).monic()
    n=f.degree(); M=s.zeros(n)
    for i in range(n-1):M[i+1,i]=1
    for i in range(n):M[i,n-1]=-f.nth(i)
    return M

def node_norm(D,A,B):
    # Multiplication by D in Q[x,y]/(A(x),B(y)); determinant is
    # the product of its values on all 16 geometric branch crossings.
    X=s.kronecker_product(companion(A,x),s.eye(4))
    Y=s.kronecker_product(s.eye(4),companion(B,y))
    xp=[s.eye(16)]; yp=[s.eye(16)]
    for i in range(4):xp.append(xp[-1]*X);yp.append(yp[-1]*Y)
    M=s.zeros(16)
    for (i,j),c in s.Poly(D,x,y).terms():M+=c*xp[i]*yp[j]
    return M.det(method="domain-ge")

@functools.lru_cache(None)
def disc(p):
    return int(s.discriminant(signed_factor(p,x),x))
def good(p,l):
    return (1-p)%l!=0 and disc(p)%l!=0
def trace(p,l):
    def chi(v):
        v%=l
        if not v:return 0
        return 1 if pow(v,(l-1)//2,l)==1 else -1
    # Smooth genus-one double cover of P1; count both charts.
    return -(sum(chi(1+(1-p)*sum(pow(a,i,l) for i in range(1,5))) for a in range(l))+chi(1-p))
def rank_obstruction(p,q):
    # Exact good-reduction ordinary/supersingular mismatch rules out
    # isogeny even after finite extension of Q.
    for l in s.primerange(5,5000):
        l=int(l)
        if good(p,l) and good(q,l):
            ap,aq=trace(p,l),trace(q,l)
            assert ap*ap<=4*l and aq*aq<=4*l
            if (ap%l==0)!=(aq%l==0):
                return {"prime":l,"trace_p":ap,"trace_q":aq,
                        "supersingular_p":ap%l==0,"supersingular_q":aq%l==0}
    return None

def quartic_j(p):
    a=b=c=d=1-p;e=1
    I=12*a*e-3*b*d+c*c
    J=72*a*c*e+9*b*c*d-27*a*d*d-27*b*b*e-2*c**3
    assert 4*I**3-J**2==27*disc(p)
    return str(s.Rational(6912*I**3,4*I**3-J**2))

def run():
    rows=[]
    for p,q in PAIRS:
        T=twisted_grid(p,q)
        plus=[[int(T[i][j].eval(1)) for j in range(5)] for i in range(5)]
        assert plus==table(p,q)
        minus=[[int(T[i][j].eval(-1)) for j in range(5)] for i in range(5)]
        A=signed_factor(p,x);B=signed_factor(q,y)
        assert s.Poly(sum(minus[i][j]*x**i*y**j for i in range(5) for j in range(5))-A*B,x,y).is_zero
        assert disc(p)!=0 and disc(q)!=0
        deriv=[[int(T[i][j].diff().eval(-1)) for j in range(5)] for i in range(5)]
        D=sum(deriv[i][j]*x**i*y**j for i in range(5) for j in range(5))
        norm=node_norm(D,A,B)
        assert norm!=0
        # Independent formal-series identity: G'(-1)=G(-1)-G(-1)^2.
        Ap=s.Poly(A*A,x); Bp=s.Poly(B*B,y)
        A2=sum(Ap.nth(i)*x**i for i in range(5))
        B2=sum(Bp.nth(i)*y**i for i in range(5))
        assert s.Poly(D-A*B+A2*B2,x,y).is_zero
        ra=s.resultant(s.Poly(A,x,domain=s.QQ).monic().as_expr(), A2, x)
        rb=s.resultant(s.Poly(B,y,domain=s.QQ).monic().as_expr(), B2, y)
        assert ra*rb!=0 and norm==ra**4*rb**4
        ob=rank_obstruction(p,q)
        rows.append({"primes":[p,q],"signed_grid":minus,"unsigned_grid":plus,
                     "twist_derivative_at_minus_one":deriv,
                     "quartic_discriminants":[disc(p),disc(q)],
                     "j_invariants":[quartic_j(p),quartic_j(q)],
                     "node_smoothing_norm":str(norm),"separable_resultants":[str(ra),str(rb)],"all_16_nodes_first_order_smooth":True,
                     "nonisogeny_good_reduction_witness":ob,"boundary_picard_rank":18 if ob else None,
                     "boundary_picard_lower_bound":18})
        print(p,q,"node norm nonzero",ob,flush=True)
    return {"schema":"wst-kalmar-signed-kummer-boundary-v1","rows":rows,
            "scope":"Exact arithmetic, with standard Kummer and specialization theorems used at paper level; rank is for the resolved signed boundary only, no divisor lift or Fermat correspondence."}

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json-out",type=Path,required=True)
    a=parser.parse_args()
    a.json_out.write_text(json.dumps(run(),indent=2)+"\n")
