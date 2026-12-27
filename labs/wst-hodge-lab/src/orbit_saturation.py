"""Incremental integral orbit search in the certified ambient period presentation."""
import json,hashlib
from itertools import product
from pathlib import Path
from collections import Counter
import numpy as np
import cycle_certificates as cc
import translate_basis as tb
from vanishing_periods import weight,ROOTS,DEN
from local_smith import DEGREES
from independent_rank import bits

def sha(a): return hashlib.sha256(a.astype("<i8").tobytes()).hexdigest()

class Rank:
    def __init__(self,p,n):
        self.p=p; self.mask=(1<<n)-1;self.piv={}
    def add(self,row):
        if self.p==2:
            r=bits(row%2!=0)
            while r:
                j=r.bit_length()-1
                if j not in self.piv:self.piv[j]=r;return True
                r^=self.piv[j]
        elif self.p==3:
            a=bits(row%3==1);b=bits(row%3==2)
            while a|b:
                j=(a|b).bit_length()-1
                if b>>j&1:a,b=b,a
                if j not in self.piv:self.piv[j]=(a,b);return True
                v,u=self.piv[j];z=self.mask^(a|b);w=self.mask^(u|v)
                a,b=(a&w)|(z&u)|(b&v),(b&w)|(z&v)|(a&u)
        else:raise ValueError("prime")
        return False
    @property
    def rank(self):return len(self.piv)

class Orbit:
    def __init__(self,cert):
        self.all_g=np.array(list(product(range(6),repeat=5)),dtype=np.int64)
        self.affine=np.array(list(product(range(5),repeat=5)),dtype=np.int64)
        self.powers=np.array([6**i for i in range(4,-1,-1)],dtype=np.int64)
        char=np.array(tb.TARGET,dtype=np.int64)
        self.phases=(self.all_g@char[:,:5].T)%6
        self.idx={a:i for i,a in enumerate(tb.TARGET)}
        self.weights={a:weight(a) for a in tb.TARGET}
        self.polys={k:cc.residue(k) for k in tb.KINDS}
        group=cert["groups"][0]
        if group["family"]!="linear":raise ValueError("plane missing")
        t=tb.translate(group["translate_indices"][0])
        self.plane={a:cc.fm(v,ROOTS[sum(x*y for x,y in zip(a,t))%6]) for a,v in self.coeff(group["family"],group["permutation"]).items()}
    def coeff(self,kind,perm):
        sign=(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6))
        return {tuple(e[j]+1 for j in perm):cc.scale(v,sign) for e,v in self.polys[kind].items()}
    def base(self,kind,perm):
        acc=np.zeros((len(self.all_g),12),dtype=np.int64)
        gram=np.zeros_like(acc);bound=0;gbound=0
        for a,v in self.coeff(kind,perm).items():
            w=cc.fm(v,self.weights[a]);vs=[cc.fm(w,z) for z in ROOTS]
            bound+=max(abs(x) for z in vs for x in z)
            if bound>=2**63:raise OverflowError("period")
            phase=self.phases[:,self.idx[a]]
            acc+=np.array(vs,dtype=np.int64)[phase]
            q=self.plane.get(tuple(6-x for x in a))
            if q is not None:
                w=cc.fm(v,q);vs=[cc.fm(w,z) for z in ROOTS]
                gbound+=max(abs(x) for z in vs for x in z)
                if gbound+6**6*DEGREES[kind]>=2**63:raise OverflowError("plane")
                gram+=np.array(vs,dtype=np.int64)[phase]
        if np.any(acc[:,1:]) or np.any(acc[:,0]%DEN):raise ValueError("period not integral")
        numer=6**6*DEGREES[kind]-gram[:,0]
        if np.any(gram[:,1:]) or np.any(numer%6**7):raise ValueError("plane intersection not integral")
        return acc[:,0]//DEN,numer//6**7
    def row(self,base,t):
        g=np.array(tb.translate(t),dtype=np.int64)
        a,b=base
        r=np.empty(3126,dtype=np.int64)
        r[:-1]=a[((self.affine+g)%6)@self.powers]
        r[-1]=b[g@self.powers]
        return r

def search(basis,matrix,out,rows_path,limit=96):
    raw=Path(basis).read_bytes();cert=json.loads(raw);tb.verify(cert)
    m=np.load(matrix,allow_pickle=False); target=len(tb.TARGET)+1
    ranks={p:Rank(p,m.shape[1]) for p in (2,3)}
    for row in m:
        for x in ranks.values():x.add(row)
    initial={str(p):x.rank for p,x in ranks.items()}
    print("INITIAL",initial,flush=True)
    o=Orbit(cert); added=[];extra=[];tested=0; controls=0
    bases={}
    for i,group in enumerate(cert["groups"]):
        kind=group["family"];perm=group["permutation"]
        base=o.base(kind,perm)
        for t in group["translate_indices"]:
            if not np.array_equal(o.row(base,t),m[controls]):raise ValueError("original row mismatch")
            controls+=1
        bases[i]=base
    print("CONTROL",controls,flush=True)
    # Across the selected permutations, enumerate a deterministic finite prefix.
    # Only store rows which improve either local rank.
    for t0 in range(0,limit,16):
        for i,group in enumerate(cert["groups"]):
            kind=group["family"];perm=group["permutation"]
            for t in range(t0,min(limit,t0+16)):
                if t in group["translate_indices"]:continue
                r=o.row(bases[i],t);tested+=1; gains=[]
                for p,x in ranks.items():
                    if x.rank<target and x.add(r):gains.append(p)
                if gains:
                    added.append({"family":kind,"permutation":perm,"translate_index":t,"rank_gains":gains,"row_sha256":sha(r)})
                    extra.append(r)
                if all(x.rank==target for x in ranks.values()):break
            if all(x.rank==target for x in ranks.values()):break
        print("SCAN",t0+16,tested,len(extra),{p:x.rank for p,x in ranks.items()},flush=True)
        if all(x.rank==target for x in ranks.values()):break
    full=np.vstack([m,*extra]) if extra else m
    np.save(rows_path,full,allow_pickle=False)
    result={"schema":"wst-hodge-orbit-enlargement/v1","basis_sha256":hashlib.sha256(raw).hexdigest(),"original_matrix_sha256":sha(m),"enlarged_matrix_sha256":sha(full),"original_ranks":initial,"rank_after":{str(p):x.rank for p,x in ranks.items()},"target_rank":target,"original_rows_replayed":controls,"additional_rows":added,"candidate_rows_tested":tested,"limit":limit,"scope":"selected permutation groups and bounded translate prefix; no claim of exhaustive orbit unless rank saturation established"}
    Path(out).write_text(json.dumps(result,sort_keys=True,indent=2)+"\n")
if __name__=="__main__":
    import sys
    search(*sys.argv[1:5],int(sys.argv[5]) if len(sys.argv)>5 else 96)
