"""Conditional mod-3 arithmetic of the Shioda product transfer."""
from collections import deque
from pathlib import Path
import json
import numpy as np
from shioda_surface import lattice,push,AFF5
from orbit_saturation import Rank,sha
from orbit_closure import Action,G
from independent_rank import rank_mod3

def run(known,cert):
    if sha(known)!=cert["enlarged_matrix_sha256"]:raise ValueError("known matrix mismatch")
    rank=Rank(3,3125)
    for row in known:rank.add(row[:-1])
    initial=rank.rank+1
    if initial!=1707:raise ValueError("rank baseline")
    m,meta=lattice();a=Action();out=[];added=[];tested=0
    for i in range(len(m)):
        for j in range(len(m)):
            full=push(m[i],m[j]);tested+=1
            v=full[AFF5].ravel()
            if not np.array_equal(a.extend(v),full.ravel()):raise ValueError("primitive extension")
            if not rank.add(v):continue
            before=rank.rank
            words=[[]];extra=[v];q=deque([(v,[])])
            while q:
                r,word=q.popleft();ext=a.extend(r)
                for k,gen in enumerate(G):
                    z=a.apply(ext,gen)
                    if rank.add(z):
                        w=word+[k];q.append((z,w));extra.append(z);words.append(w)
            added.extend(extra)
            out.append({"left":i,"right":j,"row_sha256":sha(v),"rank_before":before,"rank_after":rank.rank+1,"orbit_rank_gain":len(extra),"words":words})
            print({k:v for k,v in out[-1].items() if k!="words"},flush=True)
            if rank.rank+1==1752:break
        if rank.rank+1==1752:break
    if rank_mod3(np.vstack([known[:,:-1],*added]))+1!=rank.rank+1:raise ValueError("independent replay")
    return {"schema":"wst-hodge-shioda-candidate-transfer/v1","known_matrix_sha256":sha(known),"surface_lattice":meta,"initial_rank":initial,"rank_after":rank.rank+1,"pairs_tested":tested,"representatives":out,"scope":"conditional on the transfer comparison and integral surface/ambient identification; arithmetic only"}
if __name__=="__main__":
    import sys
    r=run(np.load(sys.argv[1],allow_pickle=False),json.loads(Path(sys.argv[2]).read_bytes()))
    Path(sys.argv[3]).write_text(json.dumps(r,indent=2,sort_keys=True)+"\n")
    print("RESULT",r["rank_after"],r["pairs_tested"],flush=True)
