import json, os, re, hashlib, subprocess
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
out = {}
st = open(LAB + "/STATE.md").read()
out["state_tail"] = st[-2400:]
out["roadmap"] = open(LAB + "/ROADMAP.md").read()
src = open(LAB + "/lean/CollatzWitness.lean").read()
out["lean_sha16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
defs = []
for i, l in enumerate(src.splitlines()):
    ls = l.strip()
    if re.match(r"(def|inductive|structure|abbrev)\s+", ls):
        defs.append("%d:%s" % (i + 1, ls[:130]))
out["lean_defs"] = defs
for fn in sorted(os.listdir(LAB + "/src")):
    if fn.endswith(".py"):
        txt = open(LAB + "/src/" + fn).read()
        sigs = [l.strip()[:120] for l in txt.splitlines() if re.match(r"(def|class)\s+", l)]
        out["src_" + fn] = {"bytes": len(txt), "sigs": sigs}
out["census002_summary"] = json.load(open(LAB + "/data/census_002_summary.json"))
out["du_math"] = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip()
json.dump(out, open(LAB + "/data/inspect30.json", "w"), indent=1)
print(json.dumps({"ok": True, "keys": sorted(out.keys()), "roadmap_len": len(out["roadmap"]), "defs": len(defs), "lean_sha16": out["lean_sha16"]}))
