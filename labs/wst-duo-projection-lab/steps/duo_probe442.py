#!/usr/bin/env python3
import json, pathlib, re
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R={}
errs=(LAB/"results/step441_errors.txt").read_text() if (LAB/"results/step441_errors.txt").exists() else ""
R["errors_all"]=errs[:12000]
for n in (378,375,369,372):
    h=sorted((LAB/"lean").glob(f"step{n}_*.lean"))
    if not h: R[str(n)]="MISSING"; continue
    txt=h[0].read_text()
    if txt.lstrip().startswith("/*"):
        e=txt.find("*/")
        if e>=0: txt=txt[e+2:]
    R[str(n)]=txt
    R[str(n)+"_file"]=h[0].name
(LAB/"results/step442_diag.json").write_text(json.dumps(R,indent=1))
print(json.dumps({k:(len(v) if isinstance(v,str) else v) for k,v in R.items()}))
