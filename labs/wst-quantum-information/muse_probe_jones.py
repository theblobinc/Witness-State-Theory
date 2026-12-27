#!/usr/bin/env python3
import os, re, subprocess
ROOT="/datastore2/xavi-wg/math/wst-quantum-information"
hits=[]
for d in ["wsqit","verification"]:
    for fn in sorted(os.listdir(os.path.join(ROOT,d))):
        if not fn.endswith(".py") or "backup" in fn: continue
        p=os.path.join(ROOT,d,fn)
        try: txt=open(p, errors="ignore").read()
        except: continue
        if re.search(r"cyclotom|_phi_poly|zeta_", txt, re.I):
            hits.append(f"{d}/{fn}")
print("cyclotomic_hits:", ",".join(hits) if hits else "NONE")
for rel in ["wsqit/jones_polynomial.py","verification/verify_jones_polynomial.py","formal/JonesPolynomial.lean","manuscript/jones-polynomial.md"]:
    print("exists", rel, os.path.exists(os.path.join(ROOT,rel)))
print("load:", open("/proc/loadavg").read().strip())
tot=0
for dp,dn,fn in os.walk("/datastore2/xavi-wg/math"):
    for f in fn:
        try: tot+=os.path.getsize(os.path.join(dp,f))
        except: pass
print("math_bytes:", tot)
for d in ["wsqit","verification","formal","manuscript","evidence"]:
    print("count", d, len(os.listdir(os.path.join(ROOT,d))))
