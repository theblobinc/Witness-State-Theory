import subprocess, json, hashlib, os
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
st=open(LAB+"/STATE.md","rb").read()
out["state_size"]=len(st); out["state_sha256"]=hashlib.sha256(st).hexdigest()
out["run742_count"]=st.count(b"Run 742"); out["run743_count"]=st.count(b"Run 743")
try:
    r=subprocess.run(["/usr/bin/python3",LAB+"/staging743/predictive.py"],capture_output=True,text=True,timeout=300)
    out["predictive_rc"]=r.returncode; out["predictive_stdout"]=r.stdout[-3000:]; out["predictive_stderr"]=r.stderr[-300:]
except Exception as e:
    out["predictive_error"]=str(e)[:200]
def dispatch(name, path):
    script=open(path).read()
    inv=hashlib.sha256(("collatz743-"+name).encode()).hexdigest()[:32]
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    d={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-500:]}
    open(LAB+"/staging743/result_"+name+".json","w").write(json.dumps(d))
    return name, d
with ThreadPoolExecutor(max_workers=2) as ex:
    futs=[ex.submit(dispatch,"prefix41",LAB+"/staging743/prefix41.py"),
          ex.submit(dispatch,"step19",LAB+"/staging743/step19.py")]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
open(LAB+"/staging743/staging743_results.json","w").write(json.dumps(out))
print("done")
