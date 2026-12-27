import subprocess, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
out = {}
src = open(LAB + "/lean/CollatzWitness.lean").read()
out["bytes"] = len(src); out["sha16"] = __import__("hashlib").sha256(src.encode()).hexdigest()[:16]
# definitions of interest: lines containing def oddIt/aOf/T and witList
lines = src.splitlines()
sel = []
for i,l in enumerate(lines):
    if any(k in l for k in ["def oddIt","def aOf","def T ","def T:","witList","def cumAOf","theorem T_spec","theorem step_back_to019","ChainTo020","Adm020"]):
        sel.append("%d: %s" % (i+1, l))
out["sel"] = sel[:80]
out["head60"] = lines[:60]
st = open(LAB + "/STATE.md").read()
out["state_tail"] = st[-1200:]
open(LAB + "/data/inspect21.json", "w").write(json.dumps(out, indent=1))
print(json.dumps({"bytes": out["bytes"], "sha16": out["sha16"], "sel": len(sel)}))
