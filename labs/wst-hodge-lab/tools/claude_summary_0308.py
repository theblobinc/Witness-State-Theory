
import os, json, time
base="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab"
out={}
res={}
rd=os.path.join(base,"results")
for f in sorted(os.listdir(rd)):
    p=os.path.join(rd,f); st=os.stat(p)
    res[f]={"size":st.st_size,"mtime":time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime(st.st_mtime))}
out["results"]=res
try:
    g=json.load(open(os.path.join(rd,"geometry-lean-latest.json")))
    out["geometry_modules"]={k:{kk:vv for kk,vv in (v.items() if isinstance(v,dict) else []) if kk in ("status","exit_code")} for k,v in g.get("modules",{}).items()}
    out["geometry_top"]={k:g.get(k) for k in ("schema","timestamp","status","overall_status")}
except Exception as e:
    out["geometry_err"]=str(e)
ci="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/corpus-index"
out["corpus_index_ls"]={f: os.stat(os.path.join(ci,f)).st_size for f in sorted(os.listdir(ci))[:40]} if os.path.isdir(ci) else "missing"
for cand in ["index.lock",".lock","owner.lock","LOCK"]:
    p=os.path.join(ci,cand)
    if os.path.exists(p):
        out.setdefault("locks",{})[cand]={"mtime":time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime(os.stat(p).st_mtime)),"content":open(p).read()[:200]}
# disk
total=0
for root,dirs,files in os.walk("/datastore2/xavi-wg/math"):
    for f in files:
        try: total+=os.path.getsize(os.path.join(root,f))
        except: pass
out["math_bytes"]=total
open(os.path.join(base,"results","claude-run-20261227-0308-summary.json"),"w").write(json.dumps(out,indent=1))
print("done")
