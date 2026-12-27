"""Test two alternative geometric seeds against the full three-family mod-3 closure."""
import json,hashlib
from pathlib import Path
from collections import deque
import numpy as np
import translate_basis as tb
from orbit_saturation import Rank,Orbit,sha,DEGREES
from orbit_closure import Action,G,descriptor_after,t_of
import contact_conic_cycles as new

def run(basis,matfile,closurefile,outfile,matout):
    raw=Path(basis).read_bytes();cert=json.loads(raw);m=np.load(matfile,allow_pickle=False)
    old=json.loads(Path(closurefile).read_bytes())
    if not old["complete_modp_orbit_closure"] or old["prime"]!=3 or old["enlarged_matrix_sha256"]!=sha(m) or old["basis_sha256"]!=hashlib.sha256(raw).hexdigest():
        raise ValueError("old closure witness mismatch")
    o=Orbit(cert);a=Action();rank=Rank(3,3125)
    for r in m:rank.add(r[:-1])
    if rank.rank+1!=old["closed_rank"]:raise ValueError("old closure rank")
    initial=rank.rank+1;extra=[];added=[];results=[];checks=0
    for k,d in zip(new.KINDS,new.DEG):
        DEGREES[k]=d;o.polys[k]=new.residue(k)
        perm=tuple(range(6));g=(0,)*5
        desc=(k,perm,g);t=t_of(g);r=o.row(o.base(k,perm),t)
        q=deque();before=rank.rank+1
        add=rank.add(r[:-1])
        def record(desc,row):
            k,perm,g=desc
            added.append({"family":k,"permutation":list(perm),"translate_index":t_of(g),"row_sha256":sha(row)})
            extra.append(row);q.append((desc,row[:-1]))
        if add:record(desc,r)
        ext=a.extend(r[:-1])
        for gen in G:
            k2,perm2,g2=descriptor_after(desc,gen)
            actual=o.row(o.base(k2,perm2),t_of(g2))
            if not np.array_equal(actual[:-1],a.apply(ext,gen)):raise ValueError("new family action mismatch")
            checks+=1
        tested=0
        while q:
            dsc,row=q.popleft();ext=a.extend(row)
            for gen in G:
                w=a.apply(ext,gen);tested+=1
                if rank.add(w):
                    d2=descriptor_after(dsc,gen);k2,p2,g2=d2;direct=o.row(o.base(k2,p2),t_of(g2))
                    if not np.array_equal(w,direct[:-1]):raise ValueError("direct new family mismatch")
                    record(d2,direct)
        rr={"family":k,"degree":d,"rank_before":before,"rank_after":rank.rank+1,"orbit_generator_applications":tested,"seed_support":len(o.polys[k])}
        results.append(rr);print(rr,flush=True)
    full=np.vstack([m,*extra]) if extra else m
    np.save(matout,full,allow_pickle=False)
    result={"schema":"wst-hodge-contact-conic-family-search/v1","basis_sha256":hashlib.sha256(raw).hexdigest(),"matrix_sha256":sha(m),"enlarged_matrix_sha256":sha(full),"initial_rank":initial,"closed_rank":rank.rank+1,"target_rank":1752,"families":results,"generator_controls":checks,"added_cycles":added,"scope":"ten complete-intersection seed families, full mod-3 symmetry span, conditional on residue comparison and regular sequence argument"}
    Path(outfile).write_text(json.dumps(result,sort_keys=True,indent=2)+"\n")
if __name__=="__main__":
    import sys
    run(*sys.argv[1:])
