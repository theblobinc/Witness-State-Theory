"""Count exact signed-input equivalence classes per tame character block.

A single kernel proof for literally identical lists and character is enough;
aliases still require actual geometric source binding, not just a hash.
"""
from pathlib import Path
from itertools import product
import hashlib,json,subprocess
from collections import Counter
import numpy as np
from bind_signed_profiles import independent_rows,P6,AI,sha
from export_tame_projection_shards import pilot_positions

def run(w,js,geo,tame):
    prof=json.loads(subprocess.check_output(["node",str(js),str(w/"divisor-equation-target.json")]))
    full,plane,_,_=independent_rows(w,prof,geo)
    if sha(np.column_stack((full[:,AI],plane)))!=tame["raw_matrix_sha256"]:raise ValueError("source")
    out={}
    for p in (2,3):
        q=6//p;ts=np.array(list(product(range(q),repeat=5)),dtype=np.int64)
        ws=np.array(list(product(range(p),repeat=5)),dtype=np.int64)
        rec=[]
        for bi,c in enumerate(tame["primes"][str(p)]["components"]):
            ix=((q*ws[c["columns"],None,:]+p*ts[None,:,:])%6)@P6
            r=full[np.asarray(c["rows"])[:,None,None],ix[None,:,:]]
            by={}
            for i,j in product(range(len(c["rows"])),repeat=2):
                key=tuple(map(int,r[i,j])) # actual signed list, not mod p or hash
                by.setdefault(key,[]).append((i,j))
            sizes=Counter(map(len,by.values()));pilot=pilot_positions(p,bi)
            covered=sum(len(v) for v in by.values() if set(v)&pilot)
            new_classes=sum(not (set(v)&pilot) for v in by.values())
            rec.append({"block":bi,"character":c["character"],"entries":int(r.shape[0]*r.shape[1]),
              "exact_classes":len(by),"classes_requiring_new_proof":new_classes,"entries_covered_by_pilot_patterns":covered,
              "multiplicity_histogram":dict(sizes)})
        out[str(p)]={k:sum(x[k] for x in rec) for k in ("entries","exact_classes","classes_requiring_new_proof","entries_covered_by_pilot_patterns")}
        out[str(p)]["blocks"]=rec
    return {"schema":"wst-hodge-tame-input-exact-dedup/v1","source_sha256":sha(full),"primes":out,"scope":"Exact signed-list equality within each character block; counts only, no Lean alias qualification inferred."}
if __name__=="__main__":
    import sys
    w,js,geo,tame,out=map(Path,sys.argv[1:])
    r=run(w,js,json.loads(geo.read_bytes()),json.loads(tame.read_bytes()));out.write_text(json.dumps(r,sort_keys=True,separators=(",",":"))+"\n")
    print({p:{k:v for k,v in d.items() if k!="blocks"} for p,d in r["primes"].items()})
