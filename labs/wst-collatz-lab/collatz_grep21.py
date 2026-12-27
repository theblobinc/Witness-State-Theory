import subprocess, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
src = open(LAB + "/lean/CollatzWitness.lean").read()
lines = src.splitlines()
out = {}
out["lines169_190"] = ["%d: %s" % (i+1, lines[i]) for i in range(168, 190)]
sel = []
for i, l in enumerate(lines):
    ls = l.strip()
    if ls.startswith(("theorem", "lemma")) and ("odd" in ls.lower() or "% 2" in ls or "strip" in ls):
        sel.append("%d: %s" % (i+1, ls[:160]))
out["odd_thms"] = sel[:60]
open(LAB + "/data/grep21.json", "w").write(json.dumps(out, indent=1))
print(json.dumps({"odd_thms": len(sel)}))
