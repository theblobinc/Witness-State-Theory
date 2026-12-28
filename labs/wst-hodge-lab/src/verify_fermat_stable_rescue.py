"""Independent literal witness validator; not a replacement for census enumeration."""
import json
from collections import Counter
from math import gcd
from pathlib import Path
def grade(w,m):
    c=Counter(w)
    assert len(w)%2==0 and all(0<x<m for x in w)
    for u in range(1,m):
        if gcd(u,m)==1:
            assert sum(n*((u*x)%m) for x,n in c.items())==len(w)*m//2
def standard(a,m,i):
    assert m%5==0 and m//5>2 and gcd(i,m//5)==1
    d=m//5
    assert Counter(a)==Counter([(i+j*d)%m for j in range(5)]+[(-5*i)%m])
def leaf(a,m,w):
    grade(a,m)
    if w[0]=="product":
        grade(w[2],m);grade(w[3],m)
        assert (w[2][-1]+w[3][-1])%m==0
        assert Counter(a)==Counter(w[2][:-1]+w[3][:-1])
    elif w[0]=="cone":
        grade(w[2],m);assert sum(w[3])==m
        assert Counter(a)==Counter(w[2]+w[3])
    elif w[0]=="curve_product":
        assert sum(w[2])%m==sum(w[3])%m==0
        assert all(0<x<m for x in a)
        assert Counter(a)==Counter(w[2]+w[3])
    elif w[0]=="aoki5":standard(a,m,w[1])
    elif w[0]=="aoki5_power_pullback":
        d=w[1];assert m%d==0 and all(x%(m//d)==0 for x in a)
        standard([x//(m//d) for x in a],d,w[2])
    else:raise ValueError(w)
def edge(a,m,e):
    grade(a,m);grade(e["S"],m);grade(e["Q"],m);grade(e["delta"],m)
    assert len(e["Q"])==len(e["delta"])==4 and len(e["S"])==6
    assert e["delta"][0]+e["delta"][1]==m and e["delta"][2]+e["delta"][3]==m
    assert Counter(a+e["delta"])==Counter(e["S"]+e["Q"])
def verify(r):
    n=steps=0
    for row in r["degrees"]:
        m=row["degree"];unresolved=0
        assert sum(row["baseline"].values())==row["hodge"]
        assert sum(x["labelled_count"] for x in row["orbits"])==row["baseline"].get("unresolved",0)
        for o in row["orbits"]:
            a=o["representative"];grade(a,m)
            t=o["rescue"]
            if t is None:unresolved+=o["labelled_count"];continue
            M=t["level"];k=t["lift"];b=t["word"]
            assert k>0 and M==k*m and b==[k*x for x in a];grade(b,M)
            if t["kind"]=="direct":leaf(b,M,t["witness"])
            elif t["kind"]=="two_pair":
                edge(b,M,t);leaf(t["S"],M,t["S_witness"]);steps+=1
            elif t["kind"]=="stable_chain":
                for e in t["steps"]:
                    assert b==e["from"];edge(b,M,e);b=e["S"];steps+=1
                assert b==t["terminal"];leaf(b,M,t["terminal_witness"])
            else:raise ValueError(t)
            n+=1
        assert unresolved==row["residual"]
    return {"degree_records":len(r["degrees"]),"rescued_orbit_records":n,"stable_edges_verified":steps}
if __name__=="__main__":
    import sys
    print(json.dumps(verify(json.loads(Path(sys.argv[1]).read_text())),sort_keys=True))
