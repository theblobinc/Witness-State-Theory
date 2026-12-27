"""Exact bitmask utilities for finite neural codes; standard library only."""
from functools import lru_cache
from itertools import permutations

def mask(s):
    if len(set(s)) != len(s) or any(c not in '123456789' for c in s):
        raise ValueError("invalid neuron label")
    return sum(1 << (int(c)-1) for c in s)

def word(m):
    return ''.join(str(i+1) for i in range(m.bit_length()) if m & (1<<i))

def subsets(m):
    s=m
    while True:
        yield s
        if not s: break
        s=(s-1)&m

def faces(code):
    return frozenset(s for c in code for s in subsets(c))

def maximal(complex_):
    return sorted(s for s in complex_ if not any(s!=t and s&t==s for t in complex_))

def link(complex_, s):
    return frozenset(t for t in complex_ if not t&s and t|s in complex_)

@lru_cache(None)
def collapse_path(k):
    """Search free codimension-one faces; terminal point is {empty, vertex}."""
    if len(k)==2 and 0 in k and any(t and t&(t-1)==0 for t in k):
        return ()
    facets=maximal(k)
    for t in facets:
        for bit in sorted(1<<i for i in range(t.bit_length()) if t&(1<<i)):
            s=t^bit
            if s and s in k and sum(s&u==s for u in facets)==1:
                tail=collapse_path(k-{s,t})
                if tail is not None: return ((s,t),)+tail
    return None

def verify_collapse(k,path):
    k=set(k)
    for s,t in path:
        facets=maximal(k)
        if not(s in k and t in facets and s and s&t==s and (s^t).bit_count()==1 and sum(s&u==s for u in facets)==1):
            return False
        k.remove(s); k.remove(t)
    return len(k)==2 and 0 in k and any(t and t&(t-1)==0 for t in k)

def trunks(code,n):
    return [sum(1<<i for i,c in enumerate(code) if s&c==s) for s in range(1<<n)]

def interval_order_valid(code,t,n,p):
    target={c for c in code if c&t==t}
    if len(p)!=len(target) or set(p)!=target or not target: return False
    if any(a&b not in code for a,b in zip(p,p[1:])): return False
    for s in range(1<<n):
        indices=[i for i,c in enumerate(p) if c&s==s]
        if indices and indices[-1]-indices[0]+1!=len(indices): return False
    return True

def interval_order(code,t,n):
    candidates=sorted(c for c in code if c&t==t)
    return next((p for p in permutations(candidates) if interval_order_valid(code,t,n,p)),None)

def wheel_conditions_count(code,n):
    """Definition 3.1 wheel conditions (i),(ii), plus empty-spoke test."""
    tr=trunks(code,n); total=nonface=face=empty=0
    for a in range(1<<n):
        for b in range(1<<n):
            if not tr[a|b]: continue
            for c in range(1<<n):
                T=tr[a|b|c]
                if not T or not(tr[a|b]==tr[a|c]==tr[b|c]==T): continue
                for t in range(1,1<<n):
                    if T&tr[t]: continue
                    total+=1
                    if not tr[t]: nonface+=1
                    else:
                        face+=1
                        if not(tr[a|t] and tr[b|t] and tr[c|t]): empty+=1
    return dict(total=total,nonface=nonface,face=face,face_empty_spoke=empty)
