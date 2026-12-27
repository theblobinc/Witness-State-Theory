import os, json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
st=open(os.path.join(LAB,"STATE.md")).read()
print("STATE LEN %d HEAD085 %s TAIL085 %s"%(len(st),"085 amortized" in st[:3000],"Lean 085 receipt" in st[-6000:]))
for f in ("data/lean_085_summary.json","data/collatz_amortized_085_summary.json","lean/Work085.lean","lean/Check085.lean","lean/block085.txt"):
    p=os.path.join(LAB,f)
    print(f,"exists",os.path.exists(p), "size", os.path.getsize(p) if os.path.exists(p) else None)
    if os.path.exists(p) and f.endswith(".json"):
        print(open(p).read()[:1200])
cw=os.path.join(LAB,"lean","CollatzWitness.lean")
data=open(cw,"rb").read()
print("CW sha",hashlib.sha256(data).hexdigest(),"bytes",len(data),"has085",b"amortized_package085" in data)
import subprocess
print(subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.strip())
