import csv, json, sys, os, collections, hashlib
LAB="/datastore2/xavi-wg/math/wst-prize-lab"
# find authoritative submission
cands=[LAB+"/results/submission_best.csv", LAB+"/submission_best.csv", LAB+"/results/candidate_gen58p2.csv"]
path=None
for c in cands:
    if os.path.exists(c): path=c; break
if not path:
    # search results dir
    import glob
    for f in sorted(glob.glob(LAB+"/results/*.csv")):
        path=f; break
print("SOURCE", path, flush=True)
rows={}
if path:
    with open(path, newline="") as fh:
        r=csv.DictReader(fh)
        for row in r:
            try: rows[row["id"]]=json.loads(row["program"])
            except Exception: pass
print("PROGRAMS", len(rows), flush=True)
lib=collections.Counter(); by_op=collections.Counter(); win_sizes=collections.Counter(); total_sub=0; examples={}
for pid, prog in rows.items():
    for i,ins in enumerate(prog):
        if isinstance(ins,list) and len(ins)==4: by_op[ins[0]]+=1
    for w in (3,4,5):
        for i in range(0, max(0,len(prog)-w+1)):
            window=tuple(tuple(x) if isinstance(x,list) else x for x in prog[i:i+w])
            # structural signature: ops sequence only (register/value independent)
            sig=tuple(x[0] for x in prog[i:i+w])
            lib[sig]+=1; win_sizes[w]+=1; total_sub+=1
            if sig not in examples: examples[sig]=(pid,i)
out={"source":path,"programs":len(rows),"total_windows":total_sub,"distinct_op_signatures":len(lib),
     "by_op":dict(by_op),"windows_by_size":dict(win_sizes),
     "top_signatures":[{"sig":list(k),"count":v,"example":examples[k]} for k,v in lib.most_common(50)]}
with open(LAB+"/results/run749_subgraph_lib.json","w") as fh: json.dump(out,fh)
# compact summary for ingest
with open(LAB+"/results/run749_subgraph_summary.txt","w") as fh:
    fh.write(f"programs={len(rows)} windows={total_sub} distinct_sigs={len(lib)} by_op={dict(by_op)}\n")
    for k,v in lib.most_common(10): fh.write(f"{v} {','.join(k)} ex={examples[k]}\n")
print(json.dumps({k:out[k] for k in ("programs","total_windows","distinct_op_signatures","by_op")}), flush=True)
print("DONE749_SUBGRAPH", flush=True)
