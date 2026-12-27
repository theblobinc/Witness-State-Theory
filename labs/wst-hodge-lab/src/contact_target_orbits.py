"""Greedy symmetry-orbit generators for the missing mod-3 geometric quotient."""
import json,hashlib
from collections import deque
from pathlib import Path
import numpy as np
from orbit_saturation import Rank,sha
from orbit_closure import Action,G

def run(m,known,targetlist,summary):
    if sha(m)!=summary["original_matrix_sha256"] or sha(known)!=summary["closed_family_matrix_sha256"]:
        raise ValueError("matrix hash mismatch")
    if hashlib.sha256(json.dumps(targetlist,separators=(",",":"),sort_keys=True).encode()).hexdigest()!=summary["target_list_sha256"]:raise ValueError("target hash mismatch")
    rank=Rank(3,3125)
    for row in known:rank.add(row[:-1])
    initial=rank.rank+1;a=Action();out=[]
    if initial!=summary["known_family_rank"]:raise ValueError("known span")
    order=sorted(range(len(targetlist)),key=lambda i:(targetlist[i]["primitive_square"],targetlist[i]["term_count"],i))
    for i in order:
        rec=targetlist[i];c=np.zeros(len(m),dtype=np.int64)
        for j,x in rec["numerator_terms"]:c[j]=x
        ix=np.flatnonzero(c);v=np.sum(m[ix]*c[ix,None],axis=0)
        if np.any(v%rec["divisor"]):raise ValueError("period divisibility")
        v=v//rec["divisor"]
        if sha(v)!=rec["period_sha256"]:raise ValueError("period hash")
        before=rank.rank+1
        if not rank.add(v[:-1]):continue
        q=deque([(v[:-1],())]);witnesses=[[]];tested=0
        while q:
            row,word=q.popleft();ext=a.extend(row)
            for k,gen in enumerate(G):
                r=a.apply(ext,gen);tested+=1
                if rank.add(r):
                    newword=word+(k,);q.append((r,newword));witnesses.append(list(newword))
        out.append({"target_index":i,"primitive_square":rec["primitive_square"],"divisor":rec["divisor"],"term_count":rec["term_count"],
                    "rank_before":before,"rank_after":rank.rank+1,"orbit_rank_gain":rank.rank+1-before,"generator_applications":tested,"independent_orbit_words":witnesses})
        print({k:v for k,v in out[-1].items() if k!="independent_orbit_words"},flush=True)
        if rank.rank+1==len(m):break
    if rank.rank+1!=len(m):raise ValueError("orbit targets incomplete")
    return {"schema":"wst-hodge-geometric-orbit-targets/v1","target_list_sha256":summary["target_list_sha256"],
            "closed_family_matrix_sha256":sha(known),"initial_rank":initial,"final_rank":rank.rank+1,
            "representative_count":len(out),"generator_labels":[list(x) for x in G],"representatives":out,
            "scope":"sufficient set of hypothetical geometric realization targets under symmetry, not proof of algebraicity or minimal possible representative count"}

if __name__=="__main__":
    import sys
    m,k=[np.load(x,allow_pickle=False) for x in sys.argv[1:3]]
    t,s=[json.loads(Path(x).read_bytes()) for x in sys.argv[3:5]]
    r=run(m,k,t,s)
    Path(sys.argv[5]).write_text(json.dumps(r,indent=2,sort_keys=True)+"\n")
    print("REPRESENTATIVES",r["representative_count"],flush=True)
