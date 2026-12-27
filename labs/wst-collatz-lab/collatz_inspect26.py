import json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
src = open(LAB + "/lean/CollatzWitness.lean").read()
lines = src.splitlines()
sel = []
for i, l in enumerate(lines):
    s = l.strip()
    if ("theorem" in s or "def " in s) and any(k in s for k in ["ones", "Ones", "cumAOf", "SsumOf", "prefix"]):
        sel.append("%d:%s" % (i+1, s[:130]))
print(json.dumps({"bytes": len(src), "sha16": hashlib.sha256(src.encode()).hexdigest()[:16], "n": len(sel)}))
for x in sel:
    print(x)
