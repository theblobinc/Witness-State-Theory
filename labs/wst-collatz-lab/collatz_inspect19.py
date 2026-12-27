import subprocess, json, hashlib, os
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(os.path.join(LAB,"lean","CollatzWitness.lean")).read()
lines=src.splitlines()
print("lines",len(lines),"bytes",len(src),"sha",hashlib.sha256(src.encode()).hexdigest()[:16])
for i,l in enumerate(lines,1):
    s=l.strip()
    if s.startswith(("theorem","lemma","def ","def\n")) or "prefix_exists" in s or "oddIt" in s.split("--")[0][:40]:
        print(i, s[:150])
print("=== block018 tail ===")
b=open(os.path.join(LAB,"lean","block018.txt")).read()
print(b[-1800:])
print("=== grep Realizes/Chain ===")
for i,l in enumerate(lines,1):
    if any(k in l for k in ("Realiz","Chain","traj")):
        print(i, l.strip()[:150])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.strip()
print("du_math",du)
