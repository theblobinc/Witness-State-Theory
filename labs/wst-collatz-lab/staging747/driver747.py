import subprocess, json, hashlib
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
st=open(LAB+"/STATE.md","rb").read()
out["state_size"]=len(st); out["state_sha256"]=hashlib.sha256(st).hexdigest()
out["run746_count"]=st.count(b"Run 746"); out["run747_count"]=st.count(b"Run 747")
def dispatch(name, path, inv):
    script=open(path).read()
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    d={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-500:]}
    open(LAB+"/staging747/result_"+name+".json","w").write(json.dumps(d))
    return name, d
# Phase 1: same-id RECOVERY (not resubmission) of run-743 blocked ids
rec=[("prefix41",LAB+"/staging743/prefix41.py",hashlib.sha256(b"collatz743-prefix41").hexdigest()[:32]),
     ("step19",LAB+"/staging743/step19.py",hashlib.sha256(b"collatz743-step19").hexdigest()[:32])]
with ThreadPoolExecutor(max_workers=2) as ex:
    futs=[ex.submit(dispatch,n,p,i) for n,p,i in rec]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
# Phase 2: only if both recoveries terminal rc 0, advance frontier with fresh ids
if out.get("prefix41",{}).get("rc")==0 and out.get("step19",{}).get("rc")==0:
    new=[("prefix42",LAB+"/staging747/prefix42.py",hashlib.sha256(b"collatz747-prefix42").hexdigest()[:32]),
         ("step20",LAB+"/staging747/step20.py",hashlib.sha256(b"collatz747-step20").hexdigest()[:32])]
    with ThreadPoolExecutor(max_workers=2) as ex:
        futs=[ex.submit(dispatch,n,p,i) for n,p,i in new]
        for f in futs:
            n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
else:
    out["phase2"]="held: recovery not both rc0"
open(LAB+"/staging747/staging747_results.json","w").write(json.dumps(out))
print("done")
