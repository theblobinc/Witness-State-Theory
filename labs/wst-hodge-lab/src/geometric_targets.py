"""Produce independent primitive divided classes outside the known-family mod-3 span."""
import json,hashlib
from pathlib import Path
import numpy as np
from independent_rank import bits
from division_witness import add3
from orbit_saturation import Rank,sha

def dependencies(m):
    piv={};mask=(1<<m.shape[1])-1;cmask=(1<<m.shape[0])-1
    out=[]
    for i,row in enumerate(m):
        a=bits(row%3==1);b=bits(row%3==2);c=1<<i;d=0
        while a|b:
            j=(a|b).bit_length()-1
            if b>>j&1:a,b=b,a;c,d=d,c
            if j not in piv:piv[j]=(a,b,c,d);break
            u,v,x,y=piv[j]
            a,b=add3(a,b,v,u,mask);c,d=add3(c,d,y,x,cmask)
        else:
            r=np.zeros(m.shape[0],dtype=np.int64)
            for j in range(m.shape[0]):
                if c>>j&1:r[j]=1
                elif d>>j&1:r[j]=-1
            out.append(r)
    return out

def targets(m,g,known):
    if m.shape!=(1752,3126) or g.shape!=(1752,1752):raise ValueError("dimensions")
    if sha(m)!=sha(known[:len(m)]):raise ValueError("known family matrix prefix")
    rank=Rank(3,m.shape[1])
    for row in known:rank.add(row)
    initial=rank.rank
    if initial!=1227:raise ValueError("closed family rank")
    candidates=[]
    for c in dependencies(m):
        terms=np.flatnonzero(c)
        v=np.sum(m[terms]*c[terms,None],axis=0)
        if np.any(v%3):raise ValueError("relation")
        degree=int(c@g[:,-1])
        if degree%3:raise ValueError("degree")
        # Subtract the degree using h^2 where possible, else the plane.
        correction=(len(c)-1,degree//18) if degree%18==0 else (0,degree//3)
        c[correction[0]]-=3*correction[1]
        terms=np.flatnonzero(c)
        v=np.sum(m[terms]*c[terms,None],axis=0)
        if np.any(v%3) or int(c@g[:,-1])!=0:raise ValueError("primitive")
        sq=int(c[terms]@g[np.ix_(terms,terms)]@c[terms])
        if sq%9 or sq<=0:raise ValueError("norm")
        candidates.append((sq//9,len(terms),c,v//3))
    candidates.sort(key=lambda x:(x[0],x[1]))
    selected=[]
    for norm,count,c,row in candidates:
        if rank.add(row):
            terms=[[int(i),int(c[i])] for i in np.flatnonzero(c)]
            selected.append({"primitive_square":norm,"term_count":count,"numerator_terms":terms,"divisor":3,"period_sha256":sha(row)})
    return {"schema":"wst-hodge-geometric-targets-v1","original_matrix_sha256":sha(m),"gram_sha256":sha(g),"closed_family_matrix_sha256":sha(known),"known_family_rank":initial,
            "relations_tested":len(candidates),"independent_target_count":len(selected),"rank_with_targets":rank.rank,
            "examples":selected[:10],"target_list_sha256":hashlib.sha256(json.dumps(selected,sort_keys=True,separators=(",",":")).encode()).hexdigest(),
            "scope":"primitive integral Hodge classes whose reductions are independent modulo the full five-family span; realization as integral algebraic cycles remains open"},selected

if __name__=="__main__":
    import sys
    m,g,k=[np.load(x,allow_pickle=False) for x in sys.argv[1:4]]
    r,s=targets(m,g,k)
    Path(sys.argv[4]).write_text(json.dumps(r,indent=2,sort_keys=True)+"\n")
    Path(sys.argv[5]).write_text(json.dumps(s,separators=(",",":"),sort_keys=True)+"\n")
    print({k:r[k] for k in ("relations_tested","independent_target_count","rank_with_targets")},flush=True)
    print([(x["primitive_square"],x["term_count"]) for x in r["examples"]],flush=True)
