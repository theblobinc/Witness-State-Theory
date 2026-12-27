"""Independent replay of every geometric target from integer numerator coordinates."""
import hashlib,json
from pathlib import Path
import numpy as np
from independent_rank import rank_mod3
from orbit_saturation import sha

def verify(m,g,known,summary,targets):
    if (sha(m),sha(g),sha(known))!=(summary["original_matrix_sha256"],summary["gram_sha256"],summary["closed_family_matrix_sha256"]):
        raise ValueError("input hashes")
    if hashlib.sha256(json.dumps(targets,separators=(",",":"),sort_keys=True).encode()).hexdigest()!=summary["target_list_sha256"]:
        raise ValueError("target list digest")
    rows=[]
    for rec in targets:
        d=rec["divisor"]
        if d not in (3,9,27,81):raise ValueError("denominator")
        c=np.zeros(len(m),dtype=np.int64)
        for i,v in rec["numerator_terms"]:
            if not 0<=i<len(m) or not v or c[i]:raise ValueError("terms")
            c[i]=v
        j=np.flatnonzero(c)
        bound=len(j)*int(np.max(np.abs(c)))*int(np.max(np.abs(m)))
        if bound>=2**63:raise OverflowError("period")
        v=np.sum(m[j]*c[j,None],axis=0)
        if np.any(v%d) or int(c@g[:,-1]):raise ValueError("nonintegral or nonprimitive")
        row=v//d
        if sha(row)!=rec["period_sha256"]:raise ValueError("period digest")
        bound=len(j)**2*int(np.max(np.abs(c)))**2*int(np.max(np.abs(g)))
        a=c[j].astype(object) if bound>=2**63 else c[j]
        sq=int(a@g[np.ix_(j,j)]@a)
        if sq!=rec["primitive_square"]*d*d:raise ValueError("norm")
        rows.append(row)
    base=rank_mod3(known);total=rank_mod3(np.vstack([known,*rows]))
    if (base,total,len(rows))!=(1227,1752,525):raise ValueError("rank")
    return {"verified_targets":len(rows),"closed_rank":base,"rank_with_targets":total,"min_primitive_square":min(x["primitive_square"] for x in targets),
            "all_integral_periods":True,"all_primitive_norms_replayed":True,"target_list_sha256":summary["target_list_sha256"]}

if __name__=="__main__":
    import sys
    m,g,k=[np.load(x,allow_pickle=False) for x in sys.argv[1:4]]
    s,t=[json.loads(Path(x).read_bytes()) for x in sys.argv[4:6]]
    receipt=verify(m,g,k,s,t)
    Path(sys.argv[6]).write_text(json.dumps(receipt,indent=2,sort_keys=True)+"\n");print(receipt)
