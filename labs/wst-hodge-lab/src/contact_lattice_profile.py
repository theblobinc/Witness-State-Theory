"""Finite enlarged cycle lattice: local inclusion Smith profile, rank capped."""
from pathlib import Path
from collections import Counter
import json
import numpy as np
from orbit_saturation import sha
from independent_rank import rank_mod2,rank_mod3

def profile(m,p,precision,rank):
    modulus=p**precision
    if modulus**2+modulus>=2**63:raise OverflowError("modulus")
    a=np.array(m,dtype=np.int64)%modulus
    v=0;out=[]
    while len(out)<rank:
        if modulus==1:raise ValueError("precision insufficient")
        nz=np.argwhere(a%p!=0)
        if not len(nz):
            a//=p;modulus//=p;v+=1;continue
        i,j=map(int,nz[0])
        if i:a[[0,i],:]=a[[i,0],:]
        if j:a[:,[0,j]]=a[:,[j,0]]
        row=(a[0,1:]*pow(int(a[0,0]),-1,modulus))%modulus
        a=(a[1:,1:]-np.outer(a[1:,0],row))%modulus
        out.append(v)
    if np.any(a):raise ValueError("unexpected additional pivot modulo p^precision")
    return {"prime":p,"precision":precision,"valuation_counts":dict(sorted(Counter(out).items())),"index_valuation":sum(out),"rank_mod_p":out.count(0)}

if __name__=="__main__":
    import sys
    m=np.load(sys.argv[1],allow_pickle=False);c=json.loads(Path(sys.argv[2]).read_bytes())
    if sha(m)!=c["enlarged_matrix_sha256"]:raise ValueError("hash mismatch")
    r2=rank_mod2(m);r3=rank_mod3(m)
    if (r2,r3)!=(1752,c["closed_rank"]):raise ValueError("rank mismatch")
    r=profile(m,3,5,1752)
    if r["rank_mod_p"]!=r3:raise ValueError("rank mismatch")
    out={"schema":"wst-hodge-contact-lattice-profile/v1","matrix_sha256":sha(m),"matrix_shape":list(m.shape),"rank_mod2":r2,"rank_mod3":r3,"profile":r,"scope":"finite generated lattice, conditional on ambient integral comparison"}
    Path(sys.argv[3]).write_text(json.dumps(out,indent=2,sort_keys=True)+"\n");print(out)
