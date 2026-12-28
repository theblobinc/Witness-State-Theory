"""Re-run stable-chain search at every integer lift under a declared level cap."""
from pathlib import Path
import argparse,json
from fermat_stable_rescue import chain_rescue
from verify_fermat_stable_rescue import verify


def run(receipts,max_level,max_depth,max_nodes):
    open_records={}
    for path in receipts:
        for d in json.loads(Path(path).read_text())["degrees"]:
            for o in d["orbits"]:
                if o["rescue"] is None:
                    key=d["degree"],tuple(o["representative"])
                    n=o["labelled_count"]
                    if key in open_records:assert open_records[key]==n
                    open_records[key]=n
    rows=[]
    for (m,a),n in sorted(open_records.items()):
        checks=[];found=None
        for k in range(1,max_level//m+1):
            M=m*k;b=tuple(k*x for x in a)
            w=chain_rescue(b,M,max_depth=max_depth,max_nodes=max_nodes)
            checks.append({"level":M,"found":w is not None})
            if w:
                w["lift"]=k
                found=w
                break
        rows.append({"degree":m,"representative":a,"labelled_count":n,
                     "checks":checks,"rescue":found})
    # Reuse independent literal checker on any positive paths.
    for row in rows:
        d={"degree":row["degree"],"hodge":row["labelled_count"],
           "baseline":{"unresolved":row["labelled_count"]},
           "orbits":[{k:row[k] for k in ("representative","labelled_count","rescue")}],
           "residual":0 if row["rescue"] else row["labelled_count"]}
        verify(json.loads(json.dumps({"degrees":[d]})))
    return rows


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("receipts",nargs="+")
    p.add_argument("--max-level",type=int,default=600)
    p.add_argument("--max-depth",type=int,default=8)
    p.add_argument("--max-nodes",type=int,default=10000)
    a=p.parse_args()
    if min(a.max_level,a.max_depth,a.max_nodes)<1:p.error("positive limits required")
    print(json.dumps(run(a.receipts,a.max_level,a.max_depth,a.max_nodes),sort_keys=True,separators=(",",":")))
