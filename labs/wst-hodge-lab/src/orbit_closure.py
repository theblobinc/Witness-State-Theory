"""Exact mod-p orbit closure under diagonal shifts and adjacent permutations."""
import hashlib,json
from pathlib import Path
from collections import deque
from itertools import product
import numpy as np
import translate_basis as tb
from orbit_saturation import Rank,Orbit,sha

G=[("shift",i) for i in range(5)]+[("swap",i) for i in range(5)]

class Action:
    def __init__(self):
        g=np.array(list(product(range(5),repeat=5)),dtype=np.int64)
        self.powers=np.array([6**i for i in range(4,-1,-1)])
        self.indices={}
        for typ,i in G:
            if typ=="shift":
                h=g.copy();h[:,i]=(h[:,i]+1)%6
            else:
                h=np.column_stack([g,np.zeros(len(g),dtype=np.int64)])
                h[:,[i,i+1]]=h[:,[i+1,i]]
                h=(h[:,:5]-h[:,5:])%6
            self.indices[typ,i]=h@self.powers
    def extend(self,row):
        a=np.asarray(row,dtype=np.int64).reshape((5,)*5)
        # For fixed other coordinates, sum over the six labels is zero
        # because every residue character has a_i nonzero.
        for i in range(5):a=np.concatenate([a,-a.sum(axis=i,keepdims=True)],axis=i)
        return a.ravel()
    def apply(self,ext,gen):
        return ext[self.indices[gen]]*(-1 if gen[0]=="swap" else 1)

def descriptor_after(d,gen):
    k,p,g=d; p=list(p);g=list(g)+[0]
    typ,i=gen
    if typ=="shift":g[i]=(g[i]+1)%6
    else:
        p[i],p[i+1]=p[i+1],p[i];g[i],g[i+1]=g[i+1],g[i]
    g=tuple((x-g[5])%6 for x in g[:5])
    return (k,tuple(p),g)

def t_of(g):
    return ((sum(x*6**i for i,x in enumerate(g))-19)*pow(137,-1,6**5))%6**5

def closure(basis,matfile,outfile,newfile,p=3):
    raw=Path(basis).read_bytes(); cert=json.loads(raw)
    m=np.load(matfile,allow_pickle=False)
    o=Orbit(cert);act=Action()
    ds=[(g["family"],tuple(g["permutation"]),tb.translate(t))
        for g in cert["groups"] for t in g["translate_indices"]]
    if len(ds)!=len(tb.TARGET) or m.shape[0]<len(ds)+1:raise ValueError("matrix shape")
    # Check all ten action generators against direct cyclotomic period evaluation
    # for one cycle from each family, including chart-changing swaps.
    seen=set();controls=0
    for d,row in zip(ds,m):
        if d[0] in seen:continue
        seen.add(d[0]);ext=act.extend(row[:-1])
        for gen in G:
            k,perm,g=descriptor_after(d,gen)
            direct=o.row(o.base(k,perm),t_of(g))[:-1]
            if not np.array_equal(direct,act.apply(ext,gen)):raise ValueError("action mismatch "+str((d,gen)))
            controls+=1
    rank=Rank(p,3125);q=deque();added=[];extra=[]
    for i,(d,row) in enumerate(zip(ds,m)):
        r=row[:-1]
        if rank.add(r):q.append((d,r))
    initial=rank.rank+1;tested=0
    print("CLOSURE INITIAL",p,initial,"controls",controls,flush=True)
    while q:
        d,row=q.popleft();ext=act.extend(row)
        for gen in G:
            r=act.apply(ext,gen);tested+=1
            if rank.add(r):
                d2=descriptor_after(d,gen);k,perm,g=d2;t=t_of(g)
                direct=o.row(o.base(k,perm),t)
                if not np.array_equal(r,direct[:-1]):raise ValueError("added row mismatch")
                added.append({"family":k,"permutation":list(perm),"translate_index":t,"row_sha256":sha(direct)})
                extra.append(direct);q.append((d2,r))
        if tested%2000==0:print("CLOSURE",tested,rank.rank+1,len(q),flush=True)
    full=np.vstack([m,*extra]) if extra else m
    np.save(newfile,full,allow_pickle=False)
    result={"schema":"wst-hodge-full-orbit-modp-closure/v1","basis_sha256":hashlib.sha256(raw).hexdigest(),"matrix_sha256":sha(m),"enlarged_matrix_sha256":sha(full),"prime":p,"initial_rank":initial,"closed_rank":rank.rank+1,"target_rank":len(tb.TARGET)+1,"generator_controls":controls,"generator_applications":tested,"added_cycles":added,"complete_modp_orbit_closure":True,"scope":"closure of all three seed cycle families under coordinate permutations and diagonal sixth-root translations over F_p; no claim about other geometric cycles or higher p-power Smith invariants"}
    Path(outfile).write_text(json.dumps(result,sort_keys=True,indent=2)+"\n")
    print("CLOSED",p,initial,rank.rank+1,tested,len(extra),flush=True)
if __name__=="__main__":
    import sys
    closure(*sys.argv[1:5],int(sys.argv[5]) if len(sys.argv)>5 else 3)
