"""Quadratic-field splitting-graph obstruction via exhaustive F_(p^2) search."""
import argparse
import itertools
import json
import hashlib
import subprocess
from pathlib import Path
from kalmar_conductor_surface_family import table
from kalmar_graph_square_sieve import good_prime

ROOT = Path(__file__).resolve().parent.parent

def field(p, delta):
    # Independent polynomial-basis arithmetic. Use Fermat inverse by powering.
    q = p*p
    assert delta not in {i*i % p for i in range(p)}
    def add(x,y): return (x%p+y%p)%p + p*((x//p+y//p)%p)
    def mul(x,y):
        a,b=divmod(x,p)[::-1]; c,d=divmod(y,p)[::-1]
        return (a*c+delta*b*d)%p + p*((a*d+b*c)%p)
    def power(x,n):
        r=1
        while n:
            if n&1:r=mul(r,x)
            x=mul(x,x); n//=2
        return r
    def minus(x): return (-(x%p))%p + p*((-(x//p))%p)
    def div(x,y): return mul(x,power(y,q-2))
    return add,mul,minus,div

def independent_checker(p,delta,T):
    add,mul,minus,div=field(p,delta)
    def pmul(a,b):
        out=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):out[i+j]=add(out[i+j],mul(x,y))
        return out
    def poly(v):
        a,b=list(v[:2]),list(v[2:]); A=[[1]];B=[[1]]
        for j in range(4):A.append(pmul(A[-1],a));B.append(pmul(B[-1],b))
        out=[0]*9
        for j in range(5):
            ab=pmul(A[j],B[4-j])
            for i in range(5):
                for k,x in enumerate(ab):out[i+k]=add(out[i+k],mul(T[i][j]%p,x))
        return out
    def check(v):
        h=poly(v)
        if not any(h):return True
        while h and not h[-1]:h.pop()
        k=next(i for i,x in enumerate(h) if x)
        if k%2 or (len(h)-1)%2:return False
        h=h[k:]; h=[div(x,h[0]) for x in h]
        # Opposite recursion orientation from the C++ highest-term test.
        n=(len(h)-1)//2;r=[1]
        for k in range(1,n+1):
            c=0
            for j in range(1,k):c=add(c,mul(r[j],r[k-j]))
            r.append(div(add(h[k],minus(c)),2))
        return pmul(r,r)==h
    return check

def run_one(exe,T,p):
    inp=str(p)+"\n"+"\n".join(" ".join(str(x%p) for x in r) for r in T)+"\n"
    lines=subprocess.check_output([str(exe)],input=inp,text=True).splitlines()
    rp,q,d,n,f,k,z=map(int,lines[0].split())
    assert rp==p and q==p*p and n==q**3+q*q+q+1 and z<=k<=f<=n
    surv=[tuple(map(int,line.split())) for line in lines[1:]]
    assert len(surv)==k and len(set(surv))==k
    checker=independent_checker(p,d,T)
    assert all(checker(v) for v in surv)
    return {"prime":p,"q":q,"delta":d,"projective_pairs":n,
            "character_filter_survivors":f,"square_survivors":k,
            "zero_survivors":z,"surviving_pairs":surv},checker

def controls(exe):
    out=[]
    for name,T in [("generic",[[1+(i+2*j+i*j)**2 for j in range(5)] for i in range(5)]),
                   ("square",[[1 if (i,j) in [(0,0),(4,0),(0,4)] else 0 for j in range(5)] for i in range(5)]),
                   ("zero",[[0]*5 for _ in range(5)])]:
        # Replace square control by (1+x^2+y^2)^2, homogeneous to (4,4).
        if name=="square":T[2][0]=T[0][2]=T[2][2]=2
        r,check=run_one(exe,T,3)
        q=r["q"]
        direct={tuple([0]*lead+[1]+list(tail)) for lead in range(4)
                for tail in itertools.product(range(q),repeat=3-lead)
                if check(tuple([0]*lead+[1]+list(tail)))}
        assert direct==set(r["surviving_pairs"])
        if name in ("square","zero"):assert len(direct)==r["projective_pairs"]
        out.append({"name":name,"projective_pairs":r["projective_pairs"],"square_survivors":len(direct)})
    return out

def run(exe):
    dpath=ROOT/"witnesses/kalmar-bifibration-divisor-obstruction.json"
    rows=json.loads(dpath.read_text())["rows"]
    old=json.loads((ROOT/"witnesses/kalmar-graph-square-sieve-degree2.json").read_text())["rows"]
    c=controls(exe);res=[]
    for row in rows:
        P,Q=row["primes"];T=table(P,Q)
        # The earlier odd-prime certificate provides a good starting prime.
        picks=sorted({q["prime"] for r in old if r["primes"]==[P,Q]
                      for q in r["checks"] if q["exact_square_up_to_scalar_survivors"]==0})
        assert picks and all(good_prime(row,p) for p in picks)
        checks=[]
        for p in picks:
            r,_=run_one(exe,T,p);checks.append(r)
            print(P,Q,p,r["projective_pairs"],r["square_survivors"],flush=True)
            if not r["square_survivors"]:break
        res.append({"primes":[P,Q],"checks":checks,
                    "all_degree_at_most_two_number_fields_excluded":not checks[-1]["square_survivors"]})
    return {"schema":"wst-kalmar-quadratic-field-graph-sieve-v1","controls":c,"rows":res,
            "discriminants_sha256":hashlib.sha256(dpath.read_bytes()).hexdigest(),
            "scope":"All degree-one splitting graphs over number fields of degree <=2 on rows with zero survivors. Includes degenerate pairs and zero reductions. No arbitrary-degree number-field, higher multisection, or Picard-rank result."}

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--exe",type=Path,required=True)
    p.add_argument("--json-out",type=Path,required=True)
    a=p.parse_args()
    a.json_out.write_text(json.dumps(run(a.exe),indent=2)+"\n")
