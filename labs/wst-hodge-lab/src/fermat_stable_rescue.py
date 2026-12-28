"""Classical Shioda stable join/cancel arithmetic witnesses, including Aoki p=5.
Independent replay of collaborator's degree-33 identities and bounded search.
Geometric soundness uses published Shioda II and Aoki Theorem 2-1, not Lean.
"""
from collections import defaultdict, deque
from itertools import combinations
from math import gcd
from fermat_rational_descent import units, balanced, classification, full

def orbit(a,m):
    return min(tuple(sorted(t*x%m for x in a)) for t in units(m))

def aoki5(m):
    """Only p=5 with gcd(i,m/5)=1 and m/5>2 (published theorem case)."""
    if m%5 or m//5<=2:return {}
    d=m//5
    return {tuple(sorted(tuple((i+j*d)%m for j in range(5))+((-5*i)%m,))):i
            for i in range(1,d) if gcd(i,d)==1}

def base(a,m,U):
    typ=classification(a,m,U)
    if typ[0]!='unresolved':return typ
    i=aoki5(m).get(tuple(sorted(a)))
    if i is not None:
        assert balanced(a,m,U)
        return ("aoki5",i)
    # Scaling a p=5 standard tuple from lower level, via the power morphism.
    g=gcd(m,*a)
    if g>1:
        lower=tuple(x//g for x in a);i=aoki5(m//g).get(tuple(sorted(lower)))
        if i is not None:return ("aoki5_power_pullback",m//g,i)
    return typ

def two_pair(a,m):
    U=units(m)
    for I in combinations(range(6),2):
        b=tuple(a[i] for i in I);c=tuple(a[i] for i in range(6) if i not in I)
        for x in range(1,m):
            y=2*m-sum(b)-x
            if not x<=y<m:continue
            Q=tuple(sorted(b+(x,y)))
            if not balanced(Q,m,U):continue
            S=tuple(sorted(c+(m-x,m-y)))
            assert balanced(S,m,U)
            t=base(S,m,U)
            if t[0]=='unresolved':continue
            delta=(x,m-x,y,m-y)
            assert sorted(a+delta)==sorted(S+Q)
            assert balanced(delta,m,U)
            return {"kind":"two_pair","Q":Q,"S":S,"delta":delta,"S_witness":t}
    return None

def rescue(a,m,max_lift=3):
    for k in range(1,max_lift+1):
        M=m*k;b=tuple(k*x for x in a);U=units(M)
        assert balanced(b,M,U)
        t=base(b,M,U)
        if t[0]!='unresolved':
            return {"level":M,"lift":k,"word":b,"kind":"direct","witness":t}
        r=two_pair(b,M)
        if r:return {"level":M,"lift":k,"word":b,**r}
    return None

def neighbors(a,m):
    U=units(m)
    for I in combinations(range(6),2):
        b=tuple(a[i] for i in I);c=tuple(a[i] for i in range(6) if i not in I)
        for x in range(1,m):
            y=2*m-sum(b)-x
            if not x<=y<m:continue
            Q=tuple(sorted(b+(x,y)))
            if not balanced(Q,m,U):continue
            S=tuple(sorted(c+(m-x,m-y)));delta=(x,m-x,y,m-y)
            assert balanced(S,m,U) and sorted(a+delta)==sorted(S+Q)
            yield {"from":a,"S":S,"Q":Q,"delta":delta}

def chain_rescue(a,m,max_depth=4,max_nodes=1000):
    U=units(m);seen={orbit(a,m)};q=deque([(a,[])])
    while q:
        x,path=q.popleft()
        t=base(x,m,U)
        if t[0]!='unresolved':
            return {"level":m,"lift":1,"word":a,"kind":"stable_chain",
                    "steps":path,"terminal":x,"terminal_witness":t}
        if len(path)>=max_depth:continue
        for e in neighbors(x,m):
            z=orbit(e["S"],m)
            if z in seen:continue
            seen.add(z)
            if len(seen)>max_nodes:return None
            q.append((e["S"],path+[e]))
    return None

def audit_collaborator():
    w=(1,4,16,22,25,31);a=tuple(2*x for x in w)
    delta=(1,65,25,41);S=(2,8,32,41,50,65);Q=(1,25,44,62)
    beta=(2,32,65,33);gamma=(8,41,50,33)
    checks=[balanced(w,33,units(33))]
    checks += [balanced(t,66,units(66)) for t in (a,delta,S,Q,beta,gamma)]
    checks += [sorted(a+delta)==sorted(S+Q),sorted(S+(33,33))==sorted(beta+gamma)]
    assert all(checks)
    return {"checks":len(checks),"all_pass":True,"source":"collaborator bundle; attributed to Jumagulov preprint"}

def sweep(degrees,max_lift=3):
    results=[]
    for m in degrees:
        f=full(m);orbits=defaultdict(int)
        for row in f["types"]:
            if row["witness"][0]=="unresolved":
                orbits[orbit(row["character"],m)]+=row["multiplicity"]
        rows=[]
        for a,n in sorted(orbits.items()):
            rows.append({"representative":a,"labelled_count":n,"rescue":rescue(a,m,max_lift) or chain_rescue(a,m)})
        residual=sum(x["labelled_count"] for x in rows if x["rescue"] is None)
        results.append({"degree":m,"hodge":f["total"],"baseline":f["counts"],
                        "residual":residual,"orbits":rows})
    return {"schema":"wst-hodge-stable-rescue/v1","max_lift":max_lift,
            "collaborator":audit_collaborator(),"degrees":results}

if __name__=="__main__":
    import argparse,json
    arg=argparse.ArgumentParser()
    arg.add_argument("--all-3-60",action="store_true")
    ns=arg.parse_args()
    if ns.all_3_60:
        values=sweep(range(3,61))
        del values["collaborator"] # compact sweep format
    else:values=sweep([32,33,36,39,42,44,45,48,51,52,57,60])
    print(json.dumps(values,sort_keys=True,separators=(",",":")))
