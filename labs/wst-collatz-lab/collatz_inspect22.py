import os, json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
out={}
out["tree"]=[]
for root,dirs,files in os.walk(LAB):
    dirs[:]=[d for d in dirs if d not in ("__pycache__",)]
    for f in files:
        p=os.path.join(root,f); out["tree"].append("%s %d"%(p.replace(LAB,""), os.path.getsize(p)))
    if root.count("/")>6: dirs[:]=[]
def head(p,n=80):
    try: return open(p).read().splitlines()[:n]
    except Exception as e: return ["ERR %s"%e]
out["witness_head"]=head(LAB+"/src/collatz_witness.py",120)
out["realiz_head"]=head(LAB+"/src/realizability.py",120)
st=open(LAB+"/STATE.md").read(); out["state_tail"]=st[-1500:]
out["roadmap"]=open(LAB+"/ROADMAP.md").read()[:3000]
open(LAB+"/data/inspect22.json","w").write(json.dumps(out,indent=1))
print(json.dumps({"tree_n":len(out["tree"]),"state_len":len(st)}))
