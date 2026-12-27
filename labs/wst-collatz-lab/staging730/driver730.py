import subprocess, json, hashlib
from concurrent.futures import ThreadPoolExecutor
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
st=open(LAB+"/STATE.md","rb").read()
out["state_size"]=len(st); out["state_sha256"]=hashlib.sha256(st).hexdigest()
out["run729_count"]=st.count(b"Run 729")
help_r=subprocess.run(["/usr/bin/python3",RT,"--help"],capture_output=True,text=True,timeout=60)
out["dispatch_help_tail"]=(help_r.stdout+help_r.stderr)[-1200:]
def dispatch(name, path, family, argv0):
    script=open(path).read()
    inv=hashlib.sha256(("collatz730-"+name).encode()).hexdigest()[:32]
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","600","--json",family,argv0,"-c",script],capture_output=True,text=True,timeout=580)
    return name, {"inv":inv,"rc":r.returncode,"stdout":r.stdout[-2500:],"stderr":r.stderr[-800:]}
with ThreadPoolExecutor(max_workers=2) as ex:
    futs=[ex.submit(dispatch,"prefix29",LAB+"/staging730/prefix29.py","python","python3"),
          ex.submit(dispatch,"step7",LAB+"/staging730/step7.py","python","python3")]
    for f in futs:
        n,res=f.result(); out[n]=res
# lean smoke: only if help mentions lean family
if "lean" in out["dispatch_help_tail"].lower():
    inv=hashlib.sha256(b"collatz730-leansmoke").hexdigest()[:32]
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","600","--json","lean","lean","--version"],capture_output=True,text=True,timeout=580)
    out["leansmoke"]={"inv":inv,"rc":r.returncode,"stdout":r.stdout[-1500:],"stderr":r.stderr[-800:]}
else:
    out["leansmoke"]={"skipped":"lean not in dispatch help"}
open(LAB+"/staging730_results.json","w").write(json.dumps(out))
print("done")
