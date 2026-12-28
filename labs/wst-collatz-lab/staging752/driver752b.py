# Run 752b (main-chat execution, flagged by run 752 worker after tooling refusal):
# burned-id reruns, ONE fresh id per op. Burned: f4d3166b../96680b3b../0382d103..
# (run 752 attempt 3: dispatcher "prior job identity exists but Job is absent" for all
# three + submitted-only receipts + no logs = burned-id exception, run 750 precedent).
# Phase 2 (prefix44/step22) fires only if all three reruns return rc 0, under the
# ORIGINAL held phase-2 ids from driver752 (never dispatched, no receipts exist).
import subprocess, json, hashlib
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
def dispatch(name, path, inv):
    script=open(path).read()
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    d={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-500:]}
    open(LAB+"/staging752/resultb_"+name+".json","w").write(json.dumps(d))
    return name, d
jobs=[("prefix43",LAB+"/staging749/prefix43.py",hashlib.sha256(b"collatz752-prefix43r2").hexdigest()[:32]),
      ("step21",LAB+"/staging749/step21.py",hashlib.sha256(b"collatz752-step21r2").hexdigest()[:32]),
      ("sgr749",LAB+"/staging749/sgr749.py",hashlib.sha256(b"collatz752-sgr749r2").hexdigest()[:32])]
with ThreadPoolExecutor(max_workers=3) as ex:
    futs=[ex.submit(dispatch,n,p,i) for n,p,i in jobs]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
if all(out[k]["rc"]==0 for k in ("prefix43","step21","sgr749")):
    new=[("prefix44",LAB+"/staging752/prefix44.py",hashlib.sha256(b"collatz751-prefix44").hexdigest()[:32]),
         ("step22",LAB+"/staging752/step22.py",hashlib.sha256(b"collatz751-step22").hexdigest()[:32])]
    with ThreadPoolExecutor(max_workers=2) as ex:
        futs=[ex.submit(dispatch,n,p,i) for n,p,i in new]
        for f in futs:
            n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
else:
    out["phase2"]="held: rerun ids not all rc0"
open(LAB+"/staging752/staging752b_results.json","w").write(json.dumps(out))
print("done")
