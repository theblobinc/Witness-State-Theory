import subprocess, json, hashlib, os
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
st=open(LAB+"/STATE.md","rb").read()
out["state_size"]=len(st); out["state_sha256"]=hashlib.sha256(st).hexdigest()
out["run731_count"]=st.count(b"Run 731")
ci="/datastore2/xavi-wg/math/Witness-State-Theory/corpus-index"
out["corpus_index_ls"]=subprocess.run(["ls",ci],capture_output=True,text=True,timeout=60).stdout[:800] if os.path.isdir(ci) else "ABSENT:"+ci
def dispatch(name, path, family, argv0):
    script=open(path).read()
    inv=hashlib.sha256(("collatz732b-"+name).encode()).hexdigest()[:32]
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","600","--json",family,argv0,"-c",script],capture_output=True,text=True,timeout=580)
    return name, {"inv":inv,"rc":r.returncode,"stdout":r.stdout[-3000:],"stderr":r.stderr[-800:]}
with ThreadPoolExecutor(max_workers=3) as ex:
    futs=[ex.submit(dispatch,"prefix31",LAB+"/staging732/prefix31.py","python","python3"),
          ex.submit(dispatch,"step9",LAB+"/staging732/step9.py","python","python3"),
          ex.submit(dispatch,"hdualwide",LAB+"/staging732/hdual_wide.py","python","python3")]
    for f in futs:
        n,res=f.result(); out[n]=res
inv=hashlib.sha256(b"collatz732b-leansmoke").hexdigest()[:32]
r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","600","--json","lean","lean","--version"],capture_output=True,text=True,timeout=580)
out["leansmoke"]={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-1500:],"stderr":r.stderr[-800:]}
open(LAB+"/staging732/staging732_fresh_results.json","w").write(json.dumps(out))
print("done")
