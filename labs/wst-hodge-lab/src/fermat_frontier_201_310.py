"""Exact literal rescue replay for the residual frontier in degrees 201--310.

No optimizer is trusted; external geometric anchors remain explicit.
Run with the packed census JSON as its sole input.
"""
from collections import Counter
from math import gcd
from pathlib import Path
import json
import sys

def hodge(m, w):
    assert len(w) % 2 == 0 and all(0 < x < m for x in w)
    assert all(sum(t*x % m for x in w) == len(w)//2*m
               for t in range(1,m) if gcd(t,m)==1)

def cancel(m,w):
    c=Counter(w); pairs=[]
    for x in range(1,m//2+1):
        y=m-x
        n=c[x]//2 if x==y else min(c[x],c[y])
        for _ in range(n):
            pairs.append([x,y]); c[x]-=1; c[y]-=1
    out=sorted(c.elements())
    assert Counter(w)==Counter(out)+Counter(x for p in pairs for x in p)
    return out,pairs

def standard(m,d,a,sign):
    assert m%d==0 and d*a%m and d in (2,3,5,7)
    w=[(a+j*(m//d))%m for j in range(d)]+[(-d*a)%m]+([m//2] if d%2==0 else [])
    hodge(m,w)
    g=gcd(m//d,a)
    assert all(x%g==0 for x in w) and gcd(a//g,m//d//g)==1
    return dict(kind="surface" if len(w)==4 else "prime_standard",
                d=d,a=a,sign=sign,conductor_reduction=g,
                word=[x if sign>0 else m-x for x in w])

def chain(m,target,factors):
    # Deterministic greedy scheduling only; validity is checked after every join.
    todo=list(range(len(factors))); cur=[]; stages=[]; peak=0
    while todo:
        i=min(todo,key=lambda j:(len(cancel(m,cur+factors[j]['word'])[0]),j))
        todo.remove(i)
        full=cur+factors[i]['word']; hodge(m,full)
        out,pairs=cancel(m,full); hodge(m,out)
        stages.append(dict(factor=i,input=full,output=out,pairs=pairs))
        cur=out; peak=max(peak,len(full))
    assert cur==sorted(target)
    return dict(degree=m,target=sorted(target),kind="stable_literal_chain",
                factors=factors,stages=stages,peak_join_length=peak,
                cancelled_pairs=sum(len(s['pairs']) for s in stages))

def lift(m,lower,w):
    assert m%lower==0
    hodge(lower,w)
    a=sorted(x*(m//lower) for x in w); hodge(m,a)
    return dict(degree=m,target=a,kind="power_pullback",anchor_degree=lower,
                anchor=sorted(w))

def run(census):
    a70=[1,20,24,42,61,62]; a110=[1,31,55,71,81,91]
    specs1=[(2,4,1),(3,8,1),(3,6,1),(2,9,-1),(7,6,-1),
            (3,14,-1),(2,14,1),(2,28,1),(3,9,1),(2,27,1),
            (7,1,1),(2,29,1),(2,31,-1),(3,7,1),(2,21,1),
            (2,42,-1),(3,12,-1),(2,41,-1),(3,4,-1)]
    specs2=[(2,9,1),(2,18,1),(2,15,1),(2,39,1),(2,45,-1),
            (5,3,1),(7,6,1),(3,2,1),(2,27,-1)]
    l210=lift(210,70,a70)
    rows=[chain(210,[1,79,109,121,151,169],[standard(210,*s) for s in specs1]),
          chain(210,[2,9,129,142,168,180],
                [standard(210,*s) for s in specs2]+
                [dict(kind="complement_of_power_pullback",anchor=l210,
                      word=[210-x for x in l210['target']])]),
          l210,
          lift(220,110,a110),lift(220,110,[1,24,62,71,81,91]),
          chain(220,[1,62,111,142,162,182],
                [dict(kind="power_pullback",anchor=lift(220,110,a110),
                      word=lift(220,110,a110)['target']),
                 dict(kind="surface",word=[1,111,218,110])]),
          *[lift(228,114,w) for w in ([1,7,78,79,86,91],
                  [1,13,43,72,103,110],[1,13,43,80,102,103])],
          lift(280,70,a70)]
    targets={(d['degree'],tuple(o['representative'])) for d in census['degrees']
             for o in d['orbits'] if o['rescue'] is None}
    assert [d['degree'] for d in census['degrees']]==list(range(201,311))
    assert len(rows)==len(targets)==10
    assert {(r['degree'],tuple(r['target'])) for r in rows}==targets
    return dict(schema="wst-fermat-frontier-201-310/v1",records=rows,
                census_degrees=110,baseline_residual_orbits=len(targets),
                paper_level_residual_orbits_after_anchors=0,
                kernel_verified_geometry=False,
                scope="Exact arithmetic; relies on prior paper-level geometric anchors, Aoki standard cycles, and Shioda transfer.")

if __name__=='__main__':
    print(json.dumps(run(json.loads(Path(sys.argv[1]).read_text())),indent=2,sort_keys=True))
