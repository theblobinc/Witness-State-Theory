# Run 749b: SAME-ID recovery re-query of run 749 ids (rc2 job-create-unconfirmed = UNKNOWN). No new ids.
import subprocess, json, hashlib
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
st=open(LAB+"/STATE.md","rb").read()
out["state_size"]=len(st); out["state_sha256"]=hashlib.sha256(st).hexdigest()
out["run748_count"]=st.count(b"Run 748"); out["run749_count"]=st.count(b"Run 749")
def dispatch(name, path, inv):
    script=open(path).read()
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    d={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-500:]}
    open(LAB+"/staging749/resultb_"+name+".json","w").write(json.dumps(d))
    return name, d
jobs=[("prefix43",LAB+"/staging749/prefix43.py",hashlib.sha256(b"collatz749-prefix43").hexdigest()[:32]),
      ("step21",LAB+"/staging749/step21.py",hashlib.sha256(b"collatz749-step21").hexdigest()[:32]),
      ("sgr749",LAB+"/staging749/sgr749.py",hashlib.sha256(b"collatz749-sgr-margin").hexdigest()[:32])]
with ThreadPoolExecutor(max_workers=3) as ex:
    futs=[ex.submit(dispatch,n,p,i) for n,p,i in jobs]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
open(LAB+"/staging749/staging749b_results.json","w").write(json.dumps(out))
print("done")
