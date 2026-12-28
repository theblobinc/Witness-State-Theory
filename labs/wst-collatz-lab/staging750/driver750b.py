# Run 750b: burned-id reruns, ONE fresh id per op (originals 854b../2e00../4e39.. retired: Job absent).
import subprocess, json, hashlib
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
def dispatch(name, path, inv):
    script=open(path).read()
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    d={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-500:]}
    open(LAB+"/staging750/resultb_"+name+".json","w").write(json.dumps(d))
    return name, d
jobs=[("prefix43",LAB+"/staging749/prefix43.py",hashlib.sha256(b"collatz750-prefix43r").hexdigest()[:32]),
      ("step21",LAB+"/staging749/step21.py",hashlib.sha256(b"collatz750-step21r").hexdigest()[:32]),
      ("sgr749",LAB+"/staging749/sgr749.py",hashlib.sha256(b"collatz750-sgr749r").hexdigest()[:32])]
with ThreadPoolExecutor(max_workers=3) as ex:
    futs=[ex.submit(dispatch,n,p,i) for n,p,i in jobs]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
open(LAB+"/staging750/staging750b_results.json","w").write(json.dumps(out))
print("done")
