#!/usr/bin/env python3
"""Exact OMA finite-dimensional separator controls (not a geometric proof)."""
import json
import sympy as s
from sympy.matrices.normalforms import smith_normal_form

def separation(M, t):
    """Return an exact membership or separating witness for the *given* span."""
    if M.rows != t.rows or t.cols != 1:
        raise ValueError("incompatible target")
    for a in M.T.nullspace():
        v = (a.T*t)[0]
        if v:
            a = a/v
            assert M.T*a == s.zeros(M.cols, 1) and (a.T*t)[0] == 1
            return {"type": "finite_span_separator", "functional": list(map(str,a))}
    if M.cols == 0:
        assert t == s.zeros(M.rows,1)
        return {"type":"membership","coefficients":[]}
    u, params = M.gauss_jordan_solve(t)
    u = u.subs({p:0 for p in params})
    assert M*u == t
    return {"type":"membership","coefficients":list(map(str,u))}

def mod_rank(M,p):
    if not s.isprime(p):
        raise ValueError("prime required")
    a = [[int(x)%p for x in row] for row in M.tolist()]
    if any(not x.is_Integer for x in M):
        raise ValueError("integral matrix required")
    r=0
    for j in range(M.cols):
        i=next((i for i in range(r,M.rows) if a[i][j]),None)
        if i is None: continue
        a[r],a[i]=a[i],a[r]
        q=pow(a[r][j],-1,p)
        a[r]=[(x*q)%p for x in a[r]]
        for i in range(r+1,M.rows):
            q=a[i][j]
            if q: a[i]=[(x-q*y)%p for x,y in zip(a[i],a[r])]
        r+=1
        if r==M.rows: break
    return r

def certificate(m, powers):
    x=s.Symbol("x")
    f=s.Poly(s.cyclotomic_poly(m,x),x,domain=s.QQ)
    d=f.degree()
    assert f.is_irreducible
    def vec(poly):
        poly=s.Poly(poly,x,domain=s.QQ).rem(f)
        return s.Matrix([poly.nth(i) for i in range(d)])
    v=vec(sum(s.Integer(c)*x**(k%m) for k,c in powers.items()))
    G=s.Matrix.hstack(*(vec(x**(i+1)) for i in range(d)))
    assert G**m==s.eye(d)
    assert G.charpoly(x).as_expr()==f.as_expr()
    O=s.Matrix.hstack(*(G**i*v for i in range(d)))
    det=O.det()
    assert det != 0 if v != s.zeros(d,1) else det == 0
    # Trace metric in the power basis; independently compute via Ramanujan sums.
    def ram(k):
        return sum(q*s.mobius(m//q) for q in s.divisors(s.gcd(m,k)))
    T=s.Matrix(d,d,lambda i,j:ram(i+j))
    H=T*O
    assert H==H.T
    assert T.det()!=0
    if det==0:
        return {"m":m,"dimension":d,"orbit_rank":0,"norm":"0"}
    t=O[:,-1]
    partial=separation(O[:,:-1],t)
    a=s.Matrix([s.Rational(q) for q in partial["functional"]])
    trace_dual=T.inv()*a
    assert (trace_dual.T*T*O[:,:-1])==s.zeros(1,d-1)
    assert (trace_dual.T*T*t)[0]==1
    full=separation(O,t)
    assert full["type"]=="membership"
    D=smith_normal_form(H,domain=s.ZZ)
    factors=list(map(lambda i:abs(int(D[i,i])),range(d)))
    prime_set=sorted(set([5,7,11,229])|set(map(int,s.factorint(abs(int(H.det()))))))
    ranks={str(p):mod_rank(H,p) for p in prime_set}
    assert all(ranks[str(p)]==sum(q%p!=0 for q in factors) for p in prime_set)
    return {"m":m,"dimension":d,"cyclotomic_polynomial":str(f.as_expr()),
            "seed_coordinates":list(map(str,v)), "orbit_rank":d,"norm":str(det),
            "trace_determinant":str(T.det()), "mixed_trace_determinant":str(H.det()),
            "mixed_trace_smith":factors,"mixed_trace_modular_ranks":ranks,
            "partial_control_rank":d-1,"partial_control":partial,
            "partial_trace_dual":list(map(str,trace_dual)),
            "full_control":full,
            "scope":"abstract cyclotomic arithmetic only; actual support and equivariant projection require geometric proof"}

def main():
    c={6:-1,7:-1,9:1,12:1,13:-1,16:-1,18:1}
    powers={**c,**{-k:-v for k,v in c.items()}}
    result=certificate(114,powers)
    assert result["norm"]=="51104479969"
    assert result["mixed_trace_modular_ranks"]["5"]==36
    assert certificate(3,{})["orbit_rank"]==0
    assert separation(s.zeros(2,0),s.zeros(2,1))["type"]=="membership"
    assert separation(s.zeros(2,0),s.Matrix([1,0]))["type"]=="finite_span_separator"
    print(json.dumps(result,indent=2))
if __name__=="__main__":
    main()
