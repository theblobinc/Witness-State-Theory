"""Exhaustive necessary screen for actual Fermat-line components.
Exact root-of-unity graph incidence, no period pairing needed for line-line
incidence. Assumes the published target intersections with every line.
"""
import json,hashlib
from pathlib import Path
from collections import Counter
import numpy as np
import cycle_certificates as cc
from divisor_equation_target import transformed_factors

def edges(t):
    out=[]
    for f in transformed_factors(t):
        (e,c),(g,d)=list(f.items());i=e.index(1);j=g.index(1)
        # x_j = mu^k x_i; coefficients are exact cyclotomic units.
        ks=[k for k in range(12) if cc.add(c,cc.fm(d,cc.fp(cc.MU,k)))==cc.Z]
        if len(ks)!=1:raise ValueError('line root')
        out.append((i,j,ks[0]))
    return out
def solution_dim(edges):
    graph=[[] for _ in range(4)]
    for i,j,k in edges:
        graph[i].append((j,k));graph[j].append((i,-k))
    vals={};dim=0
    for i in range(4):
        if i in vals:continue
        vals[i]=0;todo=[i];good=True
        while todo:
            a=todo.pop()
            for b,k in graph[a]:
                z=(vals[a]+k)%12
                if b in vals:
                    if vals[b]!=z:good=False
                else:vals[b]=z;todo.append(b)
        dim+=good
    return dim
def run(target):
    lines=[t for t in target['intersection_controls'] if t['kind']=='line']
    if len(lines)!=108:raise ValueError('line census')
    eq=[edges(t) for t in lines];n=len(eq)
    m=np.zeros((n,n),dtype=np.int64)
    for i in range(n):
        m[i,i]=-4
        for j in range(i):
            d=solution_dim(eq[i]+eq[j])
            if d not in (0,1):raise ValueError('duplicate line')
            m[i,j]=m[j,i]=d
    if not np.all((m==1).sum(axis=1)==22):raise ValueError('line incidence degree')
    a=m.copy();np.fill_diagonal(a,0)
    results={}
    for sign in ('plus','minus'):
        e=np.array([t['intersection_'+sign] for t in lines],dtype=np.int64)
        # E.L >= 0; multiplicity >=2 impossible by degree. A line with
        # E.L=2 cannot occur even once. All-line E impossible by nonzero
        # coset in the known curve lattice.
        allowed=set(np.flatnonzero(e<=1).tolist())
        def close(s,trace=None):
            s=set(s)
            while True:
                if trace is not None:trace.append(sorted(s))
                if len(s)>5 or not s<=allowed:return None
                hit=a[:,sorted(s)].sum(axis=1) if s else np.zeros(n,dtype=np.int64)
                forced=set(np.flatnonzero(hit>e).tolist())-s
                if not forced:return tuple(sorted(s))
                s.update(forced)
        initial=[]
        for j in sorted(allowed):
            trace=[]; z=close((j,),trace)
            initial.append({'line':j,'forced_chain':trace,'failure':None if z is not None else ('forbidden_line' if not set(trace[-1])<=allowed else 'more_than_five')})
        queue=[()];seen={()};good=[];rejected=0
        for s in queue:
            residual=e-m[:,list(s)].sum(axis=1)
            if np.all(residual>=0) and np.all(residual<=6-len(s)):
                good.append({'components':list(s),'residual_degree':6-len(s),'residual_square':int(-6-2*sum(e[list(s)])+m[np.ix_(s,s)].sum()),'residual_intersections':residual.tolist()})
            # Always extend even if the current set fails the upper bound;
            # adding further lines can lower some of the intersections.
            for j in sorted(allowed-set(s)):
                z=close((*s,j))
                if z is None:rejected+=1;continue
                if z not in seen:seen.add(z);queue.append(z)
        for g in good:
            g['residual_genus']=1+(g['residual_square']+2*g['residual_degree'])//2
        results[sign]={'closed_sets_visited':len(seen),'rejected_extensions':rejected,'admissible_counts':dict(sorted(Counter(len(g['components']) for g in good).items())),'admissible':good,'initial_closures':initial}
    return {'schema':'wst-hodge-divisor-line-components/v1','scope':'Necessary exhaustive subsets of the 108 known lines, conditional on target intersection identification and effectiveness. No assumption that residual is irreducible. All-line case excluded by earlier nonzero coset witness.','line_equations':eq,'line_incidence_sha256':hashlib.sha256(m.astype('<i8').tobytes()).hexdigest(),'results':results}
if __name__=='__main__':
    import sys
    r=run(json.loads(Path(sys.argv[1]).read_bytes()))
    Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
    print({k:{x:y for x,y in v.items() if x not in ('admissible','initial_closures')} for k,v in r['results'].items()})
