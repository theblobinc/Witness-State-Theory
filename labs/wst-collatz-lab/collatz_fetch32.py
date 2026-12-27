import json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
lines=src.splitlines()
print("TOTAL_LINES",len(lines),"BYTES",len(src))
import hashlib
print("SHA16",hashlib.sha256(src.encode()).hexdigest()[:16])
for i,l in enumerate(lines):
    if "027" in l or "028" in l or "029" in l or "030" in l:
        print(i+1,l[:120])
print("---TAIL---")
for i,l in enumerate(lines[-15:]):
    print(len(lines)-14+i,l)
st=open(LAB+"/STATE.md").read()
print("STATE_BYTES",len(st))
print(st[-1800:])
