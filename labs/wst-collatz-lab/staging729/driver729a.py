import subprocess, json, hashlib, os
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
# verify stuck jobs absent from k3s
k=subprocess.run(["kubectl","-n","wst-fleet","get","jobs","--no-headers"],capture_output=True,text=True,timeout=60)
out["jobs_rc"]=k.returncode
names=[l.split()[0] for l in k.stdout.splitlines() if l.strip()]
out["jobs_count"]=len(names)
out["stuck_present"]={p:any(p in n for n in names) for p in ["91f519428eb32a11ed0b","2a078d9ffb620c4aea75","03f03f3cc9e094ac451ce","8c67f70d65020ff19f77f"]}
out["du"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip()
jobs=[("prefix27", LAB+"/staging724/prefix27.py", "91f519428eb32a11ed0b81bf8aa61d0c"),
      ("tworegime", LAB+"/staging724/tworegime.py", "2a078d9ffb620c4aea756a30e6331015")]
for name, path, old in jobs:
    script=open(path).read()
    inv=hashlib.sha256(("collatz729-redrive-"+name).encode()).hexdigest()[:32]
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","600","--json","python","python3","-c",script],capture_output=True,text=True,timeout=580)
    out[name]={"old_inv":old,"new_inv":inv,"rc":r.returncode,"stdout":r.stdout[-2500:],"stderr":r.stderr[-800:]}
open(LAB+"/staging729_results_a.json","w").write(json.dumps(out))
print("done")
