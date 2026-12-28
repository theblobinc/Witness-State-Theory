"""Exact smallest-height section sieve for the Kalmár Jacobian K3s."""
from itertools import product
import argparse, json
from pathlib import Path
import sympy as sp
from kalmar_conductor_surface_family import table

PAIRS=[(2,3),(2,5),(2,7),(2,11),(2,19),(3,7),(3,19),(5,7),(5,11)]
PRIMES=[5,7,11,13,17]
x=sp.Symbol("x")

def mul(a,b,p):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): c[i+j]=(c[i+j]+u*v)%p
    return c

def evaluate(a,t,p):
    r=0
    for v in reversed(a): r=(r*t+v)%p
    return r

def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a

def root_square(a,p):
    a=trim(list(a))
    if a==[0]: return [0]
    if (len(a)-1)%2: return None
    n=(len(a)-1)//2
    lead=next((u for u in range(1,p) if u*u%p==a[-1]),None)
    if lead is None:return None
    b=[0]*(n+1);b[n]=lead
    inv=pow(2*lead,-1,p)
    for k in range(n-1,-1,-1):
        known=sum(b[i]*b[n+k-i] for i in range(k+1,n) if k+1<=n+k-i<n)
        b[k]=(a[n+k]-known)*inv%p
    return b if trim(mul(b,b,p))==a else None

def invariants(pair,flip,p):
    T=table(*pair)
    if flip:T=list(zip(*T))
    a,b,c,d,e=[sp.Poly(sum(T[i][j]*x**i for i in range(5)),x,domain=sp.ZZ) for j in reversed(range(5))]
    I=12*a*e-3*b*d+c*c
    J=72*a*c*e+9*b*c*d-27*a*d*d-27*b*b*e-2*c**3
    D=sp.Poly((4*I**3-J**2).as_expr(),x,modulus=p)
    assert D.get_modulus()==p
    if D.degree()!=24 or sp.gcd(D,D.diff()).degree()!=0:return None
    return [int(I.nth(i))%p for i in range(9)],[int(J.nth(i))%p for i in range(13)]

def sieve(I,J,p,check=False):
    squares={i*i%p for i in range(p)}
    # Evaluation at five distinct finite points bijects degree <=4 polynomials with F_p^5.
    basis=[]
    for i in range(5):
        b=[1]; den=1
        for j in range(5):
            if i!=j:b=mul(b,[(-j)%p,1],p);den=den*(i-j)%p
        basis.append([u*pow(den,-1,p)%p for u in b])
    vals=[[evaluate(b,t,p) for b in basis] for t in range(5,p)]
    allowed=[{u for u in range(p) if (u**3-27*evaluate(I,t,p)*u-27*evaluate(J,t,p))%p in squares} for t in range(p)]
    inf={u for u in range(p) if (u**3-27*I[8]*u-27*J[12])%p in squares}
    counts=[0,0,0]; hits=[]
    def test(U):
        cubic=mul(mul(U,U,p),U,p); IU=mul(I,U,p)
        rhs=[(cubic[i]-27*IU[i]-27*J[i])%p for i in range(13)]
        return root_square(rhs,p)
    for v in product(*[sorted(a) for a in allowed[:5]]):
        counts[0]+=1
        if any(sum(a*b for a,b in zip(v,row))%p not in allowed[t] for t,row in enumerate(vals,5)):continue
        counts[1]+=1
        if sum(v[i]*basis[i][4] for i in range(5))%p not in inf:continue
        counts[2]+=1
        U=[sum(v[i]*basis[i][j] for i in range(5))%p for j in range(5)]
        V=test(U)
        if V is not None:hits.append({"U":U,"V":V,"signed_count":1 if V==[0] else 2})
    if check:
        direct=[]
        for U in product(range(p),repeat=5):
            if any(evaluate(U,t,p) not in allowed[t] for t in range(p)) or U[4] not in inf:continue
            V=test(list(U))
            if V is not None:direct.append(tuple(U))
        assert sorted(direct)==sorted(tuple(h['U']) for h in hits)
    return {"evaluation_counts":counts,"allowed_sizes":[len(a) for a in allowed],"infinity_allowed":len(inf),"sections":hits,"section_count":sum(h["signed_count"] for h in hits),"direct_coefficient_crosscheck":check}

def run():
    rows=[]
    for pair in PAIRS:
        for flip in (False,True):
            for p in PRIMES:
                inv=invariants(pair,flip,p)
                if inv is None:continue
                data=sieve(*inv,p,check=p<=7)
                rows.append({"primes":list(pair),"direction":"y_to_x" if flip else "x_to_y","p":p,"disc_degree":24,"disc_squarefree":True,**data})
                if not data["section_count"]:break
    return {"schema":"wst-hodge-kalmar-height-four-section-sieve/v1","scope":"F_p-rational sections disjoint from O only; no geometric rank closure","rows":rows}

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--json-out",required=True,type=Path);a=p.parse_args()
    result=run();a.json_out.write_text(json.dumps(result,sort_keys=True,separators=(",",":"))+"\n")
    for r in result["rows"]:print(r["primes"],r["direction"],r["p"],r["section_count"],r["evaluation_counts"])
