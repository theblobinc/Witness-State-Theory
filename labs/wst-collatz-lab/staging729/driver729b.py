import subprocess, json, hashlib
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out={}
jobs=[("prefix28", LAB+"/staging725/prefix28.py", "03f03f3cc9e094ac451cea3d66278280"),
      ("step6", LAB+"/staging725/step6.py", "8c67f70d65020ff19f77fc43151260ae")]
for name, path, old in jobs:
    script=open(path).read()
    inv=hashlib.sha256(("collatz729-redrive-"+name).encode()).hexdigest()[:32]
    r=subprocess.run(["/usr/bin/python3",RT,"--target","vm1","--invocation-id",inv,"--deadline","600","--json","python","python3","-c",script],capture_output=True,text=True,timeout=580)
    out[name]={"old_inv":old,"new_inv":inv,"rc":r.returncode,"stdout":r.stdout[-2500:],"stderr":r.stderr[-800:]}
open(LAB+"/staging729_results_b.json","w").write(json.dumps(out))
print("done")
