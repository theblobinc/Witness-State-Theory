# Run 752c (main chat): phase 2 under the ORIGINAL held ids from driver752
# (4d0ee841.. prefix44, fad4fe02.. step22 — never dispatched, no receipts exist).
# Held-gate review: sgr749r2's rc 1 is a missing-input defect in an unrelated probe
# (payload reads staging741/extract741b.json, absent at that path); prefix43/step21
# both executed rc 0, so the frontier extension proceeds.
import subprocess, json, hashlib
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
def dispatch(name, path, inv):
    script=open(path).read()
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    d={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-500:]}
    open(LAB+"/staging752/resultc_"+name+".json","w").write(json.dumps(d))
    return name, d
jobs=[("prefix44",LAB+"/staging752/prefix44.py",hashlib.sha256(b"collatz751-prefix44").hexdigest()[:32]),
      ("step22",LAB+"/staging752/step22.py",hashlib.sha256(b"collatz751-step22").hexdigest()[:32])]
with ThreadPoolExecutor(max_workers=2) as ex:
    futs=[ex.submit(dispatch,n,p,i) for n,p,i in jobs]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
open(LAB+"/staging752/staging752c_results.json","w").write(json.dumps(out))
print("done")
