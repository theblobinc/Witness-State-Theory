import subprocess, json, hashlib, os
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
def dispatch(name, path):
    script=open(path).read()
    inv=hashlib.sha256(("collatz736-"+name).encode()).hexdigest()[:32]
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    return name, {"inv":inv,"rc":r.returncode,"stdout":r.stdout[-4000:],"stderr":r.stderr[-800:]}
out={}
with ThreadPoolExecutor(max_workers=3) as ex:
    futs=[ex.submit(dispatch,"prefix35",LAB+"/staging736/prefix35.py"),
          ex.submit(dispatch,"step13",LAB+"/staging736/step13.py"),
          ex.submit(dispatch,"hdualstab",LAB+"/staging736/hdualstab.py")]
    for f in futs:
        n,res=f.result(); out[n]=res
open(LAB+"/staging736/resume736_results.json","w").write(json.dumps(out))
print("done")
