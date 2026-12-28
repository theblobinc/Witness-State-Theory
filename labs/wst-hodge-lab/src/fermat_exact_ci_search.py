#!/usr/bin/env python3
"""Exact bounded Fermat complete-intersection cycle search; no floating point.

A nonzero result certifies a genuine algebraic cycle and its nonzero
projection using the classical complete-intersection Griffiths residue theorem.
Input JSON coefficients are sparse rational polynomials (no eval).
"""
import argparse
from functools import lru_cache
from itertools import combinations, permutations
import json
from math import gcd
import sympy as S

M=114
BETA=(39,80,109,5,108,1,43,103,82,25,32,57)
SEEDS=((1,7,78,79,86,91),(1,13,43,72,103,110),
       (1,13,43,80,102,103),(23,41,64,66,71,77))


def residue_word_ok(m,a):
    return len(a)%2==0 and all(0<j<m for j in a) and all(
        sum(j*u%m for j in a)==len(a)//2*m
        for u in range(1,m) if gcd(u,m)==1)


def poly_dict(expr,x,p):
    return {e:int(c) % p for e,c in S.Poly(expr,*x, modulus=p).terms() if c%p}


def add_to(A,e,c,p):
    A[e]=(A.get(e,0)+c)%p
    if A[e]==0: del A[e]


def differentiate(A,j,p):
    out={}
    for e,c in A.items():
        if e[j]:
            f=list(e); f[j]-=1
            add_to(out,tuple(f),c*e[j],p)
    return out


def det_coefficient(polys,a,p):
    """Coefficient of x^(a-1) in det(Jacobian(polys)); exact mod prime.
    Sparse subset DP; discard monomials that exceed the target in any coordinate.
    """
    n=len(a); bound=tuple(z-1 for z in a); zero=(0,)*n
    D=[[differentiate(f,j,p) for j in range(n)] for f in polys]
    states={0:{zero:1}}
    for i in range(n):
        nex={}
        for mask,A in states.items():
            for j,B in enumerate(D[i]):
                if not B or mask>>j&1: continue
                dest=nex.setdefault(mask|(1<<j),{})
                sign=-1 if (mask>>(j+1)).bit_count()%2 else 1
                for e,c in A.items():
                    for f,d in B.items():
                        h=tuple(u+v for u,v in zip(e,f))
                        if all(u<=v for u,v in zip(h,bound)):
                            add_to(dest,h,c*d*sign,p)
        states={k:v for k,v in nex.items() if v}
        if not states: return 0
    return states.get((1<<n)-1,{}).get(bound,0)


def monomial_ideal_height(exps,n):
    supports=[{j for j,e in enumerate(a) if e} for a in exps]
    if any(not s for s in supports): return n+1 # unit ideal
    for k in range(n+1):
        if any(all(set(I)&s for s in supports) for I in combinations(range(n),k)):
            return k
    raise AssertionError("unreachable")


def verify(m,a,pairs,x,params,p,roots):
    """params: list (symbol, monic integer polynomial); roots: corresponding residues."""
    n=len(x); k=n//2
    if n!=len(a) or len(pairs)!=k or not residue_word_ok(m,a):
        raise ValueError("invalid all-unit Hodge word / number of equations")
    if not S.isprime(p) or p<=m or len(params)!=len(roots):
        raise ValueError("need prime > m and all specialization roots")
    sub={}
    for (u,h),r in zip(params,roots):
        H=S.Poly(h,u,domain=S.ZZ)
        if H.degree()<1 or H.LC()!=1 or int(H.eval(r))%p or not int(H.diff().eval(r))%p:
            raise ValueError("parameter requires monic polynomial and simple residue root")
        sub[u]=r
    # Exact identity modulo monic parameter relations, in characteristic zero.
    allvars=tuple(x)+tuple(u for u,h in params)
    for f,g in pairs:
        for h in (f,g):
            H=S.Poly(h,*allvars,domain=S.QQ) # reject undeclared variables/functions
            if any(int(S.Rational(c).q)%p==0 for e,c in H.terms()):
                raise ValueError("coefficient denominator not a unit before specialization")
        ds=[{sum(e[:n]) for e,c in S.Poly(h,*allvars,domain=S.QQ).terms() if c}
            for h in (f,g)]
        if any(len(d)!=1 for d in ds) or sum(next(iter(d)) for d in ds)!=m or any(min(d)<=0 for d in ds):
            raise ValueError("nonhomogeneous/invalid degrees")
    ident=S.expand(sum(f*g for f,g in pairs)-sum(z**m for z in x))
    for u,h in params:
        ident=S.rem(ident,h,u)
    if S.expand(ident)!=0: raise ValueError("F=sum f*g identity failed")
    # Specialize rational coefficients modulo p only when denominators are units.
    def specialize(h):
        d={}
        for e,c in S.Poly(h.subs(sub),*x,domain=S.QQ).terms():
            c=S.Rational(c); num=int(c.p); den=int(c.q)
            if den%p==0: raise ValueError("bad prime for denominator")
            d[e]=num*pow(den,-1,p)%p
        return {e:c for e,c in d.items() if c}
    polys=[specialize(h) for fg in pairs for h in fg]
    # Groebner calculation over F_p proves codimension k in special fiber;
    # projective upper semicontinuity + height bound proves it in char zero.
    # Reverse lex variable order is efficient on the built-in templates.
    ordx=x[::-1]
    fs=[sum(c*S.prod(z**i for z,i in zip(x,e)) for e,c in h.items()) for h in polys[::2]]
    GB=S.groebner(fs,*ordx,modulus=p,order="grevlex")
    leading=[f.LM(order=GB.order).exponents for f in GB.polys]
    height=monomial_ideal_height(leading,n)
    if height!=k: raise ValueError(f"not a certified regular sequence: height {height}")
    comp=tuple(m-z for z in a)
    c=det_coefficient(polys,a,p); d=det_coefficient(polys,comp,p)
    return {"degree":m,"character":a,"prime":p,"specialization":{str(u):r for u,r in sub.items()},
            "equations":[str(f) for f,g in pairs],"identity_exact":True,
            "special_fiber_height":height,"leading_monomials_reversed_variables":leading,
            "det_coeff":c,"complement_coeff":d,"socle_product_mod_p":c*d%p,
            "nonzero_intersection_certificate":bool(c and d)}


def sparse_expr(terms,variables):
    result=0
    for c,e in terms:
        if len(e)!=len(variables) or any(not isinstance(i,int) or i<0 for i in e):
            raise ValueError("invalid exponents")
        result+=S.Rational(c)*S.prod(z**i for z,i in zip(variables,e))
    return result


def from_json(d):
    m=int(d["degree"]); a=tuple(d["character"]); p=int(d["prime"])
    x=S.symbols("x0:"+str(len(a))); params=[]; roots=[]; us=[]
    for j,o in enumerate(d.get("parameters",[])):
        u=S.Symbol("u"+str(j)); us.append(u)
        params.append((u,sum(int(c)*u**i for i,c in enumerate(o["monic_poly_ascending"]))))
        roots.append(int(o["root_mod_prime"]))
    pairs=[tuple(sparse_expr(h,tuple(x)+tuple(us)) for h in fg) for fg in d["pairs"]]
    return verify(m,a,pairs,x,params,p,roots)


def template(m,kind):
    n={"line":2,"d2":4,"d3":4}[kind]
    x=S.symbols("x0:"+str(n)); t=S.Symbol("t"); j=S.Symbol("j")
    geom=lambda a,b,N: sum(a**(N-1-k)*b**k for k in range(N))
    if kind=="line":
        X,Y=x; f=X-t*Y; g=geom(X,t*Y,m)
        return x,[(f,g)],[(t,t**m+1)]
    if kind=="d2":
        assert m%2==0
        X,Y,Z,W=x; N=m//2; U=X**N; V=Y**N
        return x,[(Z**2-t*X*Y,geom(Z**2,t*X*Y,N)),(W**N-j*(U-V),W**N+j*(U-V))],[(t,t**N+2),(j,j*j+1)]
    assert m%3==0
    X,Y,Z,W=x; N=m//3; U=X**N; V=Y**N; T=Z**N
    return x,[(W**3-t*X*Y*Z,geom(W**3,t*X*Y*Z,N)),(U+V+T,U*U+V*V+T*T-U*V-U*T-V*T)],[(t,t**N+3)]


def finite_roots(params,m):
    for p in S.primerange(m+1,100000):
        roots=[]
        for u,h in params:
            H=S.Poly(h,u,domain=S.ZZ)
            # Built-in parameter polynomials are binomials.
            r=S.nthroot_mod(-int(H.TC()),H.degree(),p)
            if r is None or not int(H.diff().eval(r))%p: break
            roots.append(int(r))
        else: return int(p),roots
    raise ValueError("no simple roots found in bounded prime search")


def block_characters(m,word):
    """Find block partitions into paired line and standard surface candidates.
    Coordinates are labeled; no double-counting of permutations within blocks.
    A block's support test is a necessary condition from determinant monomials
    (or, equivalently, stabilizer invariance)."""
    def line(w): return len(w)==2 and sum(w)==m
    d2={tuple(sorted((a,(a+m//2)%m,-2*a%m,m//2))) for a in range(1,m)
        if m%2==0 and a not in (m//2,)}
    d3={tuple(sorted((a,(a+m//3)%m,(a+2*(m//3))%m,-3*a%m))) for a in range(1,m)
        if m%3==0 and a%(m//3)}
    def rec(rest):
        if not rest:
            yield []; return
        for size in (2,4):
            for others in combinations(rest[1:],size-1):
                I=(rest[0],)+others
                w=tuple(sorted(word[i] for i in I))
                kinds=["line"] if line(w) else []
                if w in d2: kinds.append("d2")
                if w in d3: kinds.append("d3")
                for kind in kinds:
                    for tail in rec(tuple(i for i in rest if i not in I)):
                        yield [(kind,I)]+tail
    return list(rec(tuple(range(len(word)))))


def exact_template_support(m,kind):
    """Full characteristic-zero support modulo monic relations & Jacobian ideal."""
    x,pairs,params=template(m,kind); vs=x+tuple(u for u,h in params)
    D=[[S.Poly(S.diff(f,z),*vs) for z in x] for fg in pairs for f in fg]
    total=S.Poly(0,*vs)
    for perm in permutations(range(len(x))):
        sign=(-1)**sum(perm[i]>perm[j] for i in range(len(x)) for j in range(i+1,len(x)))
        term=S.Poly(sign,*vs)
        for i,j in enumerate(perm): term*=D[i][j]
        total+=term
    expr=total.as_expr()
    for u,h in params: expr=S.rem(expr,h,u)
    support={tuple(e[j]+1 for j in range(len(x))) for e,c in S.Poly(expr,*vs).terms()
             if c and all(i<=m-2 for i in e[:len(x)])}
    if kind=="line": expected={(a,m-a) for a in range(1,m)}
    elif kind=="d2": expected={(a,(a+m//2)%m,-2*a%m,m//2) for a in range(1,m) if a!=m//2}
    else:
        expected={(a,(a+m//3)%m,(a+2*(m//3))%m,-3*a%m)
                  for a in range(1,m) if a%(m//3)}
        expected|={(a,c,b,d) for a,b,c,d in expected}
    assert support==expected, (kind,support-expected,expected-support)
    return {"kind":kind,"term_count":len(support),"identity_verified_in_characteristic_zero":True}


def joined_control():
    x=S.symbols("x0:6"); pairs=[]; params=[]
    for offset,kind in ((0,"d2"),(4,"line")):
        y,fg,uv=template(M,kind)
        ren=dict(zip(y,x[offset:offset+len(y)]))
        ren.update({u:S.Symbol(str(u)+str(offset)) for u,h in uv})
        pairs.extend((f.xreplace(ren),g.xreplace(ren)) for f,g in fg)
        params.extend((ren[u],h.xreplace(ren)) for u,h in uv)
    p,roots=finite_roots(params,M)
    result=verify(M,(6,63,102,57,1,113),pairs,x,params,p,roots)
    assert result["nonzero_intersection_certificate"],result
    return result


def bounded_report():
    demos=[]
    for kind,a in [("line",(1,113)),("d2",(6,63,102,57)),
                   ("d3",(7,45,83,93))]:
        x,pairs,params=template(M,kind); p,roots=finite_roots(params,M)
        rr=verify(M,a,pairs,x,params,p,roots)
        assert rr["nonzero_intersection_certificate"],rr
        demos.append(rr)
    demos.append(joined_control())
    exact_support=[exact_template_support(M,k) for k in ("line","d2","d3")]
    targets=[]
    for a in (BETA,*SEEDS):
        P=block_characters(M,a)
        targets.append({"word":a,"all_unit_hodge":residue_word_ok(M,a),
                        "template_partition_count":len(P),"partitions":P})
    return {"positive_controls":demos,"exact_template_support":exact_support,
            "bounded_search":targets,
            "search_scope":"All coordinate-block concatenations of linear and d2/d3 Fermat CI templates. Generic CI verifier accepts external sparse equations.",
            "negative_scope":"No claim of vanishing for arbitrary complete intersections or algebraic cycles."}


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--candidate",help="JSON file with sparse exact coefficient expressions")
    ap.add_argument("--json-out")
    args=ap.parse_args()
    out=from_json(json.load(open(args.candidate))) if args.candidate else bounded_report()
    s=json.dumps(out,indent=2)+"\n"
    if args.json_out: open(args.json_out,"w").write(s)
    print(s,end="")

if __name__=="__main__": main()
