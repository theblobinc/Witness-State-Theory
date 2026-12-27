# SPDX-License-Identifier: MIT
"""Bounded exact guarded arithmetic equivalence search and pair relaxation."""
import itertools
import pilot

def value(e,r,L):
    if isinstance(e,int): return r[e]
    o,a,b=e;x=value(a,r,L);y=value(b,r,L)
    if x is None or y is None: raise ValueError()
    if o=='+': z=x+y
    elif o=='-': z=x-y
    elif o=='*': z=x*y
    elif o=='/' and y and x%y==0: z=x//y
    else: raise ValueError()
    if not 1<=z<=L: raise ValueError()
    return z

def rewrites(e):
    if isinstance(e,int):return
    o,a,b=e
    if o in '+*':
        yield (o,b,a)
        if isinstance(a,tuple) and a[0]==o:yield (o,a[1],(o,a[2],b))
    if o in '+-' and isinstance(a,tuple) and isinstance(b,tuple) and a[0]==b[0]=='*':
        for x,y in (a[1:],a[1:][::-1]):
            for u,v in (b[1:],b[1:][::-1]):
                if x==u:yield ('*',x,(o,y,v))
    if o=='-' and isinstance(a,tuple) and isinstance(b,tuple) and a[0]==b[0]=='*' and a[1]==a[2] and b[1]==b[2]:
        yield ('*',('-',a[1],b[1]),('+',a[1],b[1]))
    for q in rewrites(a):yield (o,q,b)
    for q in rewrites(b):yield (o,a,q)

def nodes(e):
    return set() if isinstance(e,int) else {e}|nodes(e[1])|nodes(e[2])
def leaves(e):
    return {e} if isinstance(e,int) else leaves(e[1])|leaves(e[2])

def eclass(e,r,L,cap=24):
    # All accepted alternatives have the same certified concrete semantics.
    seen={e};todo=[e];z=value(e,r,L)
    while todo and len(seen)<cap:
        for q in rewrites(todo.pop(0)):
            if q in seen:continue
            try:
                if value(q,r,L)!=z:continue
            except (ValueError,TypeError):continue
            seen.add(q);todo.append(q)
            if len(seen)>=cap:break
    return sorted(seen,key=lambda q:(len(nodes(q)),repr(q)))

def extract(es,ds,r,live,L):
    protect=set().union(*(leaves(e) for e in es)); cache={i:i for i in protect}
    if any(d in protect for d in ds):return None
    free=[i for i in range(48) if i not in protect|set(live)|set(ds)]
    out=[]; rr=r.copy()
    def emit(e,d=None):
        if d is None and e in cache:return cache[e]
        if isinstance(e,int):
            if d is None or d==e:return e
            raise ValueError()
        a=emit(e[1]);b=emit(e[2])
        if d is None:
            if not free:raise ValueError()
            d=free.pop()
        ins=[e[0],a,b,d];z=pilot.step(rr,ins)
        if not 1<=z<=L:raise ValueError()
        out.append(ins);cache[e]=d;return d
    try:
        for e,d in zip(es,ds):emit(e,d)
    except (ValueError,TypeError):return None
    return out,rr

def symbolic(s,t,L,p,max_windows=160,widths=(6,5,4,3)):
    t=set(t);st,cv,live=pilot.analyze(s,t,p);out=[];i=0;count=0;witness=[]
    while i<len(p):
        found=False
        for w in widths:
            j=i+w
            if j>len(p) or count>=max_windows:continue
            count+=1;r=st[i];expr=list(range(48));produced={}
            for k in range(i,j):
                o,a,b,d=p[k];e=(o,expr[a],expr[b]);expr[d]=e;produced[st[k+1][d]]=e
            ds=[d for d in sorted(live[j]) if r[d]!=st[j][d]]
            req=cv[j]-cv[i];es=[expr[d] for d in ds]
            # Only extract when all required targets have an output witness.
            for z in sorted(req-{st[j][d] for d in ds}):
                if z not in produced:break
                e=produced[z];used=set().union(*(leaves(x) for x in es+[e]))
                d=next((n for n in range(48) if n not in used|set(ds)|live[j]),None)
                if d is None:break
                ds.append(d);es.append(e)
            else:
                if not es or len(es)>3:continue
                options=[eclass(e,r,L)[:4] for e in es]
                for qs in itertools.product(*options):
                    if len(set().union(*(nodes(q) for q in qs)))>=w:continue
                    result=extract(qs,ds,r,live[j],L)
                    if not result:continue
                    cand,rr=result
                    if len(cand)>=w or any(rr[d]!=st[j][d] for d in live[j]):continue
                    tmp=r.copy();covered={pilot.step(tmp,ins) for ins in cand}
                    if not req<=covered:continue
                    out+=cand;witness.append({'index':i,'before':p[i:j],'after':cand,'required':sorted(req),'live_out':sorted(live[j])});i=j;found=True;break
                if found:break
        if not found:out.append(p[i]);i+=1
    return out,witness

def reachable(z,V):
    return any(z-x in V or x-z in V or x+z in V or x*z in V or (x and z%x==0 and z//x in V) or (z and x%z==0 and x//z in V) for x in V)

def closure(pair,V):
    V=set(V)
    for _ in range(2):
        V.update(z for z in pair if reachable(z,V))
    return set(pair)<=V

def pairbound(s,t,L,max_pairs=24):
    T=set(t)-set(s);pairs=list(itertools.combinations(sorted(T,reverse=True)[:12],2))[:max_pairs]
    extra=0;cert=[]
    for a,b in pairs:
        pair={a,b};V=set(s)|(T-pair)
        if closure(pair,V):continue
        x=1
        if len(V|pair)<=24:
            W=V|pair;aux=set()
            for u,v in itertools.product(W,repeat=2):
                aux.update(z for z in (u+v,u-v,u*v,u//v if v and u%v==0 else 0) if 1<=z<=L and z not in W)
            if not any(closure(pair,V|{z}) for z in aux):x=2
        cert.append({'pair':sorted(pair),'extra':x});extra=max(extra,x)
    return {'bound':len(T)+extra,'target_base':len(T),'shared_aux_lower':extra,'pairs_tested':len(pairs),'witnesses':cert,'pruning_enabled':False}
