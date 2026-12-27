import subprocess, json, hashlib, os, glob
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
st=open(LAB+"/STATE.md","rb").read()
out["state_size"]=len(st); out["state_sha256"]=hashlib.sha256(st).hexdigest()
out["run733_count"]=st.count(b"Run 733"); out["run734_count"]=st.count(b"Run 734")
ci="/datastore2/xavi-wg/math/Witness-State-Theory/corpus-index"
out["corpus_index_ls"]=subprocess.run(["ls",ci],capture_output=True,text=True,timeout=60).stdout[:800] if os.path.isdir(ci) else "ABSENT:"+ci
recs=sorted(glob.glob(os.path.expanduser("~/.local/state/wst-fleet/receipts/*80fee752*")))
out["lean_receipt_files"]=recs
lean={}
for rp in recs:
    try:
        d=json.load(open(rp)); lean[os.path.basename(rp)]={k:d.get(k) for k in ("node","exit_code","status","job","log_sha256")}
    except Exception as e:
        lean[os.path.basename(rp)]={"err":str(e)}
out["lean_reconcile"]=lean
def dispatch(name, path, family, argv0):
    script=open(path).read()
    inv=hashlib.sha256(("collatz734-"+name).encode()).hexdigest()[:32]
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","600","--json",family,argv0,"-c",script],capture_output=True,text=True,timeout=580)
    return name, {"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-800:]}
with ThreadPoolExecutor(max_workers=3) as ex:
    futs=[ex.submit(dispatch,"prefix33",LAB+"/staging734/prefix33.py","python","python3"),
          ex.submit(dispatch,"step11",LAB+"/staging734/step11.py","python","python3"),
          ex.submit(dispatch,"p2stab",LAB+"/staging734/p2stab.py","python","python3")]
    for f in futs:
        n,res=f.result(); out[n]=res
open(LAB+"/staging734/staging734_results.json","w").write(json.dumps(out))
print("done")
