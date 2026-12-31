#!/usr/bin/env python3
"""Exact, dependency-free degree-12 socle certificate verifier (not a solver).
Input: landed scroll serialization (F, supertrace_P); candidate JSON dual of
degree-12 monomials, source_sha256 of exact serialization, optional claims.
Assumes smooth quartic / one-dimensional socle (scope gate external).
Never promotes modular-only output; all arithmetic over Q.
"""
import argparse, hashlib, json
from fractions import Fraction as Q
from functools import lru_cache
from pathlib import Path
N = 6
ZERO = (0,) * N
def require(ok, msg):
    if not ok: raise ValueError(msg)
def poly(rows, d):
    p = {}
    for e, c in rows:
        e=tuple(e); c=Q(c)
        require(len(e)==N and all(type(x) is int and x>=0 for x in e) and sum(e)==d, "bad exponent")
        require(e not in p, "duplicate monomial")
        require(c != 0, "zero term")
        p[e]=c
    return p
@lru_cache(None)
def mons(n,d):
    if n==1: return [(d,)]
    return [(i,)+e for i in range(d+1) for e in mons(n-1,d-i)]
def add(p,q,sign=1):
    for e,c in q.items():
        v=p.get(e,0)+sign*c
        if v:p[e]=v
        else:p.pop(e,None)
def mul(a,b):
    p={}
    for e,c in a.items():
        for f,v in b.items():
            g=tuple(x+y for x,y in zip(e,f))
            p[g]=p.get(g,0)+c*v
    return {e:c for e,c in p.items() if c}
def derivative(a,i):
    return {e[:i]+(e[i]-1,)+e[i+1:]:c*e[i] for e,c in a.items() if e[i]}
def hessian(a):
    # Subset DP determinant; sign counts inversions in row order.
    h=[[derivative(derivative(a,i),j) for j in range(N)] for i in range(N)]
    dp={0:{ZERO:Q(1)}}
    for i in range(N):
        nxt={}
        for mask,p in dp.items():
            for j in range(N):
                if mask>>j&1:continue
                sign=(-1)**((mask>>(j+1)).bit_count())
                add(nxt.setdefault(mask|1<<j,{}),mul(p,h[i][j]),sign)
        dp=nxt
    return dp[(1<<N)-1]
def verify(F,S,y):
    require(F and S and y, "empty input")
    # y annihilates all 12012 homogeneous degree-12 ideal generators.
    for i in range(N):
        for mono in mons(N,9):
            val=sum(c*y.get(tuple(a+b for a,b in zip(e,mono)),0) for e,c in derivative(F,i).items())
            require(val==0, f"nonzero Jacobian generator pairing at {i},{mono}")
    yh=sum(c*y.get(e,0) for e,c in hessian(F).items())
    require(yh != 0,"dual vanishes on Hessian")
    m0={(2,2,2,0,0,0):Q(1)}
    def pair(T):return sum(c*y.get(e,0) for e,c in mul(S,T).items())/yh
    return {"phi":str(pair(m0)),"square":str(pair(S)),"hessian_pairing":str(yh),"jacobian_generators":N*len(mons(N,9)),"dual_nonzero_terms":len(y),"authority":"none","scope":"exact rational dual replay; smoothness and identification of S remain external hypotheses"}
def selftest():
    F={tuple(4 if i==j else 0 for i in range(N)):Q(1) for j in range(N)}
    S={(1,)*N:Q(1),(6,0,0,0,0,0):Q(1)}
    y={(2,)*N:Q(1)}
    result=verify(F,S,y)
    require(Q(result["square"])==Q(1,12**6),"incorrect square")
    try: verify(F,S,{**y,(12,0,0,0,0,0):Q(1)})
    except ValueError:pass
    else:raise AssertionError("invalid dual accepted")
    print(json.dumps({"selftest":"PASS",**result},sort_keys=True))
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--selftest",action="store_true");p.add_argument("--source",type=Path);p.add_argument("--dual",type=Path)
    args=p.parse_args()
    if args.selftest: return selftest()
    require(args.source is not None and args.dual is not None,"source and dual required")
    raw=args.source.read_bytes();src=json.loads(raw);cert=json.loads(args.dual.read_bytes())
    require(src.get("schema")=="scroll-mf-matrices-serialized/v1","source schema")
    require(cert.get("schema")=="wcas-scroll-degree12-dual/v1","dual schema")
    digest=hashlib.sha256(raw).hexdigest()
    require(cert.get("source_sha256")==digest,"source digest mismatch")
    result=verify(poly(src["F"],4),poly(src["supertrace_P"],6),poly(cert["dual"],12))
    for k,v in cert.get("claims",{}).items():
        require(k in ("phi","square") and Q(v)==Q(result[k]),"claimed scalar mismatch")
    print(json.dumps({"source_sha256":digest,"status":"verified-exact-dual",**result},sort_keys=True))
if __name__=="__main__":main()
