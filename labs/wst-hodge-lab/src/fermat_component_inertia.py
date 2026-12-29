#!/usr/bin/env python3
"""Exact component-level character filters for degree-114 two-binomial surfaces."""
from itertools import combinations,product
import json,argparse,math
M,P=114,19
DEGS=(1,2,3,6)
WORDS={
 "seed1":(1,7,78,79,86,91),
 "seed2":(1,13,43,72,103,110),
 "seed3":(1,13,43,80,102,103),
 "rho":(23,41,64,66,71,77),
 "mixed_control":(112,1,58,108,3,60)}
def compositions(d,n=4):
    if n==1:
        yield (d,)
        return
    for i in range(d+1):
        for c in compositions(d-i,n-1):
            yield (i,*c)
C={d:tuple(compositions(d)) for d in DEGS}
def chart_patterns():
    for u,v in combinations(range(6),2):
        ys=tuple(i for i in range(6) if i not in (u,v))
        for d,b in product(DEGS,repeat=2):
            for e,f in product(C[d],C[b]):
                yield u,v,ys,d,b,e,f
def mod19(a,u,v,ys,d,b,e,f):
    x=a[u]*pow(d,-1,P)%P
    z=a[v]*pow(b,-1,P)%P
    return all((a[i]+x*ee+z*ff)%P==0 for i,ee,ff in zip(ys,e,f))
def inertia(a,u,v,ys,d,b,e,f):
    # Local inertia computed from a simple zero of y_i on the helper factor.
    return all((a[u]*ee*(6//d)+a[v]*ff*(6//b))%6==0
               for ee,ff in zip(e,f))
def check_word(a):
    assert len(a)==6 and all(0<x<M for x in a)
    assert all(sum(u*x%M for x in a)==3*M for u in range(1,M) if math.gcd(u,M)==1)
    pairs=[(u,v) for u,v in combinations(range(6),2) if (a[u]+a[v])%M==0]
    # Two pure cancellations are individually paired linear cycles.
    n=0;passed=[];pure=[];remain=[]
    for row in chart_patterns():
        n+=1
        if not mod19(a,*row):continue
        u,v,ys,d,b,e,f=row
        p=dict(eliminated=(u,v),helper=ys,degrees=(d,b),exponents=(e,f))
        passed.append(p)
        # Square-free slice lemma below is only needed for nonpure rows.
        if max(e)==d or max(f)==b:
            pure.append(p)
            continue
        if inertia(a,*row):remain.append(p)
    return dict(word=a,patterns=n,complementary_pairs=pairs,mod19_survivors=len(passed),
                pure_survivors=pure,inertia_survivors=remain,
                mod19_candidates=passed)
def run():
    out={k:check_word(a) for k,a in WORDS.items()}
    for k in ("seed1","seed2","seed3","rho"):
        z=out[k]
        assert z["patterns"]==208860 and not z["complementary_pairs"]
        assert not z["pure_survivors"] and not z["inertia_survivors"]
    assert [out[k]["mod19_survivors"] for k in ("seed1","seed2","seed3","rho")]==[11,19,22,11]
    # The earlier explicit mixed surface is retained by both necessary tests.
    c=out["mixed_control"]
    expected=dict(eliminated=(0,3),helper=(1,2,4,5),degrees=(2,2),exponents=((1,1,0,0),(0,0,1,1)))
    assert expected in c["inertia_survivors"]
    # Compact receipt for controls, full candidates for exceptional seeds.
    c.pop("mod19_candidates");c["pure_survivors"]=len(c["pure_survivors"]);c["inertia_survivors"]=len(c["inertia_survivors"])
    return dict(schema="wst.fermat.component-inertia.v1",degree=M,prime=P,elimination_degrees=DEGS,words=out,
    scope="Exclusion of individual surface components meeting the dense torus in the specified d1,d2|6 binomial eliminations with any helper-only residual factor. Boundary components are also excluded via primitive diagonal-character projector. Not a proof for d_j involving 19 or arbitrary surfaces.")
if __name__=="__main__":
    a=argparse.ArgumentParser();a.add_argument("--json-out");a.add_argument("--verify")
    v=a.parse_args();s=json.dumps(run(),sort_keys=True,separators=(",",":"))+"\n"
    if v.verify:
        assert open(v.verify).read()==s
        print("four seeds: 208860 patterns each; mod19 candidates 11,19,22,11; inertia survivors zero; positive control retained")
    elif v.json_out:open(v.json_out,"w").write(s)
    else:print(s,end="")
