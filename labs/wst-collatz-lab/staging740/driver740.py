import subprocess, json, hashlib, os
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
st=open(LAB+"/STATE.md","rb").read()
out["state_size"]=len(st); out["state_sha256"]=hashlib.sha256(st).hexdigest()
out["run739_count"]=st.count(b"Run 739"); out["run740_count"]=st.count(b"Run 740")
def dispatch(name, path):
    script=open(path).read()
    inv=hashlib.sha256(("collatz740-"+name).encode()).hexdigest()[:32]
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    d={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-500:]}
    open(LAB+"/staging740/result_"+name+".json","w").write(json.dumps(d))
    return name, d
with ThreadPoolExecutor(max_workers=3) as ex:
    futs=[ex.submit(dispatch,"prefix38",LAB+"/staging740/prefix38.py"),
          ex.submit(dispatch,"step16",LAB+"/staging740/step16.py"),
          ex.submit(dispatch,"decision",LAB+"/staging740/decision.py")]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
open(LAB+"/staging740/staging740_results.json","w").write(json.dumps(out))
print("done")
