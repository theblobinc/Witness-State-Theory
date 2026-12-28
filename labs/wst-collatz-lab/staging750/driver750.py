# Run 750: SAME-ID recovery attempt 3 of run 749 ids. No new ids minted.
import subprocess, json, hashlib
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
import os
os.makedirs(LAB+"/staging750", exist_ok=True)
out={}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
st=open(LAB+"/STATE.md","rb").read()
out["state_size"]=len(st); out["state_sha256"]=hashlib.sha256(st).hexdigest()
out["run749_count"]=st.count(b"Run 749"); out["run750_count"]=st.count(b"Run 750")
def dispatch(name, path, inv):
    script=open(path).read()
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","900","--json","python","python3","-c",script],capture_output=True,text=True,timeout=880)
    d={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3500:],"stderr":r.stderr[-500:]}
    open(LAB+"/staging750/result_"+name+".json","w").write(json.dumps(d))
    return name, d
jobs=[("prefix43",LAB+"/staging749/prefix43.py","854b352febdfb84cc27fb77cf0cc072f"),
      ("step21",LAB+"/staging749/step21.py","2e0086ad91501a9a13c8ce26b6712258"),
      ("sgr749",LAB+"/staging749/sgr749.py","4e39e3070c154819aab07e8e3a33aaa2")]
with ThreadPoolExecutor(max_workers=3) as ex:
    futs=[ex.submit(dispatch,n,p,i) for n,p,i in jobs]
    for f in futs:
        n,res=f.result(); out[n]={"inv":res["inv"],"rc":res["rc"]}
open(LAB+"/staging750/staging750_results.json","w").write(json.dumps(out))
print("done")
