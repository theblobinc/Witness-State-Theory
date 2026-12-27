import json, os, re, hashlib, subprocess
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
out = {}
tree = []
for root, dirs, files in os.walk(LAB):
    dirs[:] = [d for d in dirs if d not in ("__pycache__", ".git")]
    rel = os.path.relpath(root, LAB)
    for f in files:
        p = os.path.join(rel, f) if rel != "." else f
        tree.append(p)
out["tree"] = sorted(tree)
st = open(LAB + "/STATE.md").read()
out["state_bytes"] = len(st)
out["state_tail"] = st[-2600:]
rm = open(LAB + "/ROADMAP.md").read()
out["roadmap"] = rm[:5200]
# lean definitions of interest
src = open(LAB + "/lean/CollatzWitness.lean").read()
out["lean_sha16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
defs = []
for i, l in enumerate(src.splitlines()):
    if re.match(r"\s*(def|inductive|structure|abbrev)\s+", l) or "ChainTo" in l and ("theorem" in l or "def" in l):
        defs.append("%d:%s" % (i + 1, l.strip()[:130]))
out["lean_defs"] = defs[:60]
# python src signatures
for fn in sorted(os.listdir(LAB + "/src")):
    if fn.endswith(".py"):
        txt = open(LAB + "/src/" + fn).read()
        sigs = [l.strip()[:120] for l in txt.splitlines() if re.match(r"(def|class)\s+", l)]
        out["src_" + fn] = {"bytes": len(txt), "sigs": sigs[:40]}
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip()
out["du_math"] = du
print(json.dumps(out))
