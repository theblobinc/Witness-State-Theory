"""Replay the explicit orbit words using independent field rank."""
import json,hashlib
from pathlib import Path
import numpy as np
from orbit_closure import Action,G
from independent_rank import rank_mod3
from orbit_saturation import sha

def verify(m,known,targets,cert):
    if sha(known)!=cert["closed_family_matrix_sha256"] or hashlib.sha256(json.dumps(targets,separators=(",",":"),sort_keys=True).encode()).hexdigest()!=cert["target_list_sha256"]:
        raise ValueError("source mismatch")
    a=Action();rows=[row[:-1] for row in known];reports=[]
    for rec in cert["representatives"]:
        t=targets[rec["target_index"]];c=np.zeros(len(m),dtype=np.int64)
        for j,v in t["numerator_terms"]:c[j]=v
        idx=np.flatnonzero(c);v=np.sum(m[idx]*c[idx,None],axis=0)
        if np.any(v%t["divisor"]) or sha(v//t["divisor"])!=t["period_sha256"]:raise ValueError("target replay")
        r=(v[:-1]//t["divisor"])%3
        for word in rec["independent_orbit_words"]:
            q=r
            for k in word:q=a.apply(a.extend(q),G[k])%3
            rows.append(q)
        rank=rank_mod3(np.array(rows))+1
        if rank!=rec["rank_after"]:raise ValueError("orbit replay rank")
        reports.append({"target_index":rec["target_index"],"rank_after":rank,"words":len(rec["independent_orbit_words"])})
    if rank!=1752:raise ValueError("full rank")
    return {"rank_after":rank,"representatives":reports,"orbit_words_verified":sum(r["words"] for r in reports)}
if __name__=="__main__":
    import sys
    m,k=[np.load(x,allow_pickle=False) for x in sys.argv[1:3]]
    t,c=[json.loads(Path(x).read_bytes()) for x in sys.argv[3:5]]
    r=verify(m,k,t,c)
    Path(sys.argv[5]).write_text(json.dumps(r,indent=2,sort_keys=True)+"\n");print(r)
