"""Replay bounded non-diagonal modular quadric screen with exact Python checks.

No finite-field exclusion is an exclusion over characteristic zero.
"""
import json,subprocess,tempfile,hashlib
from pathlib import Path
import numpy as np
from divisor_quadric_screen import restriction,monomials,constraints,rank

def run(target,p=13,mu=2):
    src=Path(__file__).with_name("divisor_quadric_fast.cpp")
    result={}
    with tempfile.TemporaryDirectory(prefix="wst-quadric-") as tmp:
        exe=Path(tmp)/"screen"
        subprocess.run(["g++","-std=c++17","-O3",str(src),"-o",str(exe)],check=True)
        for sign in ("plus","minus"):
            lines=[t for t in target["intersection_controls"] if t["kind"]=="line" and t["intersection_"+sign]==2]
            rs=[(restriction(2,t,p,mu),restriction(3,t,p,mu)) for t in lines]
            diag=[i for i,e in enumerate(monomials(2)) if max(e)==2]
            inp=" ".join(map(str,[p,*[int(y) for a,b in rs for m in (a,b) for y in m.ravel()],*diag]))
            out=subprocess.check_output([str(exe)],input=inp,text=True)
            found=[];hist={}
            for line in out.splitlines():
                key,*v=line.split();v=list(map(int,v))
                if key=="Q":
                    r,*q=v;q=np.array(q,dtype=np.int64)
                    cs=[]
                    for a,b in rs:
                        c=constraints(a@q%p,b,p)
                        if c is None:raise ValueError("incorrect candidate")
                        cs.extend(c)
                    if rank(cs,p)!=r:raise ValueError("rank replay")
                    # Matrix rank of q as quadratic form (odd characteristic).
                    m=np.zeros((4,4),dtype=np.int64)
                    for e,c in zip(monomials(2),q):
                        i,j=[k for k,n in enumerate(e) for _ in range(n)]
                        if i==j:m[i,i]=c
                        else:m[i,j]=m[j,i]=c*pow(2,-1,p)%p
                    found.append({"quadric":q.tolist(),"constraint_rank":r,"quadric_rank":rank(m,p)})
                elif key=="H":
                    total,*h=v;hist={str(i-1):n for i,n in enumerate(h) if n}
                    if sum(h)!=total:raise ValueError("coverage")
            result[sign]={"tested":total,"rank_histogram":hist,
                          "survivor_count":len(found),
                          "quadric_rank_histogram":{str(i):sum(t["quadric_rank"]==i for t in found) for i in range(1,5)},
                          "survivors_sha256":hashlib.sha256(json.dumps(found,sort_keys=True,separators=(",",":")).encode()).hexdigest(),
                          "rank_at_least_3_survivors":[t for t in found if t["quadric_rank"]>=3]}
    return {"schema":"wst-hodge-nondiagonal-quadric-screen/v1","p":p,"mu":mu,
            "monomials":monomials(2),"scope":"union of support <=3, coefficients 0,+1,-1 up to scalar, and all diagonal projective quadrics over F13; line-free CI ansatz only; rank=-1 deferred; rank16 early stopping (dimension four trivial cubics)",
            "results":result}
if __name__=="__main__":
    import sys
    r=run(json.loads(Path(sys.argv[1]).read_text()))
    Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n")
    print({k:{x:y for x,y in v.items() if x!="rank_at_least_3_survivors"} for k,v in r["results"].items()})
