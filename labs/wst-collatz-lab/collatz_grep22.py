import re, json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read().splitlines()
out=[]
for i,l in enumerate(src):
    if re.search(r"Adm020|ChainTo020|def Adm|structure Adm|inductive Adm", l):
        out.append("%d: %s"%(i+1,l.strip()[:200]))
# print definition block around first Adm020 def
for i,l in enumerate(src):
    if "Adm020" in l and ("def " in l or "abbrev" in l):
        out.append("BLOCK %d:"%(i+1)); out += ["%d: %s"%(j+1,src[j]) for j in range(i, min(i+28,len(src)))]; break
open(LAB+"/data/grep22.json","w").write(json.dumps({"lines":out},indent=1))
print(json.dumps({"n":len(out)}))
# also src listing
import os
print([os.path.relpath(os.path.join(r,f),LAB) for r,_,fs in os.walk(LAB+"/src") for f in fs])
