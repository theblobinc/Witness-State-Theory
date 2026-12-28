# Run 752: SAME-ID recovery of run 750 fresh ids (UNKNOWN). Phase 2 only if all rc 0.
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
    open(LAB+"/staging752/result_"+name+".json","w").write(json.dumps(d))
    return name, d
jobs=[("prefix43r",LAB+"/staging749/prefix43.py","f4d3166bcb89a9aea993fbc1994c1aac"),
      ("step21r",LAB+"/staging749/step21.py","96680b3bcdc03b6828db5ff9a837dc9e"),
      ("sgr749r",LAB+"/staging749/sgr749.py","0382d103642ae525ac440a875765e8e1")]
with ThreadPoolExecutor(max_workers=3) as ex:
    futs=[ex.submit(dispatch,n,p,i) for n,p,i in jobs]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
if all(out[k]["rc"]==0 for k in ("prefix43r","step21r","sgr749r")):
    new=[("prefix44",LAB+"/staging752/prefix44.py",hashlib.sha256(b"collatz751-prefix44").hexdigest()[:32]),
         ("step22",LAB+"/staging752/step22.py",hashlib.sha256(b"collatz751-step22").hexdigest()[:32])]
    with ThreadPoolExecutor(max_workers=2) as ex:
        futs=[ex.submit(dispatch,n,p,i) for n,p,i in new]
        for f in futs:
            n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
else:
    out["phase2"]="held: recovery ids not all rc0"
open(LAB+"/staging752/staging752_results.json","w").write(json.dumps(out))
print("done")
