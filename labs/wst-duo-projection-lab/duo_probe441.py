#!/usr/bin/env python3
import json, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R={}
for name in ["step440_381_fail.txt","step440_359_fail.txt"]:
    p=LAB/"results"/name
    R[name]=p.read_text()[:3500] if p.exists() else "MISSING"
for n in (351,359,381,369,372,375,378):
    h=sorted((LAB/"lean").glob(f"step{n}_*.lean"))
    if not h: R[str(n)]="MISSING"; continue
    txt=h[0].read_text()
    if txt.lstrip().startswith("/*"):
        e=txt.find("*/")
        if e>=0: txt=txt[e+2:]
    R[str(n)]=txt[:3500]
    R[str(n)+"_len"]=len(txt)
(LAB/"results/step441_diag.json").write_text(json.dumps(R,indent=1))
print(json.dumps({k:(len(v) if isinstance(v,str) else v) for k,v in R.items()}))
