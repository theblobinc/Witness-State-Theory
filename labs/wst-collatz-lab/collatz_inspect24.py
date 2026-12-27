import subprocess, json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
src = open(LAB + "/lean/CollatzWitness.lean").read()
lines = src.splitlines()
sel = []
for i, l in enumerate(lines):
    if any(k in l for k in ["def ", "theorem ", "lemma "]):
        sel.append("%d: %s" % (i+1, l.strip()[:110]))
st = open(LAB + "/STATE.md").read()
out = {"bytes": len(src), "sha16": hashlib.sha256(src.encode()).hexdigest()[:16], "defs": sel, "state_tail": st[-900:]}
open(LAB + "/data/inspect24.json", "w").write(json.dumps(out, indent=1))
print(json.dumps({"bytes": out["bytes"], "sha16": out["sha16"], "ndefs": len(sel)}))
