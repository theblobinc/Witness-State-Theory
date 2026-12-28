import subprocess, json, hashlib
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
def dispatch(name, path, inv):
    script=open(path).read()
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    d={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-500:]}
    open(LAB+"/staging748/result_"+name+".json","w").write(json.dumps(d))
    return name, d
# Run 748: SAME-ID recovery only of run 747's fresh rerun ids (UNKNOWN outcomes).
# Never mint new ids for these operations.
jobs=[("prefix41r",LAB+"/staging743/prefix41.py","c7e6d48bb329c5e37519323436c80d72"),
      ("step19r",LAB+"/staging743/step19.py","98d33958f7d10bec2ab95c51c5435ed4")]
with ThreadPoolExecutor(max_workers=2) as ex:
    futs=[ex.submit(dispatch,n,p,i) for n,p,i in jobs]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
if out.get("prefix41r",{}).get("rc")==0 and out.get("step19r",{}).get("rc")==0:
    new=[("prefix42",LAB+"/staging747/prefix42.py",hashlib.sha256(b"collatz747-prefix42").hexdigest()[:32]),
         ("step20",LAB+"/staging747/step20.py",hashlib.sha256(b"collatz747-step20").hexdigest()[:32])]
    with ThreadPoolExecutor(max_workers=2) as ex:
        futs=[ex.submit(dispatch,n,p,i) for n,p,i in new]
        for f in futs:
            n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
else:
    out["phase2"]="held: recovery ids not both rc0"
open(LAB+"/staging748/staging748_results.json","w").write(json.dumps(out))
print("done")
